-- TODO might have to switch this to a bbox touching routine
-- TODO cache ents per tile? cache only tiles used?
-- TODO include tile+- 1 for non-cube voxels?
entsAtPos=|x,y,z|do
	local x = math.floor(x)
	local y = math.floor(y)
	local z = math.floor(z)
	local t = table()
	for _,e in ipairs(ents) do
assert.is(e.pos, vec3, "somehow this guy lost his position")
assert.type(e.pos.x, 'number')
assert.type(e.pos.y, 'number')
assert.type(e.pos.y, 'number')
-- still crashing ... is this a write oob memory error?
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

--[==[ TODO harvest its guts for the battle movement stuff
-- 		so battle movement ldoesnt let you wlak OOB
-- TODO this versus calcMovementTiles' paths-per-tile ... hmm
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
--]==]

-- TODO does Entity need all this? like chargeTime, level, etc?
-- maybe move that to BattleEnt?
Entity = class()
Entity.name = 'Entity'
Entity.init = |:,args| do
	ents:insert(self)
	self.dirIndex = args.dirIndex or dirIndexForName.down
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

	-- allow args to override self, which could have been set from job
	self.anim = args.anim ?? self.anim
	self.spriteIndex = args.spriteIndex ?? self.spriteIndex
	self.spriteWidth = args.spriteWidth ?? self.spriteWidth
	self.spriteHeight = args.spriteHeight ?? self.spriteHeight
	self.palette = args.palette ?? self.palette

	self.name = args.name ?? self.name

	self.seq = args.seq
	self.frameIndex = args.frameIndex

	-- dialog? interact? exclusive for now
	self.say = args.say
	self.onAct = args.onAct
end

Entity.delete = |:|do
	-- remove later safely
	self.removeMe = true
end

Entity.setPos = |:,pos|do
	assert(pos)
	self.lastpos:set(self.pos)
	self.pos:set(pos)

	-- re-determine standPos as whatever is directly under us
	-- This is just for followers mid-jump when you get into a battle, they would otherwise get stuck in the air.
	-- TODO for flying units I'll have to redo calcMovementTiles, and in their case, don't bother with this.
	self.standPos:set(
		math.floor(self.pos.x),
		math.floor(self.pos.y),
		math.floor(self.pos.z))
	while self.standPos.z > 0 do
		local blockType = stage:getBlockType(self.standPos:unpack())
		if not blockType or not blockType.solid or blockType.cantStand then
			-- TODO use canStand / setStandPos instead
			self.standPos.z -= 1
		else
			break
		end
	end

	-- TODO use canStand / setStandPos instead
	if stage:getBlockType(self.standPos:unpack()).empty then
		self.standPos.z -= 1
	end
end

-- sets the entity position to the surface position of the voxel
-- assumes ix,iy,iz is integers
-- assumes canStand(ix,iy,iz) is true (otherwise it could get an error from no surface plane...)
-- TODO rename ent.standPos to ent.tilePos and setStandPos to setTilePos
Entity.setStandPos = |:,ix,iy,iz|do
	if not stage:canStand(ix,iy,iz) then
		trace("*** tried to setStandPos on a tile that you can't stand *** ... reverting to previous standPos", ix, iy, iz)
		return
	end

	local x = ix + .5
	local y = iy + .5
	local z = stage:getSurfaceZ(x,y,iz)
	if not z then
		trace("*** tile has no z even though it is canStand ***", x,y,z)
		return
	end

	self.standPos:set(ix, iy, iz)
	self:setPos(vec3(x,y,z))
end

Entity.look = |:, dirNameDesc| do
	local dirName = compassDirs[dirNameDesc] or dirNameDesc
	assert(dirName, "failed to find dir "..tostring(dirNameDesc))
	self.dirIndex = dirIndexForName![dirName]
end
Entity.lookAt=|:,pos|do
	return self:lookDir(pos - self.pos)
end
Entity.lookDir=|:,dir|do
	local x,y = dir:unpack()

	if math.abs(x) < 1e-7 and math.abs(y) < 1e-7 then
		-- this will happen especially when jumping/falling ... just dont change dir
	else
		local angle = math.deg(math.atan2(y, x))
		self.dirIndex = math.floor(angle / 90) & 3
	end
end

Entity.update = |:|do
end

