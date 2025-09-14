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

function Stage:getBlock(pos)
	return vget(self.index, pos.x, pos.y, pos.z)
end

function Stage:getBlockType(pos)
	return blockTypes[self:getBlock(pos)]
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
		for _,dirname in ipairs(dirs) do	-- ipairs is dir names
			local newpos = srcpos + dirs[dirname]
			if bbox:contains(newpos) then
				if stage:canStand(newpos) then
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

Stage.canStand=|:, pos| do
	if not self.bbox:contains(pos) then return false end
	local blockType = self:getBlockType(pos)
	if blockType and blockType.solid then return false end	-- blocked
	local posBeneath = pos + vec3(0,0,1)
	if not self.bbox:contains(posBeneath) then
		-- treat oob beneath as solid
		return true
	end
	local blockBeneath = self:getBlockType(posBeneath)
	return blockBeneath and blockBeneath.solid
end

stage = Stage()
