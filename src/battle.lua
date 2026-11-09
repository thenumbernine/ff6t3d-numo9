local class = require 'ext.class'
local vec2 = require 'vec.vec2'
local vec3 = require 'vec.vec3'
local box3 = require 'vec.box3'
local defs = require 'defs'
local dt = require 'util'.dt
local fork = require 'util'.fork
local join = require 'util'.join
local sleep = require 'util'.sleep
local BattleEnt = require 'entity.battle'	-- only for statFields, skillFields, equipFields ... maybe move to util or dbgen?
local Window = require 'window'
local calc = require 'calc'
local skills = require 'skills'


-- singleton
local battles = table()


local Battle = class()

Battle.radius = 4

Battle.battles = battles

Battle.init = |:,args|do
	-- debugging, save the last battle
	_G.battle = self

	-- vanilla ff6 args, optional
	self.expGiven = args.expGiven
	self.jpGiven = args.jpGiven

	self.stage = args!.stage
	if args.bbox then
		self.bbox = box3(args.bbox)
	else
		self.pos = args.pos:clone()
		self.bbox=box3(
			self.pos - self.radius,
			self.pos + self.radius
		):clamp(self.stage.bbox)
	end
	self.armies = table(assert(args.armies))
	self.ents = table()
	for _,army in ipairs(self.armies) do
		for _,ent in ipairs(army.ents) do
			if ent then
				self.ents:insert(ent)
				-- remove attributes like death, RemovedFromBattle, etc here?
			end
		end
	end
	self.index = 1
	for _,army in ipairs(self.armies) do
		army:beginBattle(self)
	end
	battles:insert(self)
	for i,ent in ipairs(self.ents) do
		ent:beginBattle(self)
		local s = table{'name='..ent.name, 'affil='..tostring(ent.army?.affiliation)}
		for _,field in ipairs(BattleEnt.statFields) do
			s:insert(field..'='..tostring(ent:stat(field)))
		end
	end

	-- reset our battleTimer used in ff6/monster-battle-script.lua
	self.battleTimer = time()

	self.turnReadyEnts = table()
	self.running = true
	self.deltaTickCarryFrac = 0

	self.updateThread = fork(|| self:updateCoroutine())
end

Battle.updateCoroutine = |:|do
	yield()

	repeat
		if self.running then
			self:runBattleTicks()
		end
		yield()
	-- when can we have self.running == false and B.done == nil?
	until self.done

	for i=1,10 do
		yield()
	end
end

Battle.entCanContinueTurn = |:,ent|
	not ent:getAttributeField'stopChargeTimer'
	and ent.hp ~= 0

Battle.runBattleTicks = |:|do
	-- increase the ct counters of all units by their speed
	-- if any hit the max then do their turn

	local deltaticksFullPrecision = self.deltaTickCarryFrac + (dt * defs.battleTicksPerSecond)
	local deltaTicks = math.floor(deltaticksFullPrecision)
	self.deltaTickCarryFrac = deltaticksFullPrecision - deltaTicks

	for i=1,deltaTicks do
		self:incrementTimers()

		-- stop the battle
		if self:checkEndBattle() then
			self:endBattle()
			return
		end

		-- run next ready ent
		if #self.turnReadyEnts > 0 then
			local ent = self.turnReadyEnts:remove(1)

			if ent.isDefending then
				ent.isDefending = nil
				ent.seq = nil
			end

			-- cam recenter on current ent on their turn
			--self.view.targetPos:set(ent.standPos:unpack())

			if ent.hp == 0 then
				-- run on dead entities...
				-- TODO - remove after 3 turns
				ent.chargeTime = 0
			else

				-- needs to be set for endTurn to work
				if self.currentEnt then
					error("tried to set current ent to "..tostring(ent.anim?.name).." but it's already "..tostring(self.currentEnt.anim?.name))
				end
				self.currentEnt = ent

				ent.movesLeft = ent:stat'move'
				ent.turnStartPos = ent.standPos:clone()
				ent.acted = false
				ent.army.currentEnt = ent

				-- needed for the ai to use coroutines
				-- or else another turn will go
				self.running = false		-- TODO - keep runnig if we're not wait-based

				local Client = require 'client'
				if ent:getAttributeField'chooseRandomAction' then
					fork(|| self:chooseRandomAction())
				elseif not Client:isa(ent.army.client) then
					fork(|| self:runAITurn())
				else -- client:
					--[=[ tell the client to start
					-- and remind them what they can use
					-- we should check their requests regardless
					local actionNames = self:entGetPotentialActions(ent)
					local usableFlags = table.mapi(actionNames, |actionName| ((self:entCanUseSkill(ent, actionName))))
					-- TODO - ensure absolutely that the current ent has already been set
					-- sure, it's called ten lines up, but what with threads and what not...
					self.currentEnt.client.serverConn:netcall{
						'battleStartTurn',
						self.currentEnt.client.serverConn:validateBattleIndex(self),
						actionNames,
						usableFlags,
					}
					--]=]
					-- [=[
					ent.army.battleWin?:refresh()
					--]=]
				end
			end

			-- if we're running a ent then no more delta ticks
			break
		end
	end
end

-- run every tick to see if we're done
Battle.checkEndBattle = |:|do
--[=[ old code? only based on armies

	local armiesAlive = table()
	local armiesDead = table()

	for armyIndex,army in ipairs(self.armies) do
		if army:hasLost() then
			armiesDead:insert(army)
		else
			armiesAlive:insert(army)
		end
	end

	-- TODO - allies and what not
	if #armiesAlive <= 1 then
		if #armiesAlive == 1 then
			print('team won!')
			local armyAlive = armiesAlive[1]
			for _,army in ipairs(armiesDead) do
				local Client = require 'client'
				if Client:isa(army.client) then
					--[[ take an item?  nahh... that'd be too harsh
					local item = table.pickRandom(army.client.items).item
					army.client:removeItem(item)
					armyAlive.client:addItem(item)
					--]]

					-- todo - avg level
					assert.index(armyAlive.ents, 1)
					local goldtaken = math.random(math.min(army.client.gold, 50 * armyAlive.ents[1].level))
					army.client.gold -= goldtaken
					armyAlive.client.gold += goldtaken
				end
			end
		else
			print('everyone lost!')
		end
		self.running = false
		return
	end
--]=]

