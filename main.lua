-- title = FF6
-- author = Chris Moore
-- saveid = ff6
-- editTilemap.draw16Sprites = true
-- editTilemap.sheetBlobIndex = 8

--#include ext/class.lua
--#include vec/vec2.lua
--#include vec/vec3.lua
--#include numo9/matstack.lua
	
local dt = 1/60

mode(42)
screenSize=vec2(480, 270)

--#include anim.lua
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

	view.center:set(client.army.ents[1].pos:unpack())
	view:setup()

	--[[
	map(0, 0, 32, 32, 0, 0, 0, true, 8)
	--]]
	-- [[
	matpush()
	matscale(16, 16, 16)
	voxelmap(0, 8)
	matpop()
	--]]

	client:getClientInput()
	client.army.ents[1]:draw()
	
	matident()
	cls(nil, true)
	
	client:drawGUI()

	-- draw mouse
	local mx, my = mouse()
	-- hmm if there's one mouse ...
	-- ... then how does mouse work with in multiplayer ...
	-- ... should I add in 64 dif mice to the server?
	-- or do some more CLSV stuff? 
	-- hmmm...
	-- right now the mouse uses 16 bytes for pos, wheel, lastpos, last press pos ...
	-- then another 4 bytes from keyHoldCounter uint16_t x {mouse_left, mouse_right}
	-- then 4 bits for {keyPressFlags, lastKeyPressFlags}
	--
	-- so if I did increase # mice on server ...
	-- atm it'd be 20.5 x #players (which is 64 atm)
	--  = 1312 more bytes ...
	-- hmm ....
	-- or better would be just access mouse on the client side ... 
	-- but then what to send ... hmm ... 
	spr(67 | (8 << 10), mx, my, 1, 1)
end

onconnect=|connID|do
	local client = Client()
	client.army.ents:insert(Entity())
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

local _9patch = |x,y,w,h, ul, u, c| 
	-- corners
	x == 0 and y == 0 and ul
	or x == w-1 and y == 0 and ul | (2 << 13)
	or x == w-1 and y == h-1 and ul | (4 << 13)
	or x == 0 and y == h-1 and ul | (6 << 13)
	-- edges
	or y == 0 and u
	or x == w-1 and u | (2 << 13)
	or y == h-1 and u | (4 << 13)
	or x == 0 and u | (6 << 13)
	-- center
	or c

numo9_brushes = {
	|x,y,w,h| _9patch(x,y,w,h, 64, 65, 66),	-- for sheet 8...
}
