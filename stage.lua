-- TODO use voxelmap ... ?

MapTile=class{
	init=|:|nil,
	addEnt=|:,ent|do
		if not self.ents then
			self.ents=table()
		end
		self.ents:insert(ent)
	end,
	removeEnt=|:,ent|do
		assert(self.ents)
		self.ents:removeObject(ent)
		if #self.ents == 0 then
			self.ents=nil
		end
	end,
	draw=|:,x,y|do
		spr(self.type.sprite,x,y,2,2)
	end,
}

stage={}
stage.size=vec2(32,32)
stage.bbox=box2(1, stage.size)
stage.tiles={}				-- TOOD switch to tilemap, but that means switching all positions from 1-based to 0-based
for i=1,stage.size.x do
	stage.tiles[i]={}
	for j=1,stage.size.y do
		local tile=MapTile()
		tile.type=tiletypes.floor
		stage.tiles[i][j]=tile
	end
end

local seeds=table()
for i=1,math.floor(stage.size:product()/13) do
	local seed={
		pos=vec2(math.random(stage.size.x), math.random(stage.size.y)),
	}
	seed.mins=seed.pos:clone()
	seed.maxs=seed.pos:clone()
	seeds:insert(seed)
	stage.tiles[seed.pos.x][seed.pos.y].seed=seed
end

local modified
repeat
	modified = false
	for _,seed in ipairs(seeds) do
		local mins = (seed.mins - 1):clamp(stage.bbox)
		local maxs = (seed.maxs + 1):clamp(stage.bbox)
		local seedcorners = {seed.mins, seed.maxs}
		local corners = {mins, maxs}
		for i,corner in ipairs(corners) do
			local found

			found = nil
			for y=seed.mins.y,seed.maxs.y do
				if stage.tiles[corner.x][y].seed then
					found = true
					break
				end
			end
			if not found then
				for y=seed.mins.y,seed.maxs.y do
					stage.tiles[corner.x][y].seed = seed
				end
				seedcorners[i].x = corner.x
				modified = true
			end

			found = nil
			for x=seed.mins.x,seed.maxs.x do
				if stage.tiles[x][corner.y].seed then
					found = true
					break
				end
			end
			if not found then
				for x=seed.mins.x,seed.maxs.x do
					stage.tiles[x][corner.y].seed = seed
				end
				seedcorners[i].y = corner.y
				modified = true
			end
		end
	end
until not modified

for _,seed in ipairs(seeds) do
	local size = seed.maxs - seed.mins - 1
	if size.x < 1 then size.x = 1 end
	if size.y < 1 then size.y = 1 end
	local wall = vec2(
		math.random(size.x) + seed.mins.x,
		math.random(size.y) + seed.mins.y)

	if seed.mins.y > 1 then
		for x=seed.mins.x,seed.maxs.x do
			if x ~= wall.x then
				stage.tiles[x][seed.mins.y].type = tiletypes.wall
			end
		end
	end
	if seed.mins.x > 1 then
		for y=seed.mins.y,seed.maxs.y do
			if y ~= wall.y then
				stage.tiles[seed.mins.x][y].type = tiletypes.wall
			end
		end
	end
end

for x=1,stage.size.x do
	for y=1,stage.size.y do
		stage.tiles[x][y].seed = nil
	end
end