-- [=[ new code? based on affiliations? (from stupidtrpg)
	local armiesAliveForAffiliation = table()
	for _,army in ipairs(self.armies) do
		local affiliation = army:getAffiliation() or 'nil'
		-- army:hasLost() checks BattleEnt:countsTowardsLose()
		if not army:hasLost() then
			local armies = armiesAliveForAffiliation[affiliation]
			if not armies then
				armies = table()
				armiesAliveForAffiliation[affiliation] = armies
			end
			armies:insert(army)
		end
	end

	local affiliationsAlive = armiesAliveForAffiliation:keys()
	if #affiliationsAlive > 1 then return end
	-- just one affiliation left...

	--[[ TODO
	cheer animation start

	-- cycle thru loot messages?
	-- or I could do this

	cheer animation stop
	--]]

	self.winningClients = table()	-- who to send battle-ending messages to
	self.winningEnts = table()		-- who to split exp between
	for _,affiliation in ipairs(affiliationsAlive) do
		for _,army in ipairs(armiesAliveForAffiliation[affiliation]) do
			local Client = require 'client'
			if Client:isa(army.client) then
				self.winningClients:insertUnique(army.client)
			end
			for _,ent in ipairs(army.ents) do
				-- if it was removed from battle then it doesn't get a share in the exp...
				if ent
				and not ent.hidden
				and not ent:hasAttribute'RemovedFromBattle'
				then
					self.winningEnts:insertUnique(ent)
				end
			end
		end
	end

	-- TODO only do this if you win...
	self.losingEnts = table()
	local goldWon = 0
	local itemsWon = table()
	for _,army in ipairs(self.armies) do
		-- TODO test by affiliation with winner
		--if not Client:isa(army.client) then
		if army.affiliation ~= affiliationsAlive[1] then
			for _,ent in ipairs(army.ents) do
				if ent
				and not ent.hidden
				and not ent:hasAttribute'RemovedFromBattle'	-- if a monster leaevs battle then it can't win/lose, right?
				-- and the monster is dead?  only if it's dead? how to determine dead...
				then
					self.losingEnts:insert(ent)
					goldWon += ent.gold or 0
print('Battle.checkEndBattle '..tostring(ent.name)..' gave gold '..tostring(ent.gold))
					if math.random(8) == 8 then
						itemsWon:insert(ent.rareReceive)
print('Battle.checkEndBattle '..tostring(ent.name)..' gave rare drop '..tostring(ent?.rareReceive?.name))
					else
						itemsWon:insert(ent.commonReceive)
print('Battle.checkEndBattle '..tostring(ent.name)..' gave common drop '..tostring(ent?.commonReceive?.name))
					end
				end
			end
		end
	end

	-- vanilla ff6: collect items and gold
	--  and exp? or exp per action?  or both at action and at end of battle?
	-- TODO instead of this, put the gold and rare/common receives in the grave entities
	-- 		... and collect them at the end of battle.
	-- [[
	if self.expGiven and self.expGiven > 0 then
		-- TODO or just tell per winning army's clients?
		self:tellClients(self.winningClients, 'Got '..self.expGiven..' Exp!', true)
		for _,ent in ipairs(self.winningEnts) do
			local oldLevel = ent.level
			ent:addExp(self.expGiven)
			local newLevel = ent.level
			if newLevel > oldLevel then
				-- it blocks, right?
				local entClient = ent.army.client
				local Client = require 'client'
				if entClient and Client:isa(entClient) then
					Window{
						client = entClient,
						lines = {tostring(ent.name)..' is now level '..newLevel..'!'},
						ok = |win| win:close(),
					}:doModal()
				end
			end
		end
	end

--[[ don't give at end of battle anymore.  now giving it per-action
	if self.jpGiven and self.jpGiven > 0 then
		self:tellClients(self.winningClients, 'Got '..self.jpGiven..' JP!', true)
		for _,ent in ipairs(self.winningEnts) do
			if ent.job then
				ent:addJP(self.jpGiven, ent.job)
			end
		end
	end
--]]

	-- collect gold from dead monsters
	if goldWon > 0 then
		self:tellClients(self.winningClients, 'Got '..goldWon..' gold!', true)
		-- TODO divide into shares?
		for _,client in ipairs(self.winningClients) do
			client.gold += goldWon
		end
	end
	for _,item in ipairs(itemsWon) do
		self:tellClients(self.winningClients, 'Got '..tostring(item.displayName), true)
		for _,client in ipairs(self.winningClients) do
			client:addItem(item)
		end
	end
	--]]

	--[[ FFT rule: raise everyone from the dead on the winning team
	for _,affiliation in ipairs(affiliationsAlive) do
		for _,army in ipairs(armiesAliveForAffiliation[affiliation]) do
			for _,ent in ipairs(army.ents) do
				if ent then
					ent:setDead(false)
				end
			end
		end
	end
	--]]
	--[[ perm kill all dead ents? or nah?
	for _,army in ipairs(self.armies) do
		if army:hasLost() then
			for _,ent in ipairs(army.ents) do
				if ent then
					ent:setDead(true)
				end
			end
		end
	end
	--]]

	return true	-- tell caller to call endBattle and don't run the next battle tick
--]=]
end

-- call externally to end the battle immediately, no given exp or jp or etc
-- called by whoever calls checkEndBattle if it returns true
Battle.endBattle = |:|do
	self.currentEnt = nil
	self.done = true

	local armies = table(self.armies)

	-- removes .battle from ents
	for _,ent in ipairs(table(self.ents)) do
		ent:endBattle()
	end
	-- removes .battle from armies
	-- also closes battle windows
	-- and for that reason
	for _,army in ipairs(armies) do
		army:endBattle(self)
	end

	-- remove monsters after battle
	local Client = require 'client'
	for _,army in ipairs(armies) do
		-- delete ents of all non-player armies
		if not Client:isa(army.client) then
			while #army.ents > 0 do
				local e = army.ents[1]
				if e == false then
					army.ents:remove(1)
				else
					assert.is(e, BattleEnt)
					e:delete()
				end
			end
		end
	end

	-- remove ai threads
	local monsterBattleScriptEnv = require 'ff6.monster-battle-script-env'
	local ctxs = monsterBattleScriptEnv.contextPerThread
	for _,th in ipairs(table.keys(ctxs)) do
		local ctx = ctxs[th]
		if ctx.battle == self then
			ctxs[th] = nil
		end
	end

	battles:removeObject(self)
end

-- just for debugging, kill all enemies
Battle.forceWin = |:|do
	for _,army in ipairs(self.armies) do
		if army.affiliation == 'evil' then
			for _,e in ipairs(army.ents) do
				if e then
					-- kill all?
					calc:killUnit(e)
				end
			end
		end
	end
end

-- increase timers of all entities in the battle
--  to find whose turn or what action gets to go next
Battle.incrementTimers = |:|do
	--[[
	for _,army in ipairs(self.armies) do
		for _,ent in ipairs(army.ents) do
	--]]
	for _,ent in ipairs(self.ents) do
		if ent and not self.turnReadyEnts:findi(ent) then
			-- inc speed

			if not defs.battleTimedAttributesOnTurnEnd then
				local speedScale = ent:getAttributeMethodModifier{method='modifySpeedScale', value=96}
				ent.attributeTicks += speedScale/24
				if ent.attributeTicks >= 256 then
					ent.attributeTicks -= 256

					-- this is where stop, petrify, sleep, etc, all come in and count down til they disappear
					for _,attribute in ipairs(table(ent.attributes)) do
						if attribute.battleTick then
							-- if an attribute battleTick returns true then dont tick for any further
							-- this lets 'stop' continue to count its own timer while suspending all other (lower priority) attribute tiemrs
							if attribute:battleTick(ent) == true then break end
						end
					end
				end
			end

			if not (
				ent:getAttributeField'stopChargeTimer'
				or ent.hidden
				or ent:hasAttribute'RemovedFromBattle'
			) then
				local deltaCharge = ent:getDeltaCharge()

				-- are we in a charging action?
				if ent.chargeAction then
					ent.chargeActionTime -= deltaCharge
					if ent.chargeActionTime <= 0 then
						ent.chargeAction()
						ent.chargeAction = nil
						ent.chargeActionTime = nil
					end
				end

				ent.chargeTime += deltaCharge

				if ent.chargeTime >= defs.battleChargeTimeMax then
					--ent.chargeTime = defs.battleChargeTimeMax
					-- set charge time to 0 before performing skill
					-- in case .... why?
					-- do some skills set the charge time?
					-- do skills use 'chargeTime' to run things delayed?
					ent.chargeTime = 0
					self.turnReadyEnts:insert(ent)
				end
			end
		end
	end
end

Battle.removeEnt=|:,ent|do
	self.ents:removeObject(ent)
	self.turnReadyEnts:removeObject(ent)
	if self.currentEnt == ent then
		self.index -= 1
		self:endTurn()
	end
end

Battle.enemiesOf=|:,ent|do
	local enemies = table()
	for _,army in ipairs(self.armies) do
		if not army:isFriends(ent.army) then
			for _,enemy in ipairs(army.ents) do
				if enemy
				and not enemy.hidden
				and not enemy:hasAttribute'RemovedFromBattle'
				then
					enemies:insert(enemy)
				end
			end
		end
	end
	return enemies
end

Battle.endTurn=|:|do
--print('Battle.endTurn')
	if defs.battleTimedAttributesOnTurnEnd then
		local ent = self.currentEnt
		-- this is where stop, petrify, sleep, etc, all come in and count down til they disappear
		for _,attribute in ipairs(table(ent.attributes)) do
			if attribute.battleTick then
				if attribute:battleTick(ent) == true then break end
			end
		end
	end

	if self.currentEnt then
		local currentEnt = self.currentEnt
		if currentEnt.movesLeft == currentEnt:stat'move' then
			currentEnt.chargeTime += .2 * defs.battleChargeTimeMax
		end
		if not currentEnt.acted then
			currentEnt.chargeTime += .2 * defs.battleChargeTimeMax
		end

		-- clear
		self.currentEnt = nil
		-- clear the battle win
		local Client = require 'client'
		if Client:isa(currentEnt.army.client) then
			currentEnt.army.battleWin?:refresh()
		end
	end

	self.running = true
end

