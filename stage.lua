-- TODO get rid of this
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
}

Stage = class()
function Stage:init(args)
	args ??= {}
	self.index = args.index or 0	-- voxelmap id
	local addr = blobaddr('voxelmap', self.index)
	self.size = vec3(peekl(addr),peekl(addr+4),peekl(addr+8))
	self.bbox = box3(vec3(0,0,0), self.size-1)	-- TODO this is only for floor()'d coordinates, not float ones

	self.tiles={}				-- TOOD switch to tilemap, but that means switching all positions from 1-based to 0-based
	for i=0,self.size.x-1 do
		self.tiles[i]={}
		for j=0,self.size.y-1 do
			self.tiles[i][j]={}
			for k=0,self.size.z-1 do
				local tile=MapTile()
				-- TODO read voxelmap here
				tile.type = tiletypes.floor
				self.tiles[i][j][k]=tile
			end
		end
	end
end

stage = Stage()
