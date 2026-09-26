local class = require 'ext.class'
local vec2 = require 'vec.vec2'
local vec3 = require 'vec.vec3'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local modelMatrixIndex = require 'numo9.matstack'.modelMatrixIndex
local viewMatrixIndex = require 'numo9.matstack'.viewMatrixIndex
local projMatrixIndex = require 'numo9.matstack'.projMatrixIndex
local Lights = require 'numo9.lights'
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local defs = require 'defs'
local dirIndexForName = require 'util'.dirIndexForName
local dirForIndex = require 'util'.dirForIndex
local colors = require 'util'.colors
local animGetFrame = require 'anim'.animGetFrame
local anims = require 'anims'


local compassDirs = {
	E = 'right',
	N = 'up',
	W = 'left',
	S = 'down',
}


-- TODO does Entity need all this? like chargeTime, level, etc?
-- maybe move that to BattleEnt?
local Entity = class()

Entity.name = 'Entity'
Entity.spriteScale = vec2(1,1)
Entity.size = vec3(1,1,2)	-- integer size for axis-aligned-bounding-box touch
Entity.animSpeed = 6
Entity.walkSpeed = 3.25	-- in tiles-per-second.  3.25 is default for ff6
Entity.billboardPitch = true
Entity.billboardYaw = true

Entity.init = |:,args| do

	-- [[ ok lets see how well I can do this ...
	-- this saves a traceback of where every field value was written
	local private = {}
	local where = {}
	local oldmt = getmetatable(self)
	local newmt = {
		private = private,
		where = where,
		__index = |t,k|do
			local v = private[k]
			if v ~= nil then return v end
			if type(oldmt) == 'table' then
				return oldmt.__index[k]
			elseif type(oldmt) == 'function' then
				return oldmt.__index(t,k)
			else
				assert.eq(oldmt, nil)
			end
		end,
		__newindex = |t,k,v|do
			private[k] = v
			where[k] = traceback()
		end,
	}
	setmetatable(self, newmt)
	--]]

	if args.client then
		args.client:addEnt(self)
	end
	self.affiliation = args.affiliation

	self.stage = args!.stage
	self.stage.ents:insert(self)
	self.dirIndex = args.dirIndex or dirIndexForName.down
	self.pos = vec3()
	self.vel = vec3()	-- so far only used for jumping/falling
	self.lastpos = vec3()	-- not used?
	self.standPos = vec3()	-- contains integer position of the block we're standing on.  it could be floor(pos.z), it could be floor(pos.z-1)
	self.lastStandPos = vec3()
	self.size = vec3(args.size or self.size)
	if args.pos then
		self:setPos(args.pos)
	elseif args.standPos then
		self:setStandPos(args.standPos:unpack())
	else
		error("Entity:init needs either .pos or .standPos")
	end

	-- allow args to override self, which could have been set from job
	self.anim = args.anim or self.anim
	self.solid = args.solid
	self.hidden = args.hidden
	self.scriptDeleted = args.scriptDeleted
	self.npcFlag = args.npcFlag	-- used by autogen game
	self.animSpeed = args.animSpeed or self.animSpeed
	self.spriteIndex = args.spriteIndex or self.spriteIndex
	self.spriteWidth = args.spriteWidth or self.spriteWidth
	self.spriteHeight = args.spriteHeight or self.spriteHeight
	self.palette = args.palette or self.palette
	self.paletteOffset = args.paletteOffset or self.paletteOffset
	if args.spriteScale then
		self.spriteScale = vec2(args.spriteScale)
	end

	self.billboardYaw = args.billboardYaw or self.billboardYaw
	self.billboardPitch = args.billboardPitch or self.billboardPitch
	self.angleYaw = args.angleYaw
	self.anglePitch = args.anglePitch

	-- this is the status vehicle, i.e. 'magitek' for the vanilla-ff6's 'magitek'-flag
	-- but since this is a variable, meh, why not allow chocobos in battle, like in FFT?
	self.vehicle = args.vehicle

	-- this is the npc / event-script vehicle, which can be chocobo/magitek/raft
	self.eventVehicle = args.eventVehicle
	self.vehicleHideRider = args.vehicleHideRider

	self.walkSpeed = args.walkSpeed
	self.wanderIdle = args.wanderIdle

	self.name = args.name or self.name

	self.seq = args.seq
	self.frameIndex = args.frameIndex

	-- dialog? interact? exclusive for now
	self.say = args.say
	self.onAct = args.onAct
