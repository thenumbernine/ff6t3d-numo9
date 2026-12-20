local range = require 'ext.range'
local class = require 'ext.class'
local vec2 = require 'vec.vec2'
local vec3 = require 'vec.vec3'
local box3 = require 'vec.box3'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local voxelmapIndexForName = require 'blobs'.voxelmapIndexForName
local voxelPlanes = require 'voxelplanes'
local Army = require 'army'
local Battle = require 'battle'
local ClientAbs = require 'clientabs'
local Monster = require 'entity.monster'
local dirForIndex = require 'util'.dirForIndex
local colors = require 'util'.colors
local monsterStats = require 'monsterstats'.monsterStats
local Light = require 'entity.light'
local anims = require 'anims'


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

local Stage = class()

Stage.useSunlight = true

Stage.init = |:, args|do
	args = args or {}
	self.index = args!.index 	-- stage index, used for saving
	self.name = args.name	-- debugging?

	self.onload = args.onload

	-- vanilla ff6, won't be there in hand-made voxelmaps
	-- save before initData()
	self.originalName = args.originalName
	self.originalIndex = args.originalIndex

	self._2Dto3D_regions = args._2Dto3D_regions	-- table of {srcx,srcy, dstx,dsty, w,h}
	-- saving for our 2d/3d crap
	self.autogenPalette = args.autogenPalette
	self.autogenPaletteOffset = args.autogenPaletteOffset
	self.autogenSize = args.autogenSize and vec2(args.autogenSize) or nil

	-- gamestate setMap if these are set then set the view props (for indoors esp)
	self.viewDistBase = args.viewDistBase
	self.viewAltBase = args.viewAltBase

	-- load voxel vs tilemap data
	self:initData(args)

	self.bbox = box3(vec3(0,0,0), self.size-1)	-- TODO this is only for floor()'d coordinates, not float ones
	self.palette = args.palette or paletteBlobIndexForName!['generic']
	self.paletteOffset = args.paletteOffset

	self.ents = table(args.ents)

	-- TODO just copy all args?
	self.onClientExitBorder = args.onClientExitBorder
	self.exitBorderDestStageIndex = args.exitBorderDestStageIndex
	self.exitBorderDestPos = args.exitBorderDestPos
	self.onExitTurnDirIndex = args.onExitTurnDirIndex
	self.onClientStep = args.onClientStep

	-- copy these so client can get them in its :refreshStage()
	self.useSunlight = args.useSunlight
	self.useTorch = args.useTorch
	self.drawBackground = args.drawBackground
	self.voxelmapCullSideFlags = args.voxelmapCullSideFlags
end
-- put here so subclass can ignore it
Stage.initData = |:, args|do
	self.voxelmap = args.voxelmap 	-- voxelmap index
	local addr = blobaddr('voxelmap', self.voxelmap)
	self.size = vec3(peekl(addr),peekl(addr+4),peekl(addr+8)):map(|x| tonumber(x))

	self.sheet = args.sheet or sheetBlobIndexForName!['generic']

	-- track which clienst are using this stage
	self.clients = {}
end


-- TODO defaults for oob blocks?
-- accepts floats (vget casts to int)
Stage.getBlock = |:, x, y, z| do
	local block = z < 0 and 0 or vget(self.voxelmap, x, y, z)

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
	end

	return block
end

-- TODO defaults for oob blocks?
--[[
TODO TODO TODO
This is going to change per tilesheet
and that will change per stage
--]]
Stage.getBlockType = |:, x, y, z| do
	local block = self:getBlock(x, y, z)
	if block & 0x3ffffff == 0x84e 	-- mesh & tex = billboard quad tree top (sheet 9)
	or block & 0x3ffffff == 0x3c4e	-- mesh & tex = plus-quad tree top (sheet 9)
	then
		return blockTypes.treeTop
	end

	return blockTypes[block] or blockTypes.wall
end

local defaultPlane = {n=vec3(0,0,-1), negDist=-.5}
local defaultPlanes = table{defaultPlane}:rep(4)

-- accepts floats but casts to ints
-- returns the 4 planes associated with each tile's quadrants
-- and the scaleX flag for flipping normals
Stage.getBlockSurfaceQuadrantPlanes = |:, x, y ,z|do
	local block = self:getBlock(x, y, z)
	local blockType = blockTypes[block] or blockTypes.wall
	if not blockType.solid then
		return false	-- 'false' means 'empty'
	end
	local meshIndex = (block >> 10) & 0xffff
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
Stage.getBlockSurfacePlane = |:, x, y, z| do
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

-- returns an integer 0-n for our map position, or nil for out of bounds positions
Stage.ravelIndex=|:,x,y,z| do
	x = math.floor(x)
	y = math.floor(y)
	z = math.floor(z)
	if x < 0 or x >= self.size.x
	or y < 0 or y >= self.size.y
	or z < 0 or z >= self.size.z
	then
		return
	end
	return x + self.size.x * (y + self.size.y * z)
end

Stage.unravelIndex=|:,posIndex|do
	posIndex = math.floor(posIndex)
	if posIndex < 0 or posIndex >= self.size:product() then return end
	local x = posIndex % self.size.x
	posIndex -= x
	posIndex /= self.size.x
	local y = posIndex % self.size.y
	posIndex -= y
	posIndex /= self.size.y
	local z = posIndex
	return x, y, z
end

