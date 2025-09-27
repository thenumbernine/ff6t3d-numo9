blockTypes = {
	[0xffffffff] = {},
	wall = {
		solid = true,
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
	return blockTypes[self:getBlock(x, y, z)] or blockTypes.wall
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
	return blockBeneath and blockBeneath.solid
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
