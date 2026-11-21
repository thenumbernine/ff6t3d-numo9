local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local Entity = require 'entity'

local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local genericSheetIndex = sheetBlobIndexForName.generic

local TouchTrigger = Entity:subclass()
TouchTrigger.name = 'TouchTrigger'
TouchTrigger.noGravity = true
TouchTrigger.solid = false
TouchTrigger.canBattle = false
TouchTrigger.init = |:,args|do
	TouchTrigger.super.init(self, args)
	self.onPlayerTouch = args!.onPlayerTouch
	self.once = args.once	-- once means remove this once its touched
end
TouchTrigger.touch = |:,who|do
	-- only operate on human players
	local client = who.client
	if not client then return end
	local Client = require 'client'
	if not Client:isa(client) then return end

--	if who.standPos == who.lastStandPos then return end

	if self!:onPlayerTouch(who) == false then
		-- if callback returns false explicitly then dont remove even if .once is set
		return
	end

	if self.once then
		self:delete()
	end
end

TouchTrigger.draw = ||do end

-- assign this to TouchTrigger.draw to reveal them...
TouchTrigger.debugDraw=|:,client|do
	matpush()
	mattrans(self.stageBBox.min:unpack())
	matscale(
		self.stageBBox.max.x - self.stageBBox.min.x,
		self.stageBBox.max.y - self.stageBBox.min.y,
		self.stageBBox.max.z - self.stageBBox.min.z
	)
	drawvoxel(
		(2 << 10)			-- mesh #2 = quad
		| 18,				-- 8x8 tile (18,0) = 16x16 tile (9,0)
		genericSheetIndex	-- sheetIndex
	)
	matpop()
end

return TouchTrigger
