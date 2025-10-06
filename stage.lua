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
	if block & 0x7ffffff == 0x80e then	-- mesh & tex = tree top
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
	self.standPos = table()
	for k=0,self.size.z-1 do
		for j=0,self.size.y-1 do
			for i=0,self.size.x-1 do
				if self:canStand(i,j,k) then
					self.standPos:insert(vec3(i,j,k))
				end
			end
		end
	end
trace('got', #self.standPos, 'standPos')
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

----------------------------------------------------------
-- these functions were in battle in TacticsLua but here they are in Stage:

--[[
args:
	start = vec3 int
	armies
	horz
	vert
	occludeEnemies
	currentArmy
--]]
Stage.calcMoveTiles = |:, args| do
	local start = args!.start:clone()
	local armies = args.armies
	local horz = args!.horz	-- horizontal movement
	local vert = args!.vert	-- vertical movement
	local occludeEnemies = args.occludeEnemies
	local currentArmy = args.currentArmy

	-- now ... how to determine movement ...

	-- if we can't even stand at the start then what can we do.
	if not self:canStand(start:unpack()) then
		return table()
	end

	local firstTile = {
		pos = start:clone(),
		path = table(),
		movesLeft = horz,
	}
	firstTile.path:insert(firstTile.pos)

	local horzJump = math.max(1, vert)	-- is this the max horizontal jump, or the only horizontal jump?

	local oldTiles = table()
	local lastNewTiles = table()
	lastNewTiles:insert(firstTile)

	while #lastNewTiles > 0 do
		local newTiles = table()
		for _,tile in ipairs(lastNewTiles) do
			local thisHorzMovement = math.min(horzJump, tile.movesLeft)
			--[[
			for all possible movements from this tile ...
			i.e. move NESW, jump horz, jump vert ...

			here's a tough one:
			i want the single-step movements to be covered before jumps are considered
			almost as if i wanted depth-first stuff rather than breadth-first stuff?

			makes it tempting to do two passes on movement: one for walking, one for jumping
			but what about jumping through water?
			--]]
			for x = math.max(math.ceil(tile.pos.x - thisHorzMovement), 0), math.min(math.floor(tile.pos.x + thisHorzMovement), stage.size.x-1) do
				for y = math.max(math.ceil(tile.pos.y - thisHorzMovement), 0), math.min(math.floor(tile.pos.y + thisHorzMovement), stage.size.y-1) do
					local horzDist = vec2(x,y):distL1(tile.pos)
					if horzDist <= horzJump
					and tile.movesLeft >= horzDist
					then
						for z=0,self.size.z-1 do
							if stage:canStand(x,y,z) then
								local vertDist = math.abs(z - tile.pos.z)
								if vertDist <= vert then
									local nexttile = {
										pos = vec3(x,y,z),
										path = table(tile!.path),
										movesLeft = tile.movesLeft - horzDist,
									}
									nexttile.path:insert(nexttile.pos)

									local occluded = false
									if occludeEnemies then
										-- if there is an enemy on this tile then don't add it.
										for _,army in ipairs(armies) do
											if army.affiliation ~= currentArmy.affiliation then
												for _,ent in ipairs(army.ents) do
													if ent.hp ~= 0 and ent.standPos == nexttile.pos then
														occluded = true
														break
													end
												end
												if occluded then break end
											end
										end
									end

									local compareTiles = |a,b| a.pos == b.pos

									if not occluded
									and not oldTiles:find(nexttile, compareTiles)
									and not lastNewTiles:find(nexttile, compareTiles)
									and not newTiles:find(nexttile, compareTiles)
									then
										newTiles:insert(nexttile)
									end
								end
							end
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

	for _,tile in ipairs(lastNewTiles) do
		oldTiles:insert(tile)
	end

	return oldTiles
end

--[[
args:
	start
	horz
	vert
	armies
	entsToIgnore
--]]
Stage.calcTargettingTiles = |:, args|do
	local start = args!.start
	local horz = args!.horz
	local vert = args!.vert
	local armies = args!.armies
	local entsToIgnore = args.entsToIgnore

	local startX = math.floor(start.x)
	local startY = math.floor(start.y)
	local startZ = math.floor(start.z)

	local minX = math.max(startX - horz, 0)
	local minY = math.max(startY - horz, 0)
	local maxX = math.min(startX + horz, self.size.x-1)
	local maxY = math.min(startY + horz, self.size.y-1)
	
	local tiles = table()
	for x = minX, maxX do
		for y = minY, maxY do
			if vec2(x,y):distL1(start) <= horz then
				for z=0,self.size.z-1 do
					if stage:canStand(x,y,z) then
						local tileHeight = stage:getSurfaceZ(x,y,z)
						if math.abs(tileHeight - startZ) <= vert then
							tiles:insert(vec3(x,y,z))
						end
					end
				end
			end
		end
	end
	
	local ents = table()
	for _,army in ipairs(armies) do
		for _,ent in ipairs(army.ents) do
			-- pos will be .5 offset to the center of the tile, mind you
			-- TODO z difference ... 
			-- if I use standPos then half-heights won't be factored in ...
			-- if I use pos then out of battle it might be not surface aligned ...
			-- flying off-tile means I can't use standPos and must use pos ...
			-- but using pos.z could be off by epsilon ...
			local uz = ent.pos.z
			if vec2(ent.standPos:unpack()):distL1(start) <= horz
			and math.abs(uz - startZ) <= vert
			and (not entsToIgnore or not table.find(entsToIgnore, ent))
			then
				tiles:insertUnique(ent.standPos:clone())
			end
		end
	end

	return tiles
end


------------------------------------------------------
-- and the singleton:

stage = Stage{index=1}
stage:buildCanStand()
