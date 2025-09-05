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

	map(0, 0, 32, 32, 0, 0, 0, true, 8)

	client:getClientInput()
	client.army.ents[1]:draw()
	client:drawGUI()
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
