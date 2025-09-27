blockTypes = {
	[0xffffffff] = {},
	wall = {
		solid = true,
	},
}

-- TODO ... extract upper bound planes of voxels automatically ...
--for meshIndex=0,math.huge do
for meshIndex=0,0 do
	local size = blobsize('mesh3d', meshIndex)
	if not size then break end
	local addr = blobaddr('mesh3d', meshIndex)
print('mesh', meshIndex, 'addr', addr, 'size', size)
	-- now cycle through faces and pick out planes ...?
	-- or just regression on all points ... ?
	-- or .. simplex on maxima of points ... ?
	local numVtxs = peekw(addr)
	local numInds = peekw(addr+2)
	local vs = table()
	for i=0,numVtxs-1 do
		-- xyz are stored in int16_t
		-- voxelmap normalizes them from [-16384,16384] to [-.5, .5]
		local x = peekw(addr+4+8*i) / 32768 - 1
		local y = peekw(addr+4+8*i+2) / 32768 - 1
		local z = peekw(addr+4+8*i+4) / 32768 - 1
		local v = vec3(x,y,z)
		vs:insert(v)
	end
print('vtxs', vs:mapi(tostring):concat', ')	
	-- how to find separating plane?
	-- find plane through any 3 pts that all other pts are on one side of the plane
	local epsilon = 1e-7
	for i=1,#vs-2 do
		local a = vs[i]
		for j=i+1,#vs-1 do
			local b = vs[j]
			for k=j+1,#vs do
				local c = vs[k]
				local n = (c - b):cross(b - a):unit()
				-- make sure normal is facing ... out?  up?
				if n.z < 0 then n = -n end
				if n.z > epsilon then	-- no sideways faces
					if math.abs(n.x) < epsilon then n.x = 0 end
					if math.abs(n.y) < epsilon then n.y = 0 end
					local d = -n:dot((a + b + c) / 3)
					if math.abs(d) < epsilon then d = 0 end

print('normal', n, 'dist', d, 'vtxs', i, j, k, a, b, c)
				
					local failed
					for l,v in ipairs(vs) do
						local dist = n:dot(v) + d
print('dist of', v, 'is', dist)						
						if dist > -epsilon then
print('...failed on vertex', v, 'dist', dist, 'minDist', minDist, 'maxDist', maxDist)							
							failed = true
--							break
						end
					end
error'done'
					if not failed then
						print('dividing plane', n, d, i, j, k, a, b, c)
						-- this generates a lot of redundancies (108 top-planes found for the 24-vertex cube ...)
						-- should I just grab the first?
						-- or the furthest from origin?
					end
				end
			end
		end
	end
if meshIndex == 1 then error'done' end
end
error'done'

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
	return blockTypes[self:getBlock(pos)] or blockTypes.wall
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
	local blockType = self:getBlockType(pos)
	if blockType and blockType.solid then return false end	-- blocked
	local posBeneath = pos - vec3(0,0,1)
	if not self.bbox:contains(posBeneath) then
		-- treat oob beneath as solid
		return true
	end
	local blockBeneath = self:getBlockType(posBeneath)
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
