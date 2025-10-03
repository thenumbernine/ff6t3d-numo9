-- TODO might have to switch this to a bbox touching routine
-- TODO cache ents per tile? cache only tiles used?
-- TODO include tile+- 1 for non-cube voxels?
entsAtPos=|x,y,z|do
	local x = math.floor(x)
	local y = math.floor(y)
	local z = math.floor(z)
	local t = table()
	for _,e in ipairs(ents) do
		local eiz = math.floor(e.pos.z)
		if math.floor(e.pos.x) == x
		and math.floor(e.pos.y) == y
		and (
			eiz == z
			or eiz-1 == z
		)
		then
			t:insert(e)
		end
	end
	return t
end

-- expects ints
entsAtStandPos=|x,y,z|do
	local t = table()
	for _,e in ipairs(ents) do
		if e.standPos	-- TODO should I make sure all ents have this?
		and e.standPos.x == x
		and e.standPos.y == y
		and e.standPos.z == z
		then
			t:insert(e)
		end
	end
	return t
end

entsAtPositions=|positions|do
	local es = table()
	for _,pos in ipairs(positions) do
		es:append(entsAtPos(pos:unpack()))
	end
	return es
end

entsWithinRadius=|pos, radius|do
	assert(pos)
	assert(radius)
	local mins = (pos - radius):clamp(stage.bbox)
	local maxs = (pos + radius):clamp(stage.bbox)

	local closeEnts = table()
	for x=mins.x,maxs.x do
		for y=mins.y,maxs.y do
			for z=mins.z,maxs.z do
				closeEnts:append(entsAtPos(x,y,z))
			end
		end
	end
	return closeEnts
end

-- TODO this versus calcMoveTiles' paths-per-tile ... hmm
-- also TODO this doesn't use standPos yet
pathSearchToPoint=|args|do
	local bbox = args!.bbox
	local start = args!.src:clone():floor()
	local dest = args!.dst:clone():floor()
	local entBlocking = args.entBlocking
	--assert(bbox:contains(start))		-- TODO error here
	if not bbox:contains(start) then
		error("bbox "..bbox.." failed to contain start "..start)
	end
	--assert(bbox:contains(dest))
	if not bbox:contains(dest) then
		error("bbox "..bbox.." failed to contain dest "..dest)
	end
	local states = table{
		{pos = start:clone()}
	}
	local allpositions = table()
	allpositions[tostring(start)] = true
	local bestState
	local bestDist
	repeat
		local laststate = states:remove(1)
		for dirIndex=0,3 do
			local newstate = {
				pos = laststate.pos + dirForIndex[dirIndex],
				laststate = laststate,
				dirIndex = dirIndex,
			}
			local dist = (newstate.pos - dest):l1Length()
			if not bestDist or dist < bestDist then
				bestDist = dist
				bestState = newstate
				if bestDist == 0 then break end
			end
