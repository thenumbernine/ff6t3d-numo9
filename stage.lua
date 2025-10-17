blockTypes = {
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

Stage = class()

Stage.init = |:, args| do
	args ??= {}
	self.index = args.index or 0	-- voxelmap id
	local addr = blobaddr('voxelmap', self.index)
	self.size = vec3(peekl(addr),peekl(addr+4),peekl(addr+8)):map(|x| tonumber(x))
	self.bbox = box3(vec3(0,0,0), self.size-1)	-- TODO this is only for floor()'d coordinates, not float ones
	self.sheet = args.sheet or 8
	self.palette = args.palette or 0
end

-- TODO defaults for oob blocks?
Stage.getBlock = |:, x, y, z|
	vget(self.index, x, y, z)

-- TODO defaults for oob blocks?
Stage.getBlockType = |:, x, y, z| do
	local block = self:getBlock(x, y, z)
	if block & 0x7ffffff == 0x84e 	-- mesh & tex = billboard quad tree top
	or block & 0x7ffffff == 0x3c4e	-- mesh & tex = plus-quad tree top
	then
		return blockTypes.treeTop
	end
	return blockTypes[block] or blockTypes.wall
end

-- returns the `a b c d` coeffs of the plane stored in voxelPlanes associated with this block.
-- also rotates the normal according to the voxel orientation
-- if the block is not solid or has no plane then returns nothing.
-- if the block is solid with no plane found, or if the block has been rotated on its Y or X axis, returns `0 0 1 -1/2` corresponding with the z+ plane of a [-.5, .5]^3 cube.
Stage.getBlockSurfacePlane = |:, x, y, z| do
	local block = stage:getBlock(x, y, z)
	local blockType = blockTypes[block] or blockTypes.wall
	if not blockType.solid then
		-- empty, use no plane
		return
	end
	local meshIndex = (block >> 10) & 0x1ffff
	local rotZ = (block >> 26) & 3
	local rotY = (block >> 28) & 3
	local rotX = (block >> 30) & 1
	local scaleX = (block >> 31) & 1
	if rotX ~= 0 or rotY ~= 0 then
		-- rotated pitch or roll, use z+ plane
		return 0, 0, 1, -.5
	end
	local p = voxelPlanes[meshIndex]
	if not p then
		-- solid but with no defined plane, use z+ plane
		return 0, 0, 1, -.5
	end
	if scaleX == 1 then nx = -nx end
	local nx, ny, nz = p.n:unpack()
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
			if bbox:contains(newpos) then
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
Stage.buildCanStand=|:|do
	self.canStands = table()
	for k=0,self.size.z-1 do
		for j=0,self.size.y-1 do
			for i=0,self.size.x-1 do
				local b = self:getBlock(i,j,k)
				if self:canStand(i,j,k) then
					self.canStands:insert(vec3(i,j,k))
				end
			end
		end
	end
	trace('got', #self.canStands, 'canStands')
	assert.gt(#self.canStands, 0, "TODO nowhere to stand, it'll crash")
end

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

-- expects integers
-- TODO should I allow tiles above the top to be walkable?
Stage.canStand=|:, x,y,z| do
	if not self.bbox:contains(x,y,z) then return z == 0 end

	local blockType = self:getBlockType(x,y,z)

	-- out of bounds?
	if not blockType then return end

	if not blockType.solid then return end
	if blockType.cantStand then return end

	local a,b,c,d = stage:getBlockSurfacePlane(x,y,z)
	-- if pos's voxel has a plane ...
	if not a then return end

	-- then if the block above us is solid then this is no good
	local blockAbove = self:getBlockType(x, y, z+1)
	if blockAbove and blockAbove.solid then return false end

	return true
end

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
	if z < 0 then return iz end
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

	if not stage:canStand(to:unpack()) then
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
				for z=math.max(0, tile.pos.z-1),math.min(stage.size.z-1, tile.pos.z+1) do
					if stage:canStand(x,y,z) then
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
				local v1 = vget(self.index, i1, j1, k)
				local v2 = vget(self.index, i2, j2, k)
				local v3 = vget(self.index, i3, j3, k)
				local v4 = vget(self.index, i4, j4, k)
				vset(self.index, i1, j1, k, voxelRotate(v4, 2, amount))
				vset(self.index, i2, j2, k, voxelRotate(v1, 2, amount))
				vset(self.index, i3, j3, k, voxelRotate(v2, 2, amount))
				vset(self.index, i4, j4, k, voxelRotate(v3, 2, amount))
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
				local v1 = vget(self.index, i, j1, k1)
				local v2 = vget(self.index, i, j2, k2)
				local v3 = vget(self.index, i, j3, k3)
				local v4 = vget(self.index, i, j4, k4)
				vset(self.index, i, j1, k1, voxelRotate(v4, 0, amount))
				vset(self.index, i, j2, k2, voxelRotate(v1, 0, amount))
				vset(self.index, i, j3, k3, voxelRotate(v2, 0, amount))
				vset(self.index, i, j4, k4, voxelRotate(v3, 0, amount))
			end
		end
	end
end
