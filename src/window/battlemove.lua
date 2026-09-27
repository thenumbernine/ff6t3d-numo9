local fork = require 'util'.fork

local TileWithOptionsWindow = require 'window.tilewithoptions'

--[[
args:
	TileWithOptionsWindow's args and ...
	ent is now required instead of optional
--]]
local BattleMoveWindow = TileWithOptionsWindow:subclass()

BattleMoveWindow.getTiles = |:|do
	local ent = self!.ent
	--local searchRadius = 3	-- TODO bounding bbox?
	return self.army.battle:calcEntMoveTiles(ent)
end

BattleMoveWindow.onPickTile = |:, tile| do
	local ent = self.ent
	local client = self.client
	local battle = client.army.battle
	-- TODO disable BattleMoveWindow while we wait ...
	-- disalbe everything while we wait ...

	-- wait for walk to finish
	--local pushUpdate = self.update
	-- disable so we don't get multiple move-tile-pick mid-move
	self.update = ||do end

	-- fork needed?
	fork(|| do
		ent:walkAlongPath(tile.path)

		local result = client:prompt{'Ok', 'Cancel'}
		-- no need to even restore since we are about to close
		--self.update = pushUpdate

		if result == 'Ok' then
			ent.movesLeft = 0
		elseif result == 'Cancel'
		or result == nil	-- cancel-button will produce nil result
		then
			ent:setStandPos(ent.turnStartPos:unpack())
			ent.movesLeft = ent:stat'move'
		end

		self:close()
	end)
end

return BattleMoveWindow
