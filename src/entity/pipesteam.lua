-- for narshe voxelmaps
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local anims = require 'anims'
local Entity = require 'entity'

local PipeSteam = Entity:subclass()
PipeSteam.name = 'PipeSteam'
PipeSteam.noGravity = true
PipeSteam.solid = false
PipeSteam.canBattle = false
PipeSteam.anim = anims.PipeSteam
PipeSteam.animSpeed = 12
PipeSteam.palette = paletteBlobIndexForName!['Narshe Animations']

return PipeSteam
