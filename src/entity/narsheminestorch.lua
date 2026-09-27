-- for narshe voxelmaps
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local anims = require 'anims'
local Entity = require 'entity'

local NarsheMinesTorch = Entity:subclass()

NarsheMinesTorch.name = 'NarsheMinesTorch'
NarsheMinesTorch.noGravity = true
NarsheMinesTorch.solid = false
NarsheMinesTorch.canBattle = false
NarsheMinesTorch.anim = anims.NarsheMinesTorch
NarsheMinesTorch.animSpeed = 12
NarsheMinesTorch.palette = paletteBlobIndexForName!['Narshe Mines']

return NarsheMinesTorch
