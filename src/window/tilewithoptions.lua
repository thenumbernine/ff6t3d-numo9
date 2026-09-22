local colors = require 'util'.colors

local TileWindow = require 'window.tile'

--[[
args:
	TileWindow args and ...
	tiles = tiles to choose from
	getTiles = getter ... TODO it's no dif from just calling it and assigning to args.tiles ...
	areaGenerator = (optional) extra tiles around the selected tile to show
--]]
local TileWithOptionsWindow = TileWindow:subclass()

TileWithOptionsWindow.init = |:, args| do
	TileWithOptionsWindow.super.init(self, args)
	self.getTiles = args.getTiles
	self.tiles = args.tiles or (self.getTiles and self:getTiles())
	self.areaGenerator = args.areaGenerator
	self:refreshAreaTiles()
end

TileWithOptionsWindow.onMove = |:|do
	TileWithOptionsWindow.super.onMove(self)
	self:refreshAreaTiles()
end

TileWithOptionsWindow.refreshAreaTiles = |:|do
	if not self.areaGenerator then return end
	self.areaTiles = self.areaGenerator(self.cursorPos)
end

TileWithOptionsWindow.draw3D = |:|do
	local Client = require 'client'
	local hiliteTileSurface = Client.hiliteTileSurface
	local hiliteZEps = Client.hiliteZEps

	TileWithOptionsWindow.super.draw3D(self)

	blend(1)	-- average
	-- show area tiles
	if self.areaTiles then
		for _,tile in ipairs(self.areaTiles) do
			hiliteTileSurface(self.client:getStage(), tile.x, tile.y, tile.z + 2 * hiliteZEps, colors.green)
		end
	end

	-- show selected tiles
	for _,tile in ipairs(self.tiles) do
		hiliteTileSurface(self.client:getStage(), tile.pos.x, tile.pos.y, tile.pos.z + hiliteZEps)
	end
	blend(-1)
end

TileWithOptionsWindow.chooseTile = |:|do
	-- only if it's a valid tile then pop state
	local _, tile = self.tiles:find(nil, |tile| tile.pos == self.cursorPos)
	if not tile then return end
	self:onPickTile(tile)
end

return TileWithOptionsWindow