Battle.aiBehavior_moveAndRun=|:,ent,actCB|do
	local tiles = self:calcCurrentEntMoveTiles()

	-- sort by their dist to any other enemy ent in the battle
	-- TODO instead we should breadth-first pathfind to all tiles and sort paths by dist to any enemy
	local enemies = self:enemiesOf(ent)
	local distToAnyEnemy = |tilePos| ((
		enemies:mapi(|enemy|
			((
				tilePos:distL1(enemy.standPos)
			))
		):inf()
	))

	local bestTile
	-- start with our curernt dits to an enemy as the max
	-- if we find none better hten bestTile == nil means we shouldn't move.
	local bestClosestDist = distToAnyEnemy(ent.standPos)

	for _,tile in ipairs(tiles) do
		local closestDist = distToAnyEnemy(tile.pos)
		--trace('tile', tile.pos, 'has closest dist to enemy', closestDist)
		if bestClosestDist > closestDist then
			bestClosestDist = closestDist
			bestTile = tile
			--trace('...and its the best')
		end
	end

	if bestTile and ent.movesLeft > 0 then
		local path = bestTile.path
		--trace('travelling from ', ent.standPos, 'to', bestTile.pos)

		-- TODO coroutine or something here?
		ent:walkAlongPath(path)
		ent.movesLeft = 0
	end

	for _,enemy in ipairs(enemies) do
		if ent.standPos:distL1(enemy.standPos) == 1 then
			actCB(enemy.standPos, enemy)
			ent.acted = true
			break
		end
	end
end

-- static method, default AI behavior coroutine
Battle.aiBehavior_default=|ent, battle|do
	battle:aiBehavior_moveAndRun(ent, |tile, enemy|do
		local skillInst = skills.Fight{ent=ent}
		skillInst.tile = tile:clone()
		battle:attackTile(skillInst)
	end)
end

--[[
TODO here, if the monster has a ent.battleAIAct then run it instead
and probably consider the AI in the movement, maybe it doesn't want to run up to its enemy?

TODO ent.battleAIReact for counter-attacks...

battleAIAct functions are designed to span multiple turns...
so I will have to start them as coroutines, or continue them if coroutine is still active...
--]]
Battle.runAITurn = |:|do
	local monsterBattleScriptEnv = require 'ff6.monster-battle-script-env'
	local ent = self!.currentEnt

	-- so tempted to do my debug.setmetatables on the Lua primitive types...
	if not ent.battleAIThread then
		local cb = ent.battleAIAct or self.aiBehavior_default
		ent.battleAIThread = coroutine.create(cb)

		-- setup state before resuming
		local ctx = {}
		ctx.call = 'act'
		ctx.battle = self
		ctx.currentEnt = ent
		monsterBattleScriptEnv.contextPerThread[ent.battleAIThread] = ctx
	end

	assert(ent.battleAIThread)
	--assert.eq(coroutine.status(ent.battleAIThread), 'suspended')	-- but it'll be 'normal' if it is blocked because it resumed another coroutine that itself is suspended, is that right?
	assert.ne(coroutine.status(ent.battleAIThread), 'dead')

	-- keep spinning the monster battle ai thread until it finally acts ... or finishes ... or errors
	while self.currentEnt == ent and not ent.acted do
		local success, msg = coroutine.resume(ent.battleAIThread, ent, self)

		if not success then
		-- same?  but this doesn't get the error...
		-- coroutine.status(ent.battleAIThread) == 'dead' then
			print('Battle.runAITurn ent.battleAIThread failed:', msg)
			print(traceback(ent.battleAIThread))
			monsterBattleScriptEnv.contextPerThread[ent.battleAIThread] = nil
			ent.battleAIThread = nil
			break
		else	-- did run successfully... could be finished ("dead"), or blocking ("suspended" or "normal")
			-- clear if it's finished
			if coroutine.status(ent.battleAIThread) == 'dead' then
				monsterBattleScriptEnv.contextPerThread[ent.battleAIThread] = nil
				ent.battleAIThread = nil
				break
			end
		end

		coroutine.yield()
	end

	-- assert?
	if self.currentEnt == ent then
		self:endTurn()
	end
end

-- keep track of recursion / don't allow counters to counters
Battle.entPerformSkillDepth = 0

Battle.chooseRandomAction = |:|do
	local ent = self.currentEnt
	coroutine.yield()

	local moveRandom = ||do
		local tiles = self:calcCurrentEntMoveTiles()
		if #tiles > 0 then
			local tile = table.pickRandom(tiles)
			ent:walkAlongPath(tile.path)	-- blocks
		end
	end

	local moveBefore = math.random(2) == 2

	if moveBefore then moveRandom() end

	-- start with all actions, limit by attributes blocking any

	local availableSkills = table.filteri(
		self:entGetPotentialActions(ent),
		|actionName| self:entCanUseSkill(ent, actionName)
	)

	-- TODO remove any actions that have subskills though none can be used

	-- if any left then execute one...

	if #availableSkills > 0 then
		local skillClass = table.pickRandom(availableSkills)

		-- TODO - formaize the requests actions make on tiles and lists
		-- so they can be more easily automated

		local skillInst = skillClass{ent = ent}

		if skillInst.subskills then
			local subskillClass = table.pickRandom(skillInst.subskills)
			local subskillInst = subskillClass{ent = ent}

			subskillInst.parent = skillInst
			skillInst.subskill = subskillInst

			skillInst = subskillInst
		end

		local rangeTiles, areaGenerator, color = skillInst:getEntTargetingInfo()

		--[[ TODO
		for _,serverConn in ipairs(self.serverConns) do
			serverConn:netcall{
				'battleSetHiliteTiles',
				serverConn:validateBattleIndex(self),
				rangeTiles,
				color
			}
		end
		--]]
		if #rangeTiles > 0 then
			coroutine.yield()	-- for a half second or so?

			skillInst.tile = table.pickRandom(rangeTiles)

			local tiles = areaGenerator(skillInst.tile)

assert.type(tiles, 'table')
local numTiles = #tiles
for k,v in pairs(tiles) do
	assert.type(k, 'number')
	assert.le(k, numTiles)
	assert.is(v, vec3, "tile entry is not vec3")
end
if color ~= nil then
	assert.is(color, vec3)
end

			--[[ TODO
			for _,serverConn in ipairs(self.serverConns) do
				serverConn:netcall{
					'battleSetHiliteTiles',
					serverConn:validateBattleIndex(self),
					tiles,
					color
				}
			end
			--]]

			-- run1 is choosing subskills
			-- run2 is choosing tile
			-- run3 is handling any pre and post responses
			skillInst:run3()

			-- this is coroutines' downfall:
			-- if we call endTurn beforehand in any of those functions ... then we gotta check explicitly here
			-- or else the coroutine will keep running with failed assertions
			-- or it'll try to endturn again
			-- (states avoids all this by simply switching state)
			if self.currentEnt ~= ent then return end

			--[[ TODO
			for _,serverConn in ipairs(self.serverConns) do
				serverConn:netcall{
					'battleSetHiliteTiles',
					serverConn:validateBattleIndex(self),
					nil,
					src/ff6/monster-battle-script-env.luasrc/ff6/monster-battle-script-env.luanil
				}
			end
			--]]
		end
	end

	if not moveBefore then moveRandom() end

	self:endTurn()
end




-- TODO move to stage or instead move stage's back here?

-- TODO - esp for ranged weapons -
-- have calcRangeTiles provide a range (and movement means ... separate for characters jumping horz/vert than for projectiles)
-- and only allow it to target within that range, so this would be range=1
-- and attack would be in [0,1]
Battle.calcNeighborTiles = |:,pos|do
	local tiles = self:calcMovementTiles{
		start = pos,
		horz = 1,
		vert = 99,
	}

	for i=#tiles,1,-1 do
		local tile = tiles[i]
		if pos == tile.pos then
			tiles:remove(i)
		end
	end
	return tiles
end