--trace('adding newstate', newstate.pos, 'bestDist', bestDist)
			if bbox:contains(newstate.pos)
			and stage.bbox:contains(newstate.pos)
			then
				local blockType = stage:getBlockType(newstate.pos:unpack())
				if not (blockType and blockType.solid) then
					local blocked
					for _,ent in ipairs(entsAtPos(newstate.pos:unpack())) do
						if entBlocking(ent) then
							blocked = true
							break
						end
					end
					if not blocked
					and not allpositions[tostring(newstate.pos)]
					then
						states:insert(newstate)
						allpositions[tostring(newstate.pos)] = true
					end
				end
			end
		end
	until bestDist == 0 or #states == 0
	local path
	if bestState then
		path = table()
		local state = bestState
		while state do
			path:insert(1, state)
			state = state.laststate
		end
		for i=1,#path-1 do
			path[i].dirIndex = path[i+1].dirIndex
		end
		path[#path].dirIndex = nil
		path:remove()
	end
	return path, bestDist
end


-- TODO does Entity need all this? like ct, level, etc?
-- maybe move that to Unit?
Entity=class{
	name='Entity',
	ct=0,
	level=1,
	exp=0,
	hpMax=50,
	move=3.5,
	speed=7,
	attack=10,
	defense=10,
	hitChance=75,
	evade=5,
	walkSpeed = 7,
	speedLevelUpRange=vec2(0, .1),
	attackLevelUpRange=vec2(0, 1),
	defenseLevelUpRange=vec2(0, 1),
	hitChanceLevelUpRange=vec2(0, 1),
	evadeLevelUpRange=vec2(0,1),
	solid=true,
	attackable=true,
	zOrder=0,
	statFields={
		'level',
		'exp',
		'hpMax',
		'move',
		'speed',
		'attack',
		'defense',
		'hitChance',
		'evade',
	},
	equipFields={
		'weapon',
		'shield',
		'armor',
		'helmet',
	},
	init=|:,args|do
		self.dirIndex = args.dirIndex or dirIndexForName.down
		self.walking = false
		self.pos = vec3()
		self.vel = vec3()	-- so far only used for jumping/falling
		self.lastpos = vec3()	-- not used?
		self.standPos = vec3()	-- contains integer position of the block we're standing on.  it could be floor(pos.z), it could be floor(pos.z-1)
		if args.pos then
			self:setPos(args.pos)
		elseif args.standPos then
			self:setStandPos(args.standPos:unpack())
		else
			error("Entity:init needs either .pos or .standPos")
		end
		setFieldsByRange(self,self.statFields)
		ents:insert(self)
		args!.army:addEnt(self)
		self.hp = self:stat'hpMax'

		self.anim = args.anim
		self.seq = args.seq
		self.frameIndex = args.frameIndex

		-- dialog? interact? exclusive for now
		self.say = args.say
		self.onAct = args.onAct
	end,
	delete=|:|do
		if self.army then self.army:removeEnt(self) end
		for _,battle in ipairs(battles) do
			battle:removeEnt(self)
		end
		-- remove later safely
		self.removeMe = true
	end,
	addExp=|:,exp|do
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
	end,
	setPos=|:,pos|do
		assert(pos)
		self.lastpos:set(self.pos)
		self.pos:set(pos)
	end,
	-- sets the entity position to the surface position of the voxel
	-- assumes ix,iy,iz is integers
	-- assumes canStand(ix,iy,iz) is true (otherwise it could get an error from no surface plane...)
	setStandPos=|:,ix,iy,iz|do
		self.standPos:set(ix, iy, iz)
		local x = ix + .5
		local y = iy + .5
		local z = stage:getSurfaceZ(x,y,iz)
		assert(z, "setStandPos on a tile without a plane")
		self:setPos(vec3(x,y,z))
	end,
	update=|:|do
		if self.dead then
			if self.battle and self.battle.currentEnt == self then
				self:endTurn()
			end
			return
		end
	end,
	setDead=|:,dead|do
		self.dead = dead
		self.attackable = not dead
		self:setSolid(not dead)
	end,
	setSolid=|:,solid|do
		self.solid = solid
		if not self.solid then
			self.zOrder = -1
		else
			self.zOrder = nil
		end
	end,

	-- TODO this is only used with cmdMove which is only in Battle
	-- just replace it all with searching movement / showing move tiles / cursor picking move tile
	walk=|:,dirIndex|do
		if self.dead then return end
		if self.battle then
			if self.battle.currentEnt ~= self then
				return
			else
				if self.movesLeft <= 0 then
					return
				end
			end
		end
		local newStandPos = (self.standPos + dirForIndex[dirIndex]):floor()
		if self.battle then
			newStandPos:clamp(self.battle.bbox)
		else
			for _,battle in ipairs(battles) do
				if battle.bbox:contains(newStandPos) then
					return
				end
			end
		end
		newStandPos:clamp(stage.bbox)

		-- TODO how to determine 'canStand' for 'walk' ...
		if not stage:canStand(newStandPos:unpack()) then return end

		for _,ent in ipairs(entsAtPos(newStandPos:unpack())) do
			if ent.army.affiliation ~= self.army.affiliation
			and ent.solid
			then
				return
			end
		end

		self:setStandPos(newStandPos:unpack())
		self.dirIndex = dirIndex
		if self.battle then
			assert.eq(self.battle.currentEnt, self)
			self.movesLeft = self.movesLeft - 1
		end
		return true
	end,
	beginBattle=|:,battle|do
		self.battle = battle
		self.ct = 0
		self.hp = self:stat'hpMax'
		self.movesLeft = 0
		self.pos = self.pos:floor() + vec3(.5, .5, 0)
	end,
	endBattle=|:|do
		self.battle = nil
	end,
	beginTurn=|:|do
		self.ct = 100
		self.walking = false
		self.movesLeft = self:stat'move'
		self.turnStartPos = self.standPos:clone()
		self.acted = false
		self.army.currentEnt = self
	end,
	endTurn=|:|do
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
	end,
	stat=|:,field|do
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
	end,
	attackDir=|:,dirIndex|do
		self.dirIndex = dirIndex
		local attackPos = self.standPos + dirForIndex![dirIndex]
		attackPos:clamp(self.battle.bbox)
		return self:attackPos(attackPos)
	end,
	-- 'pos' is a standPos i.e. pos of tile beneath target in integer coords
	attackPos=|:,pos|do
		self.acted = true
		if self.movesLeft ~= self:stat'move' then self.movesLeft = 0 end
		assert.eq(self!.battle.currentEnt, self)
		for _,other in ipairs(entsAtStandPos(pos:unpack())) do
			if other.attackable then
				self:attackTarget(other)
			end
		end
	end,
	attackTarget=|:,target|do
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
	end,
	getExpGiven=|:|do
		return self.level
	end,
	takeDamage=|:,dmg,inflicter|do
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
	end,
	die=|:|do
		self:setDead(true)
	end,
	draw=|:,client|do
		local view = client.view

--[[ TODO debugging, or merge this with battle stuff?
if self.showTiles then
	blend(1)	-- average
	--blend(5)	-- average with constant color
	for _,tile in ipairs(self.showTiles) do
		local x,y,z = tile:unpack()
		hiliteTileSurface(x,y,z)
	end
	blend(-1)
end
--]]

		local x,y,z = self.pos:unpack()

		matpush()
		mattrans(x * 16, y * 16, z * 16)

		-- draw blinking square under battle active entity
		-- TODO do this elsewhere too?
		if self.battle and self.battle.currentEnt == self
		and (time() * 10) % 2 < 1 then
			matpush()
			mattrans(-8, -8, 1)
			rect(0, 0, 16, 16, colors.white)
			matpop()
		end

		-- TODO this elsewhere
		if self.dead then
			self.seq = 'dead'
		else
			self.seq = self.walking and 'walk' or 'stand'
		end

		if self.anim then
			-- TODO this calcs in anim
			local anim = self.anim
			local seq = anim.seqs[self.seq] or anim.seq0
			local frameIndex = self.frameIndex or math.floor(time() * 6)
			frameIndex %= #seq
			local seqFrame = assert.index(seq, frameIndex+1, "seq[frameIndex+1]")
			local frameForAngle = seqFrame:forAngle(90 * (self.dirIndex + 2) - view.angle)
			local frameName = assert.index(frameForAngle, 'frame', "frameForAngle.frame")
			local hflip = frameForAngle.hflip
			local frame = assert.index(anim.frames, frameName, "anim.frames[frameName]")
			local spriteIndex = frame.spriteIndex
			local spriteWidth = frame.spriteWidth
			local spriteHeight = frame.spriteHeight

			matrot(math.rad(view.angle + 90), 0, 0, 1)
			matrot(math.rad(-60), 1, 0, 0)

			-- left should be left
			-- but because i flipped the coordinate system from left-hand to right-hand
			-- now everything is mirrored
			-- so to get left, we have to apply mirror to what is normal left
			if not hflip then
				spr(spriteIndex, 4 * spriteWidth, -8 * spriteHeight, spriteWidth, spriteHeight, nil, nil, nil, nil, -1, 1)
			else
				spr(spriteIndex, -4 * spriteWidth, -8 * spriteHeight, spriteWidth, spriteHeight)
			end
		end

		matpop()
	end,
}

TextObj = Entity:subclass()
-- TODO font border ... >1bpp then ...
TextObj.attackable = false
TextObj.color = colors.white
TextObj.borderColor = colors.black
TextObj.borderOffsets = {{-1, -1}, {-1, 1}, {1, -1}, {1, 1}}
TextObj.width = 0
TextObj.init = |:, args| do
	-- call super or nah, too bloated?
	ents:insert(self)
	self.text = tostring(args.text)
	self.pos = args.pos + vec3(0, 0, 1)
	self.color = args.color
	self.borderColor = args.borderColor
	self.startTime = time()
end
TextObj.update = |:|do
	self.pos.z += .03
	if time() > self.startTime + 1 then
		self:delete()
	end
end
TextObj.draw = |:, client|do
	local view = client.view

	local x,y,z = self.pos:unpack()

	matpush()
	mattrans(x * 16, y * 16, z * 16)

	-- align to camera
	matrot(math.rad(view.angle + 90), 0, 0, 1)
	matrot(math.rad(-60), 1, 0, 0)
	-- move towards camera  abit
	matscale(-1, 1, 1)	-- why?
	mattrans(-self.width/2, -4, 4)

	for _,ofs in ipairs(self.borderOffsets) do
		text(self.text, ofs[1], ofs[2], self.borderColor, colors.clear, .5, .5)
	end
	mattrans(0, 0, .01)

	self.width = text(self.text, 0, 0, self.color, colors.clear, .5, .5)

	matpop()
end
