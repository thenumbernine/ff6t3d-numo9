-- for narshe voxelmaps
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local anims = require 'anims'
local Entity = require 'entity'

local MineGears = Entity:subclass()
MineGears.name = 'MineGears'
MineGears.noGravity = true
MineGears.solid = false
MineGears.canBattle = false
MineGears.anim = anims.MineGears
MineGears.animSpeed = 12
MineGears.palette = paletteBlobIndexForName!['Narshe Animations']
MineGears.anglePitch = -90
MineGears.billboardPitch = false
MineGears.billboardYaw = false

return MineGears
