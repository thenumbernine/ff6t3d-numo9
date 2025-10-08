Battle = class()
Battle.radius = 4
Battle.init = |:,args|do
	if args.bbox then
		self.bbox = box3(args.bbox)
	else
		self.pos=args.pos:clone()
		self.bbox=box3(
			self.pos - self.radius,
			self.pos + self.radius
		):clamp(stage.bbox)
	end
	self.armies = table(assert(args.armies))
	self.ents = table()
	for _,army in ipairs(self.armies) do
		for _,ent in ipairs(army.ents) do
			self.ents:insert(ent)
		end
	end
	self.index = 1
	for _,army in ipairs(self.armies) do
		army:beginBattle(self)
	end
	battles:insert(self)
	for i,ent in ipairs(self.ents) do
		ent:beginBattle(self)
		local s = table{'name='..ent.name, 'affil='..tostring(ent.army.affiliation)}
		for _,field in ipairs(BattleEnt.statFields) do
			s:insert(field..'='..tostring(ent:stat(field)))
		end
	end


	self.turnReadyEnts = table()
	self.running = true
	self.deltaTickCarryFrac = 0
	
	self.updateThread = fork(|| self:updateCoroutine())
end

Battle.updateCoroutine = |:|do
	flip()

	repeat
		if self.running then
			self:runBattleTicks()
		end
		flip()
	until self.done

	for _,army in ipairs(self.armies) do
		-- unlink battle from the ents, armies, and players
		army.battle = nil
		for _,ent in ipairs(army.ents) do
			ent.battle = nil
			-- reset attributes
			ent:removeAttributes(ent.attributes)
		end
	end

	-- TODO here netcall finishBattle

	for i=1,10 do
		flip()
	end
end

-- TODO this used to not block, but now it does
function Battle:moveEntAlongPath(ent, path)
	local startTime = time()
	local lastSeq = ent.seq
	local lastFrame = ent.frameIndex
	ent.seq = 'walk'
	ent.frameIndex = nil

	coroutine.yield()

	while true do
		local t = time()
		local elapsed = t - startTime
		elapsed *= 4	-- 1/4 a second on each tile
		local index = math.floor(elapsed)
		local frac = elapsed - index
		index += 1		-- because lua is 1-based

		if index >= #path then break end

		local src = path[index]
		local dst = path[index+1]
		local delta = dst - src
		ent:lookDir(delta:unpack())
		ent.standPos:set(dst:unpack())
		ent.pos = src + delta * frac
		ent.pos.x += .5
		ent.pos.y += .5
		ent.pos.z = stage:getSurfaceZ(ent.pos.x, ent.pos.y, ent.standPos.z)
		flip()
	end
	
	ent.seq = lastSeq
	ent.frameIndex = lastFrame
	ent:setStandPos(table.last(path):unpack())
end

function Battle:entCanContinueTurn(ent)
	return
		not ent:getAttributeField'stopChargeTimer'
		and ent.hp ~= 0
end

