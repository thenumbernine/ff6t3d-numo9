blockTypes = {
	[0xffffffff] = {},
	wall = {
		solid = true,
	},
	treeTop = {
		solid = true,
		cantStand = true,
	},
}

Stage = class()

function Stage:init(args)
	args ??= {}
	self.index = args.index or 0	-- voxelmap id
	local addr = blobaddr('voxelmap', self.index)
	self.size = vec3(peekl(addr),peekl(addr+4),peekl(addr+8)):map(|x| tonumber(x))
	self.bbox = box3(vec3(0,0,0), self.size-1)	-- TODO this is only for floor()'d coordinates, not float ones
end

function Stage:getBlock(x, y, z)
	return vget(self.index, x, y, z)
end

function Stage:getBlockType(x, y, z)
	local block = self:getBlock(x, y, z)
	if block & 0x7ffffff == 0x80e then	-- mesh & tex = tree top
		return blockTypes.treeType
	end
	return blockTypes[block] or blockTypes.wall
end

-- returns the `a b c d` coeffs of the plane stored in voxelPlanes associated with this block.
-- also rotates the normal according to the voxel orientation
-- if the block is not solid or has no plane then returns nothing.
-- if the block is solid with no plane found, or if the block has been rotated on its Y or X axis, returns `0 0 1 -1/2` corresponding with the z+ plane of a [-.5, .5]^3 cube.
function Stage:getBlockSurfacePlane(x, y, z)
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
				if self:canStand(newpos) then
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

-- TODO should I allow tiles above the top to be walkable?
Stage.canStand=|:, pos| do
	local x,y,z = pos:unpack()
	if not self.bbox:contains(x,y,z) then return false end

	local blockType = self:getBlockType(x,y,z)
	if blockType then
		if blockType.solid and not blockType.cantStand then
			local a,b,c,d = stage:getBlockSurfacePlane(x,y,z)
			-- if pos's voxel has a plane ...
			if a then
				-- then if the block above us is solid then this is no good
				local blockAbove = self:getBlockType(x, y, z+1)
				if blockAbove and blockAbove.solid then return false end

				-- then if it's not above the z+ plane then we're still good
				-- otherwise it is solid, try the next tile up
				if c * .5 + d  < epsilon then return true end
				-- fall through to test the block beneath us
				--return c * .5 + d < epsilon
				--return c * .5 + d < .5 - epsilon
				-- we have a plane but it's low so we can stand on this tile (maybe?)

				-- or just rely on a fully solid block's z+ plane to just push us up or something idk
				--return true
			end
		end	-- blocked
	end

	if not self.bbox:contains(x, y, z-1) then
		-- treat oob beneath as solid
		return true
	end

	local blockBeneath = self:getBlockType(x, y, z-1)
	if not blockBeneath then return end
	if blockBeneath.cantStand then return false end

	return blockBeneath.solid
end

-- TODO also build walk map
Stage.buildCanStand=|:|do
	self.standPos = table()
	for k=0,self.size.z-1 do
		for j=0,self.size.y-1 do
			for i=0,self.size.x-1 do
				local pos = vec3(i,j,k)
				if self:canStand(pos) then
					self.standPos:insert(pos)
				end
			end
		end
	end
trace('got', #self.standPos, 'standPos')
end

stage = Stage{index=1}
stage:buildCanStand()
