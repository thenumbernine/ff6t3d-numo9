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
	local rotZ = (block >> 27) & 3
	local rotY = (block >> 29) & 3
	local rotX = (block >> 31) & 1
	if rotX ~= 0 or rotY ~= 0 then
		-- rotated pitch or roll, use z+ plane
		return 0, 0, 1, -.5
	end
	local p = voxelPlanes[meshIndex]
	if not p then
		-- solid but with no defined plane, use z+ plane
		return 0, 0, 1, -.5
	end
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
local histogram = {}
	self.standPos = table()
	for k=0,self.size.z-1 do
		for j=0,self.size.y-1 do
			for i=0,self.size.x-1 do
				local b = self:getBlock(i,j,k)
				histogram[b] = (histogram[b] or 0) + 1
				if self:canStand(i,j,k) then
					self.standPos:insert(vec3(i,j,k))
				end
			end
		end
	end
trace('histogram:')
for _,k in ipairs(table.keys(histogram):sort()) do
	trace(' '..('0x%08x'):format(k)..' has '..histogram[k])
end
trace('got', #self.standPos, 'standPos')
assert.gt(#self.standPos, 0, "TODO nowhere to stand, it'll crash")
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
