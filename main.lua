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

--#include entity.lua
--#include view.lua
--#include army.lua
--#include client.lua
--#include battle.lua

clients={}	-- key = connID
draw=|connID, ...|do
	local client = clients[connID]
	if not client then
		trace'I LOST THE PLAYER'
		return
	end
	
	-- can the connPlayers change mid game?  I think ...
	if not client.n9playerIndexes then
		client.n9playerIndexes = table()
		for i=1,select('#', ...) do
			client.n9playerIndexes[i] = select(i, ...)
		end
	end

	cls()
	matident()

	view.center:set(client.army.units[1].pos:unpack())
	view:setup()

	map(0, 0, 32, 32, 0, 0, 0, true, 8)

	client:getClientInput()
	client.army.units[1]:draw()
	client:drawGUI()
end

onconnect=|connID|do
	local client = Client()
	client.army.units:insert(Entity())
	clients[connID] = client
end

update=||do
	for _,ent in ipairs(ents) do
		ent:update()
	end
	for _,battle in ipairs(battles) do
		battle:update()
	end
end