function Battle:runBattleTicks()
	-- increase the ct counters of all units by their speed
	-- if any hit the max then do their turn

	local deltaticksFullPrecision = self.deltaTickCarryFrac + (dt * defs.battleTicksPerSecond)
	local deltaticks = math.floor(deltaticksFullPrecision)
	self.deltaTickCarryFrac = deltaticksFullPrecision - deltaticks

	for i=1,deltaticks do

		local armiesAlive = table()
		local armiesDead = table()
		for armyIndex,army in ipairs(self.armies) do
			for unitIndex,unit in ipairs(army.ents) do

				-- inc speed
				if not self.turnReadyEnts:find(unit) then

					if not defs.battleTimedAttributesOnTurnEnd then
						local speedScale = unit:getAttributeMethodModifier{method='modifySpeedScale', value=96}
						unit.attributeTicks = unit.attributeTicks + speedScale/24
						if unit.attributeTicks >= 256 then
							unit.attributeTicks = unit.attributeTicks - 256

							-- this is where stop, petrify, sleep, etc, all come in and count down til they disappear
							for _,attribute in ipairs(table(unit.attributes)) do
								if attribute.battleTick then
									-- if an attribute battleTick returns true then dont tick for any further
									-- this lets 'stop' continue to count its own timer while suspending all other (lower priority) attribute tiemrs
									if attribute:battleTick(unit) == true then break end
								end
							end
						end
					end

					if not unit:getAttributeField'stopChargeTimer' then
						local deltaCharge = unit:getDeltaCharge()

						-- are we in a charging action?
						if unit.chargeAction then
							unit.chargeActionTime = unit.chargeActionTime - deltaCharge
							if unit.chargeActionTime <= 0 then
								unit.chargeAction()
								unit.chargeAction = nil
								unit.chargeActionTime = nil
							end
						end

						unit.chargeTime += deltaCharge

						if unit.chargeTime >= defs.battleChargeTimeMax then
							--unit.chargeTime = defs.battleChargeTimeMax
							-- set charge time to 0 before performing skill
							-- in case .... why?  
							-- do some skills set the charge time?  
							-- do skills use 'chargeTime' to run things delayed?
							unit.chargeTime = 0
							self.turnReadyEnts:insert(unit)
						end
					end
				end
			end

			if army:hasLost() then
				armiesDead:insert(army)
			else
				armiesAlive:insert(army)
			end
		end

		-- stop the battle

		-- TODO - allies and what not
		if #armiesAlive <= 1 then
			if #armiesAlive == 1 then
				print('team won!')
				local armyAlive = armiesAlive[1]
				for _,army in ipairs(armiesDead) do

					--[[ take an item?  nahh... that'd be too harsh
					local item = table.pickRandom(army.items).item
					army:removeItem(item)
					armyAlive:addItem(item)
					--]]

					-- todo - avg level
					assert.index(armyAlive.ents, 1)
					local goldtaken = math.random(math.min(army.gold, 50 * armyAlive.ents[1].level))
					army.gold -= goldtaken
					armyAlive.gold += goldtaken
				end
			else
				print('everyone lost!')
			end
			self.running = false
			return
		end

		-- run next ready unit

		if #self.turnReadyEnts > 0 then
			local unit = self.turnReadyEnts:remove(1)

			-- cam recenter on current unit on their turn
			--self.view.targetPos:set(table.unpack(unit.pos))

			if unit.hp == 0 then
				-- TODO - crystalize!
				unit.chargeTime = 0
			else

				-- needs to be set for endTurn to work
				if self.currentEnt then
					error("tried to set current unit to "..tostring(unit.anim?.name).." but it's already "..tostring(self.currentEnt.anim?.name))
				end
				self.currentEnt = unit

				unit.movesLeft = unit:stat'move'
				unit.turnStartPos = unit.standPos:clone()
				unit.acted = false
				unit.army.currentEnt = unit

				-- needed for the ai to use coroutines
				-- or else another turn will go
				self.running = false		-- TODO - keep runnig if we're not wait-based

				if unit:getAttributeField'chooseRandomAction' then
					fork(|| self:chooseRandomAction())
				elseif not unit.client then
					fork(|| self:runAITurn())
				else -- client:
					--[=[ tell the player to start
					-- and remind them what they can use
					-- we should check their requests regardless
					local actionNames = self:entGetPotentialActions(unit)
					local usableFlags = table.mapi(actionNames, function(actionName)
						return self:entCanUseSkill(unit, actionName)
					end)
					-- TODO - ensure absolutely that the current unit has already been set
					-- sure, it's called ten lines up, but what with threads and what not...
					self.currentEnt.player.serverConn:netcall{
						'battleStartTurn',
						self.currentEnt.player.serverConn:validateBattleIndex(self),
						actionNames,
						usableFlags,
					}
					--]=]
					-- [=[
					local _ = unit.army.battleWin?:refresh()
					--]=]
				end
			end

			-- if we're running a unit then no more delta ticks
			break
		end
	end
end

Battle.removeEnt=|:,ent|do
	self.ents:removeObject(ent)
	if self.currentEnt == ent then
		self.index = self.index - 1
		self:endTurn()
	end
end

