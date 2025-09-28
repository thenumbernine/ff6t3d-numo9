blockTypes = {
	[0xffffffff] = {},
	wall = {
		solid = true,
	},
	treeTop = {
		cantStand = true,
	},
}

Stage = class()

function Stage:init(args)
	args ??= {}
	self.index = args.index or 0	-- voxelmap id
	local addr = blobaddr('voxelmap', self.index)
	self.size = vec3(peekl(addr),peekl(addr+4),peekl(addr+8))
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

Stage.floodFillTiles=|:, pos, bbox|do
	bbox = box3(bbox):clamp(self.bbox)
	pos = pos:clone()
	local positions = table{pos}
	local allpositionset = table()
	allpositionset[tostring(pos)] = true
	while #positions > 0 do
		local srcpos = positions:remove(1)
		-- TODO here include jumping (climbing) etc movements
		for dirIndex=0,3 do
			local newpos = srcpos + dirForIndex[dirIndex]
			if bbox:contains(newpos) then
				if self:canStand(newpos) then
					if not allpositionset[tostring(newpos)]
					then
						positions:insert(newpos)
						allpositionset[tostring(newpos)] = true
					end
				end
			end
		end
	end
	return allpositionset:keys():map(|v|
		vec3(table.unpack(string.split(v, ','):map(|x| tonumber(x))))
	)
end

-- TODO should I allow tiles above the top to be walkable?
Stage.canStand=|:, pos| do
	if not self.bbox:contains(pos) then return false end

	local blockType = self:getBlockType(pos:unpack())
	if blockType and blockType.solid then return false end	-- blocked

	local posBeneath = pos - vec3(0,0,1)
	if not self.bbox:contains(posBeneath) then
		-- treat oob beneath as solid
		return true
	end

	local blockBeneath = self:getBlockType(posBeneath:unpack())
	if not blockBeneath then return end
	return not blockBeneath.cantStand and blockBeneath.solid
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