-- this is called when battle ends to reset stast on living units
-- TODO this and BattleEnt.die is part of stupidrpg's death stuff
-- TacticsLua uses Calc:entDied though ... hmm ...
-- this has .solid change stuff though ... hmm...
Entity.setDead = |:,dead|do
	self.hp = dead and 0 or self:stat'hpMax'
	self.canBattle = not dead	-- can trigger a battle
	self:setSolid(not dead)

	if dead then
		--[[ drop our stuff if we're the last of our army to die?
		-- TODO nah instead drop treasure any time a guy crystalizes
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
			t.gold = self.army.player.gold
			self.army.player.gold = 0
		end
		for _,equip in ipairs(self.equipFields) do
			local item = self[equip]
			if item then
				self.army.player:removeItem(item)
				t:addItem(item)
			end
		end
		if lastToDie then
			for i=#self.army.player.items,1,-1 do
				local item = self.army.player.items[i]
				self.army.player:removeItem(item)
				t:addItem(item)
			end
		end
		--]]
	end

	self:resetSeq()
end

Entity.setSolid = |:,solid|do
	self.solid = solid
end

-- TODO this is only used with idle-wandering of AI monsters
-- maybe get rid of it?
Entity.walk = |:,dirIndex|do
	if self.dead then return end

	local newStandPos = (self.standPos + dirForIndex[dirIndex]):floor()
	for _,battle in ipairs(battles) do
		if battle.bbox:contains(newStandPos) then
			return
		end
	end
	newStandPos:clamp(stage.bbox)

	-- TODO how to determine 'canStand' for 'walk' ...
	if not stage:canStand(newStandPos:unpack()) then return end

	for _,ent in ipairs(entsAtPos(newStandPos:unpack())) do
		if ent.army
		and not ent.army:isFriends(self.army)
		and ent.solid
		then
			return
		end
	end

	self:setStandPos(newStandPos:unpack())
	self.dirIndex = dirIndex
	return true
end

-- blocks, walks the entity to x,y,z, optionally setting final dirIndex
Entity.walkTo = |:, x,y,z,finalDir| do
	local dst = vec3(x,y,z)
	-- flood fill until we get from standPos to dest
	local path = stage:calcPath{
		from = self.standPos,
		to = dst,
	}

	if not path then
		error("failed to find path from "..self.standPos.." to "..dst)
	end
	
	-- now walk down the path, just like battle movement animation
	-- TODO merge the two
	self:walkAlongPath(path)

	if finalDir then
		self:look(finalDir)
	end
end

--[[
walk the entity along the path.
blocks.
path = table of vec3 for the tiles to walk along 
--]]
Entity.walkAlongPath = |:, path| do

	-- clone path just in case its holding a vector like an ent's standPos ...
	path = table.mapi(path, |pos| pos:clone())

	local startTime = time()
	local lastSeq = self.seq
	local lastFrame = self.frameIndex
	self.seq = 'walk'
	self.frameIndex = nil

	flip()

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
		self:lookDir(delta)
		self.standPos:set(dst:unpack())
--trace('moving from', src, 'to', dst, 'frac', frac, 'delta', delta, 'lookDir', self.dirIndex)
		self.pos = src + delta * frac
		self.pos.x += .5
		self.pos.y += .5
		self.pos.z = stage:getSurfaceZ(self.pos.x, self.pos.y, self.standPos.z)
			or self.pos.z	-- TODO what if getSurfaceZ fails us?
		flip()
	end
	
	self.seq = lastSeq
	self.frameIndex = lastFrame
	self:setStandPos(table.last(path):unpack())
end

Entity.runAnim = |:, seq| do
	if not self.anim then return end 	-- sleep at least?
	local startTime = time()
	local lastSeq = self.seq
	local lastFrame = self.frameIndex
	self.seq = seq
	while true do
		local t = time()
		local elapsed = t - startTime
		local index = math.floor(elapsed * 6)

		local anim = self.anim
		if index > #(anim.seqs[seq] or anim.seq0) then break end
		self.frameIndex = index
		coroutine.yield()
	end

	self.seq = lastSeq
	self.frameIndex = lastFrame
end