Battle.enemiesOf=|:,ent|do
	local enemies = table()
	for _,army in ipairs(self.armies) do
		if army ~= ent.army then
			for _,enemy in ipairs(army.ents) do
assert.eq(enemy.army, army)
				enemies:insert(enemy)
			end
		end
	end
	return enemies
end

Battle.endTurn=|:|do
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
		if currentEnt.client then
			-- clear the battle win
			local _ = currentEnt.army.battleWin?:setLines{}
		end
	end

	self.running = true
	self.currentEnt = nil
	
	local armiesForAffiliation = table()
	for _,army in ipairs(self.armies) do
		local affiliation = army.affiliation or 'nil'
		for _,ent in ipairs(army.ents) do
			if not ent.dead then
				local armies = armiesForAffiliation[affiliation]
				if not armies then
					armies = table()
					armiesForAffiliation[affiliation] = armies
				end
				armies:insert(army)
				break
			end
		end
	end
	local affiliationsAlive = armiesForAffiliation:keys()
	if #affiliationsAlive > 1 then return end
	self.currentEnt = nil
	self.done = true
	for _,ent in ipairs(self.ents) do
		ent:endBattle()
	end
	for _,army in ipairs(self.armies) do
		army:endBattle(self)
	end
	battles:removeObject(self)
	if #affiliationsAlive == 1 then
		for _,affiliation in ipairs(affiliationsAlive) do
			for _,army in ipairs(armiesForAffiliation[affiliation]) do
				for _,ent in ipairs(army.ents) do
					if ent.dead then ent:setDead(false) end
				end
			end
		end
	end
end

Battle.runAITurn = |:|do
	local ent = self!.currentEnt

	local tiles = self:calcMovementTiles{
		start = ent.standPos,
		horz = ent:stat'move',
		vert = ent:stat'jump',
		occludeEnemies = true,
		currentArmy = ent.army,
	}

	-- sort by their dist to any other enemy ent in the battle
	-- TODO instead we should breadth-first pathfind to all tiles and sort paths by dist to any enemy
	local dists = tiles:mapi(|tile| 
		-- one parenthesis for single-expression lambda
		-- one parenthesis for truncating varargs
		((
			self:enemiesOf(ent):mapi(|ent2|
				tile.pos:distL1(ent2.standPos)
			):inf()
		))
	)
	local _, tileIndex = dists:inf()
	local tile = tiles[tileIndex]
	local path = tile.path
