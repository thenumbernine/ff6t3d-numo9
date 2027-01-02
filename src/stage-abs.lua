--[[
Stage, but just the functions that are a subset of numo9 and rua, so that I can use this both in ff6t3d/src/stage.lua and in ff6t3d/scripts/build-stages.rua

I could just stick to src/stage.lua, and just instanciate all of numo9 within scripts/build-stages.rua, but then I'd have to lots of rerouting of blobs and env-requires...
--]]

-- numo9-only requires:
local class = require 'ext.class'
local vec3 = require 'vec.vec3'
local voxelPlanes = require 'voxelplanes'
local voxelmapIndexForName = require 'blobs'.voxelmapIndexForName

local blockTypes = {
	[0xffffffff] = {
		empty = true,
	},
	wall = {
		solid = true,
	},
	treeTop = {
		solid = true,
		cantStand = true,
	},
}

local StageAbs = class()

StageAbs.blockTypes = blockTypes

StageAbs.init=|:,args|do
	args = args or {}

	self._2Dto3D_regions = args._2Dto3D_regions	-- table of {srcx,srcy, dstx,dsty, w,h, dstz}

	-- separated for AutogenStage's sake
	self:initData(args)
end

StageAbs.initData = |:, args|do
	self.voxelmap = args.voxelmap 	-- voxelmap index
end

-- implement these, numo9 as vget/vset, build-stages as vector indexing
StageAbs.vget = |:, ...| error'not implemented'
StageAbs.vset = |:, ...| error'not implemented'

-- TODO defaults for oob blocks?
-- accepts floats (vget casts to int)
StageAbs.getBlock = |:, x, y, z| do
	local block = z < 0 and 0 or self:vget(x, y, z)

	-- TODO subclass and put in that function
	-- these are based on sheet 29 <-> for the world stages only
	if (
		self.voxelmap >= voxelmapIndexForName['World of Balance Cube Side 1']
		and self.voxelmap <= voxelmapIndexForName['World of Balance Cube South Pole']
	)
	or self.voxelmap == voxelmapIndexForName!["World of Balance FlatWorld"]
	then
		local tile = block & 0x3ff
		-- forests:
		if tile == 0xda
		or tile == 0xdc
		or tile == 0xde
		or tile == 0x11a
		or tile == 0x11c
		or tile == 0x11e
		or tile == 0x15a
		or tile == 0x15c
		or tile == 0x15e
		-- trees
		or tile == 0xd2 or tile == 0xd4 or tile == 0xd6 or tile == 0xd8
		or tile == 0x112 or tile == 0x114 or tile == 0x116 or tile == 0x118
		or tile == 0x156 or tile == 0x158
		-- caves:
		or tile == 0x102
		or tile == 0x106
		-- towns and castles:
		or tile == 0xca
		or tile == 0xcc
		or tile == 0x10c
		or tile == 0x10a
		or tile == 0xce
		or tile == 0xd0
		or tile == 0x10e
		or tile == 0x110
		or tile == 0x144
		or tile == 0x146
		or tile == 0x184
		or tile == 0x186
		or tile == 0x24e
		or tile == 0x250
		or tile == 0x28e
		or tile == 0x290
		-- transparent billboard towns and castles
		or tile == 0x344 or tile == 0x346 or tile == 0x348 or tile == 0x34a
		or tile == 0x384 or tile == 0x386 or tile == 0x388 or tile == 0x38a
		or tile == 0x3c6 or tile == 0x3c8 or tile == 0x3ca
		then
			-- allow traversal into them so you can enter the stage
			return 0xffffffff
		end
	elseif self.voxelmap == voxelmapIndexForName.Narshe then
		-- NARSHE
		local tile = block & 0x3ff
		-- door:
		if tile == 0xa
		or tile == 0x4a
		then
			return 0xffffffff
		end
	elseif self.voxelmap == voxelmapIndexForName['South Figaro'] then
		-- SOUTH FIGARO
		local tile = block & 0x3ff			-- 10 bits
		local mesh = (block >> 10) & 0x7ff	-- 11 bits
		-- door:
		if tile == 0x308
		or tile == 0x2c8
		-- fence
		or mesh == 50
		or mesh == 10
		-- sign
		or mesh == 2
		then
			return 0xffffffff
		end
	end

	return block
end

-- TODO defaults for oob blocks?
--[[
TODO TODO TODO
This is going to change per tilesheet
and that will change per stage
--]]
StageAbs.getBlockType = |:, x, y, z| do
	local block = self:getBlock(x, y, z)
	if block & 0x3ffffff == 0x84e 	-- mesh & tex = billboard quad tree top (sheet 9)
	or block & 0x3ffffff == 0x3c4e	-- mesh & tex = plus-quad tree top (sheet 9)
	then
		return blockTypes.treeTop
	end

	return blockTypes[block] or blockTypes.wall
end

local defaultPlane = {n=vec3(0,0,-1), negDist=-.5}	-- wait this is for an empty voxel ... shouldn't it be n=(0,0,1) ?
local defaultPlanes = table{defaultPlane}:rep(4)

-- accepts floats but casts to ints
-- returns the 4 planes associated with each tile's quadrants
-- and the scaleX flag for flipping normals
StageAbs.getBlockSurfaceQuadrantPlanes = |:, x, y ,z|do
	local block = self:getBlock(x, y, z)
	local blockType = blockTypes[block] or blockTypes.wall
	if not blockType.solid then
		return false	-- 'false' means 'empty'
	end
	local meshIndex = (block >> 10) & 0x7ff	-- 11 bits
	local rotZ = (block >> 26) & 3
	local rotY = (block >> 28) & 3
	local rotX = (block >> 30) & 1
	local scaleX = (block >> 31) & 1
	if rotX ~= 0 or rotY ~= 0 then
		return defaultPlanes, scaleX, rotZ
	else
		return voxelPlanes[meshIndex], scaleX, rotZ
	end