--[[
args:
	start = vec3 int
	horz
	vert
	occludeEnemies
	currentArmy
--]]
Battle.calcMovementTiles = |:, args| do
	local stage = self.stage
	local start = args!.start:clone()
	local horz = args!.horz	-- horizontal movement
	local vert = args!.vert	-- vertical movement
	local occludeEnemies = args.occludeEnemies
	local currentArmy = args.currentArmy

	local armies = self!.armies

	-- now ... how to determine movement ...

	local firstTile = {
		pos = start:clone(),
		path = table(),
		movesLeft = horz,
	}
	firstTile.path:insert(firstTile.pos:clone())

	local horzJump = math.max(1, vert)	-- is this the max horizontal jump, or the only horizontal jump?

	local oldTiles = table()
	local lastNewTiles = table()
	lastNewTiles:insert(firstTile)

	while #lastNewTiles > 0 do
		local newTiles = table()
		for _,tile in ipairs(lastNewTiles) do
			local thisHorzMovement = math.min(horzJump, tile.movesLeft)
			--[[
			for all possible movements from this tile ...
			i.e. move NESW, jump horz, jump vert ...

			here's a tough one:
			i want the single-step movements to be covered before jumps are considered
			almost as if i wanted depth-first stuff rather than breadth-first stuff?

			makes it tempting to do two passes on movement: one for walking, one for jumping
			but what about jumping through water?
			--]]
			local nbhdTilesToTest = table()
			for x = math.ceil(tile.pos.x - thisHorzMovement),
				math.floor(tile.pos.x + thisHorzMovement)
			do
				for y = math.ceil(tile.pos.y - thisHorzMovement),
					math.floor(tile.pos.y + thisHorzMovement)
				do
					local horzDist = vec2(x,y):distL1(tile.pos)
					if horzDist <= horzJump
					and tile.movesLeft >= horzDist
					then
						for z=-1,stage.size.z-1 do
							if stage:canStand(x,y,z) then
								local vertDist = math.abs(z - tile.pos.z)
								if vertDist <= vert then
									local nextpos = vec3(x,y,z)
--print('checking from ', tile.pos, 'hmove', thisHorzMovement, 'hjump', horzJump, 'vmove', vert, 'nextpos', nextpos)

									local findNextPos = |tile| tile.pos == nextpos
									if not oldTiles:findi(nil, findNextPos)
									and not lastNewTiles:findi(nil, findNextPos)
									and not newTiles:findi(nil, findNextPos)
									then
										nbhdTilesToTest:insert(nextpos)
									end
								end
							end
						end
					end
				end
			end

			-- sort by dist from pos
			nbhdTilesToTest:sort(|a,b| vec2.distL1(a, tile.pos) < vec2.distL1(b, tile.pos))

			for _,nextpos in ipairs(nbhdTilesToTest) do
				local horzDist = vec2.distL1(tile.pos, nextpos)

				local occluded = false
				if occludeEnemies then
--print'checking occlude tiles with enemies...'

				-- also make sure there's no objects blocking a hjump...
					for i=1,horzDist do
						local f = i/horzDist
						local checkPos = (
							(nextpos + vec3(.5, .5, 0)) * f
							+ (tile.pos + vec3(.5, .5, 0)) * (1-f)
						):floor()
						if checkPos ~= tile.pos then

							-- if there is an enemy on this tile then don't add it.
							for _,ent in ipairs(self.ents) do
								if ent
								-- should RemovedFromBattle ents block other ents?
								-- - yes cuz they will reappear?
								-- - no cuz they are removed from the battle?
								and not ent.removeMe
								and not ent.hidden
								and not ent:hasAttribute'RemovedFromBattle'
								and ent.hp ~= 0
								-- if there's no currentArmy then everyone blocks
								and (not currentArmy or not currentArmy:isFriends(ent.army))
								and ent.standPos == checkPos
								then
--print('...occluded')
									occluded = true
									goto gotoccluded
								end
							end
						end
					end
				end
::gotoccluded::
				if not occluded then
					local nexttile = {
						pos = nextpos,
						path = table(tile!.path),
						movesLeft = tile.movesLeft - horzDist,
					}
					nexttile.path:insert(nextpos:clone())
					newTiles:insert(nexttile)
				end
			end
		end

		for _,tile in ipairs(lastNewTiles) do
			oldTiles:insert(tile)
		end

		lastNewTiles = newTiles
	end

	for _,tile in ipairs(lastNewTiles) do
		oldTiles:insert(tile)
	end

	return oldTiles
end




--[[
args:
	start
	horz
	vert
	armies
	entsToIgnore
--]]
Battle.calcTargetingTiles = |:, args|do
	local stage = self.stage
	local start = args!.start
	local horz = args!.horz
	local vert = args!.vert
	local entsToIgnore = args.entsToIgnore

	local armies = self!.armies

	local startX = math.floor(start.x)
	local startY = math.floor(start.y)
	local startZ = math.floor(start.z)

	local minX = startX - horz
	local minY = startY - horz
	local maxX = startX + horz
	local maxY = startY + horz

	local tiles = table()
	for x = minX, maxX do
		for y = minY, maxY do
			if vec2(x,y):distL1(start) <= horz then
				if x < 0 or x >= stage.size.x or y < 0 or y >= stage.size.y then
					tiles:insert(vec3(x,y,-1))
				else
					for z=-1,stage.size.z-1 do
						local tileHeight = stage:getSurfaceZ(x,y,z)
						if tileHeight and math.abs(tileHeight - startZ) <= vert then
							tiles:insert(vec3(x,y,z))
						end
					end
				end
			end
		end
	end

	for _,ent in ipairs(self.ents) do
		if not ent.hidden
		and not ent:hasAttribute'RemovedFromBattle'
		then
			-- pos will be .5 offset to the center of the tile, mind you
			-- TODO z difference ...
			-- if I use standPos then half-heights won't be factored in ...
			-- if I use pos then out of battle it might be not surface aligned ...
			-- flying off-tile means I can't use standPos and must use pos ...
			-- but using pos.z could be off by epsilon ...
			local uz = ent.standPos.z
			if vec2(ent.standPos:unpack()):distL1(start) <= horz
			and math.abs(uz - startZ) <= vert
			and (not entsToIgnore or not table.findi(entsToIgnore, ent))
			then
				tiles:insertUnique(ent.standPos:clone())
			end
		end
	end

	return tiles
end

-- like stage.entsAtStandPos
-- but only across battle's ents
-- and it only tests standPos, not bbox bounds
Battle.entsAtStandPos = |:,standPos|do
	local ents = table()
	for _,ent in ipairs(self.ents) do
		if not ent.hidden
		and not ent:hasAttribute'RemovedFromBattle'
		then
			if ent.standPos == standPos then
				ents:insert(ent)
			end
		end
	end
	return ents
end

Battle.entsOnTiles = |:,tilePoss|do
	local ents = table()
	for _,tilePos in ipairs(tilePoss) do
		--[[ TODO I suspect I was halfway through copying updates across from WebTactics...
	for _,tile in ipairs(tilePoss) do
		local tilePos = tile.pos
		if not tilePos then
			error("tile didn't have pos: "..require'ext.tolua'(tile))
		end
		--]]
		ents:append(self:entsAtStandPos(tilePos))
	end
	return ents
end


Battle.calcCurrentEntMoveTiles = |:|
	self:calcEntMoveTiles(self!.currentEnt)

-- this is like "calcEntMoveTiles"
-- which was also like "currentUnitCalcMoveTiles"
Battle.calcEntMoveTiles = |:,ent|do
	local tiles = self:calcMovementTiles{
		start = ent.standPos,
		horz = ent:stat'move',
		vert = ent:stat'jump',
		occludeEnemies = true,
		currentArmy = ent.army,
	}

	for i=#tiles,1,-1 do
		local tile = tiles[i]
		for _,ent in ipairs(self.ents) do
			if not ent.hidden
			and not ent:hasAttribute'RemovedFromBattle'
			and ent.standPos == tile.pos
			then
				tiles:remove(i)
				goto gotremoved
			end
		end
::gotremoved::
	end

	return tiles
end

Battle.entCanUseSkill = |:,ent, actionName|do
	for _,attribute in ipairs(table(ent.attributes)) do
		if attribute.canUseSkill then
			local res = attribute:canUseSkill(actionName)
			if res ~= nil then
				return res
			end
		end
	end
	return true
end

--[[
returns a list of all actions the ent can potentially use
each has to be called by entCanUseSkill for whether or not it's usable
--]]
Battle.entGetPotentialActions = |:,ent|do
	-- populate with the primary and secondary actions that the client is set to
	local usableSkills = table()
	usableSkills:insertUnique(skills.Fight)

	-- add the job's primary
	if ent.job then
		usableSkills:insert(ent.job.primarySkill)
	end

	-- add the ent's secondary
	for _,skillField in ipairs(BattleEnt.skillFields) do
		local skill = ent[skillField]
		if skill
		and skill.type == 'command'	-- yeah this?
		--and skill.performSkill
		then
			usableSkills:insertUnique(skill)
		end
	end

	usableSkills:insertUnique(skills.Defend)

	-- everyone gets item?
	--usableSkills:insertUnique(skills.Item)

	return usableSkills