Entity.draw = |:,client|do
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
	mattrans(x, y, z)

	-- draw blinking square under battle active entity
	-- TODO do this elsewhere too?
	if self.battle then

		matpush()
		mattrans(-.5, -.5, 1/16)
		-- if it's this ent's turn then draw a blinking light
		if self.battle.currentEnt == self
		and (time() * 4) % 2 < 1
		then
			rect(.2, .2, .6, .6, colors.white)
		else
			-- draw under according to our army affiliation color
			-- or according to whether we are friends or enemies with the client's army
			rect(.2, .2, .6, .6,
				(client.army and client.army:isFriends(self.army))
				and colors.green
				or colors.red
			)
		end
		matpop()

		-- draw chargeTime gauge:
		matpush()
		
		matrot(math.rad(view.angle + 90), 0, 0, 1)
		matrot(-math.rad(view.tiltUpAngle), 1, 0, 0)
		
		local gauge = self.chargeTime / defs.battleChargeTimeMax
		mattrans(-.5 * gauge, 0, 2/16)
		local color = colors.yellow
		if gauge < .2 then color = colors.red end
		if gauge > .8 then color = colors.green end
		rect(-1/16, -1/16, gauge + 2/16, 4/16, colors.black)
		rect(0, 0, gauge, 2/16, color)
		matpop()
	end

	local spriteIndex = self.spriteIndex
	local spriteWidth = self.spriteWidth or 2
	local spriteHeight = self.spriteHeight or 3
	local hflip
	if self.anim then
		-- TODO this calcs in anim
		local anim = self.anim
		local seq = anim.seqs[self.seq] or anim.seq0
		local frameIndex = self.frameIndex or math.floor(time() * 6)
		frameIndex %= #seq
		local seqFrame = assert.index(seq, frameIndex+1, "seq[frameIndex+1]")
		local frameForAngle = seqFrame:forAngle(90 * (self.dirIndex + 2) - view.angle)
		local frameName = assert.index(frameForAngle, 'frame', "frameForAngle.frame")
		hflip = frameForAngle.hflip
		local frame = assert.index(anim.frames, frameName, "anim.frames[frameName]")
		spriteIndex = frame.spriteIndex
		spriteWidth = frame.spriteWidth
		spriteHeight = frame.spriteHeight
	end

	matrot(math.rad(view.angle + 90), 0, 0, 1)
	matrot(-math.rad(view.tiltUpAngle), 1, 0, 0)
	if spriteIndex then
		poke(ramaddr'paletteBlobIndex', self.palette or 0)
		-- left should be left
		-- but because i flipped the coordinate system from left-hand to right-hand
		-- now everything is mirrored
		-- so to get left, we have to apply mirror to what is normal left
		spr(spriteIndex,
			4 * spriteWidth / 16,
			-8 * spriteHeight / 16,
			spriteWidth, spriteHeight,
			hflip and 1 or 0,
			-1 / 16, 1 / 16
		)
		poke(ramaddr'paletteBlobIndex', 0)
	else
		-- let me know something is there ...
		matpush()
		matscale(1/16, 1/16, 1/16)
		mattrans(-4, -12)
		drawTextWithBorder'?'
		matpop()
	end

--[[
	-- while we're here... test out animations
	if self.army and self.army.client then
--		blend(0)
		poke(ramaddr'useHardwareLighting', 0)
hackAnimIndex = hackAnimIndex or 0
hackEffectNo = 	hackEffectNo or 0
hackAnimStartTime = hackAnimStartTime or time()
hackFrameIndex = math.floor(10 * (time() - hackAnimStartTime))
		local w, h, numFrames = getBattleAnimSize(hackAnimIndex, hackEffectNo) 
		if w and hackFrameIndex < numFrames then
			mattrans(-w/2, -h, .1)
			matscale(1/16, 1/16, 1/16)
			drawBattleAnim(hackAnimIndex, hackEffectNo, hackFrameIndex)
else
	hackFrameIndex = 0
	hackAnimStartTime = nil
	hackEffectNo += 1
	if hackEffectNo >= 3 then
		hackEffectNo = 0
		hackAnimIndex += 1
		if hackAnimIndex >= 444 then
			hackAnimIndex = 0
		end
	end
end
--trace('anim', hackAnimIndex, hackEffectNo, hackFrameIndex, numFrames)
		poke(ramaddr'useHardwareLighting', useHardwareLighting)
--		blend(-1)
	end
--]]

	matpop()
end

-- used for drawing text in 3D env
-- aligns to view, pushes lighting state
-- will permute the matrix, better push/pop in the caller
local borderOffsets = {{-1, -1}, {-1, 1}, {1, -1}, {1, 1}}
drawTextWithBorder = |str, color, borderColor, scaleX, scaleY| do
	color ??= colors.white
	borderColor ??= colors.black

	poke(ramaddr'useHardwareLighting', 0)

	for _,ofs in ipairs(borderOffsets) do
		text(str, ofs[1], ofs[2], borderColor, colors.clear, scaleX, scaleY)
	end
	mattrans(0, 0, .01)

	local width = text(str, 0, 0, color, colors.clear, scaleX, scaleY)

	poke(ramaddr'useHardwareLighting', useHardwareLighting)

	return width
end


TextObj = Entity:subclass()
-- TODO font border ... >1bpp then ...
TextObj.canBattle = false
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
	mattrans(x, y, z)

	-- align to camera
	matrot(math.rad(view.angle + 90), 0, 0, 1)
	matrot(-math.rad(view.tiltUpAngle), 1, 0, 0)
	-- move towards camera  abit
	matscale(-1/16, 1/16, 1/16)	-- why -x?
	mattrans(-self.width * .5, -4, 4)

	self.width = drawTextWithBorder(self.text, self.color, self.borderColor)

	matpop()
end

