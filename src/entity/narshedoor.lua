-- for narshe voxelmaps
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local Entity = require 'entity'


local NarsheDoor = Entity:subclass()

NarsheDoor.name = 'NarsheDoor'
NarsheDoor.noGravity = true
NarsheDoor.solid = false
NarsheDoor.canBattle = false
NarsheDoor.billboardPitch = false
NarsheDoor.billboardYaw = false
NarsheDoor.spriteIndex = 0xa | (10 << 10)	-- Narshe tile sheet
NarsheDoor.spriteWidth = 2
NarsheDoor.spriteHeight = 4
NarsheDoor.palette = paletteBlobIndexForName!['Narshe']
NarsheDoor.anglePitch = -90	-- rotate up off the ground

NarsheDoor.touch = |:,who|do
	-- only operate on human players
	local client = who.client
	if not client then return end
	local Client = require 'client'
	if not Client:isa(client) then return end

	self:delete()
end

return NarsheDoor
