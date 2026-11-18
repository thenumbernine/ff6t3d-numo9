local colors = require 'util'.colors
local UI = require 'ui'
local Window = require 'window'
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
	self:refreshOtherEntWin()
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


TileWithOptionsWindow.refreshOtherEntWin = |:|do
	local battle = self.ent?.battle or self.army?.battle
	if not battle then return end
	-- also open vs close vs refresh tile for entities at this position
	self.entsAtTile = battle:entsAtStandPos(self.cursorPos)
	if #self.entsAtTile == 0 then
		self.otherEntWin?:close()
		self.otherEntWin = nil
	else
		self.otherEntIndex = 0
		self.otherEntIndexLastTime = math.floor(time()) % #self.entsAtTile
		self.otherEntWin = self.otherEntWin or Window{
			client = self!.client,
			noInteraction = true,
			pos = {1, UI.size.y-4},
			-- TODO draw ... same as BattleWindow.conciseStatWin ...
			refresh = |win|do
				local ent = self.entsAtTile[1+self.otherEntIndex]
				win:setLines{
					(ent.name or '??????'),
					(ent.hp or '-')..'/'..(ent.hpMax or '-'),
					(ent.mp or '-')..'/'..(ent.mpMax or '-'),
				}
				return win
			end,
		}
		self.otherEntWin:refresh()
	end
end

TileWithOptionsWindow.update = |:,...|do
	if self.entsAtTile and #self.entsAtTile > 1 then
		local t = math.floor(time())
		if t ~= self.otherEntIndexLastTime then
			self.otherEntIndexLastTime = t
			self.otherEntIndex += 1
			self.otherEntIndex %= #self.entsAtTile
			self.otherEntWin:refresh()
		end
	end
	return TileWithOptionsWindow.super.update(self, ...)
end

TileWithOptionsWindow.close=|:,...|do
	self.otherEntWin?:close()
	return TileWithOptionsWindow.super.close(self, ...)
end

return TileWithOptionsWindow
