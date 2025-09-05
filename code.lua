-- title = FF6
-- author = Chris Moore
-- saveid = ff6
-- editTilemap.draw16Sprites = true
-- editTilemap.sheetBlobIndex = 8

--#include ext/class.lua
--#include vec/vec2.lua
--#include vec/vec3.lua
--#include numo9/matstack.lua

mode(42)
screenSize=vec2(480, 270)

local frameNames = table{
	'walkd1',
	'standd',
	'walkd2',
	'walku1',
	'standu',
	'walku2',
	'walkl1',
	'standl',
	'walkl2',
	'wound',

	'ready',
	'pain',
	'stand',
	'swing',
	'handsupl1',
	'handsupl2',
	'cast1',
	'cast2',
	'dead',
	'eyesclosed',

	'winkd',
	'winkl',
	'handsupd',
	'handsupu',
	'growl',
	'saluted1',
	'saluted2',
	'saluteu1',
	'saluteu2',
	'laugh1',

	'laugh2',
	'startled',
	'sadd',
	'sadu',
	'sadl',
	'peeved',
	'finger1',
	'finger2',
	--'jikuu',	-- wait does "jikuu" mean "joke" ?
	'tent',

	'dead2',
}
local frames = frameNames:mapi(|name,iPlus1| ((iPlus1-1)<<1, name))
local seqs = {
	walku = {frames.standu, frames.walku1, frames.standu, frames.walku2},
	walkd = {frames.standd, frames.walkd1, frames.standd, frames.walkd2},
	walkl = {frames.standl, frames.walkl1, frames.standl, frames.walkl2},
}

local getFrame = |s, t| s[math.floor(t % #s)+1]

local Char = class()
Char.init=|:,args|do
	self.walking = false
	self.dir = 'down'
	self.pos = vec3(16, 16, 0)
end

player = Char()
update=||do
	cls()
	matident()

-- [[
	local viewZNear = 1
	local viewZFar = 1000
	local viewDist = 10
	local viewAlt = 10
	local viewTiltUpAngle = 45
	local viewAngle = -90
	local viewCenterX = player.pos.x
	local viewCenterY = player.pos.y
	local fwdx = math.cos(math.rad(viewAngle))
	local fwdy = math.sin(math.rad(viewAngle))
	local viewX = viewCenterX - viewDist * fwdx
	local viewY = viewCenterY - viewDist * fwdy
	local viewZ = player.pos.z + viewAlt
	matfrustum(
		-viewZNear,
		viewZNear,
		-viewZNear,
		viewZNear,
		viewZNear,
		viewZFar
	)
	matlookat(
		viewX, viewY, viewZ,
		viewX + fwdx * math.sin(math.rad(viewTiltUpAngle)),
		viewY + fwdy * math.sin(math.rad(viewTiltUpAngle)),
		viewZ - math.cos(math.rad(viewTiltUpAngle)),	-- TODO pick a 60' slope to match above
		0, 0, 1
	)
	matscale(1/16, 1/16, 1/16)
	map(0, 0, 32, 32, 0, 0, 0, true, 8)
--]]

	local speed = 5
	local dt = 1/60
	player.walking = false
	if btn'up' then
		player.pos.y -= speed * dt
		player.walking = true
		player.dir = 'up'
	end
	if btn'down' then
		player.pos.y += speed * dt
		player.walking = true
		player.dir = 'down'
	end
	if btn'left' then
		player.pos.x -= speed * dt
		player.walking = true
		player.dir = 'left'
	end
	if btn'right' then
		player.pos.x += speed * dt
		player.walking = true
		player.dir = 'right'
	end

	local spriteIndex
	local flip = false
	if player.dir == 'up' then
		if player.walking then
			spriteIndex = getFrame(seqs.walku, time() * 8)
		else
			spriteIndex = frames.standu
		end
	elseif player.dir == 'down' then
		if player.walking then
			spriteIndex = getFrame(seqs.walkd, time() * 8)
		else
			spriteIndex = frames.standd
		end
	elseif player.dir == 'left' then
		if player.walking then
			spriteIndex = getFrame(seqs.walkl, time() * 8)
		else
			spriteIndex = frames.standl
		end
	elseif player.dir == 'right' then
		flip = true
		if player.walking then
			spriteIndex = getFrame(seqs.walkl, time() * 8)
		else
			spriteIndex = frames.standl
		end
	end

-- [[
	matpush()
	mattrans(player.pos.x * 16, player.pos.y * 16, player.pos.z * 16)
	matrot(math.rad(viewAngle + 90), 0, 0, 1)
	matrot(math.rad(-60), 1, 0, 0)
--]]

	if flip then
		spr(spriteIndex, 8, -24, 2, 3, nil, nil, nil, nil, -1, 1)
	else
		spr(spriteIndex, -8, -24, 2, 3)
	end

-- [[
	matpop()
--]]
end