--[[
	local pathsForEnemies = table()
	for _,enemy in ipairs(self:enemiesOf(ent)) do
		if not enemy.dead
		and enemy.army.affiliation ~= ent.army.affiliation
		then
			local path, dist = pathSearchToPoint{
				src = ent.standPos,
				dst = enemy.standPos,
				bbox = self.bbox,
				entBlocking = |ent2| 
					ent2.solid 
					and (
						ent2?.army.affiliation == nil
						or ent2?.army?.affiliation ~= ent?.army?.affiliation
					),
			}
			pathsForEnemies:insert{
				enemy = enemy,
				path = path,
			}
		end
	end

	if #pathsForEnemies == 0 then
		self:endTurn()
		return
	end

	pathsForEnemies:sort(|a,b| #a.path < #b.path)
	local path = pathsForEnemies[1].path
	if not path then
		trace"*** failed to find path *** -- ending turn"
		self:endTurn()
		return
	end
--]]

	-- TODO coroutine or something here?
	self:moveEntAlongPath(ent, path)

	-- TODO if skill.Fight:canTarget{from ent to whoever} then

	for _,ent2 in ipairs(self:enemiesOf(ent)) do
		if ent.standPos:distL1(ent2.standPos) == 1 then
			ent:lookAt(ent2.standPos:unpack())

			self:attackTile(
				ent,
				ent2.standPos
			)
			
			ent.acted = true
			ent.movesLeft = 0
			break
		end
	end

	self:endTurn()
end

-- keep track of recursion / don't allow counters to counters
Battle.entPerformSkillDepth = 0

--[[
args
	ent = BattleEnt who is responding
	actingEnt = ent that performed the action
	...the rest match those passed to action:performSkill()
--]]
Battle.entPerformSkillPreResponse = |:, args|
	-- basic premise: get a response.  if it's cancel then bail out early.
	args!.ent:getAttributeMethodValue('performSkillPreResponse', args)

-- args are same as with entPerformSkillPreResponse
Battle.entPerformSkillPostResponse = |:, args|
	args!.ent:getAttributeMethodValue('performSkillPostResponse', args)


--[[
used to be Battle:unitPerformAction
now it blocks.
args:
	ent = ent,
	skill = skill
	tile = target tile (what about ent-targetting?)
	subskill = if there's a subskill
--]]
Battle.performSkill = |:, args| do
	local ent = args!.ent
	local tile = args!.tile:clone()
	local skill = args!.skill
	local subskill = args.subskill

	self.entPerformSkillDepth += 1

	ent:lookAt(args.tile:unpack())

	local reactionResponse
	for _,army in ipairs(self.armies) do
		for _,reactingEnt in ipairs(army.ents) do
			-- can people counter their own abilities?
			-- sure!
			-- but the real question is ... order precedence?
			-- how about (TODO) using CT rather than just cycling through armies/ents
			-- and then, cycle through each ent's attributes in (priority) order
			-- if it returns non-nil then we no longer process this ents attributes
			-- if it returns the string 'cancel' specifically then cancel the action
			reactionResponse = self:entPerformSkillPreResponse(
				table(args, {
					actingEnt = ent,
					ent = reactingEnt,
				}))
			if reactionResponse == 'cancel' then break end
		end
		if reactionResponse == 'cancel' then break end
	end

	-- TODO make sure the skill is counted as run even if a counter cancels it (runic, hamedo, etc)
	if reactionResponse ~= 'cancel' then
		skill:performSkill(args)
	end

	-- if we're at the bottom of our recursion stack ...
	if self.entPerformSkillDepth == 1 then
		-- push/pop again

		for _,army in ipairs(self.armies) do
			for _,reactingEnt in ipairs(army.ents) do
				reactionResponse = self:entPerformSkillPostResponse(
					table(args, {
						actingEnt = ent,
						ent = reactingEnt,
					}))
				if reactionResponse == 'cancel' then break end
			end
			if reactionResponse == 'cancel' then break end
		end

		-- now that the skill is done, clear any flags (i.e. 'tookdamage')
		for _,army in ipairs(self.armies) do
			for _,ent in ipairs(army.ents) do
				ent.tookDamage = nil
			end
		end
		-- TODO battleRefreshUnitWin maybe
	end

	self.entPerformSkillDepth -= 1
end

function Battle:chooseRandomAction()
	local ent = self.currentEnt
	coroutine.yield()

	local moveRandom = ||do
		local tiles = self:calcCurrentEntMoveTiles()
		if #tiles > 0 then
			local tile = table.pickRandom(tiles)
			self:moveEntAlongPath(ent, tile.path)	-- blocks
		end
	end

	local moveBefore = math.random(2) == 2

	if moveBefore then moveRandom() end

	-- start with all actions, limit by attributes blocking any

	local availableSkills = table.filter(
		self:entGetPotentialActions(ent),
		|actionName| self:entCanUseSkill(ent, actionName)
	)

	-- TODO remove any actions that have subactions though none can be used

	-- if any left then execute one...

	if #availableSkills > 0 then
		local skill = table.pickRandom(availableSkills)

		-- TODO - formaize the requests actions make on tiles and lists
		-- so they can be more easily automated

		local args = {
			battle = self,
			ent = ent,
			skill = skill,
		}
		-- TODO add to args whatever modifier the action needs (item, spell, etc)

		if skill.subskills then
			args.subskill = math.random(#skill.subskills)
		end

		local rangeTiles, areaGenerator, color = args.skill:getEntTargettingInfo(args)
	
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

			args.tile = table.pickRandom(rangeTiles)

			local tiles = areaGenerator(args.tile)
			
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

			self:performSkill(args)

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
					nil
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
function Battle:calcNeighborTiles(pos)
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
Battle.calcMovementTiles = |battle, args| do
	local start = args!.start:clone()
	local horz = args!.horz	-- horizontal movement
	local vert = args!.vert	-- vertical movement
	local occludeEnemies = args.occludeEnemies
	local currentArmy = args.currentArmy
	
	local armies = battle!.armies

	-- now ... how to determine movement ...

	-- if we can't even stand at the start then what can we do.
	if not stage:canStand(start:unpack()) then
		return table()
	end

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
			for x = math.max(math.ceil(tile.pos.x - thisHorzMovement), 0),
				math.min(math.floor(tile.pos.x + thisHorzMovement), stage.size.x-1) 
			do
				for y = math.max(math.ceil(tile.pos.y - thisHorzMovement), 0),
					math.min(math.floor(tile.pos.y + thisHorzMovement), stage.size.y-1) 
				do
					local horzDist = vec2(x,y):distL1(tile.pos)
					if horzDist <= horzJump
					and tile.movesLeft >= horzDist
					then
						for z=0,stage.size.z-1 do
							if stage:canStand(x,y,z) then
								local vertDist = math.abs(z - tile.pos.z)
								if vertDist <= vert then
									local nexttile = {
										pos = vec3(x,y,z),
										path = table(tile!.path),
										movesLeft = tile.movesLeft - horzDist,
									}
									nexttile.path:insert(nexttile.pos:clone())

									local occluded = false
									if occludeEnemies then
										-- if there is an enemy on this tile then don't add it.
										for _,army in ipairs(armies) do
											if not currentArmy
											or army.affiliation ~= currentArmy.affiliation 
											then
												for _,ent in ipairs(army.ents) do
													if ent.hp ~= 0 and ent.standPos == nexttile.pos then
														occluded = true
														break
													end
												end
												if occluded then break end
											end
										end
									end

									local compareTiles = |a,b| a.pos == b.pos

									if not occluded
									and not oldTiles:find(nexttile, compareTiles)
									and not lastNewTiles:find(nexttile, compareTiles)
									and not newTiles:find(nexttile, compareTiles)
									then
										newTiles:insert(nexttile)
									end
								end
							end
						end
					end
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
Battle.calcTargettingTiles = |battle, args|do
	local start = args!.start
	local horz = args!.horz
	local vert = args!.vert
	local entsToIgnore = args.entsToIgnore

	local armies = battle!.armies

	local startX = math.floor(start.x)
	local startY = math.floor(start.y)
	local startZ = math.floor(start.z)

	local minX = math.max(startX - horz, 0)
	local minY = math.max(startY - horz, 0)
	local maxX = math.min(startX + horz, stage.size.x-1)
	local maxY = math.min(startY + horz, stage.size.y-1)
	
	local tiles = table()
	for x = minX, maxX do
		for y = minY, maxY do
			if vec2(x,y):distL1(start) <= horz then
				for z=0,stage.size.z-1 do
					if stage:canStand(x,y,z) then
						local tileHeight = stage:getSurfaceZ(x,y,z)
						if math.abs(tileHeight - startZ) <= vert then
							tiles:insert(vec3(x,y,z))
						end
					end
				end
			end
		end
	end
	
	local ents = table()
	for _,army in ipairs(armies) do
		for _,ent in ipairs(army.ents) do
			-- pos will be .5 offset to the center of the tile, mind you
			-- TODO z difference ... 
			-- if I use standPos then half-heights won't be factored in ...
			-- if I use pos then out of battle it might be not surface aligned ...
			-- flying off-tile means I can't use standPos and must use pos ...
			-- but using pos.z could be off by epsilon ...
			local uz = ent.standPos.z
			if vec2(ent.standPos:unpack()):distL1(start) <= horz
			and math.abs(uz - startZ) <= vert
			and (not entsToIgnore or not table.find(entsToIgnore, ent))
			then
				tiles:insertUnique(ent.standPos:clone())
			end
		end
	end

	return tiles
end

-- TODO make this a Battle member
local function unitsAtTilePos(battle, tilepos)
	local ents = table()
	for _,army in ipairs(battle!.armies) do
		for _,unit in ipairs(army.ents) do
			if unit.standPos == tilepos then
				ents:insert(unit)
			end
		end
	end
	return ents
end

-- TODO make this a Battle member
local function unitsAtTilesPos(battle, tilePositions)
	local ents = table()
	for _,tilepos in ipairs(tilePositions) do
		ents:append(unitsAtTilePos(battle, tilepos))
	end
	return ents
end

-- used to be "calcMoveTiles" but thats an ambiguously named function so
function Battle:calcCurrentEntMoveTiles()
	local currentEnt = self!.currentEnt

	local tiles = self:calcMovementTiles{
		start = currentEnt.standPos,
		horz = currentEnt:stat'move',
		vert = currentEnt:stat'jump',
		occludeEnemies = true,
		currentArmy = currentEnt.army,
	}

	-- prune out any tiles that have a ent on them
	-- TODO move this inside calcMovementTiles()
	for i=#tiles,1,-1 do
		local tile = tiles[i]
		local removed = false
		for _,army in ipairs(self.armies) do
			for _,ent in ipairs(army.ents) do
				if ent.standPos == tile.pos then
					tiles:remove(i)
					removed = true
					break
				end
			end
			if removed then break end
		end
	end

	return tiles
end


function Battle:unitsOnTiles(tiles)
	local ents = table()
	for _,tilePos in ipairs(tiles) do
		--[[ TODO I suspect I was halfway through copying updates across from WebTactics...
	for _,tile in ipairs(tiles) do
		local tilePos = tile.pos
		if not tilePos then
			error("tile didn't have pos: "..require'ext.tolua'(tile))
		end
		--]]
		ents:append(unitsAtTilePos(self, tilePos))
	end
	return ents
end


function Battle:runAnimation(unit, seq)
	local startTime = time()
	local lastSeq = unit.seq
	local lastFrame = unit.frameIndex
	unit.seq = seq
	while true do
		local t = time()
		local elapsed = t - startTime
		local index = math.floor(elapsed * 6)

		local anim = unit.anim
		if index > #(anim.seqs[seq] or anim.seq0) then break end
		unit.frameIndex = index
		coroutine.yield()
	end

	-- use defaults
	unit.seq = lastSeq
	unit.frameIndex = lastFrame
end

function Battle:entCanUseSkill(ent, actionName)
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
returns a list of strings of names of all actions the unit can potentially use
each has to be called by entCanUseSkill for whether or not it's usable
--]]
function Battle:entGetPotentialActions(ent)
	-- populate with the primary and secondary actions that the player is set to
	local usableSkills = table{
		skills.Fight,
		skills.Item,
	}

	-- add the job's primary
	if ent.job then
		usableSkills:insert(ent.job.primaryAction)
	end

	-- add the ent's secondary
	for _,skillField in ipairs(BattleEnt.skillFields) do
		local skill = ent[skillField]
		if skill then
			-- if this has a serverside interactive function...
			if skill.canAct then
				usableSkills:insertUnique(skill)
			end
		end
	end

	return usableSkills