end

Entity.delete = |:|do
	-- TODO remove from client during removeMe phase?
	-- remove from client while we're here?
	if self.client then
		self.client:removeEnt(self)
	end
	-- remove from army too? hmm...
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
	if not self.noGravity then
		while self.standPos.z > 0 do
			local blockType = self.stage:getBlockType(self.standPos:unpack())
			if not blockType
			or not blockType.solid
			or blockType.cantStand
			then
				-- TODO use canStand / setStandPos instead
				self.standPos.z -= 1
			else
				break
			end
		end
	end

	-- TODO use canStand / setStandPos instead
	if self.stage:getBlockType(self.standPos:unpack()).empty then
		self.standPos.z -= 1
	end
end

-- sets the entity position to the surface position of the voxel
-- assumes ix,iy,iz is integers
-- assumes canStand(ix,iy,iz) is true (otherwise it could get an error from no surface plane...)
-- TODO rename ent.standPos to ent.tilePos and setStandPos to setTilePos
Entity.setStandPos = |:,ix,iy,iz|do
	if not self.stage:canStand(ix,iy,iz) then
		trace("*** "..tostring(self.name).." tried to setStandPos on a tile that you can't stand", ix, iy, iz, "*** ... reverting to previous standPos", self.standPos)
		return
	end

	local x = ix + .5
	local y = iy + .5
	local z = self.stage:getSurfaceZ(x,y,iz)
	if not z then
