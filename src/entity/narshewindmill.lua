-- for narshe voxelmaps
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local anims = require 'anims'
local Entity = require 'entity'

local NarsheWindmill = Entity:subclass()

NarsheWindmill.name = 'NarsheWindmill'
NarsheWindmill.noGravity = true
NarsheWindmill.solid = false
NarsheWindmill.canBattle = false
NarsheWindmill.anim = anims.NarsheWindmill
NarsheWindmill.animSpeed = 12
NarsheWindmill.palette = paletteBlobIndexForName!['Narshe Animations']
NarsheWindmill.anglePitch = -90
NarsheWindmill.billboardPitch = false
NarsheWindmill.billboardYaw = false

return NarsheWindmill
