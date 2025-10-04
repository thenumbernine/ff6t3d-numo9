-- Unit = Entity that has battles, stats, etc

local sizes=table{
	'tiny',
	'small',
	'medium',
	'large',
	'giant',
	'super',
}

local elements=string.split(string.trim[[
water
frost
fire
earth
]], '\n')

local modifiers=string.split(string.trim[[
mud
great
humanoid
beast
arachnid
demon
undead
bone
magic
were
sea
]], '\n')

Unit = Entity:subclass()
Unit.name='Unit'

Unit.ct = 0
Unit.level = 1
Unit.exp = 0
Unit.hpMax = 50
Unit.move = 3.5
Unit.speed = 7
Unit.attack = 10
Unit.defense = 10
Unit.hitChance = 75
Unit.evade = 5
Unit.walkSpeed  =  7
Unit.speedLevelUpRange = vec2(0, .1)
Unit.attackLevelUpRange = vec2(0, 1)
Unit.defenseLevelUpRange = vec2(0, 1)
Unit.hitChanceLevelUpRange = vec2(0, 1)
Unit.evadeLevelUpRange = vec2(0,1)
Unit.solid = true
Unit.attackable = true
Unit.statFields = {
	'level',
	'exp',
	'hpMax',
	'move',
	'speed',
	'attack',
	'defense',
	'hitChance',
	'evade',
}
Unit.equipFields = {
	'weapon',
	'shield',
	'armor',
	'helmet',
}

Unit.canBattle=true

Unit.speciesType = table{
	{name='Spider', bodyType='arachnid', size='tiny', weight=.1},
	{name='Snake', bodyType='reptile', size='small', weight=.5},
	{name='Lobster', bodyType='crustacean', size='tiny', weight=1},
	{name='Cat', bodyType='beast', size='small', weight=10},
	{name='Blob', bodyType='gelatinous', size='small', weight=10},
	{name='Imp', bodyType='humaniod', size='medium', weight=50},
	{name='Wolf', bodyType='beast', size='medium', weight=85},
	{name='Goblin', bodyType='humaniod', size='medium', weight=120},
	{name='Dwarf', bodyType='humaniod', size='medium', weight=150},
	{name='Human', bodyType='humaniod', size='medium', weight=150},
	{name='Elf', bodyType='humaniod', size='medium', weight=140},
	{name='Zombie', bodyType='humaniod', size='medium', weight=150},
	{name='Troll', bodyType='humanoid', size='medium', weight=250},
	{name='Gargoyle', bodyType='bird', size='large', weight=10000},
	{name='Golem', bodyType='humanoid', size='large', weight=300},
	{name='Ogre', bodyType='humanoid', size='large', weight=300},
	{name='Bull', bodyType='beast', size='large', weight=1000},
	{name='Lion', bodyType='beast', size='large', weight=550},
	{name='Liger', bodyType='beast', size='giant', weight=1800},
	{name='Giant', bodyType='humanoid', size='giant', weight=1500},
	{name='Dragon', bodyType='reptile', size='super', weight=7500},
	{name='T-rex', bodyType='reptile', size='super', weight=15000},
}

for i=1,#Unit.speciesType do
	local speciesType = Unit.speciesType[i]
	for _,stat in ipairs(Unit.statFields) do
		if stat~='level'
		and stat~='exp'
		then
			speciesType[stat..'Range']=vec2(
				-math.random() * Unit[stat] * .1,
				math.random() * Unit[stat] * .1
			)
		end
	end
	for _,baseField in ipairs(Unit.statFields) do
		local rangeField=baseField..'Range'
		if speciesType[rangeField] then
			local min=1 - (Unit[baseField] or 0)
			if speciesType[rangeField].x < min then speciesType[rangeField].x = min end
		end
	end
	for _,baseField in ipairs(Unit.statFields) do
		local field = baseField..'Range'
		if speciesType[field] then
			if speciesType[field].y < speciesType[field].x then
				speciesType[field].y = speciesType[field].x
			end
		end
	end
	Unit.speciesType[i] = speciesType
	Unit.speciesType[speciesType.name] = speciesType
end

Unit.init=|:,args|do
	if self.speciesType then
		for _,baseField in ipairs(self.statFields) do
			local field = baseField..'Range'
			if self[field] or self.speciesType[field] then
				self[field] = (self[baseField] or vec2()) + (self.speciesType[field] or vec2())
			end
		end
	end
	
	self.walking = false
	setFieldsByRange(self,self.statFields)
	args!.army:addEnt(self)
	self.hp = self:stat'hpMax'

	Unit.super.init(self, args)
end

Unit.delete = |:|do
	if self.army then self.army:removeEnt(self) end
	for _,battle in ipairs(battles) do
		battle:removeEnt(self)
	end
	Unit.super.delete(self)
end