--print("*** "..tostring(self.name).." tile has no z even though it is canStand ***", x,y,z)
		return
	end

	self.lastStandPos:set(self.standPos)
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
	dead = not not dead
	self.dead = dead
	self.hp = dead and 0 or self:stat'hpMax'
	self.canBattle = not dead	-- can trigger a battle
	self:setSolid(not dead)

	if dead then
		--[[ drop our stuff if we're the last of our army to die?
		-- TODO nah instead drop treasure any time a guy crystalizes
		local lastToDie = true
		for _,ent in ipairs(self.army.ents) do
			if ent and ent ~= self and not ent.dead then
				lastToDie = false
				break
			end
		end
		local Treasure = require 'treasure'
		local t = Treasure{
			standPos = self.standPos,
		}
		if lastToDie then
			t.gold = self.client.gold
			self.client.gold = 0
		end
		for _,equip in ipairs(self.equipFields) do
			local item = self[equip]
			if item then
				self.client:removeItem(item)
				t:addItem(item)
			end
		end
		if lastToDie then
			for i=#self.client.items,1,-1 do
				local item = self.client.items[i]
				self.client:removeItem(item)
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

	local Battle = require 'battle'	-- only for Battle.battles

	local newStandPos = (self.standPos + dirForIndex[dirIndex]):floor()
	for _,battle in ipairs(Battle.battles) do
		if battle.bbox:contains(newStandPos) then
			return
		end
	end
	newStandPos:clamp(self.stage.bbox)

	-- TODO how to determine 'canStand' for 'walk' ...
	if not self.stage:canStand(newStandPos:unpack()) then return end

	if self.stage:hasBlockingEntAtStandPos(self, newStandPos:unpack()) then
		return
	end

	self:setStandPos(newStandPos:unpack())
	self.dirIndex = dirIndex
	return true
end

-- blocks, walks the entity to x,y,z, optionally setting final dirIndex
Entity.walkTo = |:, x,y,z,finalDir| do
	local dst = vec3(x,y,z)
	-- flood fill until we get from standPos to dest
	local path = self.stage:calcPath{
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

TODO this is called by objMove, and objMove needs collision objects to call their own :touch when they run into client-ents / characters
	but this is also used by battle for pathfinding I think.
--]]
Entity.walkAlongPath = |:, path| do

	-- clone path just in case its holding a vector like an ent's standPos ...
	path = table.mapi(path, |pos| pos:clone())

	local startTime = time()
	local lastSeq = self.seq
	local lastFrame = self.frameIndex
	self.seq = 'walk'
	self.frameIndex = nil

	local lastTime = startTime
	local elapsed = 0
	yield()
	while true do
		local t = time()
		local dt = t - lastTime
		elapsed += self.walkSpeed * dt
-- TODO entity walk speed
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
		self.pos.x = src.x + delta.x * frac + .5
		self.pos.y = src.y + delta.y * frac + .5
		self.pos.z = src.z + delta.z * frac
		self.pos.z = self.stage:getSurfaceZ(self.pos.x, self.pos.y, self.standPos.z)
			or self.pos.z	-- TODO what if getSurfaceZ fails us?
		yield()
		lastTime = t
	end

	self.seq = lastSeq
	self.frameIndex = lastFrame
	self:setStandPos(table.last(path):unpack())
end

-- 'durationInFrames' is in animation-frames
-- 'animFPS' is animation-framerate, default 6 fps
Entity.runAnim = |:, seq, durationInFrames, animFPS| do
	if not self.anim then return end 	-- sleep at least?
	local anim = self.anim
	local startTime = time()
	local lastSeq = self.seq
	local lastFrame = self.frameIndex
	self.seq = seq
	-- what animation framerate? 6fps
	animFPS = animFPS or 10
	if not durationInFrames then
		durationInFrames = #(anim.seqs[seq] or anim.seq0)
	end
	-- [[ hmm will this run in realtime i.e. 60fps?
	for animFrameIndex=0,durationInFrames-1 do
		local animFrameIndex = animFrameIndex
		self.frameIndex = animFrameIndex
		for videoFrame=0,animFPS-1 do
			coroutine.yield()
		end
	end
	--]]
	--[[ otherwise...
	while true do
		local t = time()
		local elapsed = t - startTime
		local frameIndex = math.floor(elapsed * 6)

		if frameIndex > #(anim.seqs[seq] or anim.seq0) then break end
		self.frameIndex = frameIndex
		coroutine.yield()
	end
	--]]
	self.seq = lastSeq
	self.frameIndex = lastFrame
end


local vehiclePalette = paletteBlobIndexForName!['Characters #1']
Entity.draw = |:,client|do
	if self.hidden then return end
	if self.scriptDeleted then return end
	-- hmmmmm there are script sequences when characters not in the party (i.e. in hidden-army) are in script play
	-- and likewise there are times when characters not-in-the-party , if they were following you , they'd be dragged around with you on-screen
	-- should not-in-party characters be .hidden?  cuz using army.hidden doesn't seem to work ...
	--if self.army and self.army.hidden then return end

	-- this attr is used with monster-script's setVis for when an entity is part of a battle but removed from it by some means (sneeze, scripted event, etc)
	if self.battle and self:hasAttribute'RemovedFromBattle' then return end

	local view = client.view

--[[ TODO debugging, or merge this with battle stuff?
if self.showTiles then
	blend(1)	-- average
	--blend(5)	-- average with constant color
	for _,tile in ipairs(self.showTiles) do
		local x,y,z = tile:unpack()
		client.hiliteTileSurface(client.stage, x,y,z)
	end
	blend(-1)
end
--]]

	local x,y,z = self.pos:unpack()

	matpush()
	mattrans(x, y, z)
	if self.doesZoom then
		matscale(view.spriteZoomScale, view.spriteZoomScale, view.spriteZoomScale)
	end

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

	local angleYaw = self.angleYaw
	if self.billboardYaw then
		angleYaw = (angleYaw or 0) + view.angle + 90	-- or should 90 be the default?
	end
	if angleYaw then
		matrot(math.rad(angleYaw), 0, 0, 1)
	end

	local anglePitch = self.anglePitch
	if self.billboardPitch then
		anglePitch = (anglePitch or 0) - view.tiltUpAngle
	end
	local radAnglePitch
	if anglePitch then
		radAnglePitch = math.rad(anglePitch)
		matrot(radAnglePitch, 1, 0, 0)
	end
	--[[ nah this makes top-down vanilla mode look ugly
	-- and it makes rotating camera look like the billboard is always off-center
	if self.billboardPitch then
		-- will this help with heads in walls due to camera tilt?
		-- TODO base this on the view.tiltUpAngle
		mattrans(0, .3, .5)
		-- tiltUpAngle == 90 <-> mattrans(0, 0, .5)
		-- tiltUpAngle == 0 <-> mattrans(0, -.5, 0)
		-- tiltUpAngle between <-> mattrans(0, cos(pitch), .5 * (1 - sin(pitch)))
		--local cospitch = math.cos(radAnglePitch)
		--local sinpitch = math.sin(radAnglePitch)
		--mattrans(0, -.5 * sinpitch, .5 * cospitch)
	end
	--]]

	local viewRelAngle = 90 * (self.dirIndex + 2) - view.angle

	local spriteIndex = self.spriteIndex
	local spriteWidth = self.spriteWidth or 2
	local spriteHeight = self.spriteHeight or 3
	local hflip
	if self.anim then
		local frame
		frame, hflip = animGetFrame(self.anim, self.seq, self.frameIndex, viewRelAngle)
		spriteIndex = frame.spriteIndex
		spriteWidth = frame.spriteWidth
		spriteHeight = frame.spriteHeight
	end

	local vehicleHideRider
	local vehiclePaletteOffset
	local vehicle = self.vehicle or self.eventVehicle
	if vehicle then
		-- TODO maybe
		-- override char's seq to be riding the magitek ... but only to override stand or walk?
		-- we still want other anims to do their thing?
		-- but we will still have to clip them all?
		spriteWidth = math.min(spriteWidth, 2)
		spriteHeight = math.min(spriteHeight, 2)

		vehiclePaletteOffset = vehicle == 'raft'
			and 11 << 4	-- TODO raft looks off
			or 7 << 4
		local anim = anims[vehicle] -- TODO warn if missing?
		if anim then
			local frame, hflip = animGetFrame(anim, self.seq, self.frameIndex, viewRelAngle)
			if frame then
				poke(ramaddr'paletteBlobIndex', vehiclePalette)
				spr(
					frame.spriteIndex,	-- spriteIndex
					self.spriteScale.x * 4 * frame.spriteWidth / 16,	-- screenX, screenY
					-self.spriteScale.y * 8 * frame.spriteHeight / 16,
					frame.spriteWidth, frame.spriteHeight,				-- tilesWide, tilesHigh
					hflip and 1 or 0,									-- orientation2D
					-self.spriteScale.x / 16, self.spriteScale.y / 16,	-- scaleX, scaleY
					vehiclePaletteOffset
				)
				poke(ramaddr'paletteBlobIndex', 0)
			end
		end
		mattrans(0, -1.5, 1e-3)
		-- hide rider of it's a NPC with objSetVehicle to also hide rider
		-- but remember, vehicle is from set-status, and doesn't care about eventVehicle (which is the one that hides the rider)
		-- in terra's flashback, she has hide-rider set (to draw as the magitek-without-rider next to the fake-npc terra) before entering the terra-and-kefka battle,
		-- so if you don't do this then she will be hidden inside her magitek if you don't do this condition:
		if not self.battle then
			vehicleHideRider = self.vehicleHideRider
		end
	end

	if spriteIndex then
		if not vehicleHideRider then
			poke(ramaddr'paletteBlobIndex', self.palette or 0)
			-- left should be left
			-- but because i flipped the coordinate system from left-hand to right-hand
			-- now everything is mirrored
			-- so to get left, we have to apply mirror to what is normal left
			spr(spriteIndex,
				self.spriteScale.x * 4 * spriteWidth / 16,
				-self.spriteScale.y * 8 * spriteHeight / 16,
				spriteWidth, spriteHeight,
				hflip and 1 or 0,
				-self.spriteScale.x / 16, self.spriteScale.y / 16,
				self.paletteOffset
			)
			poke(ramaddr'paletteBlobIndex', 0)
		end
	elseif self.voxelIndex then
		matpush()
		mattrans(-.5, -.5, 0)
		--matscale(1/32768, 1/32768, 1/32768)
		poke(ramaddr'paletteBlobIndex', self.palette or 0)
		drawvoxel(self.voxelIndex, self.sheetIndex or 0, self.paletteOffset or 0)
		poke(ramaddr'paletteBlobIndex', 0)
		matpop()
	else
		-- let me know something is there ...
		matpush()
		matscale(1/16, 1/16, 1/16)
		mattrans(-4, -12)
		drawTextWithBorder'?'
		matpop()
	end

	if vehicle == 'chocobo'
	and (
		-- TODO which will it be ...
		(viewRelAngle >= -45 and viewRelAngle <= 45)
		or (viewRelAngle >= 180-45 and viewRelAngle <= 180+45)
		or (viewRelAngle >= 360-45 and viewRelAngle <= 360+45)
	)
	then
		-- head vs tail?
		local tail = viewRelAngle >= 180-45 and viewRelAngle <= 180+45
		local frame, hflip = animGetFrame(anims.chocobo, tail and 'tail_u' or 'head_d', 0, 0)
		if frame then
			-- TODO bob head or something?
			mattrans(0, .5, 1e-3)
			poke(ramaddr'paletteBlobIndex', vehiclePalette)
			spr(
				frame.spriteIndex,	-- spriteIndex
				self.spriteScale.x * 4 * frame.spriteWidth / 16,	-- screenX, screenY
				-self.spriteScale.y * 8 * frame.spriteHeight / 16,
				frame.spriteWidth, frame.spriteHeight,				-- tilesWide, tilesHigh
				hflip and 1 or 0,									-- orientation2D
				-self.spriteScale.x / 16, self.spriteScale.y / 16,	-- scaleX, scaleY
				vehiclePaletteOffset
			)
			poke(ramaddr'paletteBlobIndex', 0)
		end
	end

	matpop()
end

Entity.moveToStage = |:, destStage, destStandPos|do
	self.stage.ents:removeObject(self)
	destStage.ents:insertUnique(self)
	self.stage = destStage
	-- might complain if it's a bad tile so...
	if destStandPos then
		self.standPos:set(destStandPos:unpack())
		self.pos:set((destStandPos + vec3(.5, .5, 1)):unpack())
	end
	self:setStandPos(self.standPos:unpack())
--trace('relocated ent to stage', destStage.index, 'standPos', self.standPos)
end

Entity.getAffiliation = |:|
	self.affiliation
	or (self.army and self.army.affiliation)
	or (self.client and self.client.affiliation)

-- used for drawing text in 3D env
-- aligns to view, pushes lighting state
-- will permute the matrix, better push/pop in the caller
local borderOffsets = {{-1, -1}, {-1, 1}, {1, -1}, {1, 1}}
drawTextWithBorder = |str, color, borderColor, scaleX, scaleY| do
	color = color or colors.white
	borderColor = borderColor or colors.black

	local pushHD2DFlags = peek(ramaddr'HD2DFlags')
	poke(ramaddr'HD2DFlags', 0)

	for _,ofs in ipairs(borderOffsets) do
		text(str, ofs[1], ofs[2], borderColor, colors.clear, scaleX, scaleY)
	end
	mattrans(0, 0, .01)

	local width = text(str, 0, 0, color, colors.clear, scaleX, scaleY)

	poke(ramaddr'HD2DFlags', pushHD2DFlags)

	return width
end


TextObj = Entity:subclass()
-- TODO font border ... >1bpp then ...
TextObj.canBattle = false
TextObj.width = 0
TextObj.init = |:, args| do
	-- call super or nah, too bloated?
	self.stage = args!.stage
	self.stage.ents:insert(self)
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
	matscale(view.spriteZoomScale, view.spriteZoomScale, view.spriteZoomScale)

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
Light.numSides = 1		-- default just the one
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
	-- set up a torch point light at the client
	-- TODO lightmap block allocation system ...
	for lightIndex=0,self.numSides-1 do
		local lightAddr, lx, ly, lw, lh = Lights:new()
		if lightAddr then
			-- TODO using mat for our light math causes tri buf flushes and mat dirty bit flags ... meh?

			poke(lightAddr + Lights.lightEnabledOffset, 0xff)	-- light is enabled for depth-write and for surface-calculations
			-- subimage/viewport on the lightmap
			pokew(lightAddr + Lights.lightRegionOffset, lx)
			pokew(lightAddr + Lights.lightRegionOffset+2, ly)
			pokew(lightAddr + Lights.lightRegionOffset+4, lw)
			pokew(lightAddr + Lights.lightRegionOffset+6, lh)

			matident(projMatrixIndex)
			matfrustum(
				-tanHalfFOV * znear,
				tanHalfFOV * znear,
				-tanHalfFOV * znear,
				tanHalfFOV * znear,
				znear,
				zfar)	-- matfrustum sets projMatrixIndex by default

			matident(viewMatrixIndex)
			if self.sideTransform then
				self:sideTransform(lightIndex)
			end
			mattrans(-self.pos.x, -self.pos.y, -self.pos.z, viewMatrixIndex)

			memcpy(lightAddr + Lights.lightViewMatOffset, ramaddr'viewMat', 64)	-- matrix #1
			memcpy(lightAddr + Lights.lightProjMatOffset, ramaddr'projMat', 64)	-- matrix #2

			pokef(lightAddr + Lights.lightAmbientColorOffset, self.ambient[1])
			pokef(lightAddr + Lights.lightAmbientColorOffset+4, self.ambient[2])
			pokef(lightAddr + Lights.lightAmbientColorOffset+8, self.ambient[3])
			local ampl = math.random() * (self.diffuseNoise[2] - self.diffuseNoise[1]) + self.diffuseNoise[1]
			pokef(lightAddr + Lights.lightDiffuseColorOffset, self.diffuse[1] * ampl)
			pokef(lightAddr + Lights.lightDiffuseColorOffset+4, self.diffuse[2] * ampl)
			pokef(lightAddr + Lights.lightDiffuseColorOffset+8, self.diffuse[3] * ampl)
			pokef(lightAddr + Lights.lightSpecularColorOffset, self.specular[1])
			pokef(lightAddr + Lights.lightSpecularColorOffset+4, self.specular[2])
			pokef(lightAddr + Lights.lightSpecularColorOffset+8, self.specular[3])
			pokef(lightAddr + Lights.lightSpecularColorOffset+12, self.specular[4])
			pokef(lightAddr + Lights.lightDistAttenOffset, self.distAtten[1])
			pokef(lightAddr + Lights.lightDistAttenOffset+4, self.distAtten[2])
			pokef(lightAddr + Lights.lightDistAttenOffset+8, self.distAtten[3])
			pokef(lightAddr + Lights.lightCosAngleRangeOffset, self.cosAngleRange[1])
			pokef(lightAddr + Lights.lightCosAngleRangeOffset+4, self.cosAngleRange[2])
		end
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

--- NARSHE STUFF:

NarsheDoor = Entity:subclass()
NarsheDoor.name = 'NarsheDoor'
NarsheDoor.noGravity = true
NarsheDoor.solid = false
NarsheDoor.canBattle = false
NarsheDoor.billboardPitch = false
NarsheDoor.billboardYaw = false
NarsheDoor.spriteIndex = 0xa | (10 << 10)	-- Narshe tile sheet
NarsheDoor.spriteWidth = 2
NarsheDoor.spriteHeight = 4
NarsheDoor.palette = paletteBlobIndexForName!['Narshe']
NarsheDoor.anglePitch = -90	-- rotate up off the ground
NarsheDoor.touch = |:,who|do
	-- only operate on human players
	local client = who.client
	if not client then return end
	local Client = require 'client'
	if not Client:isa(client) then return end

	self:delete()
end


ChimneySmoke = Entity:subclass()
ChimneySmoke.name = 'ChimneySmoke'
ChimneySmoke.noGravity = true
ChimneySmoke.solid = false
ChimneySmoke.canBattle = false
ChimneySmoke.anim = anims.ChimneySmoke
ChimneySmoke.palette = paletteBlobIndexForName!['Narshe Animations']
ChimneySmoke.animSpeed = 12

-- separate draw cuz its a fixed alignment
-- TODO ... hmm ... how to let others use this ... hmm
ChimneySmoke.draw = |:, client|do
	local view = client.view

	local x,y,z = self.pos:unpack()
	local frame = animGetFrame(self.anim, self.seq, self.frameIndex, 0, self.animSpeed)
	local spriteWidth = frame.spriteWidth
	local spriteHeight = frame.spriteHeight

	blend(1)

	matpush()
	-- sprite is 12 x 4 sprite-tiles = 6 x 2 map-tiles in size
	-- so offset by half to get it to center on chimney correctly
	mattrans(x + spriteWidth/4, y + .5, z + spriteHeight/4)
	matrot(-.5 * math.pi, 1, 0, 0)

	poke(ramaddr'paletteBlobIndex', self.palette or 0)

	spr(frame.spriteIndex,
		self.spriteScale.x * 4 * spriteWidth / 16,
		-self.spriteScale.y * 8 * spriteHeight / 16,
		spriteWidth, spriteHeight,
		1,	-- orientation==1 <=> hflip
		-self.spriteScale.x / 16, self.spriteScale.y / 16
	)

	-- TODO maybe don't "shut down" state,
	-- because if the next object has matching state
	-- (and if I created them in seqence then this is more often than not)
	-- then there will be less state transitions
	poke(ramaddr'paletteBlobIndex', 0)

	-- TODO same for blend
	blend(0xff)	-- none

	matpop()
end


PipeSteam = Entity:subclass()
PipeSteam.name = 'PipeSteam'
PipeSteam.noGravity = true
PipeSteam.solid = false
PipeSteam.canBattle = false
PipeSteam.anim = anims.PipeSteam
PipeSteam.animSpeed = 12
PipeSteam.palette = paletteBlobIndexForName!['Narshe Animations']

MineGears = Entity:subclass()
MineGears.name = 'MineGears'
MineGears.noGravity = true
MineGears.solid = false
MineGears.canBattle = false
MineGears.anim = anims.MineGears
MineGears.animSpeed = 12
MineGears.palette = paletteBlobIndexForName!['Narshe Animations']
MineGears.anglePitch = -90
MineGears.billboardPitch = false
MineGears.billboardYaw = false

NarsheWindmill = Entity:subclass()
NarsheWindmill.name = 'NarsheWindmill'
NarsheWindmill.noGravity = true
NarsheWindmill.solid = false
NarsheWindmill.canBattle = false
NarsheWindmill.anim = anims.NarsheWindmill
NarsheWindmill.animSpeed = 12
NarsheWindmill.palette = paletteBlobIndexForName!['Narshe Animations']
NarsheWindmill.anglePitch = -90
NarsheWindmill.billboardPitch = false
NarsheWindmill.billboardYaw = false

NarsheMinesTorch = Entity:subclass()
NarsheMinesTorch.name = 'NarsheMinesTorch'
NarsheMinesTorch.noGravity = true
NarsheMinesTorch.solid = false
NarsheMinesTorch.canBattle = false
NarsheMinesTorch.anim = anims.NarsheMinesTorch
NarsheMinesTorch.animSpeed = 12
NarsheMinesTorch.palette = paletteBlobIndexForName!['Narshe Mines']

NarsheMinesLamp = Entity:subclass()
NarsheMinesLamp.name = 'NarsheMinesLamp'
NarsheMinesLamp.noGravity = true
NarsheMinesLamp.solid = false
NarsheMinesLamp.canBattle = false
NarsheMinesLamp.anim = anims.NarsheMinesLamp
NarsheMinesLamp.animSpeed = 12
NarsheMinesLamp.palette = paletteBlobIndexForName!['Narshe Mines']



TouchTrigger = Entity:subclass()
TouchTrigger.name = 'TouchTrigger'
TouchTrigger.noGravity = true
TouchTrigger.solid = false
TouchTrigger.canBattle = false
TouchTrigger.init = |:,args|do
	TouchTrigger.super.init(self, args)
	self.onPlayerTouch = args!.onPlayerTouch
	self.once = args.once	-- once means remove this once its touched
end
TouchTrigger.touch = |:,who|do
	-- only operate on human players
	local client = who.client
	if not client then return end
	local Client = require 'client'
	if not Client:isa(client) then return end

--	if who.standPos == who.lastStandPos then return end

	if self!:onPlayerTouch(who) == false then
		-- if callback returns false explicitly then dont remove even if .once is set
		return
	end

	if self.once then
		self:delete()
	end
end
-- TODO this is debugging...
TouchTrigger.draw=|:,client|do
	matpush()
	mattrans(self.pos.x, self.pos.y, self.pos.z - .45)	-- cuz its at .5 already?
	matscale(self.size:unpack())
	drawvoxel(
		(2 << 10)	-- mesh #2 = quad
		| 18,		-- 8x8 tile (18,0) = 16x16 tile (9,0)
		8			-- sheetIndex
	)
	matpop()
end

Entrance = Entity:subclass()
Entrance.name = 'Entrance'
Entrance.init = |:,args|do
	Entrance.super.init(self, args)
	if args.destStageIndex then
		self.destStageIndex = args.destStageIndex
	elseif args.destStage then
		local stageIndexForName = require 'stages'.stageIndexForName
		self.destStageIndex = stageIndexForName[args.destStage]
		if not self.destStageIndex then
			print(("!!! WARNING !!! destStage %q does not exist -- removing entrance"):format(args.destStage))
			self:delete()
			return
		end
	else
		error("Entrance needs either destStage or destStageIndex")
	end
	self.destPos = args!.destPos:clone()
	self.viewAngle = args.viewAngle
	self.turnDirIndex = args.turnDirIndex
	self.offsetDest = args.offsetDest	-- set to let touching bbox entrances offset into the destination
end
Entrance.solid = false
Entrance.canBattle = false

--Entrance.draw = || nil
-- TODO debugging...
Entrance.draw = TouchTrigger.draw

-- how about .touch instead?
Entrance.touch = |:,who|do
	-- only operate on human players
	local army = who.army
	if not army then return end
	local client = who.client
	if not client then return end
	local Client = require 'client'
	if not Client:isa(client) then return end

--	if who.standPos == who.lastStandPos then return end

	local destPos = self!.destPos
	if self.offsetDest then destPos += who.standPos - self.standPos end

	local view = client.view

	-- TODO don't do client in loadStage, since thats a server-only function
	local loadStage = require 'stages'.loadStage
	local newStage = loadStage(self.destStageIndex)

	-- move the army to the new stage
	-- this will check if army is the client's main .army
	-- and if so call client:refreshStage
	army:moveToStage(newStage, destPos)

	if self.turnDirIndex then
		army:turnView(self.turnDirIndex)
	elseif self.viewAngle then
		view.angle = self.viewAngle
		view.destAngle = self.viewAngle
	end
end

return Entity
