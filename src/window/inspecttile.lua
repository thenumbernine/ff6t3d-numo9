local vec2 = require 'vec.vec2'
local TileWindow = require 'window.tile'

local InspectTileWindow = TileWindow:subclass()

InspectTileWindow.init = |:, args| do
	-- init statWin before calling super.init because
	--  it calls onMove which calls chooseTile which references self.statWin
	local client = args!.client

	local StatWindow = require 'window.stat'
	self.statWin = StatWindow{
		client = client,
		pos = vec2(1, 10),
	}
	local winstack = client!.army!.winstack
	winstack:removeObject(self.statWin)
	winstack:insert(#winstack, self.statWin)

	InspectTileWindow.super.init(self, args)
end

InspectTileWindow.onMove = |:| do
	InspectTileWindow.super.onMove(self)
	local client = self.client

	local stage = client:getStage()
	local ents = stage:entsAtPos(self.cursorPos:unpack())
	if #ents > 0 then
		local ent = ents[math.floor(time() % #ents) + 1]
		self.statWin.transparent = true
		self.statWin.ent = ent
		-- 'Close' needed here too or nah?
		self.statWin:refresh()
	else
		self.statWin.transparent = false
		self.statWin:setLines{'>Close'}
	end
end

InspectTileWindow.close = |:| do
	self.statWin:close()
	InspectTileWindow.super.close(self)
end

InspectTileWindow.chooseTile = |:| do
	self:close()
end

return InspectTileWindow
