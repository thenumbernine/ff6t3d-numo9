-- for narshe voxelmaps
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local Entity = require 'entity'
local animGetFrame = require 'anim'.animGetFrame
local anims = require 'anims'


local ChimneySmoke = Entity:subclass()

ChimneySmoke.name = 'ChimneySmoke'
ChimneySmoke.noGravity = true
ChimneySmoke.solid = false
ChimneySmoke.canBattle = false
ChimneySmoke.anim = anims.ChimneySmoke
ChimneySmoke.palette = paletteBlobIndexForName!['Narshe Animations']
ChimneySmoke.animSpeed = 12

-- separate draw cuz its a fixed alignment
-- TODO ... hmm ... how to let others use this ... hmm
ChimneySmoke.draw = |:, client|do
	local view = client.view

	local x,y,z = self.pos:unpack()
	local frame = animGetFrame(self.anim, self.seq, self.frameIndex, 0, self.animSpeed)
	local spriteWidth = frame.spriteWidth
	local spriteHeight = frame.spriteHeight

	blend(1)

	matpush()
	-- sprite is 12 x 4 sprite-tiles = 6 x 2 map-tiles in size
	-- so offset by half to get it to center on chimney correctly
	mattrans(x + spriteWidth/4, y + .5, z + spriteHeight/4)
	matrot(-.5 * math.pi, 1, 0, 0)

	poke(ramaddr'paletteBlobIndex', self.palette or 0)

	spr(frame.spriteIndex,
		self.spriteScale.x * 4 * spriteWidth / 16,
		-self.spriteScale.y * 8 * spriteHeight / 16,
		spriteWidth, spriteHeight,
		1,	-- orientation==1 <=> hflip
		-self.spriteScale.x / 16, self.spriteScale.y / 16
	)

	-- TODO maybe don't "shut down" state,
	-- because if the next object has matching state
	-- (and if I created them in seqence then this is more often than not)
	-- then there will be less state transitions
	poke(ramaddr'paletteBlobIndex', 0)

	-- TODO same for blend
	blend(0xff)	-- none

	matpop()
end

return ChimneySmoke