end


local function getSwings(attacker)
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

function Battle:attackTile(attacker, tile)
	attacker:lookAt(tile:unpack())
	self:runAnimation(attacker, 'waitForAttack')

	local hitUnits = table()
	for _,swing in ipairs(getSwings(attacker)) do				
		self:runAnimation(attacker, 'attack')
		
		-- do the attack
		for _,defender in ipairs(unitsAtTilePos(self, tile)) do
			local hit = calc:physAttackWithWeapon(defender, attacker, swing.weapon, swing.field)
			if hit then
				hitUnits:insertUnique(defender)
			end
		end
		
		-- pause here between swings, if this isn't the last
	end	-- TODO can we counter each swing?  or does counter resolve after all swings
	
	for _,unit in ipairs(hitUnits) do
		if unit:stat'randomlyCounterAttacks'
			-- can't counterattack a teammate ... or can we?
		and unit.army ~= attacker.army
			-- can't counterattack if dead or if unable to do a turn in any sense (petrify, stop, sleep, etc)
		and self:entCanContinueTurn(unit)		-- rename this to "can do turn" or something?
			-- can't counterattack if we're crazy ...
			-- now this flag covers Zombie, Confuse, and Berzerk
			-- however official ff6 counter will work with Berzerk ... 
			-- something to consider for furthering the AI side of things
		and not unit:getAttributeField'chooseRandomAction'
		and math.random(4) == 4
		then		
			self:performSkill{
				ent = unit,
				skill = skills.Fight,
				tile = attacker.standPos,
			}
		end
	end