-- expects floor()'d input pos
Stage.floodFillTiles=|:, pos, bbox|do
	pos = pos:clone()
	local positions = table{pos}
	local posIndex = self:ravelIndex(pos:unpack())
	if not posIndex then return positions end	-- oob = no tiles

	bbox = box3(bbox):clamp(self.bbox)
	local allpositionset = table()
	allpositionset[posIndex] = true
	while #positions > 0 do
		local srcpos = positions:remove(1)
		-- TODO here include jumping (climbing) etc movements
		for dirIndex=0,3 do
			local newpos = srcpos + dirForIndex[dirIndex]
			if newpos.z == -1 or bbox:contains(newpos) then
				if self:canStand(newpos:unpack()) then
					if not allpositionset[self:ravelIndex(newpos:unpack())]
					then
						positions:insert(newpos)
						allpositionset[self:ravelIndex(newpos:unpack())] = true
					end
				end
			end
		end
	end
	return allpositionset:keys():mapi(|posIndex| vec3(self:unravelIndex(posIndex)))
end

-- TODO also build walk/jump map?  for battle move pathfinding later
Stage.buildCanStands=|:|do
	local canStands = table()
	local zmax = self.size.z
	if 0 ~= peek(ramaddr'voxelmapCullSideFlags') & 0x10 then
		-- occlude top side ...
		zmax -= 1
	end
	for k=0,zmax-1 do
		for j=0,self.size.y-1 do
			for i=0,self.size.x-1 do
				local b = self:getBlock(i,j,k)
				if self:canStand(i,j,k) then
					canStands:insert(vec3(i,j,k))
				end
			end
		end
	end
	trace('got', #canStands, 'canStands')
	assert.gt(#canStands, 0, "TODO nowhere to stand, it'll crash")
	return canStands
end

--[[
Stage.buildHistogram=|:|do
	local histogram = {}
	for k=0,self.size.z-1 do
		for j=0,self.size.y-1 do
			for i=0,self.size.x-1 do
				local b = self:getBlock(i,j,k)
				histogram[b] = (histogram[b] or 0) + 1
			end
		end
	end
	trace('histogram:')
	for _,k in ipairs(table.keys(histogram):sort()) do
		trace(' '..('0x%08x'):format(k)..' has '..histogram[k])
	end
end
--]]

-- expects integers
Stage.canStand=|:, x,y,z| do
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

Stage.hasBlockingEntAtStandPos = |:, movingEnt, x,y,z| do
	local x = math.floor(x)
	local y = math.floor(y)
	local z = math.floor(z)

	for _,ent in ipairs(self.ents) do
		if not ent.removeMe
		and not ent.hidden
		and not ent.scriptDeleted
		and ent.solid
		then
			if ent.stageBBox.min.x <= x+1
			and x <= ent.stageBBox.max.x
			and ent.stageBBox.min.y <= y+1
			and y <= ent.stageBBox.max.y
			and ent.stageBBox.min.z <= z+1
			and z <= ent.stageBBox.max.z
			-- if the solid ent is a friendly then it wont block you
			-- so only if it either has no army, or if its army is unfriendly
			--  then it blocks, and we bail out of tests.
			and not (ent.army and ent.army:isFriends(movingEnt.army))
			then
				return true
			end
		end
	end

	return false
end

Stage.canWanderOnto = |:, e, x, y, z|
	self:canStand(x, y, z)
	-- and no solid ents at the position to block you
	and not self:hasBlockingEntAtStandPos(e, x, y, z)

--[[
x is float
y is float
z will be clamped to int to determine which tile to lookup
the z plane on top of that tile is returned
if the tile has no plane ...
... should I return the z- plane?
... should I return nothing?

NOTICE the z plane *can* (and for [-.5, .5]^3 solid cubes, *will*)
 push up into the next block.
--]]
Stage.getSurfaceZ=|:,x,y,z|do
	local iz = math.floor(z)
	if z < 0 then return 0 end
	if z >= self.size.z then return end
	if x < 0 or x >= self.size.x then return end
	if y < 0 or y >= self.size.y then return end
	local ix = math.floor(x)
	local iy = math.floor(y)
	local a,b,c,d = self:getBlockSurfacePlane(x,y,z)
	if not a then return end
	local fx = x - (ix + .5)
	local fy = y - (iy + .5)
	local fz = -(a * fx + b * fy + d) / c
	local z = fz + (iz + .5)
	return z
end

--[[
calcs the walking path in tiles from 'from' to 'to'
used with Entity:walkAlongPath
You must guarnatee that args.from and args.to are stage:canStand()-able or no promises this wont deadlock.

args:
	from = initial stand pos
	to = final stand pos

returns vec3 list from 'from' to 'to', including 'from' and 'to'
--]]
Stage.calcPath = |:, args| do
	local from = args!.from:clone()
	local to = args!.to:clone()

	if not self:canStand(to:unpack()) then
		error("tried to calcPath to a tile that you can't stand on")
	end

	local firstTile = {
		pos = from:clone(),
		path = table{from:clone()},
	}

	local oldTiles = table()
	local lastNewTiles = table()
	lastNewTiles:insert(firstTile)

	while #lastNewTiles > 0 do
		local newTiles = table()
		for _,tile in ipairs(lastNewTiles) do
			for dirIndex=0,3 do
				local dir = dirForIndex[dirIndex]
				local x = tile.pos.x + dir.x
				local y = tile.pos.y + dir.y

				-- how far to vertical move walk?
				for z=math.max(-1, tile.pos.z-1),math.min(self.size.z-1, tile.pos.z+1) do
					if self:canStand(x,y,z) then
						local nexttile = {
							pos = vec3(x,y,z),
							path = table(tile!.path),
						}
						nexttile.path:insert(nexttile.pos:clone())

						if nexttile.pos == to then
							return nexttile.path
						end


						local compareTiles = |a,b| a.pos == b.pos

						if not oldTiles:find(nexttile, compareTiles)
						and not lastNewTiles:find(nexttile, compareTiles)
						and not newTiles:find(nexttile, compareTiles)
						then
							newTiles:insert(nexttile)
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

	-- exhausted all tiles and couldn't find a path
end

-- if you want to flip the world on its side ...
-- TODO this proly goes in its own include file

-- (also in numo9/blob/voxelmap.lua tho its not used there)
-- orientation rotations for the upper 6 rotation bits of the voxel
-- indexed[orientation+1][axis+1][angle in 90 degree increments +1] = 0-based orientation
-- the first 3 axis are for rotations, and have 3 entries for each 90 degree rotation
-- the second 3 are for scales, and have 1 entry for the scale in the x, y, and z direction.
local orientationRotations = {
	{{16, 10, 26},{4, 8, 12},{1, 2, 3},{32},{34},{40}},
	{{13, 9, 5},{17, 11, 27},{2, 3, 0},{35},{33},{41}},
	{{24, 8, 18},{14, 10, 6},{3, 0, 1},{34},{32},{42}},
	{{7, 11, 15},{25, 9, 19},{0, 1, 2},{33},{35},{43}},
	{{17, 14, 25},{8, 12, 0},{5, 6, 7},{44},{46},{36}},
	{{1, 13, 9},{18, 15, 26},{6, 7, 4},{47},{45},{37}},
	{{27, 12, 19},{2, 14, 10},{7, 4, 5},{46},{44},{38}},
	{{11, 15, 3},{24, 13, 16},{4, 5, 6},{45},{47},{39}},
	{{18, 2, 24},{12, 0, 4},{9, 10, 11},{40},{42},{32}},
	{{5, 1, 13},{19, 3, 25},{10, 11, 8},{43},{41},{33}},
	{{26, 0, 16},{6, 2, 14},{11, 8, 9},{42},{40},{34}},
	{{15, 3, 7},{27, 1, 17},{8, 9, 10},{41},{43},{35}},
	{{19, 6, 27},{0, 4, 8},{13, 14, 15},{36},{38},{44}},
	{{9, 5, 1},{16, 7, 24},{14, 15, 12},{39},{37},{45}},
	{{25, 4, 17},{10, 6, 2},{15, 12, 13},{38},{36},{46}},
	{{3, 7, 11},{26, 5, 18},{12, 13, 14},{37},{39},{47}},
	{{10, 26, 0},{7, 24, 13},{17, 18, 19},{48},{50},{56}},
	{{14, 25, 4},{11, 27, 1},{18, 19, 16},{51},{49},{57}},
	{{2, 24, 8},{15, 26, 5},{19, 16, 17},{50},{48},{58}},
	{{6, 27, 12},{3, 25, 9},{16, 17, 18},{49},{51},{59}},
	{{11, 15, 3},{24, 13, 16},{4, 5, 6},{45},{47},{39}},
	{{17, 14, 25},{8, 12, 0},{5, 6, 7},{44},{46},{36}},
	{{1, 13, 9},{18, 15, 26},{6, 7, 4},{47},{45},{37}},
	{{27, 12, 19},{2, 14, 10},{7, 4, 5},{46},{44},{38}},
	{{8, 18, 2},{13, 16, 7},{25, 26, 27},{56},{58},{48}},
	{{4, 17, 14},{9, 19, 3},{26, 27, 24},{59},{57},{49}},
	{{0, 16, 10},{5, 18, 15},{27, 24, 25},{58},{56},{50}},
	{{12, 19, 6},{1, 17, 11},{24, 25, 26},{57},{59},{51}},
	{{9, 5, 1},{16, 7, 24},{14, 15, 12},{39},{37},{45}},
	{{25, 4, 17},{10, 6, 2},{15, 12, 13},{38},{36},{46}},
	{{3, 7, 11},{26, 5, 18},{12, 13, 14},{37},{39},{47}},
	{{19, 6, 27},{0, 4, 8},{13, 14, 15},{36},{38},{44}},
	{{48, 42, 58},{36, 40, 44},{33, 34, 35},{0},{2},{8}},
	{{45, 41, 37},{49, 43, 59},{34, 35, 32},{3},{1},{9}},
	{{56, 40, 50},{46, 42, 38},{35, 32, 33},{2},{0},{10}},
	{{39, 43, 47},{57, 41, 51},{32, 33, 34},{1},{3},{11}},
	{{49, 46, 57},{40, 44, 32},{37, 38, 39},{12},{14},{4}},
	{{33, 45, 41},{50, 47, 58},{38, 39, 36},{15},{13},{5}},
	{{59, 44, 51},{34, 46, 42},{39, 36, 37},{14},{12},{6}},
	{{43, 47, 35},{56, 45, 48},{36, 37, 38},{13},{15},{7}},
	{{50, 34, 56},{44, 32, 36},{41, 42, 43},{8},{10},{0}},
	{{37, 33, 45},{51, 35, 57},{42, 43, 40},{11},{9},{1}},
	{{58, 32, 48},{38, 34, 46},{43, 40, 41},{10},{8},{2}},
	{{47, 35, 39},{59, 33, 49},{40, 41, 42},{9},{11},{3}},
	{{51, 38, 59},{32, 36, 40},{45, 46, 47},{4},{6},{12}},
	{{41, 37, 33},{48, 39, 56},{46, 47, 44},{7},{5},{13}},
	{{57, 36, 49},{42, 38, 34},{47, 44, 45},{6},{4},{14}},
	{{35, 39, 43},{58, 37, 50},{44, 45, 46},{5},{7},{15}},
	{{42, 58, 32},{39, 56, 45},{49, 50, 51},{16},{18},{24}},
	{{46, 57, 36},{43, 59, 33},{50, 51, 48},{19},{17},{25}},
	{{34, 56, 40},{47, 58, 37},{51, 48, 49},{18},{16},{26}},
	{{38, 59, 44},{35, 57, 41},{48, 49, 50},{17},{19},{27}},
	{{43, 47, 35},{56, 45, 48},{36, 37, 38},{13},{15},{7}},
	{{49, 46, 57},{40, 44, 32},{37, 38, 39},{12},{14},{4}},
	{{33, 45, 41},{50, 47, 58},{38, 39, 36},{15},{13},{5}},
	{{59, 44, 51},{34, 46, 42},{39, 36, 37},{14},{12},{6}},
	{{40, 50, 34},{45, 48, 39},{57, 58, 59},{24},{26},{16}},
	{{36, 49, 46},{41, 51, 35},{58, 59, 56},{27},{25},{17}},
	{{32, 48, 42},{37, 50, 47},{59, 56, 57},{26},{24},{18}},
	{{44, 51, 38},{33, 49, 43},{56, 57, 58},{25},{27},{19}},
	{{41, 37, 33},{48, 39, 56},{46, 47, 44},{7},{5},{13}},
	{{57, 36, 49},{42, 38, 34},{47, 44, 45},{6},{4},{14}},
	{{35, 39, 43},{58, 37, 50},{44, 45, 46},{5},{7},{15}},
	{{51, 38, 59},{32, 36, 40},{45, 46, 47},{4},{6},{12}},
}

local specialOrientation = table{20, 21, 22, 23, 28, 29, 30, 31, 52, 53, 54, 55, 60, 61, 62, 63}:mapi(|i| (true, i)):setmetatable(nil)

-- vox = voxelmap int32, axis = 012 xyz
local voxelRotate = |vox, axis, amount| do
	if vox == 0xffffffff then return vox end
	amount = amount or 1
	local orientation = (vox >> 26) & 0x1f
	if specialOrientation[orientation] then return vox end
	orientation = orientationRotations![orientation+1]![axis+1]![amount]
	return (vox & ((1 << 26) - 1)) | (orientation << 26)
end

Stage.rotateVoxelsZ = |:, amount|do
	local size = self.size
	assert.eq(size.x, size.y, "you can't rotate on z axis unless size x and y match")
	for k=0,size.x-1 do
		for i1=0,math.ceil(size.x/2)-1 do
			for j1=0,math.ceil(size.y/2)-1 do
				local i2, j2 = size.x-1-j1, i1
				local i3, j3 = size.x-1-j2, i2
				local i4, j4 = size.x-1-j3, i3
				local v1 = vget(self.voxelmap, i1, j1, k)
				local v2 = vget(self.voxelmap, i2, j2, k)
				local v3 = vget(self.voxelmap, i3, j3, k)
				local v4 = vget(self.voxelmap, i4, j4, k)
				vset(self.voxelmap, i1, j1, k, voxelRotate(v4, 2, amount))
				vset(self.voxelmap, i2, j2, k, voxelRotate(v1, 2, amount))
				vset(self.voxelmap, i3, j3, k, voxelRotate(v2, 2, amount))
				vset(self.voxelmap, i4, j4, k, voxelRotate(v3, 2, amount))
			end
		end
	end
end

Stage.rotateVoxelsX = |:, amount|do
	local size = self.size
	assert.eq(size.y, size.z, "you can't rotate on x axis unless size y and z match")
	for i=0,size.x-1 do
		for j1=0,math.ceil(size.y/2)-1 do
			for k1=0,math.ceil(size.z/2)-1 do
				local j2, k2 = size.y-1-k1, j1
				local j3, k3 = size.y-1-k2, j2
				local j4, k4 = size.y-1-k3, j3
				local v1 = vget(self.voxelmap, i, j1, k1)
				local v2 = vget(self.voxelmap, i, j2, k2)
				local v3 = vget(self.voxelmap, i, j3, k3)
				local v4 = vget(self.voxelmap, i, j4, k4)
				vset(self.voxelmap, i, j1, k1, voxelRotate(v4, 0, amount))
				vset(self.voxelmap, i, j2, k2, voxelRotate(v1, 0, amount))
				vset(self.voxelmap, i, j3, k3, voxelRotate(v2, 0, amount))
				vset(self.voxelmap, i, j4, k4, voxelRotate(v3, 0, amount))
			end
		end
	end
end




-- returns all ents whose .stageBBox touches (x,y,z)..+1
-- TODO cache ents per tile? cache only tiles used?
-- TODO include tile+- 1 for non-cube voxels?
Stage.entsAtPos=|:,x,y,z|do
	local x = math.floor(x)
	local y = math.floor(y)
	local z = math.floor(z)
	local t = table()
	for _,e in ipairs(self.ents) do
		if not e.removeMe then
			if e.stageBBox.min.x <= x+1
			and x <= e.stageBBox.max.x
			and e.stageBBox.min.y <= y+1
			and y <= e.stageBBox.max.y
			and e.stageBBox.min.z <= z+1
			and z <= e.stageBBox.max.z
			then
				t:insert(e)
			end
		end
	end
	return t
end

-- returns all ents whose .standPos is (x,y,z)
-- expects ints
Stage.entsAtStandPos=|:,x,y,z|do
	local t = table()
	for _,e in ipairs(self.ents) do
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

Stage.entsAtPositions=|:,positions|do
	local es = table()
	for _,pos in ipairs(positions) do
		es:append(self:entsAtPos(pos:unpack()))
	end
	return es
end

-- not used atm
Stage.entsWithinRadius=|:, pos, radius|do
	assert(pos)
	assert(radius)
	local mins = (pos - radius):clamp(stage.bbox)
	local maxs = (pos + radius):clamp(stage.bbox)

	local closeEnts = table()
	for x=mins.x,maxs.x do
		for y=mins.y,maxs.y do
			for z=mins.z,maxs.z do
				closeEnts:append(self:entsAtPos(x,y,z))
			end
		end
	end
	return closeEnts
end

--[==[ TODO harvest its guts for the battle movement stuff
-- 		so battle movement ldoesnt let you wlak OOB
-- TODO this versus calcMovementTiles' paths-per-tile ... hmm
-- also TODO this doesn't use standPos yet
Stage.pathSearchToPoint=|:,args|do
	local stage = self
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


Stage.onClientExitBorder = |:,ent| do
	local army = ent!.army
	local client = army!.client

	if not (self.exitBorderDestStageIndex or self.exitBorderDestPos) then return end
	if not (self.exitBorderDestStageIndex and self.exitBorderDestPos) then
trace('standPos', ent.standPos, "got one of exitBorderDestStageIndex or exitBorderDestPos but without both")
		return
	end

trace('standPos', ent.standPos, 'leaving to world map')

	local loadStage = require 'stages'.loadStage
	army:moveToStage(
		loadStage(self.exitBorderDestStageIndex),
		self.exitBorderDestPos
	)

	if self.onExitTurnDirIndex then
		army:turnView(self.onExitTurnDirIndex)
	end
end

Stage.onClientStep = nil -- |:,ent| do end	-- nothing by default

--[[
similar to stage world map on client step ...
static and helper
maybe make it .client since its stage object needs to be derived...
args:
	client
	monsters = table of names of monsters
	expGiven = fwded to battle
	jpGiven = fwded to battle
	allies (optional) = allies
	isVeldt
--]]
Stage.placeMonstersAndFightClient = |args|do
	local client = args!.client
	local leader = client.army.leader
	-- in ff6 playthrough cutscenes, client.stage has precedence
	local stage = client.stage or leader.stage

	if not stage.canStands then
		stage.canStands = stage:buildCanStands()
	end

	local monsterArmy = Army{
		affiliation = 'evil',
		client = ClientAbs(),	-- dummy client for enemies
	}

	local battleBox = box3(
		(leader.standPos - Battle.radius):floor(),
		(leader.standPos + Battle.radius):floor()
	)

	print('starting battle with: {'..table(args.monsters):mapi(|m| m.name or '(no name)'):concat', '..'}')

	local canStands = stage.canStands
	:filteri(|canStand|
		((canStand - leader.standPos):lInfLength() <= 5)
	)

	-- [[ range oob? add floor
	for y=battleBox.min.y,battleBox.max.y do
		for x=battleBox.min.x,battleBox.max.x do
			if x < 0 or x >= stage.size.x
			or y < 0 or y >= stage.size.y
			then
				canStands:insert(vec3(x,y,-1))
			end
		end
	end
	--]]

	local allyArmy
	local monsterIndexes = table()	-- for setGauLeapFlags

	local s = ''
	local sep = ''
	for _,team in ipairs{'monsters', 'allies'} do
		local monsterArgTable = args[team]
		if monsterArgTable and #monsterArgTable > 0 then
			local army
			if team == 'monsters' then
				army = monsterArmy
			else
				--if args.allies and #args.allies > 0 then
				army = allyArmy ??:= Army{
					affiliation = 'good',
					client = ClientAbs(),
				}
			end

			for j,stat in ipairs(monsterArgTable) do
				if type(stat) ~= 'table' then
					stat = monsterStats![stat]
				end
				monsterIndexes:insert(stat.monsterIndex)
				stat = table.union(
					{},
					stat,
					{
						stage = stage,
						standPos = canStands:pickRandom(),
						dirIndex = math.random(0, 3),
						army = army,
					}
				)
				-- add this monster
				local e = Monster(stat)
				-- TODO monster jobs
				-- until then, just clear the anim to use the spriteIndex
				e.anim = stat.anim
				if not battleBox:contains(e.standPos) then
					battleBox:stretch(e.standPos)
				end
			end
		end
	end

	local battleArmies = table()
	battleArmies:insert(client.army)
	if #monsterArmy.ents > 0 then battleArmies:insert(monsterArmy) end
	if allyArmy and #allyArmy.ents > 0 then battleArmies:insert(allyArmy) end

	if #monsterArmy.ents == 0 then
		print('!!! WARNING !!! Stage.placeMonstersAndFightClient, monsterArmy got 0 ents!')
	end

	-- [[ force only our new monters into our battle
	local battle = Battle{
		stage = stage,
		bbox = battleBox,
		armies = battleArmies,
		-- TODO determine this in Battle based on winners and loser?
		expGiven = args.expGiven,
		jpGiven = args.jpGiven,
	}

	--[[
	isVeldt:
	if this is set then a battle needs some special things on ending:
	When the monsters all die, battleEvent 27 is run, which adds character 11 (Gau) to the battle and dialogs "Uwaoo~!!".
		... but I don't see how things go further.

	Gau is represented by monster #370
	- monster 370 is the only monster in formation 502...
		... so when battles finish, it is as if they switch over to battle 502 (maybe?).
	- monster 370 is also the only entry in battle-character-set #10.
		- it has a single character with graphic=11 (Gau) with monster 370 (Gau's monster-AI tied to battleEvent in Veldt)
		... so it it as if they switch the battle-chars to 10
		... and formation 458 runs battle-chars 10
		... but formation 458 already has a monster in it: monster 332 in spot #2 ... the dirt dragon ... weird ...
		(does anyone ever use formation 458?)
		- it is used by event-battle-options #88, which is never used.
		- it is used by a random-battle in map #157 ... which has random-battles disabled.
	Monster 370 has a react-AI, if you used Dried Meat on it:
	- if you've not got Gau then run battleEvent 13 for Gau's intro.
	- if you hit Gau then run battleEvent 28 and he runs off
	- act-AI, Gau calls 'addGauToParty'.  unconditionally.
	This must skip adding Gau if you haven't got him yet (battle flag 105 is clear)
	--]]
	if args.isVeldt then
		local gameState = require 'ff6.gamestate'
		if not gameState.eventFlagGet(763) then	-- Gau not available ... this gets set when Gau returns

			-- called below or by Gau's "Leap"
			battle.setGauLeapFlags = |:|do
				for _,i in ipairs(monsterIndexes) do
					gameState.gauLeapFlag[i] = true
				end
			end

			-- TODO only set this up if Gau is on the veldt
			local oldCheckEndBattle = battle.checkEndBattle
			battle.checkEndBattle = |:|do
				if self.hasAddedGau then return end

				-- wait til its over and intercept the end signal
				-- (this call will also give exp, so don't do it more than once... vanilla game did it never mind you)
				if not oldCheckEndBattle(self) then return end

				-- only do this once (then properly end)
				self.hasAddedGau = true

				-- add gau.
				-- just happens to be battleCharSet 10
				local gauArmy = Army{
					affiliation = 'good',
					client = ClientAbs(),
				}
				local battleChar = require 'ff6.monster-formations'.battleChars[11].chars[1]
				local charStats = require 'ff6.charstats'.characterStats[1+battleChar.graphics]?.name
				local gauArgs = table.union(
					{},
					monsterStats[1+battleChar.monster],
					{
						name = charStats.name,
						formationPlace = 0,
						stage = stage,
						standPos = canStands:pickRandom(),
						dirIndex = math.random(0,3),
						army = gauArmy,
					}
				)
				-- undo the monster stuff
				gauArgs.spriteIndex = nil
				gauArgs.spriteWidth = nil
				gauArgs.spriteHeight = nil
				gauArgs.spriteScale = {1,1}
				local palIndex = require 'ff6.charstats'.characterPaletteIndexes[1+battleChar.graphics]
				gauArgs.palette = paletteBlobIndexForName!['Characters #1'] + (palIndex >> 4)
				gauArgs.paletteOffset = (palIndex & 0xf) << 4

				local gau = Monster(gauArgs)
				gau.anim = anims[1+battleChar.graphics]

				battle.ents:insert(gau)
				battle.armies:insert(gauArmy)

				gau:beginBattle(battle)
				gauArmy:beginBattle(battle)
			end
		end
	end

	return battle, monsterArmy
end

-- static helper
Stage.battleAgainstFormation = |client, formationIndex, isVeldt|do
	-- this creates and returns the args that get passed to Stage.placeMonstersAndFightClient
	-- formationIndex is 0-based
	--local getFormationMonsters = require 'monsterstats'.getFormationMonsters
	--local battleArgs = getFormationMonsters(formationIndex)
	--local getFormationMonsters=|formationIndex|do
	-- formations is 1-based
	local formations = require 'ff6.monster-formations'.formations

	local battleArgs = {}
	if formationIndex >= #formations then
		print'formationIndex is OOB'
	else
		local formation = formations![1+formationIndex]

		--battleArgs.monsterIntro = formation.intro
		battleArgs.noNormal = formation.noNormal
		battleArgs.noBack = formation.noBack
		battleArgs.noPincer = formation.noPincer
		battleArgs.noSide = formation.noSide
		battleArgs.noFanFare = formation.noFanFare
		battleArgs.noJokerDoom = formation.noJokerDoom
		battleArgs.noLeap = formation.noLeap

		battleArgs.cantRun = formation.cantRun
		--battleArgs.notOnVeldt = formation.notOnVeldt
		battleArgs.noPreEmptiveAttack = formation.noPreEmptiveAttack
		--battleArgs.music = formation.music
		--battleArgs.continuousMusic = formation.continuousMusic

		-- now pick monster info out of the formation_t ...
		battleArgs.monsters = table()

		-- should I give exp upon monster death or all at once at the end?
		battleArgs.expGiven = 0
		for formationPlace=0,5 do
			local monsterIndex = formation.monsters[formationPlace]
			if monsterIndex then
				local hidden = 0 ~= monsterIndex & 0x200
				monsterIndex &= 0x1ff
				local s = table.union({}, monsterStats[1+monsterIndex])
				s.monsterIndex = monsterIndex
				s.formationPlace = formationPlace
				s.hidden = hidden
				battleArgs.monsters:insert(s)
				battleArgs.expGiven += s.expGiven or 0
			end
		end
		-- "MP"? "JP"?
		battleArgs.jpGiven = formation.jpGiven

		-- really it's not a script, it's more like battle-character-data
		if formation.battleChars
		-- don't add battle-characters to Veldt battles
		and not isVeldt
		then
			for i=1,4 do
				local battleChar = formation.battleChars.chars[i]
				if battleChar then
					local monsterIndex = battleChar.monster
					-- weird exception, only once, in the terra-kefka flashback battle,
					-- terra is set to a monster-256
					-- and in that case, it is the one time that the monster isn't used
					-- (because monster 256 is Whelk, and we don't want Whelk in the Kefka battle)
					if monsterIndex ~= 256 then
						local charStats = battleChar.graphics and require 'ff6.charstats'!.characterStats[1+battleChar.graphics]?.name
						local s = table.union({}, monsterStats[1+monsterIndex])
						s.monsterIndex = monsterIndex
						-- sometimes monsterStats doesn't have the name ...
						-- ... then use the charStats' name?
						-- or always use charStats' name?
						if s.name == '' and charStats?.name then s.name = charStats.name end
						s.formationPlace = i-1
						s.hidden = battleChar.hidden ~= 0
						if battleChar.graphics then
							s.anim = anims[1+battleChar.graphics]
							if s.anim then
								-- don't use the monster sprite
								s.spriteIndex = nil
								s.spriteWidth = nil
								s.spriteHeight = nil
								s.spriteScale = {1,1}	-- override Monster's vec2(.75,.75)
								-- use the battle palettes instead...
								local palIndex = require 'ff6.charstats'.characterPaletteIndexes[1+battleChar.graphics]
								s.palette = paletteBlobIndexForName!['Characters #1'] + (palIndex >> 4)
								s.paletteOffset = (palIndex & 0xf) << 4
							end
						end
						if battleChar.enemy then
							battleArgs.monsters:insert(s)
						else
							battleArgs.allies ??= table()
							battleArgs.allies:insert(s)
						end
					end
				end
			end
		end

		-- TODO Formation2 .normal .back .pincer .side battle type ...
		-- TODO Formation2.event ?
	end

	if not battleArgs.monsters or #battleArgs.monsters == 0 then
		-- TODO this constraint will have to be lifted, since some battles like kefka in imperial base are empty until the battle-script runs
		print('!!! WARNING !!! Stage.battleAgainstFormation '..formationIndex..': got no monsters!')
	end

	battleArgs.client = client
	battleArgs.isVeldt = isVeldt

	return Stage.placeMonstersAndFightClient(battleArgs)
end

-- iterate all voxels, call 'cb'
-- if it returns a value then replace the voxel with that value
Stage.voxeliter = |:, cb|do
	for k=0,self.size.z-1 do
		for j=0,self.size.y-1 do
			for i=0,self.size.x-1 do
				local b = vget(self.voxelmap, i, j, k)
				local result = cb(b, i, j, k)
				if result then
					vset(self.voxelmap, i, j, k, result)
				end
			end
		end
	end
end

Stage.addLightsFor = |:, cb|do
	self:voxeliter(|b,i,j,k|do
		if cb(b,i,j,k) then
			--[[ then insert light
			PointLight{
				stage = self,
				pos = vec3(i,j,k) + .5,
				ambient = {0, 0, 0}, --{1, .7, .2},
				diffuse = {1, .7, .5},
				diffuseNoise = {.5, 1},	-- noise range.
				specular = {1, 1, 1, 5},
				distAtten = {.7, 0, .05},
			}
			--]]
			-- ok TODO point lights go way too slow since they are 6x
			-- here's my cheap fix

			Light{
				stage = self,
				tanHalfFOV = math.tan(math.rad(.5 * 170)),
				pos = vec3(i+.5, j+.5, k+2.5),
				zrange = {.01, 30},
				ambient = {0, 0, 0},
				diffuse = {1, .7, .5},
				diffuseNoise = {.5, 1},	-- noise range.
				specular = {1, 1, 1, 5},
				distAtten = {.9, 0, .04},
				cosAngleRange = {math.cos(60), math.cos(30)},
			}
		end
	end)
end


-- putting these here just to make them accessible
Stage.drawBackground_black = |client, screenWidth, screenHeight| do
	cls(colors.black)
end
Stage.drawBackground_narsheIntro = |client, screenWidth, screenHeight| do
	--cls(colors.black)
	local pushPal = peek(ramaddr'paletteBlobIndex')
	poke(ramaddr'paletteBlobIndex', paletteBlobIndexForName!['generated maps #6'])	-- autogen map #19's palette
	spr(
		sheetBlobIndexForName!['Narshe Cliff Background'] << 10,
		0, -4,		-- x, y
		32, 32,		-- w, h
		0,
		screenWidth / 256,			-- scaleX
		screenHeight / 256 * 1.25,	-- scaleY
		128							-- paletteOffset = autogen map #19's paletteOffset
	)
	poke(ramaddr'paletteBlobIndex', pushPal)
end
Stage.drawBackground_sky = |client, screenWidth, screenHeight| do
	spr(
		716 | (sheetBlobIndexForName!['generic'] << 10),
		0, 0, 20, 10,
		0,
		screenWidth / 160,
		screenHeight / 80
	)
end

Stage.draw = |:, client|do
	poke(ramaddr'paletteBlobIndex', self.palette)
	voxelmap(self.voxelmap, self.sheet, self.paletteOffset)
	poke(ramaddr'paletteBlobIndex', 0)

	-- [[ debugging mixing stages...
	local aux = self.aux
	if debugDraw2D3D then
		if not aux then
			print"!!! no aux, can't debug-draw 2D<->3D info"
		else
			flushHD2D()
			poke(ramaddr'HD2DFlags', 0)
			blend(1)	-- avg
			poke(ramaddr'cullFace', 0)
			--poke(ramaddr'paletteBlobIndex', paletteBlobIndexForName.map_dynamic)
			poke(ramaddr'paletteBlobIndex', self.autogenPalette or paletteBlobIndexForName.map_dynamic)
			local sx,sy = self.autogenSize:unpack()
			local r = debugDraw2D3DRadius or 3

			-- view center is set to the ent that the client is following
			local cx3d = math.floor(client.view.center.x)
			local cy3d = math.floor(client.view.center.y)
			local cz3d = math.floor(client.view.center.z)

			-- convert stage 3D pos to y-flipped 2d-stage pos...
			local cx, cy, cz = self:_3Dto2D(cx3d, cy3d, cz3d)
			for v=math.clamp(cy-r,0,sy-1),math.clamp(cy+r,0,sy-1) do
				for u=math.clamp(cx-r,0,sx-1),math.clamp(cx+r,0,sx-1) do
					-- convert back to 3d to decide where to draw
					local re3dx,re3dy,re3dz = self:_2Dto3D(u,v,cz)
					for _,zAndLayer in ipairs(aux.zAndLayers) do
						local layerIndex = zAndLayer.layer
						local layer = aux.layers[layerIndex]
						if layer then
							local sheetBlobIndexOffsets = zAndLayer.sheetBlobIndexOffsets
							local sheetIndex = sheetBlobIndexOffsets[1] + sheetBlobIndexForName['generated map sheet worldmap_0']
							local ti = tget(layer.tilemap, layer.tilemapOfsX + u, layer.tilemapOfsY + sy-1 - v)
--print('tilemap', layer.tilemap, 'u', u, 'v', v, 'ti', ('%04x'):format(ti))
							matpush()
							mattrans(
								re3dx,		-- layer.pos[1],
								re3dy+1,	-- layer.pos[2],
								re3dz+.1
							)
							matscale(1/16, -1/16, 1/16)
							spr(
								(ti & 0x3ff) | (sheetIndex << 10),	-- spriteIndex
								0,0,								-- screenX, screenY
								2,2,								-- tilesWide, tilesHigh
								nil,								-- orientation2D
								nil, nil,							-- scaleX, scaleY
								self.autogenPaletteOffset or 0		-- paletteOffset
							)
							matpop()
						end
					end
				end
			end
			poke(ramaddr'paletteBlobIndex', 0)
			poke(ramaddr'cullFace', useCullFace)
			blend(-1)
			poke(ramaddr'HD2DFlags', HD2DFlags)
		end
	end
	--]]
end

-- used here and in the autogen levels onClientStep
Stage.entStepShouldBattle = |:, leader, rateModifier|do
	if (leader.vehicle or leader.eventVehicle) == 'airship' then return end

	local army = leader.army
	if not army then
		return print('!!! DANGER !!! Stages.entStepShouldBattle leader lost army !!!\n'..traceback())
	end
	local client = leader.client
	if not client then
		return print('!!! DANGER !!! Stages.entStepShouldBattle leader lost client !!!\n'..traceback())
	end
	-- encounter rate is based on tile properties (rarely ... but it is at least in the first Narshe & Figaro zones ...)
	-- and on whether you have charm bangle equipped.
	client.encounterStepCounter += 192 * (rateModifier or 1) * army:getEncounterRate()
	-- I think this doesn't get reset until the next battle...
	local encounterNext = math.random(0,255)
	if encounterNext >= (client.encounterStepCounter >> 8) then return false end

	-- reset
	client.encounterStepCounter = 0

	return true
end

-- used for mixing in the src/stage voxelmaps with the src/ff6/autogen-stage's

-- offset xy for initialization, and then lookup z
-- used for initializing objs & map transitions
-- TODO if I ever do override _2Dto3D and use separate partitions instead of a single translation, I should replace all this with instead a _3Dto2D inverse-function
-- 'z' is the initial 'z' ... now it's just 0 i think
--  and regions 7th var holds the destination z ...
Stage._2Dto3D_xy = |:, x, y, z|do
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
Stage._2Dto3D_z = |:, x, y, z3d, z2d|do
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

Stage._2Dto3D = |:, x, y, z| do
	local x2d, y2d, z2d = self:_2Dto3D_xy(x, y, z)
	return self:_2Dto3D_z(x2d, y2d, z2d, z)
end

Stage._3Dto2D_xy = |:, x, y, z|do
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
Stage._3Dto2D = |:, x, y, z|do
	x, y, z = self:_3Dto2D_xy(x, y, z)
	return x, y, 0
end

return Stage
