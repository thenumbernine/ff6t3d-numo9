local vec3 = require 'vec.vec3'
local Stage = require 'stage'

local mapAuxInfo = require 'ff6.autogen-stage-auxinfo'

local AutogenStage = Stage:subclass()

AutogenStage.initData = |:, args|do
	-- vec3 to be voxelmap-stage-compat
	self.size = args!.size -> (|size| vec3(size![1], size![2], 1))
	self.aux = mapAuxInfo![1+self!.originalIndex]
end

-- all empty for now
AutogenStage.getBlock = |:| 0xffffffff

AutogenStage.rotateVoxelsZ = || error'TODO AutogenStage.rotateVoxelsZ'
AutogenStage.rotateVoxelsX = || error'TODO AutogenStage.rotateVoxelsX'
AutogenStage.rotateVoxelsZ = || error'TODO AutogenStage.rotateVoxelsZ'

AutogenStage.voxeliter = || error'TODO AutogenStage.voxeliter'
AutogenStage.addLightsFor = ||do end

local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
AutogenStage.draw = |:|do
	-- TODO wait do I need a unique palette per layer???
	poke(ramaddr'paletteBlobIndex', self.palette)
	poke(ramaddr'cullFace', 0)

	local aux = self.aux
	local sheets = aux.sheets
	for i,layer in ipairs(aux.layers) do
		matpush()
		mattrans(0, self.size.y, (i-1)/16)
		matscale(1/16, -1/16, 1/16)

		local sheetIndex = sheets[layer.layer]
		tilemap(
			0, 0,						-- tileX, tileY
			self.size.x, self.size.y,	-- tilesWide, tilesHigh
			0, 0,						-- screenX, screenY
			0,							-- tilemapIndexOffset
			true,						-- draw16x16Sprites
			sheetIndex,					-- sheetIndex
			layer.tilemap				-- tilemapIndex
		)

		matpop()
	end

	poke(ramaddr'cullFace', useCullFace)
	poke(ramaddr'paletteBlobIndex', 0)
end

-- hmmmmmmmm
AutogenStage.canStand=|:, x,y,z| do
	if z == -1 then return true end

	if x >= 0 and x < self.size.x
	and y >= 0 and y < self.size.y
	and z == 0 then return true end
end

return AutogenStage