end

function Battle:castSpell(caster, tile, spell)
print('Battle:castSpell before onChoose define')
	
	local unitsOnTile
	local onChoose = |tileOrUnit| do
		tileOrUnit ??= 'tile'	-- tile by default
		local targetUnit
		if tileOrUnit == 'unit' then
			targetUnit = unitsOnTile[1]
		end
		
		-- postpone action until charge is finished
		caster.seq = 'waitForCast'
		caster.chargeActionTime = spell.chargeActionTime or 5000
		caster.chargeAction = function()
			caster.seq = nil
			self:runAnimation(caster, 'waitForCast')
			self:runAnimation(caster, 'cast')
			
			local targetPos
			if targetUnit then
				targetPos = targetUnit.standPos
			else
				targetPos = tile
			end
			
			local tiles = self:calcTargettingTiles(targetPos, spell.area[1], spell.area[2])
			local hitUnits = self:unitsOnTiles(tiles)
			for i=#hitUnits,1,-1 do
				local hitUnit = hitUnits[i]
				if spell.alliesOnly and hitUnit.army ~= caster.army then hitUnits:remove(i) end
				if spell.enemiesOnly and hitUnit.army == caster.army then hitUnits:remove(i) end
			end
			
			-- calc:castSpellInBattle subtracts out MP from the caster
			calc:castSpellInBattle(hitUnits, caster, spell)
		end		
	end
	
