-- title = FF6
-- author = Chris Moore
-- saveid = ff6
-- editTilemap.draw16Sprites = true
-- editTilemap.sheetBlobIndex = 8

----------------------- BEGIN numo9/matstack.lua-----------------------
assert.eq(ramsize'mvMat', 16*4, "expected mvmat to be 32bit")	-- need to assert this for my peek/poke push/pop. need to peek/poke vs writing to app.ram directly so it is net-reflected.
local matAddr = ramaddr'mvMat'
local matstack=table()
local matpush=||do
	local t={}
	for i=0,15 do
		t[i+1] = peekf(matAddr + (i<<2))
	end
	matstack:insert(t)
end
local matpop=||do
	local t = matstack:remove(1)
	if not t then return end
	for i=0,15 do
		pokef(matAddr + (i<<2), t[i+1])
	end
end

----------------------- END numo9/matstack.lua  -----------------------

mode(42)
screenSize={x=480, y=270}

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

local walking = false
local dir = 'down'
local x = .5 --screenSize.x/2
local y = .5 --screenSize.y/2
local z = 0
update=||do
	cls()
	matident()

-- [[
	local viewZNear = 1
	local viewZFar = 1000
	local viewDist = 5
	local viewAlt = 5
	local viewTiltUpAngle = 45
	local viewAngle = -90
	local viewCenterX = x
	local viewCenterY = y
	local fwdx = math.cos(math.rad(viewAngle))
	local fwdy = math.sin(math.rad(viewAngle))
	local viewX = viewCenterX - viewDist * fwdx
	local viewY = viewCenterY - viewDist * fwdy
	local viewZ = viewAlt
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
	walking = false
	if btn'up' then
		y -= speed * dt
		walking = true
		dir = 'up'
	elseif btn'down' then
		y += speed * dt
		walking = true
		dir = 'down'
	elseif btn'left' then
		x -= speed * dt
		walking = true
		dir = 'left'
	elseif btn'right' then
		x += speed * dt
		walking = true
		dir = 'right'
	end

	local spriteIndex
	local flip = false
	if dir == 'up' then
		if walking then
			spriteIndex = getFrame(seqs.walku, time() * 8)
		else
			spriteIndex = frames.standu
		end
	elseif dir == 'down' then
		if walking then
			spriteIndex = getFrame(seqs.walkd, time() * 8)
		else
			spriteIndex = frames.standd
		end
	elseif dir == 'left' then
		if walking then
			spriteIndex = getFrame(seqs.walkl, time() * 8)
		else
			spriteIndex = frames.standl
		end
	elseif dir == 'right' then
		flip = true
		if walking then
			spriteIndex = getFrame(seqs.walkl, time() * 8)
		else
			spriteIndex = frames.standl
		end
	end

-- [[
	matpush()
	mattrans(x * 16, y * 16, z * 16)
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
