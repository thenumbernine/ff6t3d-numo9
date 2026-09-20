local vec3 = require 'vec.vec3'
local Stage = require 'stage'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop

local mapAuxInfo = require 'ff6.autogen-stage-aux'

local AutogenStage = Stage:subclass()

AutogenStage.initData = |:, args|do
	-- vec3 to be voxelmap-stage-compat
	self.size = args!.size -> (|size| vec3(size![1], size![2], 1))
	self.aux = mapAuxInfo![1+self!.originalIndex]
	if #self.aux == 0 then
		print('!!! WARNING !!! AutogenStage mapIndex='..tostring(self.originalIndex)..' has no layers, nothing will be drawn')
	end
end

--[[
all empty for now
accepts floats (vget casts to int)
bbox is int based tho so ...
--]]
AutogenStage.getBlock = |:,x,y,z| do
	x = math.floor(x)
	y = math.floor(y)
	z = math.floor(z)
	if self.bbox:contains(x,y,z) then return 0 end
	return 0xffffffff
end

AutogenStage.rotateVoxelsZ = || error'TODO AutogenStage.rotateVoxelsZ'
AutogenStage.rotateVoxelsX = || error'TODO AutogenStage.rotateVoxelsX'
AutogenStage.rotateVoxelsZ = || error'TODO AutogenStage.rotateVoxelsZ'

AutogenStage.voxeliter = || error'TODO AutogenStage.voxeliter'
AutogenStage.addLightsFor = ||do end

--[[ hmmmmmmmm
-- expects integers
AutogenStage.canStand=|:, x,y,z| do
	if x >= 0 and x < self.size.x
	and y >= 0 and y < self.size.y
	then
		return z == 0
	else
--		return z == -1
	end
end
--]]
-- [[
-- expects integers
Stage.canStand=|:, x,y,z| do
	if not self.bbox:contains(x,y,z) then return z == 0 end
	-- TODO this instead?
	--if not self.bbox:contains(x,y,z) then return z == -1 end

	local blockType = self:getBlockType(x,y,z)

	-- out of bounds?
	if not blockType then return end

	if not blockType.solid then return end
	if blockType.cantStand then return end

	local a,b,c,d = self:getBlockSurfacePlane(x,y,z)
	-- if pos's voxel has a plane ...
	if not a then return end

	-- then if the block above us is solid then this is no good
	local blockAbove = self:getBlockType(x, y, z+1)
	if blockAbove and blockAbove.solid then return false end

	return true
end
--]]

-- [[ relatively flat
AutogenStage.zOffset = .8	-- any higher and it hides the debug tiles
AutogenStage.zScale = 1/16
--]]
--[[ some depth effect
AutogenStage.zOffset = 0
AutogenStage.zScale = 1
--]]
AutogenStage.draw = |:|do
	local aux = self.aux
	if #aux == 0 then return end

	-- TODO wait do I need a unique palette per layer???
	poke(ramaddr'paletteBlobIndex', self.palette)
	poke(ramaddr'cullFace', 0)

-- bits 10-12 of tilemapIndexOffset
-- will map to bits 5-7 of paletteOffset
	local tilemapIndexOffset = self.paletteOffset << 5

	for i,layer in ipairs(aux) do
		matpush()
		mattrans(0, self.size.y, self.zOffset + (i-1) * self.zScale)
		matscale(1/16, -1/16, 1/16)

		tilemap(
			0, 0,						-- tileX, tileY
			self.size.x, self.size.y,	-- tilesWide, tilesHigh
			0, 0,						-- screenX, screenY
			tilemapIndexOffset,			-- tilemapIndexOffset
			true,						-- draw16x16Sprites
			layer.sheet,				-- sheetIndex
			layer.tilemap				-- tilemapIndex
		)

		matpop()
	end

	poke(ramaddr'cullFace', useCullFace)
	poke(ramaddr'paletteBlobIndex', 0)
end


return AutogenStage