end

-- expects floats. uses them to determine surface quadrant and which plane to use
-- returns the `a b c d` coeffs of the plane stored in voxelPlanes associated with this block.
-- also rotates the normal according to the voxel orientation
-- if the block is not solid or has no plane then returns nothing.
-- if the block is solid with no plane found, or if the block has been rotated on its Y or X axis, returns `0 0 1 -1/2` corresponding with the z+ plane of a [-.5, .5]^3 cube.
StageAbs.getBlockSurfacePlane = |:, x, y, z| do
	local ps, scaleX, rotZ = self:getBlockSurfaceQuadrantPlanes(x,y,z)
	if ps == false then return end	-- 'false' means 'empty'
	if ps == nil then
		-- ... then voxelPlanes[meshIndex] is nil... so just use default for now...
		ps = defaultPlanes
	end

	-- pick plane per side based on what quadrant were in
	local ix = math.floor(x)
	local iy = math.floor(y)
	local fx = x - (ix + .5)
	local fy = y - (iy + .5)
	local p
	if fy > -fx then
		if fy < fx then
			p = ps[1]
		else -- fy > fx
			p = ps[2]
		end
	else	-- fy <= -fx
		if fy > fx then
			p = ps[3]
		else	-- fy < fx
			p = ps[4]
		end
	end
	if p == false then return end	-- 'false' means 'empty'

	local nx, ny, nz = p.n:unpack()
	if scaleX == 1 then nx = -nx end
	for i=0,rotZ-1 do
		nx, ny = -ny, nx
	end
	return nx, ny, nz, p.negDist
end

-- expects integers
StageAbs.canStand=|:, x,y,z| do
	--[[ for z<0, we still have to test for blocks above ...
	if not self.bbox:contains(x,y,z) then return z == -1 end
	--]]
	-- [[
	if x < 0 or x >= self.size.x
	or y < 0 or y >= self.size.y
	then
		return z == -1
	end
	if z >= self.size.x then return end
	--]]

	local blockType = self:getBlockType(x,y,z)

	-- out of bounds?
	if not blockType then return end

	if not blockType.solid then return end
	if blockType.cantStand then return end

	-- if pos's voxel has a plane ...
	-- TODO there's now 4 planes, and the build-voxelplanes.rua can output nils if there's no vtxs in a quadrant... maybe I shouldn't? So far no nils...
	local a,b,c,d = self:getBlockSurfacePlane(x,y,z)
	if not a then return end

	-- then if the block above us is solid then this is no good
	local blockAbove = self:getBlockType(x, y, z+1)
	if blockAbove and blockAbove.solid then return false end

	return true
end

-- used for mixing in the src/stage voxelmaps with the src/ff6/autogen-stage's

-- offset xy for initialization, and then lookup z
-- used for initializing objs & map transitions
-- TODO if I ever do override _2Dto3D and use separate partitions instead of a single translation, I should replace all this with instead a _3Dto2D inverse-function
-- 'z' is the initial 'z' ... now it's just 0 i think
--  and regions 7th var holds the destination z ...
StageAbs._2Dto3D_xy = |:, x, y, z|do
	if self._2Dto3D_regions then
		for _,region in ipairs(self._2Dto3D_regions) do
			if x >= region[1] and x < region[1] + region[5]
			and y >= region[2] and y < region[2] + region[6]
			then
				return
					x - region[1] + region[3],
					y - region[2] + region[4],
					z + region[7]
			end
		end
	end
	return x, y, z
end

-- assign this field to _2Dto3D_z when using 3D stages
-- lookup z alone
-- used for movement of objs within the map
-- y is already flipped by the tilemap region size (in ff6/autogen-aux.lua)
-- z0 == 0 for pos=
-- z0 == -1 for standPos=
--
-- standPos's are -1 for tilemaps (NPC, Treasure) ... (cuz they have no voxels)
-- 	but need to be 0 for the world voxelmap
-- pos's are 0 for tilemaps (Door, TouchTrigger)
--  but need to be 1 for world voxelmap
-- notice, this works, but i'm working on automation
StageAbs._2Dto3D_z = |:, x, y, z3d, z2d|do
	z2d = z2d or z3d
	if x >= 0 and x < self.size.x
	and y >= 0 and y < self.size.y then
		-- trace up, not down, so i can use z=0 as the hint for the default
		for z=z3d,self.size.z-1 do
			if self:canStand(x,y,z) then
				-- offset by the initially-passed 0-for-pos, -1-for-standPos
				if z2d == -1 then
					return x, y, z
				else
					return x, y, z + 1.001
				end
			end
		end
	end
	return x, y, z3d
end

StageAbs._2Dto3D = |:, x, y, z| do
	local x2d, y2d, z2d = self:_2Dto3D_xy(x, y, z)
	return self:_2Dto3D_z(x2d, y2d, z2d, z)
end

StageAbs._3Dto2D_xy = |:, x, y, z|do
	if self._2Dto3D_regions then
		for _,region in ipairs(self._2Dto3D_regions) do
			if x >= region[3] and x < region[3] + region[5]
			and y >= region[4] and y < region[4] + region[6]
			then
				return x - region[3] + region[1], y - region[4] + region[2], z
			end
		end
	end
	return x, y, z
end
-- this is going to make assumptions
-- first that it is for pos, and therefore z=0 (instead of standPos z=-1)
StageAbs._3Dto2D = |:, x, y, z|do
	x, y, z = self:_3Dto2D_xy(x, y, z)
	return x, y, 0
end

return StageAbs