Unit.stat = |:,field|do
	assert(table.find(self.statFields,field))
	local value = self[field]
	assert.type(value, 'number', 'stat')
	local equipSources = table()
	if self.job then equipSources:insert(self.job) end
	for _,equipField in ipairs(self.equipFields) do
		local equip = self[equipField]
		if equip then equipSources:insert(equip) end
	end
	for _,src in ipairs(equipSources) do
		local equipValue = src[field]
		if equipValue then
			assert.type(equipValue, 'number', "equipment "..equipValue.." stat "..field)
			value = value + equipValue
		end
	end
	return math.floor(value)
end

Unit.addExp = |:,exp|do
	assert(exp)
	exp = math.floor(exp)
--log(self.name..' got '..exp..' experience')
	self.exp = self.exp + exp
	local oldLevel = self.level
	self.level = 10 * math.log(self.exp + 1) / math.log(1.1) + 1
	if math.floor(self.level) > math.floor(oldLevel) then
		for level = math.floor(oldLevel) + 1, math.floor(self.level) do
			for _,field in ipairs(self.equipFields) do
				local range = self[field..'LevelUpRange']
				if range then
					local lo, hi = range:unpack()
					assert.ge(hi, lo, "item "..obj.name.." field "..field.." has bad interval")
					self[field] = math.random() * (hi - lo) + lo
				end
			end
		end
--log(self.name..' is now at level '..math.floor(self.level))
	end
end

Unit.getExpGiven=|:|do
	return self.level
end

Unit.update = |:| do
	Unit.super.update(self)
	if self.dead then return end
	if not self.client then
		if self.battle then
			if self.battle.currentEnt == self then
				
				-- TODO use calcMoveTiles, not "walk"

				local pathsForEnemies = table()
				for _,enemy in ipairs(self.battle:enemiesOf(self)) do
					if not enemy.dead
					and enemy.army.affiliation ~= self.army.affiliation
					then
						local path, dist = pathSearchToPoint{
							src = self.pos:clone():floor(),
							dst = enemy.pos:clone():floor(),
							bbox = self.battle.bbox,
							entBlocking = |ent| ent.solid and ent?.army?.affiliation ~= self?.army?.affiliation,
						}
						pathsForEnemies:insert{
							enemy = enemy,
							path = path,
						}
					end
				end
				if #pathsForEnemies == 0 then
