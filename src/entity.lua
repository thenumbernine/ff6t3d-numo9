local class = require 'ext.class'
local vec2 = require 'vec.vec2'
local vec3 = require 'vec.vec3'
local box3 = require 'vec.box3'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local defs = require 'defs'
local dirIndexForName = require 'util'.dirIndexForName
local dirForIndex = require 'util'.dirForIndex
local colors = require 'util'.colors
local drawTextWithBorder = require 'util'.drawTextWithBorder
local animGetFrame = require 'anim'.animGetFrame
local anims = require 'anims'
local fork = require 'util'.fork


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
-- smaller than a full tile but bigger than a half tile i.e. big enough that you can't fit between two other ents that are tile-centered
Entity.bbox = box3({-.3, -.3, 0}, {.3, .3, 1.5})	-- axis-aligned-bounding-box touch
Entity.animSpeed = 6
Entity.walkSpeed = 3.25	-- in tiles-per-second.  3.25 is default for ff6
Entity.billboardPitch = true
Entity.billboardYaw = true
Entity.billboardOfs = vec2()	-- offset in view space to draw sprite from its typical anchor point of bottom-center

Entity.init = |:,args| do
	--[[ ok lets see how well I can do this ...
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
	self.stageBBox = box3(self.bbox)

	-- TODO mins and maxs and bbox as well?
	if args.size then
		self.bbox = box3(vec3(), args.size)
		assert(not args.bbox, "can't init with .bbox and .size")
	elseif args.bbox then
		self.bbox = box3(args.bbox)
	else
		self.bbox = box3(self.bbox)
	end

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
	self.spriteScale = vec2(args.spriteScale or self.spriteScale)
	self.billboardOfs = vec2(args.billboardOfs or self.billboardOfs)
	self.hflip = args.hflip	-- TODO use spriteScale?  spriteScale is for vertexes, hflip is for tile orientation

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

Entity.setPos = |:,pos| self:setPosv((pos.unpack or table.unpack)(pos))

Entity.setPosv = |:,x,y,z|do
	self.lastpos:set(self.pos)
	self.pos:set(x,y,z)

	-- re-determine standPos as whatever is directly under us
	-- This is just for followers mid-jump when you get into a battle, they would otherwise get stuck in the air.
	-- TODO for flying units I'll have to redo calcMovementTiles, and in their case, don't bother with this.
	self.standPos:set(
		math.floor(x),
		math.floor(y),
		math.floor(z))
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

	self:updateStageBBox()
end

-- sets the entity position to the surface position of the voxel
-- assumes ix,iy,iz is integers
-- assumes canStand(ix,iy,iz) is true (otherwise it could get an error from no surface plane...)
-- TODO rename ent.standPos to ent.tilePos and setStandPos to setTilePos
Entity.setStandPos = |:,ix,iy,iz|do
	if not self.stage:canStand(ix,iy,iz) then
		local entIndex = self.stage?.ents?:findi(self)
		print("*** Entity from stage="
			..tostring(self.stage?.name)
			.." index="..tostring(entIndex)
			.." name="..tostring(self.name)
			.." anim="..tostring(self.anim?.name)
			.." tried to setStandPos on a tile that you can't stand: "..table{ix, iy, iz}:mapi(tostring):concat', '.." *** ... reverting to previous standPos "..tostring(self.standPos)
		)
		--print(traceback())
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
	self:setPosv(x,y,z)
end

Entity.look = |:, dirNameDesc| do
	local dirName = compassDirs[dirNameDesc] or dirNameDesc
	assert(dirName, "failed to find dir "..tostring(dirNameDesc))
	self.dirIndex = dirIndexForName![dirName]
end
Entity.lookAt=|:,pos|do
	return self:lookDirv(pos.x - self.pos.x, pos.y - self.pos.y)
end
Entity.lookDir=|:,dir|
	self:lookDirv(dir:unpack())

Entity.lookDirv=|:,x,y|do
	if math.abs(x) < 1e-7 and math.abs(y) < 1e-7 then
		-- this will happen especially when jumping/falling ... just dont change dir
	else
		local angle = math.deg(math.atan2(y, x))
		self.dirIndex = math.floor(angle / 90) & 3
	end
end

Entity.update = |:|do
	if not self.client
	and self.wanderIdle
	then
		self:doWanderIdle()
	end

-- [[ show 2D/3D movement of all ents
if debugDraw2D3D then
	local v = self.pos:clone():floor()
	if v ~= self.debugLastRecordedPos then
		self.debugLastRecordedPos = v
		local c = vec3(self.stage:_3Dto2D(v:unpack()))
		local d = vec3(self.stage:_2Dto3D(c:unpack()))
		print(self.stage.ents:findi(self), self.name, 'pos', v, '3D->2D pos', c, '3D->2D->3D pos', d)
	end
end
--]]
end

--Entity.nextWanderIdleTime = 0
Entity.doWanderIdle=|:|do
	-- TODO move to Entity so NPCs can use this
	local t = time()
	if not self.walkThread
	--and t > self.nextWanderIdleTime
	then
		--self.nextWanderIdleTime = t + 1 + math.random()
		local newDirIndex = math.random(0,3)
		self.dirIndex = newDirIndex
		local newDir = dirForIndex[newDirIndex]
		local nx = self.standPos.x + newDir.x
		local ny = self.standPos.y + newDir.y
		local nz = self.standPos.z + newDir.z
		if self.stage:canWanderOnto(self, nx, ny, nz) then
			self.walkThread = fork(||do
				self:walkAlongPath{self.standPos, vec3(nx, ny, nz)}
				self.walkThread = nil
			end)
		end
	end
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
		local Treasure = require 'entity.treasure'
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
Entity.walkAlongPath = |:, path, seq| do

	-- clone path just in case its holding a vector like an ent's standPos ...
	path = table.mapi(path, |pos| pos:clone())

	local startTime = time()
	local lastSeq = self.seq
	local lastFrame = self.frameIndex
	self.seq = seq or 'walk'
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
		local ifrac = 1 - frac
		index += 1		-- because lua is 1-based

		if index >= #path then break end

		local src = path[index]
		local dst = path[index+1]
		self:lookDirv(dst.x - src.x, dst.y - src.y)
		self.standPos:set(dst:unpack())
--trace('moving from', src, 'to', dst, 'frac', frac, 'lookDir', self.dirIndex)
		self.pos.x = src.x * ifrac + dst.x * frac + .5
		self.pos.y = src.y * ifrac + dst.y * frac + .5
		self.pos.z = src.z * ifrac + dst.z * frac
		self.pos.z = self.stage:getSurfaceZ(self.pos.x, self.pos.y, self.standPos.z)
			or self.pos.z	-- TODO what if getSurfaceZ fails us?
		self:updateStageBBox()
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


-- pal 0x70 is magitek & chocobo, pal 0xb0 is raft
local char1PalIndex = paletteBlobIndexForName!['Characters #1']
local airshipPalIndex = paletteBlobIndexForName!['generated airship']

Entity.vehicleYOfs = {
	0,
	raft = 1,
	airship = 0,
}
Entity.vehicleCharYOfs = {
	-1.5,
	raft = -1,
	chocobo = -.75,
	airship = 0,
}
Entity.chocoboHeadTailOfs = -.5
Entity.draw = |:,client|do
	if self.hidden then return end			-- this is event-script-hidden which means a lot more than just not drawn ...
	if self.invisible then return end		-- and since I have anim==nil as a '?', I'll have .invisible as my 'skip :draw()'
	if self.scriptDeleted then return end
	-- hmmmmm there are script sequences when characters not in the party (i.e. in hidden-army) are in script play
	-- and likewise there are times when characters not-in-the-party , if they were following you , they'd be dragged around with you on-screen
	-- should not-in-party characters be .hidden?  cuz using army.hidden doesn't seem to work ...
	--if self.army and self.army.hidden then return end

	-- this attr is used with monster-script-env's setVis for when an entity is part of a battle but removed from it by some means (sneeze, scripted event, etc)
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
		mattrans(0, 0, 1e-3)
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

	local vehicle = self.vehicle or self.eventVehicle
	local raft = vehicle == 'raft'
	local spriteIndex = self.spriteIndex
	local spriteWidth = self.spriteWidth or 2
	local spriteHeight = self.spriteHeight or 3
	local hflip
	if self.anim then
		local frame
		local seq = self.seq
		if vehicle and not raft then
			if not seq or seq == 'stand' then	-- assuming default is stand...
				seq = 'stand_ride'
			elseif seq == 'walk' then
				seq = 'walk_ride'
			end
		end
		frame, hflip = animGetFrame(self.anim, seq, self.frameIndex, viewRelAngle)
		spriteIndex = frame.spriteIndex
		spriteWidth = frame.spriteWidth
		spriteHeight = frame.spriteHeight
	end
	if self.hflip then hflip = not hflip end
	local billboardOfsX, billboardOfsY = self.billboardOfs.x, self.billboardOfs.y

	local vehicleHideRider
	local vehiclePaletteOffset
	local vehiclePaletteIndex = char1PalIndex
	if vehicle then
		if vehicle == 'magitek' then
			spriteWidth = math.min(spriteWidth, 2)
			spriteHeight = math.min(spriteHeight, 2)
		end
		-- pre-vehicle-draw offset
		mattrans(0, self.vehicleYOfs[vehicle] or self.vehicleYOfs[1] or 0, 1e-2)
		-- post-vehicle-draw-offset
		billboardOfsY += self.vehicleCharYOfs[vehicle] or self.vehicleCharYOfs[1] or 0

		vehiclePaletteOffset = raft
			and 11 << 4
			or 7 << 4
		local anim
		if vehicle == 'airship' then
			vehicleHideRider = true
			if self.stage and self.stage.originalIndex == 1 then
				anim = anims.falcon
				vehiclePaletteOffset = 128
			else
				anim = anims.blackjack
				vehiclePaletteOffset = 0
			end
			vehiclePaletteIndex = airshipPalIndex
		else
			anim = anims[vehicle]
		end

		if anim then
			local frame, vehiclehflip = animGetFrame(anim, self.seq, self.frameIndex, viewRelAngle)
			if frame then
				poke(ramaddr'paletteBlobIndex', vehiclePaletteIndex)
				spr(
					frame.spriteIndex,	-- spriteIndex
					self.spriteScale.x * frame.spriteWidth * .25,	-- screenX
					-self.spriteScale.y * frame.spriteHeight * .5,	-- screenY
					frame.spriteWidth, frame.spriteHeight,				-- tilesWide, tilesHigh
					vehiclehflip and 1 or 0,									-- orientation2D
					-self.spriteScale.x / 16, self.spriteScale.y / 16,	-- scaleX, scaleY
					vehiclePaletteOffset
				)
				poke(ramaddr'paletteBlobIndex', 0)
			end
		end
		-- hide rider of it's a NPC with objSetVehicle to also hide rider
		-- but remember, vehicle is from set-status, and doesn't care about eventVehicle (which is the one that hides the rider)
		-- in terra's flashback, she has hide-rider set (to draw as the magitek-without-rider next to the fake-npc terra) before entering the terra-and-kefka battle,
		-- so if you don't do this then she will be hidden inside her magitek if you don't do this condition:
		if not self.battle and self.vehicleHideRider then
			vehicleHideRider = true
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
				self.spriteScale.x * spriteWidth * .25 + billboardOfsX,
				-self.spriteScale.y * spriteHeight * .5 + billboardOfsY,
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

	-- notice, this is the level sprite used in chocobo stables.
	-- note to self, also use/add the world map sprite.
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
		local frame, vehiclehflip = animGetFrame(anims.chocobo, tail and 'tail_u' or 'head_d', 0, 0)
		if frame then
			-- TODO bob head or something?
			mattrans(0, self.chocoboHeadTailOfs, 2e-2)	-- hmm, z-fighting
			poke(ramaddr'paletteBlobIndex', vehiclePaletteIndex)
			spr(
				frame.spriteIndex,	-- spriteIndex
				self.spriteScale.x * 4 * frame.spriteWidth / 16,	-- screenX, screenY
				-self.spriteScale.y * 8 * frame.spriteHeight / 16,
				frame.spriteWidth, frame.spriteHeight,				-- tilesWide, tilesHigh
				vehiclehflip and 1 or 0,									-- orientation2D
				-self.spriteScale.x / 16, self.spriteScale.y / 16,	-- scaleX, scaleY
				vehiclePaletteOffset
			)
			poke(ramaddr'paletteBlobIndex', 0)
		end
	end

	matpop()
end

Entity.moveToStage = |:, destStage, destStandPos|do
	if self.stage ~= destStage then
		self.stage.ents:removeObject(self)
		destStage.ents:insertUnique(self)
		self.stage = destStage
	end

	-- might complain if it's a bad tile so...
	if destStandPos then
		self.standPos:set(destStandPos:unpack())
		self.pos:set((destStandPos + vec3(.5, .5, 1)):unpack())
	end
	self:setStandPos(self.standPos:unpack())
--trace('relocated ent to stage', destStage.index, 'standPos', self.standPos)

	require 'stages'.refreshClients()
end

Entity.getAffiliation = |:|
	self.affiliation
	or (self.army and self.army.affiliation)
	or (self.client and self.client.affiliation)

Entity.updateStageBBox=|:|do
	self.stageBBox.min.x = self.bbox.min.x + self.pos.x
	self.stageBBox.max.x = self.bbox.max.x + self.pos.x
	self.stageBBox.min.y = self.bbox.min.y + self.pos.y
	self.stageBBox.max.y = self.bbox.max.y + self.pos.y
	self.stageBBox.min.z = self.bbox.min.z + self.pos.z
	self.stageBBox.max.z = self.bbox.max.z + self.pos.z
end

return Entity