end

-- TODO bake this into items[]
local weaponAnimEffects = {
	[0] = {equipRHand=36, equipLHand=36, weaponPal=35, hit=8, hitPal=54, initFn=0, sound=51},
	[1] = {equipRHand=39, equipLHand=39, weaponPal=24, hit=62, hitPal=54, initFn=0, sound=20, hitIsSprite=true},
	[2] = {equipRHand=39, equipLHand=39, weaponPal=24, hit=1, hitPal=54, initFn=0, sound=20, hitIsSprite=true},
	[3] = {equipRHand=35, equipLHand=35, weaponPal=25, hit=1, hitPal=54, initFn=0, sound=20, hitIsSprite=true},
	[4] = {equipRHand=38, equipLHand=38, weaponPal=25, hit=62, hitPal=54, initFn=0, sound=20, hitIsSprite=true},
	[5] = {equipRHand=39, equipLHand=39, weaponPal=24, hit=1, hitPal=54, initFn=0, sound=20, hitIsSprite=true},
	[6] = {equipRHand=39, equipLHand=39, weaponPal=33, hit=62, hitPal=55, initFn=0, sound=20, hitIsSprite=true},
	[7] = {equipRHand=35, equipLHand=35, weaponPal=40, hit=62, hitPal=53, initFn=0, sound=20, hitIsSprite=true},
	[8] = {equipRHand=41, equipLHand=41, weaponPal=24, hit=1, hitPal=50, initFn=0, sound=20, hitIsSprite=true},
	[9] = {equipRHand=41, equipLHand=41, weaponPal=25, hit=1, hitPal=49, initFn=0, sound=20, hitIsSprite=true},
	[10] = {equipRHand=90, equipLHand=90, weaponPal=24, hit=5, hitPal=51, initFn=0, sound=20, hitIsSprite=true},
	[11] = {equipRHand=41, equipLHand=41, weaponPal=24, hit=1, hitPal=54, initFn=0, sound=36, hitIsSprite=true},
	[12] = {equipRHand=41, equipLHand=41, weaponPal=24, hit=1, hitPal=54, initFn=0, sound=36, hitIsSprite=true},
	[13] = {equipRHand=43, equipLHand=43, weaponPal=32, hit=1, hitPal=55, initFn=0, sound=36, hitIsSprite=true},
	[14] = {equipRHand=44, equipLHand=44, weaponPal=41, hit=2, hitPal=52, initFn=0, sound=36, hitIsSprite=true},
	[15] = {equipRHand=44, equipLHand=44, weaponPal=34, hit=3, hitPal=50, initFn=0, sound=36, hitIsSprite=true},
	[16] = {equipRHand=42, equipLHand=42, weaponPal=32, hit=1, hitPal=55, initFn=0, sound=36, hitIsSprite=true},
	[17] = {equipRHand=41, equipLHand=41, weaponPal=24, hit=1, hitPal=54, initFn=0, sound=36, hitIsSprite=true},
	[18] = {equipRHand=41, equipLHand=41, weaponPal=42, hit=1, hitPal=54, initFn=0, sound=36, hitIsSprite=true},
	[19] = {equipRHand=30, equipLHand=30, weaponPal=41, hit=4, hitPal=53, initFn=0, sound=36, hitIsSprite=true},
	[20] = {equipRHand=43, equipLHand=43, weaponPal=24, hit=1, hitPal=54, initFn=0, sound=36, hitIsSprite=true},
	[21] = {equipRHand=41, equipLHand=41, weaponPal=25, hit=1, hitPal=50, initFn=0, sound=36, hitIsSprite=true},
	[22] = {equipRHand=91, equipLHand=91, weaponPal=24, hit=1, hitPal=54, initFn=0, sound=36, hitIsSprite=true},
	[23] = {equipRHand=31, equipLHand=31, weaponPal=42, hit=0, hitPal=54, initFn=0, sound=36, hitIsSprite=true},
	[24] = {equipRHand=31, equipLHand=31, weaponPal=29, hit=0, hitPal=54, initFn=0, sound=36, hitIsSprite=true},
	[25] = {equipRHand=30, equipLHand=30, weaponPal=32, hit=2, hitPal=55, initFn=0, sound=36, hitIsSprite=true},
	[26] = {equipRHand=97, equipLHand=97, weaponPal=42, hit=5, hitPal=50, initFn=0, sound=36, hitIsSprite=true},
	[27] = {equipRHand=92, equipLHand=92, weaponPal=32, hit=1, hitPal=55, initFn=0, sound=36, hitIsSprite=true},
	[28] = {equipRHand=30, equipLHand=30, weaponPal=32, hit=0, hitPal=55, initFn=0, sound=36, hitIsSprite=true},
	[29] = {equipRHand=54, equipLHand=54, weaponPal=31, hit=0, hitPal=120, initFn=4, sound=36, hitIsSprite=true},
	[30] = {equipRHand=45, equipLHand=45, weaponPal=42, hit=62, hitPal=54, initFn=0, sound=40, hitIsSprite=true},
	[31] = {equipRHand=46, equipLHand=46, weaponPal=42, hit=62, hitPal=54, initFn=0, sound=40, hitIsSprite=true},
	[32] = {equipRHand=45, equipLHand=45, weaponPal=24, hit=62, hitPal=54, initFn=0, sound=40, hitIsSprite=true},
	[33] = {equipRHand=46, equipLHand=46, weaponPal=41, hit=61, hitPal=52, initFn=0, sound=40, hitIsSprite=true},
	[34] = {equipRHand=46, equipLHand=46, weaponPal=34, hit=61, hitPal=50, initFn=0, sound=40, hitIsSprite=true},
	[35] = {equipRHand=45, equipLHand=45, weaponPal=32, hit=5, hitPal=55, initFn=0, sound=40, hitIsSprite=true},
	[36] = {equipRHand=93, equipLHand=93, weaponPal=43, hit=5, hitPal=51, initFn=0, sound=40, hitIsSprite=true},
	[37] = {equipRHand=96, equipLHand=96, weaponPal=29, hit=5, hitPal=50, initFn=0, sound=40, hitIsSprite=true},
	[38] = {equipRHand=34, equipLHand=33, weaponPal=24, hit=62, hitPal=54, initFn=0, sound=20, hitIsSprite=true},
	[39] = {equipRHand=34, equipLHand=33, weaponPal=24, hit=62, hitPal=54, initFn=0, sound=20, hitIsSprite=true},
	[40] = {equipRHand=34, equipLHand=33, weaponPal=41, hit=62, hitPal=53, initFn=0, sound=20, hitIsSprite=true},
	[41] = {equipRHand=28, equipLHand=28, weaponPal=24, hit=3, hitPal=51, initFn=0, sound=20, hitIsSprite=true},
	[42] = {equipRHand=28, equipLHand=28, weaponPal=34, hit=3, hitPal=50, initFn=0, sound=20, hitIsSprite=true},
	[43] = {equipRHand=28, equipLHand=28, weaponPal=32, hit=3, hitPal=55, initFn=0, sound=20, hitIsSprite=true},
	[44] = {equipRHand=28, equipLHand=28, weaponPal=25, hit=6, hitPal=54, initFn=0, sound=46},
	[45] = {equipRHand=28, equipLHand=28, weaponPal=24, hit=6, hitPal=54, initFn=0, sound=46},
	[46] = {equipRHand=28, equipLHand=28, weaponPal=24, hit=1, hitPal=54, initFn=0, sound=46},
	[47] = {equipRHand=28, equipLHand=28, weaponPal=34, hit=5, hitPal=50, initFn=0, sound=46},
	[48] = {equipRHand=29, equipLHand=29, weaponPal=24, hit=6, hitPal=54, initFn=0, sound=46},
	[49] = {equipRHand=29, equipLHand=29, weaponPal=29, hit=0, hitPal=51, initFn=0, sound=46},
	[50] = {equipRHand=29, equipLHand=29, weaponPal=34, hit=4, hitPal=50, initFn=0, sound=46},
	[51] = {equipRHand=29, equipLHand=29, weaponPal=32, hit=3, hitPal=55, initFn=0, sound=46},
	[52] = {equipRHand=40, equipLHand=40, weaponPal=25, hit=9, hitPal=48, initFn=0, sound=12, hitIsSprite=true},
	[53] = {equipRHand=40, equipLHand=40, weaponPal=42, hit=9, hitPal=54, initFn=0, sound=12, hitIsSprite=true},
	[54] = {equipRHand=40, equipLHand=40, weaponPal=45, hit=9, hitPal=52, initFn=0, sound=12, hitIsSprite=true},
	[55] = {equipRHand=40, equipLHand=40, weaponPal=44, hit=9, hitPal=50, initFn=0, sound=12, hitIsSprite=true},
	[56] = {equipRHand=40, equipLHand=40, weaponPal=37, hit=9, hitPal=55, initFn=0, sound=12, hitIsSprite=true},
	[57] = {equipRHand=40, equipLHand=40, weaponPal=42, hit=9, hitPal=54, initFn=0, sound=12, hitIsSprite=true},
	[58] = {equipRHand=40, equipLHand=40, weaponPal=44, hit=8, hitPal=51, initFn=0, sound=12, hitIsSprite=true},
	[59] = {equipRHand=40, equipLHand=40, weaponPal=42, hit=8, hitPal=54, initFn=0, sound=12, hitIsSprite=true},
	[60] = {equipRHand=95, equipLHand=95, weaponPal=32, hit=8, hitPal=54, initFn=0, sound=12, hitIsSprite=true},
	[61] = {equipRHand=40, equipLHand=40, weaponPal=41, hit=8, hitPal=53, initFn=0, sound=12, hitIsSprite=true},
	[62] = {equipRHand=22, equipLHand=22, weaponPal=37, hit=4, hitPal=55, initFn=0, sound=20, hitIsSprite=true},
	[63] = {equipRHand=24, equipLHand=24, weaponPal=25, hit=4, hitPal=50, initFn=0, sound=20, hitIsSprite=true},
	[64] = {equipRHand=23, equipLHand=23, weaponPal=37, hit=4, hitPal=53, initFn=0, sound=20, hitIsSprite=true},
	[65] = {equipRHand=23, equipLHand=23, weaponPal=25, hit=4, hitPal=48, initFn=0, sound=20, hitIsSprite=true},
	[66] = {equipRHand=47, equipLHand=47, weaponPal=24, hit=12, hitPal=24, initFn=129, sound=91},
	[67] = {equipRHand=48, equipLHand=48, weaponPal=24, hit=13, hitPal=24, initFn=129, sound=91},
	[68] = {equipRHand=47, equipLHand=47, weaponPal=46, hit=12, hitPal=24, initFn=129, sound=91},
	[69] = {equipRHand=25, equipLHand=25, weaponPal=25, hit=8, hitPal=25, initFn=0, sound=90, hitIsSprite=true},
	[70] = {equipRHand=21, equipLHand=21, weaponPal=28, hit=52, hitPal=28, initFn=130, sound=40},
	[71] = {equipRHand=25, equipLHand=25, weaponPal=25, hit=8, hitPal=54, initFn=0, sound=90, hitIsSprite=true},
	[72] = {equipRHand=15, equipLHand=15, weaponPal=24, hit=53, hitPal=24, initFn=130, sound=86},
	[73] = {equipRHand=21, equipLHand=21, weaponPal=36, hit=52, hitPal=36, initFn=130, sound=40},
	[74] = {equipRHand=26, equipLHand=26, weaponPal=29, hit=6, hitPal=50, initFn=0, sound=51},
	[75] = {equipRHand=32, equipLHand=32, weaponPal=38, hit=8, hitPal=54, initFn=0, sound=51},
	[76] = {equipRHand=26, equipLHand=26, weaponPal=37, hit=6, hitPal=52, initFn=0, sound=51},
	[77] = {equipRHand=15, equipLHand=15, weaponPal=34, hit=53, hitPal=54, initFn=130, sound=91},
	[78] = {equipRHand=16, equipLHand=16, weaponPal=24, hit=10, hitPal=54, initFn=129, sound=91},
	[79] = {equipRHand=19, equipLHand=19, weaponPal=24, hit=11, hitPal=54, initFn=129, sound=91},
	[80] = {equipRHand=17, equipLHand=17, weaponPal=25, hit=10, hitPal=54, initFn=129, sound=91},
	[81] = {equipRHand=20, equipLHand=20, weaponPal=25, hit=11, hitPal=54, initFn=129, sound=91},
	[82] = {equipRHand=18, equipLHand=18, weaponPal=30, hit=11, hitPal=54, initFn=129, sound=91},
	[83] = {equipRHand=18, equipLHand=18, weaponPal=30, hit=11, hitPal=54, initFn=129, sound=91},
	[84] = {equipRHand=94, equipLHand=94, weaponPal=24, hit=61, hitPal=54, initFn=0, sound=11, hitIsSprite=true},
	[85] = {equipRHand=51, equipLHand=50, weaponPal=25, hit=7, hitPal=54, initFn=0, sound=11, hitIsSprite=true},
	[86] = {equipRHand=49, equipLHand=49, weaponPal=25, hit=7, hitPal=49, initFn=0, sound=11, hitIsSprite=true},
	[87] = {equipRHand=94, equipLHand=94, weaponPal=42, hit=61, hitPal=54, initFn=0, sound=11, hitIsSprite=true},
	[88] = {equipRHand=51, equipLHand=50, weaponPal=24, hit=61, hitPal=51, initFn=0, sound=11, hitIsSprite=true},
	[89] = {equipRHand=51, equipLHand=50, weaponPal=40, hit=7, hitPal=52, initFn=0, sound=11, hitIsSprite=true},
	[90] = {equipRHand=49, equipLHand=49, weaponPal=32, hit=7, hitPal=55, initFn=0, sound=11, hitIsSprite=true},
	[91] = {equipRHand=55, equipLHand=55, weaponPal=31, hit=0, hitPal=120, initFn=4, sound=36, hitIsSprite=true},
	[92] = {equipRHand=56, equipLHand=56, weaponPal=31, hit=0, hitPal=120, initFn=3, sound=36, hitIsSprite=true},
}

