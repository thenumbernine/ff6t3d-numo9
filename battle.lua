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
		for _,field in ipairs(Unit.statFields) do
			s:insert(field..'='..tostring(ent:stat(field)))
		end
	end
end
Battle.update = |:|do
	while not self.done do
		self:getCurrentEnt()
		if not self.currentEnt or self.currentEnt.client then break end
		if self.currentEnt and not self.currentEnt.client then
			while self.currentEnt do
				self.currentEnt:update()
			end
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
Battle.getCurrentEnt=|:|do
	if not self.currentEnt then
		while true do
			local ent = self.ents[((self.index - 1) % #self.ents) + 1]
			self.index = (self.index % #self.ents) + 1
			ent.chargeTime = math.min(ent.chargeTime + ent:stat'speed', 100)
			if ent.chargeTime == 100 then
				self.currentEnt = ent
				ent:beginTurn()
				break
			end
		end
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

-- keep track of recursion / don't allow counters to counters
Battle.entPerformSkillDepth = 0

--[[
args
	ent = Unit who is responding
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
args:
	ent = ent,
	skill = skill
	tile = target tile (what about ent-targetting?)
	subskill = if there's a subskill
	done = what to run when done
--]]
Battle.performSkill = |:, args| do
	local ent = args!.ent
	local tile = args!.tile
	local skill = args!.skill
	local subskill = args.subskill
	local done = args.done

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

	local _ = done?()

	self.entPerformSkillDepth -= 1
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
	firstTile.path:insert(firstTile.pos)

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
									nexttile.path:insert(nexttile.pos)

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
	local units = table()
	for _,army in ipairs(battle!.armies) do
		for _,unit in ipairs(army.ents) do
			if unit.standPos == tilepos then
				units:insert(unit)
			end
		end
	end
	return units
end

-- TODO make this a Battle member
local function unitsAtTilesPos(battle, tilePositions)
	local units = table()
	for _,tilepos in ipairs(tilePositions) do
		units:append(unitsAtTilePos(battle, tilepos))
	end
	return units
end



function Battle:unitsOnTiles(tiles)
	local units = table()
	for _,tilePos in ipairs(tiles) do
		--[[ TODO I suspect I was halfway through copying updates across from WebTactics...
	for _,tile in ipairs(tiles) do
		local tilePos = tile.pos
		if not tilePos then
			error("tile didn't have pos: "..require'ext.tolua'(tile))
		end
		--]]
		units:append(unitsAtTilePos(self, tilePos))
	end
	return units
end


function Battle:runAnimation(unit, seq)
	local startTime = time()
	local lastSeq = unit.seq
	local lastFrame = unit.frameIndex
	unit.seq = seq
	while true do
		local t = time()
		local dt = t - startTime
		local index = math.floor(dt * 6)

		local anim = unit.anim
		if index > #(anim.seqs[seq] or anim.seq0) then break end
		unit.frameIndex = index
		coroutine.yield()
	end

	-- use defaults
	unit.seq = lastSeq
	unit.frameIndex = lastFrame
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
		and self:unitCanContinueTurn(unit)		-- rename this to "can do turn" or something?
			-- can't counterattack if we're crazy ...
			-- now this flag covers Zombie, Confuse, and Berzerk
			-- however official ff6 counter will work with Berzerk ... 
			-- something to consider for furthering the AI side of things
		and not unit:getAttributeField('chooseRandomAction')
		and math.random(4) == 4
		then		
			local tilepos = vec3tileFloor(attacker.pos)

			self:unitPerformAction{
				unit=unit,
				action='Fight',
				tile=tilepos,
			}
		end
	end
end

function Battle:castSpell(caster, tile, spell)
print('Battle:castSpell before onChoose define')
	
	local done = false
	local unitsOnTile
	local onChoose = function(target)
		done = true
		target = target or 'tile'	-- tile by default
		local targetUnit
		if target == 'unit' then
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
				targetPos = targetUnit.pos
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

	if #unitsOnTile > 0 then
		caster.player.serverConn:netcall{
			'battlePromptTileOrUnit', 
			caster.player.serverConn:validateBattleIndex(self),
			done = onChoose,
		}
		-- erm ... is this a leaked thread?
		repeat coroutine.yield() until done
	else
		onChoose()
	end

print('Battle:castSpell done')
end

function Battle:stealFrom(target, thief)
	-- if the monster doesn't have any items then bail ...
	if #target.player.items <= 0 then return end
	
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
	if getmetatable(target.player.serverConn) == AIServerConn then
		item = table.pickRandom(target.player.items).item
		target.player:removeItem(item)
		thief.player:addItem(item)
	else
		local equipField = table.pickRandom(Unit.equipFields)
		local item = target[equipField]
		target:setEquip(equipField, nil)
		thief.player:addItem(item)
	end

	-- hmm popups ... should be used for stealing, for casting spells, ...
	if item then
		print('stole '..item.name..'!')
	else
		print("couldn't steal!")
	end
	
	-- and say something too
	self:runAnimation(thief, 'attack')
end

function Battle:useItemOnTile(attacker, item, tilepos)
	attacker:lookAt(tilepos)
	for _,unit in ipairs(unitsAtTilePos(self, tilepos)) do
		calc:useItemOnUnit(unit, item, attacker)
	end
end