trace'no paths found - ending turn'
					self:endTurn()
					return
				end
				pathsForEnemies:sort(|a,b| #a.path < #b.path)
				local path = pathsForEnemies[1].path
				if path then
					-- TODO coroutine or something here?
					while #path > 1 do
						self:walk(path:remove(1).dirIndex)
					end
					if #path == 1 then
						self:attackDir(path:remove(1).dirIndex)
					end
					if self.acted or self.movesLeft == 0 or #path == 0 then
						self:endTurn()
					end
				else
trace"*** failed to find path ***"
					self:endTurn()
				end
			end
		else
			if self.wanderIdle
			and time() > (self.nextMoveTime or 0)
			then
				self:walk(math.random(0,3))
				self.nextMoveTime = time() + 1 + math.random()
			end
		end
	else
		if not self.battle then
			local leader = self.army.leader
			if leader ~= self then
				local i = self.army.ents:find(self)
				assert.gt(i, 1)
				local followme = assert(self.army.ents[i-1])
				--[[ pathfinding is slow
				local followBox = box3(self.pos)
				followBox:stretch(followme.pos)
				followBox.min = followBox.min - 5
				followBox.max = followBox.max + 5

				local path, dist = pathSearchToPoint{
					src = self.pos,
					dst = followme.pos,
					bbox = followBox,
					entBlocking = |ent| ent.solid and ent?.army?.affiliation ~= self?.army?.affiliation,
				}
				if #path > 1 then
					self:walk(path:remove(1).dirIndex)
				end
				--]]
				-- [[ just follow a history buffer or something

				local dir = dirForIndex[followme.dirIndex]
				--self:setPos(followme.pos - dir)
				self.lastpos:set(self.pos)
				self.pos.x = followme.pos.x - dir.x
				self.pos.y = followme.pos.y - dir.y
				self.pos.z = followme.pos.z
				self.dirIndex = followme.dirIndex
				--]]
			else	-- only for leader
				-- TODO bbox + touch
				local getEnts = entsAtPos(self.standPos:unpack())
				if getEnts then
					for _,ent in ipairs(getEnts) do
						if ent.get then
							ent:get(self)
						end
					end
				end
			end
		end
		-- this goes slow so
		-- for now I'll only do it with the leader
		if self.army.leader == self then
			self:checkBattle()
		end
	end
end
Unit.checkBattle=|:|do
	if self.battle then return end
	local searchRadius = 3
	local ipos = self.standPos:clone()

	-- only check every time we step on a new tile
	if ipos == self.lastCheckBattlePos then return end
	self.lastCheckBattlePos = ipos


	-- TODO don't use floodFillTiles to determine movement
	--  use the entity's movement-tiles
	-- but I don't cache those ... hmm ...
	local tiles = stage:floodFillTiles(
		ipos,
		box3(
			ipos - searchRadius,
			ipos + searchRadius
		)
	)

--[[ debug show tiles ...
self.showTiles = tiles
--]]

	local closeEnts = entsAtPositions(tiles)
	closeEnts = closeEnts:filter(|ent|
		ent.canBattle
			and not ent.dead
			and ent.army.affiliation ~= self.army.affiliation
	)
	if #closeEnts > 0 then
		local battleBox = box3(
			(ipos - Battle.radius):floor(),
			(ipos + Battle.radius):floor()
		)
		local armies = table()
		local battlePositions
		while true do
			battlePositions = stage:floodFillTiles(ipos, battleBox)
			local battleEnts = entsAtPositions(battlePositions):filter(|ent|ent.canBattle and not ent.dead)
			local stretchedBBox
			armies = table()
			for _,ent in ipairs(battleEnts) do
				armies:insertUnique(ent.army)
				if not stretchedBBox then
					stretchedBBox = box3(ent.pos, ent.pos)
				else
					stretchedBBox:stretch(ent.pos)
				end
			end
			local size = stretchedBBox:size()
			for _,i in ipairs(vec3.fields) do
				local width = 2 * Battle.radius + 1
				if size[i] < width then
					local diff = width - size[i]
					size[i] = width
					stretchedBBox.min[i] = stretchedBBox.min[i] - math.floor(diff / 2)
					stretchedBBox.max[i] = stretchedBBox.max[i] + math.ceil(diff / 2)
				end
			end
			stretchedBBox.min:floor()
			stretchedBBox.max:floor()
			if not battleBox:contains(stretchedBBox) then
				battleBox:stretch(stretchedBBox)
			else
				break
			end
		end
		Battle{armies=armies, bbox=battleBox}
	end
end
Unit.die = |:|do
	self:setDead(true)
	self.seq = 'dead'
	local lastToDie = true
	for _,ent in ipairs(self.army.ents) do
		if ent ~= self and not ent.dead then
			lastToDie = false
			break
		end
	end
	local t = Treasure{
		standPos = self.standPos,
	}
	if lastToDie then
		t.gold = self.army.gold
		self.army.gold = 0
	end
	for _,equip in ipairs(self.equipFields) do
		local item = self[equip]
		if item then
			self.army:removeItem(item)
			t:addItem(item)
		end
	end
	if lastToDie then
		for i=#self.army.items,1,-1 do
			local item = self.army.items[i]
			self.army:removeItem(item)
			t:addItem(item)
		end
	end
end

Unit.beginBattle = |:,battle|do
	self.battle = battle
	self.ct = 0
	self.hp = self:stat'hpMax'
	self.movesLeft = 0
	self.pos = self.pos:floor() + vec3(.5, .5, 0)
end

Unit.endBattle = |:|do
	self.battle = nil
end

Unit.beginTurn = |:|do
	self.ct = 100
	self.walking = false
	self.movesLeft = self:stat'move'
	self.turnStartPos = self.standPos:clone()
	self.acted = false
	self.army.currentEnt = self
end

Unit.endTurn = |:|do
	assert.index(self, 'battle')
	assert.eq(self.battle.currentEnt, self)
	self.army.currentEnt = nil
	self.ct = 0
	if self.movesLeft == self:stat'move' then
		self.ct = self.ct + 20
	end
	if not self.acted then
		self.ct = self.ct + 20
	end
	self.battle:endTurn()
end

-- TODO use Actions
Unit.attackDir = |:,dirIndex|do
	self.dirIndex = dirIndex
	local attackPos = self.standPos + dirForIndex![dirIndex]
	attackPos:clamp(self.battle.bbox)
	return self:attackPos(attackPos)
end

-- 'pos' is a standPos i.e. pos of tile beneath target in integer coords
Unit.attackPos=|:,pos|do
	self.acted = true
	if self.movesLeft ~= self:stat'move' then self.movesLeft = 0 end
	assert.eq(self!.battle.currentEnt, self)
	for _,other in ipairs(entsAtStandPos(pos:unpack())) do
		if other.attackable then
			self:attackTarget(other)
		end
	end
end

Unit.attackTarget=|:,target|do
	local hitChance = math.clamp(self:stat'hitChance' - target:stat'evade', 5, 100)
--log(self.name..' attacks '..target.name..' with a '..hitChance..'% chance to hit')
	if math.random(100) > hitChance then
		TextObj{
			text = 'Miss',
			pos = target.pos,
		}
		return
	end
	local defense = target:stat'defense' - .5 * self:stat'attack'
	defense = 1 - math.clamp(defense, 0, 95) / 100
	local dmg = math.ceil(self:stat'attack' * defense)
	target:takeDamage(dmg, self)
end

Unit.takeDamage=|:,dmg,inflicter|do
	self.hp = math.max(self.hp - dmg, 0)
--log(self.name..' receives '..dmg..' dmg and is at '..self.hp..' hp')
	TextObj{
		text = tostring(dmg),
		pos = self.pos,
	}
	if self.hp == 0 then
		inflicter:addExp(self:getExpGiven())
		self:die()
	end
end