local getSwings = |attacker| do
	local swings = table()
	for _,field in ipairs{'equipLHand', 'equipRHand'} do
		local equip = attacker[field]
		if equip and equip.type:lower() == 'weapon' then	-- TODO consensus on case ...
			swings:insert{field=field, weapon=equip}
		end
	end
	if #swings == 0 then	-- bare hands
		swings:insert{}		-- empty object
	end
	return swings
end


local items = require 'items'
local battleAnimEffects = require 'battleeffect'
-- for blocking
local battleAnimEnv = require 'ff6.battleanim-env'

Battle.attackTile = |:, skillInst|do
	local ent = skillInst.ent
	local client = skillInst.client

	ent:lookAt(skillInst.tile + .5)

	ent:runAnim'waitForAttack'

	local targetedEnts = table()
	local hitEnts = table()
	for _,swing in ipairs(getSwings(ent)) do
		-- needed still? or part of battleAnim?
		ent:runAnim'attack'

		local weaponAnimEffect
		local ths = table()
		if client.drawThreads then
			local swingEffect
			if not next(swing) then
				weaponAnimEffect = weaponAnimEffects[0]
				swingEffect = battleAnimEffects[weaponAnimEffect.equipLHand]
			else
				local itemIndex = table.findi(items, swing.weapon)
				weaponAnimEffect = weaponAnimEffects?[itemIndex]
				swingEffect = battleAnimEffects?[weaponAnimEffect?[swing.field]]
			end

			if weaponAnimEffect then
				ths:append(swingEffect:run(
					false,	-- noScript
					weaponAnimEffect.weaponPal,
					0,				-- layer
					skillInst.client,
					ent,
					ent
				))
			end
		end

		-- do the attack
		for _,defender in ipairs(self:entsAtStandPos(skillInst.tile)) do
			local hit = calc:physAttackWithWeapon(defender, ent, swing.weapon, swing.field)
			targetedEnts:insertUnique(defender)
			if hit then
				hitEnts:insertUnique(defender)

				if weaponAnimEffect then
					ths:append(battleAnimEffects[weaponAnimEffect.hit]:run(
						false,	-- noScript
						weaponAnimEffect.hitPal,
						0,				-- layer
						skillInst.client,
						ent,
						ent
					))
				end
			end
		end

		if #ths > 0 then
			-- this should block and wait until the thread is done ...
		--print('joining')
			join(ths:unpack())
		--print('clearing ctxs')
			for _,th in ipairs(ths) do
				battleAnimEnv.contextPerThread[th] = nil
			end
		end

		-- pause here between swings, if this isn't the last
	end	-- TODO can we counter each swing?  or does counter resolve after all swings

	for _,hitEnt in ipairs(hitEnts) do
		if hitEnt:stat'randomlyCounterAttacks'
			-- can't counterattack a teammate ... or can we?
			-- also shouldn't this be a post-attack? in run3?
		and hitEnt.army ~= ent.army
			-- can't counterattack if dead or if unable to do a turn in any sense (petrify, stop, sleep, etc)
		and self:entCanContinueTurn(hitEnt)		-- rename this to "can do turn" or something?
			-- can't counterattack if we're crazy ...
			-- now this flag covers Zombie, Confuse, and Berzerk
			-- however official ff6 counter will work with Berzerk ...
			-- something to consider for furthering the AI side of things
		and not hitEnt:getAttributeField'chooseRandomAction'
		and math.random(4) == 4
		then
			local reactSkillInst = skills.Fight{ent=hitEnt}
			reactSkillInst.tile = ent.standPos:clone()
			reactSkillInst:run3()	-- run3 = handle pre and post responses
		end
	end

	-- after action resolved and before reacted...
	if #hitEnts > 0 then
		self:showGiveJP(skillInst)
	end

	-- TODO move this to Skill.run3 pre and post response?
	self:handleAIReact{
		--spell = spells.Battle, -- maybe? not needed by script tho.
		skillInst = skillInst,
		skillName = skillInst.name,
		attacker = skillInst.ent,
		hitEnts = hitEnts,
		targetedEnts = targetedEnts,
	}
