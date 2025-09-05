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

local Unit = class()
Unit.init=|:,args|do
	self.walking = false
	self.dir = 'down'
	self.pos = vec3(16, 16, 0)
end
Unit.getClientInput=|:|do
	local speed = 5
	local dt = 1/60
	self.walking = false
	if btn'up' then
		self.pos.y -= speed * dt
		self.walking = true
		self.dir = 'up'
	end
	if btn'down' then
		self.pos.y += speed * dt
		self.walking = true
		self.dir = 'down'
	end
	if btn'left' then
		self.pos.x -= speed * dt
		self.walking = true
		self.dir = 'left'
	end
	if btn'right' then
		self.pos.x += speed * dt
		self.walking = true
		self.dir = 'right'
	end
end
Unit.draw=|:|do
	local spriteIndex
	local flip = false
	if self.dir == 'up' then
		if self.walking then
			spriteIndex = getFrame(seqs.walku, time() * 8)
		else
			spriteIndex = frames.standu
		end
	elseif self.dir == 'down' then
		if self.walking then
			spriteIndex = getFrame(seqs.walkd, time() * 8)
		else
			spriteIndex = frames.standd
		end
	elseif self.dir == 'left' then
		if self.walking then
			spriteIndex = getFrame(seqs.walkl, time() * 8)
		else
			spriteIndex = frames.standl
		end
	elseif self.dir == 'right' then
		flip = true
		if self.walking then
			spriteIndex = getFrame(seqs.walkl, time() * 8)
		else
			spriteIndex = frames.standl
		end
	end

	matpush()
	mattrans(self.pos.x * 16, self.pos.y * 16, self.pos.z * 16)
	matrot(math.rad(view.angle + 90), 0, 0, 1)
	matrot(math.rad(-60), 1, 0, 0)

	if flip then
		spr(spriteIndex, 8, -24, 2, 3, nil, nil, nil, nil, -1, 1)
	else
		spr(spriteIndex, -8, -24, 2, 3)
	end

	matpop()
end

view = {
	zNear = 1,
	zFar = 1000,
	dist = 10,
	alt = 10,
	tiltUpAngle = 45,
	angle = -90,
	center = vec3(),
}
view.setup = |:|do
	local fwdx = math.cos(math.rad(self.angle))
	local fwdy = math.sin(math.rad(self.angle))
	local viewX = self.center.x - self.dist * fwdx
	local viewY = self.center.y- self.dist * fwdy
	local viewZ = self.center.z + self.alt
	matfrustum(
		-self.zNear,
		self.zNear,
		-self.zNear,
		self.zNear,
		self.zNear,
		self.zFar
	)
	matlookat(
		viewX, viewY, viewZ,
		viewX + fwdx * math.sin(math.rad(self.tiltUpAngle)),
		viewY + fwdy * math.sin(math.rad(self.tiltUpAngle)),
		viewZ - math.cos(math.rad(self.tiltUpAngle)),	-- TODO pick a 60' slope to match above
		0, 0, 1
	)
	matscale(1/16, 1/16, 1/16)
end

Army = class()
Army.init=|:|do
	self.units = table()
end

--#include player.lua

players={}
draw=|connID, connPlayer1, connPlayer2, connPlayer3, connPlayer4|do
	local player = players[connID]
	if not player and connID == 'lo' then
		-- hmm should I just do this automatically?
		onconnect(connID)
		player = players[connID]
	end
	if not player then
		trace'I LOST THE PLAYER'
		return
	end

	cls()
	matident()

-- [[
	view.center:set(player.army.units[1].pos:unpack())
	view:setup()
--]]
	map(0, 0, 32, 32, 0, 0, 0, true, 8)

	player:getClientInput()
	player.army.units[1]:draw()
	player:drawGUI()
end

onconnect=|connID|do
	local player = Player()
	player.army.units:insert(Unit())
	players[connID] = player
end

update=||do

end

