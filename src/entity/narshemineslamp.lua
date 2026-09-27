-- for narshe voxelmaps
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local anims = require 'anims'
local Entity = require 'entity'

local NarsheMinesLamp = Entity:subclass()
NarsheMinesLamp.name = 'NarsheMinesLamp'
NarsheMinesLamp.noGravity = true
NarsheMinesLamp.solid = false
NarsheMinesLamp.canBattle = false
NarsheMinesLamp.anim = anims.NarsheMinesLamp
NarsheMinesLamp.animSpeed = 12
NarsheMinesLamp.palette = paletteBlobIndexForName!['Narshe Mines']

return NarsheMinesLamp