end

Battle.showGiveJP = |:, skillInst|do
	-- TODO only give it upon end-of-action and only if it hit anyone
	local jp = 5 * ((self.jpGiven or 0) + 1)	-- how much jp?
	skillInst.ent:addJP(jp, skillInst.ent.job)

	-- TODO only give JP upon action completion, and only if it hits anything.
	fork(||do
		sleep(.5)

		local Text = require 'entity.text'
		local colors = require 'util'.colors
		Text{
			stage = self.stage,
			text = '+'..jp..' JP',
			pos = skillInst.ent.pos,
			color = colors.yellow,
		}
	end)
end

-- run on all enemies whether targeted or not, and use script's "wasTargeted" to determine
Battle.handleAIReact=|:,ctx|do
	ctx.call = 'react'
	ctx.battle = self	-- also ctx.skillInst.battle
	local attacker = ctx!.attacker
	for _,ent in ipairs(self.ents) do
		-- do enemies react to other enemies actions?
		-- or only to client actions?
		--if ent.army ~= ctx.attacker.army then
		if not ent.hidden
		and not ent:hasAttribute'RemovedFromBattle'
		and ent ~= attacker
		then
			local cb = ent.battleAIReact
			if cb then
				-- needs a new thread for contextPerThread's sake
				local th = fork(||do
					yield()
					cb(ent)
				end)

				local thisctx = table.union({}, ctx)
				thisctx.currentEnt = ent

				local monsterBattleScriptEnv = require 'ff6.monster-battle-script-env'
				monsterBattleScriptEnv.contextPerThread[th] = thisctx

				join(th)

				monsterBattleScriptEnv.contextPerThread[th] = nil
			end
		end
	end
end

-- get all armies with non-AI clients now
Battle.getPlayerArmies = |:|do
	local Client = require 'client'
	return self.armies:filteri(|army| Client:isa(army.client))
end

-- TODO this is get all non-AI clients now
-- so rename it? "getPlayerClients" ?
Battle.getAllClients = |:|do
	local clients = table()
	for _,army in ipairs(self:getPlayerArmies()) do
		clients:insertUnique(army.client)
	end
	return clients
end

-- TODO this is iterate all non-AI clients now
Battle.clientiter = |:| do
	-- why use iter if I'm allocating a table anyways?
	return coroutine.wrap(||do
		for _,client in ipairs(self:getAllClients()) do
			coroutine.yield(client)
		end
	end)
end

Battle.castSpellHandleFightOrSpecial = |:,skillInst|do
	-- if the spell is fight then do fight ...
	local spells = require 'spells'
	if skillInst.spell == spells.Battle
	or skillInst.spell == spells.Special
	then
		-- TODO elseif it's 239 <-> "Special" then ...
		--  use the ent's .specialAttack (and .specialAttackName)
		--  ff6.lua has a list of what the modifiers do
		skillInst = skillInst:clone()

		-- TODO what about parent classes
		if getmetatable(skillInst) == skills.Magic then
			setmetatable(skillInst, skills.Fight)
		end

		skillInst:run3()	-- run3 = handle pre and post responses
		return true
	end
end

-- no charge-timer, but still costs mp to use spell
-- (called by players and monster-battle-script)
Battle.castSpellNow = |:,skillInst|do
	skillInst.tile = skillInst.target?.standPos?:clone() ?? skillInst.tile

	local ent = skillInst!.ent
	local spell = skillInst!.spell

	ent:resetSeq()
	ent:runAnim'waitForCast'
	ent:runAnim'cast'

	if skillInst.initBattleAnim then
		skillInst.initBattleAnim:run(
			skillInst.client,
			skillInst.ent,
			skillInst.ent	-- target?
		)
	end

	if not skillInst.noCost then
		-- pay for spell
		local cost = ent:modifySpellCost(spell.cost)
--print('Battle.castSpellNow spell cost',cost)
		if cost > 0 then
			-- i.e. drain mp before the spell goes off
			if ent.mp < cost then
				self:tellAllClients'Not enough MP!'
				return
			end
			ent.mp -= cost
		end
	end

	local targetedEnts, tiles = skillInst:getTargetedEnts()

	local hitEnts = table(targetedEnts):filteri(|hitEnt|do
		-- FIXME HERE filter out live/dead units too
		if spell.alliesOnly and hitEnt.army ~= ent.army then return false end
		if spell.enemiesOnly and hitEnt.army == ent.army then return false end
		return true
	end)

	-- if theres an animation for the spell to play ...
	-- TODO specify per-ent animations vs per-spell animations, or both
	-- wait for all clientDrawThreads to finish
	join(self:getAllClients()
		:filteri(|client| client.view)
		:mapi(|client|
			client:fork(||
				spell:runAnim{
					client = client,
					ent = ent,			-- who cast it
					--tile = skillInst.tile,			-- tile that is targeted ... same as targetPos?  even when targetEnt is standing off the tile?
					targetPos = skillInst.tile,	-- has since been updated on function call
					targetEnt = skillInst.target,	-- optional, for when we track ents
					tiles = tiles,			-- action area tiles
					hitEnts = hitEnts,		-- hit ents in the area tiles
				}
			)
		):unpack())

	-- last handle damage and counter-attack

	-- after all clients are done showing effects...
	-- if castSpell says it missed then remove from hitEnts
	-- (any harm in processing them in reverse-order?)
	hitEnts = hitEnts:filteri(|hitEnt|
		calc:castSpell(
			hitEnt,		-- target
			ent,		-- ent
			spell,		-- spell
			false,		-- inmenu
			false		-- multiple targets <-> half damage ... should I even do this ever?
		)
	)

	if spell.specialAbility == 57 then	-- Engulf
		-- hmmm ... remove from target ...
		-- and only if all are removed via Engulf then change stage to zone eater
		--EnterGogosLair
		for _,e in ipairs(hitEnts) do
			e:setAttribute'RemovedFromBattle'	-- different attr for consumed?
			local consumed = true
			for _,o in ipairs(e.army.ents) do
				if o then
					if not o:hasAttribute'RemovedFromBattle' then
						consumed = false
						break
					end
				end
			end
			if consumed then
				-- end battle
				--self:endBattle()
				-- it'll end on its own now that the army is gone

				fork(||do
					join(self.updateThread)

					-- wait until our state has popped form battle and positions restored
					for i=1,5 do yield() end

					local eventEnv = require 'ff6.event-env'
					eventEnv.run(require 'ff6.event.gogos-lair'!.EnterGogosLair)
				end)
			end
		end
	end

	if #hitEnts > 0 then
		self:showGiveJP(skillInst)
	end

	-- run any AI counters
	-- same as attackTile for physical attacks...
	self:handleAIReact{
		skillInst = skillInst,
		--skill = skills.Magic,	--tehre is no "Magic" skill ... just dif kinds of "Magic" .... BlackMagic WhiteMagic BlueMagic etc
		skillName = skillInst?.name or 'Magic',	-- since sending the skill could be any of many for a spell... hmm
		spell = spell,	-- skillInst.spell
		attacker = ent,	-- skillInst.ent
		hitEnts = hitEnts,
		targetedEnts = targetedEnts,
	}