Light = Entity:subclass()
Light.zrange = {.01, 10}
Light.tanHalfFOV = 1 -- math.tan(math.rad(.5 * 90))	-- used for 90 degrees
Light.ambient = {.4, .3, .2}
Light.diffuse = {1,1,1}
Light.specular = {.6, .5, .4, 30}
Light.distAtten = {.7, 0, .01}	-- quadratic attenuation
Light.cosAngleRange = {-2, -1}			-- don't set equal so we don't get divide-by-zero
Light.diffuseNoise = {1, 1}
Light.init = |:, args| do
	Light.super.init(self, args)
	self.zrange = args.zrange
	self.tanHalfFOV = args.tanHalfFOV
	self.ambient = args.ambient
	self.diffuse = args.diffuse
	self.specular = args.specular
	self.distAtten = args.distAtten
	self.cosAngleRange = args.cosAngleRange
	self.diffuseNoise = args.diffuseNoise
end
Light.draw=|:|do
	-- copied from lights.lua cuz that might be too rigid...
	-- TODO update frequency ... 
	-- on same frames, leave the light on for calcs, 
	--  but dont render over it

	local znear, zfar, tanHalfFOV = self.zrange[1], self.zrange[2], self.tanHalfFOV
	matpush(projMatrixIndex)	-- push proj mat
	matpush(viewMatrixIndex)	-- push view mat
	-- set up a torch point light at the player
	-- TODO lightmap block allocation system ...
	for lightIndex=0,self.numSides-1 do
		local lightAddr, lx, ly, lw, lh = newLight()
		-- TODO using mat for our light math causes tri buf flushes and mat dirty bit flags ... meh?

		poke(lightAddr + lightEnabledOffset, 1)	-- light is enabled
		-- subimage/viewport on the lightmap
		pokew(lightAddr + lightRegionOffset, lx)
		pokew(lightAddr + lightRegionOffset+2, ly)
		pokew(lightAddr + lightRegionOffset+4, lw)
		pokew(lightAddr + lightRegionOffset+6, lh)

		matident(projMatrixIndex)
		matfrustum(
			-tanHalfFOV * znear,
			tanHalfFOV * znear,
			-tanHalfFOV * znear,
			tanHalfFOV * znear,
			znear,
			zfar)	-- matfrustum sets projMatrixIndex by default

		matident(viewMatrixIndex)
		self:sideTransform(lightIndex)
		mattrans(-self.pos.x, -self.pos.y, -self.pos.z, viewMatrixIndex)

		memcpy(lightAddr + lightViewMatOffset, ramaddr'viewMat', 64)	-- matrix #1
		memcpy(lightAddr + lightProjMatOffset, ramaddr'projMat', 64)	-- matrix #2

		pokef(lightAddr + lightAmbientColorOffset, self.ambient[1])
		pokef(lightAddr + lightAmbientColorOffset+4, self.ambient[2])
		pokef(lightAddr + lightAmbientColorOffset+8, self.ambient[3])
		local ampl = math.random() * (self.diffuseNoise[2] - self.diffuseNoise[1]) + self.diffuseNoise[1]
		pokef(lightAddr + lightDiffuseColorOffset, self.diffuse[1] * ampl)
		pokef(lightAddr + lightDiffuseColorOffset+4, self.diffuse[2] * ampl)
		pokef(lightAddr + lightDiffuseColorOffset+8, self.diffuse[3] * ampl)
		pokef(lightAddr + lightSpecularColorOffset, self.specular[1])
		pokef(lightAddr + lightSpecularColorOffset+4, self.specular[2])
		pokef(lightAddr + lightSpecularColorOffset+8, self.specular[3])
		pokef(lightAddr + lightSpecularColorOffset+12, self.specular[4])
		pokef(lightAddr + lightDistAttenOffset, self.distAtten[1])
		pokef(lightAddr + lightDistAttenOffset+4, self.distAtten[2])
		pokef(lightAddr + lightDistAttenOffset+8, self.distAtten[3])
		pokef(lightAddr + lightCosAngleRangeOffset, self.cosAngleRange[1])
		pokef(lightAddr + lightCosAngleRangeOffset+4, self.cosAngleRange[2])
	end
	matpop(viewMatrixIndex)	-- pop view mat
	matpop(projMatrixIndex)	-- pop proj mat
end

PointLight = Light:subclass()
PointLight.numSides = 6
PointLight.sideTransform = |:, lightIndex| do
	if lightIndex < 4 then
		matrot(-math.rad(90), 1, 0, 0, viewMatrixIndex)	-- initial view angle is straight down ...
		matrot(-math.rad(lightIndex * 90), 0, 0, 1, viewMatrixIndex)
	elseif lightIndex == 4 then	-- down
		-- init dir is down
	elseif lightIndex == 5 then	-- up
		matrot(-math.rad(180), 1, 0, 0, viewMatrixIndex)
	end
end