print('Battle:castSpell after onChoose define')
print('Battle:castSpell before Battle:unitsOnTile for tile '..tostring(tile))
	unitsOnTile = self:unitsOnTiles{tile}
print('Battle:castSpell after onChoose define, after Battle:unitsOnTile')

	if #unitsOnTile == 0 then
		onChoose'tile'
	else
		if not caster.client then
			onChoose'unit'
		else
			local tileOrUnit = caster.client:prompt(
				'Tile or Unit?',
				{'Tile', 'Unit'})
			onChoose(tileOrUnit:lower())
		end
	end

print('Battle:castSpell done')
end

function Battle:stealFrom(target, thief)
	-- if the monster doesn't have any items then bail ...
	if #target.army.items <= 0 then return end
	
	local chance = thief:stat'level' - target:stat'level' + 50
	if chance < 0 then return end

	if chance < 128 then
		chance = thief:getAttributeMethodModifier{method='modifyStealRate', value=chance}
		if chance == false then return end
		if chance ~= true then
			if chance <= math.random(0,99) then return end
		end
	end
	
	local rare = math.random(8) == 8
	
	
	-- now steal ...
	--	if it's a monster then steal from its backpack
	--  if it's another player then only steal from equipment
	local item
	if not target.client then
		item = table.pickRandom(target.army.items)
		target.army:removeItem(item)
		thief.army:addItem(item)
	else
		local equipField = table.pickRandom(BattleEnt.equipFields)
		local item = target[equipField]
		target:setEquip(equipField, nil)
		thief.army:addItem(item)
	end

	-- hmm popups ... should be used for stealing, for casting spells, ...
	if item then
		-- TODO this should be popup to all real players in battle
		-- also TODO that popup shouldnt block the battle
		self:tellAllClients('stole '..item.name..'!')
	else
		self:tellAllClients("couldn't steal!")
	end
	
	-- and say something too
	self:runAnimation(thief, 'attack')
end

function Battle:tellAllClients(text)
	for _,army in ipairs(self.armies) do
		if army.client then
			Window{
				client = args.client,
				lines = {text},
				-- TODO close after 'n' seconds if no 'a'
			}
		end
	end
end

function Battle:useItemOnTile(attacker, item, tilepos)
	attacker:lookAt(tilepos:unpack())
	for _,unit in ipairs(unitsAtTilePos(self, tilepos)) do
		calc:useItemOnUnit(unit, item, attacker)
	end
end