end

-- cast spell, including charge-action delay (so it overwrites any previous charge-action)
Battle.castSpell = |:, skillInst|do
	local ent = skillInst!.ent
	local tile = skillInst!.tile
	local spell = skillInst!.spell

	local Client = require 'client'
--print('Battle.castSpell')
	local entsOnTile = self:entsOnTiles{tile}

	local chooseTileOrUnit = |tileOrUnit| do
		tileOrUnit = tileOrUnit or 'tile'	-- tile by default
		if tileOrUnit == 'unit' then
			if #entsOnTile > 1 then
				local client = ent.client
				if not Client:isa(client) then
					skillInst.targetEnt = entsOnTile:pickRandom()
				else
					local _, entIndex = client:prompt(
						-- TODO serialize choice better
						entsOnTile:mapi(|ent| ent.name or tostring(ent)),
						'Which Unit?')

					-- TODO cancel = go back to tileOrUnit window
					if not entIndex then return 'cancel' end

					skillInst.targetEnt = entsOnTile[entIndex]
				end
			else
				skillInst.targetEnt = entsOnTile[1]
			end
		end

		-- postpone action until charge is finished
		ent.seq = 'waitForCast'
		ent.chargeActionTime = spell.chargeActionTime or 5000
		ent.chargeAction = ||do
			self:castSpellNow(skillInst)
		end
	end

	if #entsOnTile == 0 then
		return chooseTileOrUnit'tile'
	elseif not Client:isa(ent.client) then
		return chooseTileOrUnit'unit'
	else
--print('calling ent.client:prompt...')
		local tileOrUnit = ent.client:prompt(
			{'Tile', 'Unit'},
			'Tile or Unit?'
		)
--print('ent.client:prompt tile-or-unit response:', tileOrUnit)
		-- cancel = don't follow through?
		if not tileOrUnit then
--print('...tile-or-unit cancelling')
			return 'cancel'
		end

		return chooseTileOrUnit(tileOrUnit:lower())
	end
end

Battle.stealFrom = |:, skillInst|do
	local target = skillInst.targetEnt

	local targetClient = target?.army?.client
	local thiefClient = skillInst.client

	-- if the monster doesn't have any items then bail ...
	local targetItems = table()
	if targetClient then
		for _,entry in ipairs(targetClient.backpack or {}) do
			targetItems:append(table{entry.item}:rep(entry.count))	-- lazy
		end
	end
	if #targetItems
	+ (target.commonSteal and 1 or 0)
	+ (target.rareSteal and 1 or 0)
	<= 0
	then
print('Battle.stealFrom - target has no items')
		self:tellAllClients"enemy has no items!"
		return
	end

	-- TODO check target.rareSteal, target.commonSteal

	local chance = skillInst.ent:stat'level' - target:stat'level' + 50
print('Battle.stealFrom chance', chance)
	if chance < 0 then
print('Battle.stealFrom chance is negative')
		self:tellAllClients("couldn't steal!")
		return
	end

	if chance < 128 then
		chance = skillInst.ent:getAttributeMethodModifier{method='modifyStealRate', value=chance}
print('Battle.stealFrom modified chance', chance)
		if chance == false then
			self:tellAllClients("couldn't steal!")
			return
		end
		if chance ~= true then
			local rng = math.random(0,99)
			if chance <= rng then
print('Battle.stealFrom rng', rng, ' < chance', chance, '? ... failed')
				self:tellAllClients("couldn't steal!")
				return
			end
		end
	end

	local rare = math.random(8) == 8
print('Battle.stealFrom rare', rare)

	-- now steal ...
	--	if it's a monster then steal from its backpack
	--  if it's another client then only steal from equipment
	local Client = require 'client'
	local item
	if not Client:isa(targetClient) then
		if not rare and target.commonSteal then
			item = target.commonSteal
			thiefClient:addItem(item)
			target.commonSteal = nil
			target.rareSteal = nil
print('Battle.stealFrom commonSteal', item?.name)
		elseif rare and target.rareSteal then
			item = target.rareSteal
			thiefClient:addItem(item)
			target.commonSteal = nil
			target.rareSteal = nil
print('Battle.stealFrom rareSteal', item?.name)
		elseif #targetItems > 0 then
			item = table.pickRandom(targetItems)
print('Battle.stealFrom non-client item', item?.name)
			targetClient:removeItem(item)
			thiefClient:addItem(item)
		end
	else
		local equipField = table.pickRandom(BattleEnt.equipFields)
		item = target[equipField]
print('Battle.stealFrom client equipField', equipField, 'item', item?.name)
		target:setEquip(equipField, nil)
		thiefClient:addItem(item)
	end

	-- hmm popups ... should be used for stealing, for casting spells, ...
	if item then
		-- TODO this should be popup to all real players in battle
		-- also TODO that popup shouldnt block the battle
		self:tellAllClients('stole '..item.displayName..'!')
	else
print("Battle.stealFrom couldn't steal!")
		self:tellAllClients("couldn't steal!")
	end

	-- and say something too
	skillInst.ent:runAnim'attack'

	local targetedEnts = table{target}
	local hitEnts = table{target}

	if #hitEnts > 0 then
		self:showGiveJP(skillInst)
	end

	self:handleAIReact{
		skillInst = skillInst,
		skillName = 'Steal',	-- TODO capture as well?
		attacker = skillInst.ent,
		hitEnts = hitEnts,
		targetedEnts = targetedEnts,
	}
end

Battle.tellClients = |:, clients, text, modal| do
print('Battle:tellClients', text, modal)
	local wins = table()
	for _,client in ipairs(clients) do
		wins:insert(Window{
			client = client,
			lines = {text},
			ok = |win| win:close(),
		})
	end
	if modal then
		join(
			wins:mapi(
				|win| fork(|| win:doModal())
			):unpack()
		)
	end
end

Battle.tellAllClients = |:,...| self:tellClients(self:getAllClients(), ...)

Battle.useItemOnTile = |:, skillInst| do
	skillInst.tile = skillInst.target?.standPos?:clone() ?? skillInst.tile

	skillInst.ent:lookAt(skillInst.tile + .5)

	-- TODO this is regenerating the skillInst ... don't do that ... pass it into Battle:castSpellNow
	local targetedEnts, tiles = skillInst:getTargetedEnts()

	local hitEnts = targetedEnts:filteri(|hitEnt|do
		-- TODO this and spell is similar...
		return true
	end)

	-- if the item is 'useInBattle' then it should have a 'useBattleAnim'
	-- (but if it's useInMenu only ... Rename Card, Tent, Sleeping Bag ... then I still call this, and those won't have this I think?)
	if skillInst.item.useBattleAnim then
		join(self:getAllClients()
			:filteri(|client| client.view)
			:mapi(|client|
				client:fork(||do
					for _,hitEnt in ipairs(hitEnts) do
						skillInst.item.useBattleAnim:run(
							client,
							skillInst.ent,
							hitEnt
						)
						sleep(.5)
					end
				end)
			):unpack()
		)
	end

	for _,hitEnt in ipairs(hitEnts) do
		calc:useItemOnUnit(hitEnt, skillInst.item, skillInst.ent)
	end

	if #hitEnts > 0 then
		self:showGiveJP(skillInst)
	end

	self:handleAIReact{
		skillInst = skillInst,
		skillName = 'Item',	-- do I need this?
		attacker = skillInst.ent,
		item = skillInst.item,			-- skillInst.item
		hitEnts = hitEnts,
		targetedEnts = targetedEnts,
	}
end

-- hack for testing
local battleAnimThreads
testBattleAnim=|i|do
	local client = require'ff6.gamestate'!.client
	if battleAnimThreads then
		for _,th in ipairs(battleAnimThreads) do
			client.drawThreads:remove(th)
		end
	end
	local battleAnim = require 'battleanims'![i]
	battleAnimThreads = battle.ents:mapi(|e|
		client:fork(||do
			while true do
				battleAnim:run(client, e, e)
				sleep(.5)
			end
		end)
	)
end


return Battle
