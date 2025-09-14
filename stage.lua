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

Stage = class()
function Stage:init(args)
	args ??= {}
	self.index = args.index or 0	-- voxelmap id
	local addr = blobaddr('voxelmap', self.index)
	self.size = vec3(peekl(addr),peekl(addr+4),peekl(addr+8))
	self.bbox = box3(vec3(1,1,1), self.size)

	self.tiles={}				-- TOOD switch to tilemap, but that means switching all positions from 1-based to 0-based
	for i=1,self.size.x do
		self.tiles[i]={}
		for j=1,self.size.y do
			self.tiles[i][j]={}
			for k=1,self.size.z do
				local tile=MapTile()
				tile.type=tiletypes.floor
				self.tiles[i][j][k]=tile
			end
		end
	end
end

stage = Stage()
