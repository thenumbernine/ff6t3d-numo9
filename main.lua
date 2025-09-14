do
	local fontWidthAddr = ramaddr'fontWidth'
	for i=0,255 do
		poke(fontWidthAddr+i,8)
	end
end

local dt = 1/60
math.randomseed(tstamp())

--#include ext/class.lua
--#include vec/vec2.lua
--#include vec/box2.lua
--#include vec/vec3.lua
--#include vec/box3.lua
--#include numo9/matstack.lua
--#include anim.lua

mode(42)	-- 16:9 480x270x8bpp-indexed
local screenSize = vec2(480, 270)

colors = {
	black = 0xbf,
	white = 2,
	blue = 3,
}

sprites={
	Player = 0,
	Spider = 2,
	Snake = 4,
	Lobster = 6,
	Cat = 8,
	Blob = 10,
	Imp = 12,
	Wolf = 14,
	Goblin = 16,
	Dwarf = 18,
	Human = 20,
	Elf = 22,
	Zombie = 24,
	Troll = 26,
	Gargoyle = 28,
	Golem = 30,
	Ogre = 1<<6,
	Bull = 1<<6 | 2,
	Lion = 1<<6 | 4,
	Liger = 1<<6 | 6,
	Giant = 1<<6 | 8,
	Dragon = 1<<6 | 10,
	['T-Rex'] = 1<<6 | 12,
	Treasure = 2<<6,
}

dirs = {
	'right',
	'up',
	'left',
	'down',
	up = vec3(0,-1,0),
	down = vec3(0,1,0),
	left = vec3(-1,0,0),
	right = vec3(1,0,0),
}

setFieldsByRange=|obj,fields|do
	for _,field in ipairs(fields) do
		local range = obj[field..'Range']
		if range then
			local lo, hi = range:unpack()
			assert(hi >= lo, "item "..obj.name.." field "..field.." has interval "..tostring(hi)..","..tostring(lo))
			obj[field] = math.random() * (hi - lo) + lo
		end
	end
end

tiletypes = {
	floor = {
		sprite = 0 | 0x2000,	-- grass
	},
	wall = {
		solid = true,
		sprite = 0x80 | 0x2000,	-- wall
	},
}

con={
	locate=|x,y|do
		con.x=x
		con.y=y
	end,
	write=function(s)
		text(s,(con.x-1)<<3,(con.y-1)<<3, colors.white, colors.black)
		con.x+=#s
	end,
	clearline = function()
		rect(con.x<<3,con.y<<3,screenSize.x, colors.blue, colors.black)
		con.x=1
		con.y+=8
	end,
}

--#include log.lua
--#include stage.lua
--#include battle.lua
--#include entity.lua
--#include army.lua
--#include unit.lua
--#include player.lua
--#include treasure.lua
--#include items.lua
--#include monster.lua
--#include ui.lua
--#include view.lua
--#include client.lua

game = {
	time = 0,
	done = false,
	paused = false,
}

ents = table()
battles = table()

--[[ no monsters for now
for i=1,math.floor(stage.size:product() / 131) do
	local e = Monster{
		pos=vec3(math.random(stage.size.x), math.random(stage.size.y), math.random(stage.size.z)),
		army = Army{affiliation='evil'..math.random(4)},
	}
	stage.tiles[e.pos.x][e.pos.y].type = tiletypes.floor
end
--]]

for i=1,math.floor(stage.size:product() / 262) do
	local e = Treasure{
		pos = vec3(math.random(stage.size.x), math.random(stage.size.y), 1),
		gold = math.random(100) + 10,
		army = Army(),
		pickupRandom = true,
	}
	stage.tiles[e.pos.x][e.pos.y].type = tiletypes.floor
end

for i=1,math.floor(stage.size:product() / 500) do
	local e = Player{
		pos = vec3(math.random(stage.size.x), math.random(stage.size.y), 1),
		gold = math.random(10),
		army = Army{
			affiliation='good',	-- TODO more affiliations than this, like teams
		},
	}
	stage.tiles[e.pos.x][e.pos.y].type = tiletypes.floor
end


render=|client|do
	local view = client.view

	cls(colors.black)
	matident()

	-- TODO change input to 3D
	do
		local src
		if client.army.currentEnt then
			src = client.army.currentEnt.pos
		else
			src = client.army.leader.pos
		end
		view.center:set(src.x, src.y, 0)
	end
	view:setup()

	-- [[
	map(0, 0, 32, 32, 0, 0, 0, true, 8)
	--]]
	-- [[
	matpush()
	matscale(16, 16, 16)
	voxelmap(0, 8)
	matpop()
	--]]

	for _,e in ipairs(ents) do
		e:draw()
	end

	for _,battle in ipairs(battles) do
		view:drawBorder(battle.bbox)
	end

	matident()
	cls(nil, true)

	local y = 1
	local printright=|s|do
		if s then
			con.locate(ui.size.x+2,y)
			con.write(s)
		end
		y += 1
	end

	if client.army.battle then
		printright'Battle:'
		printright'-------'
		for _,ent in ipairs(client.army.ents) do
			printright('hp '..ent.hp..'/'..ent:stat'hpMax')
			printright('move '..ent.movesLeft..'/'..ent:stat'move')
			printright('ct '..ent.ct..'/100')
			printright()
		end
	end

	printright'Commands:'
	printright'---------'

	if client.cmdstate then
		for k,cmd in pairs(client.cmdstate.cmds) do
			if not (cmd.disabled and cmd.disabled(client, cmd)) then
				printright(k..' = '..cmd.name)
			end
		end
	end

	for _,state in ipairs(client.cmdstack) do
		if state and state.draw then
			state.draw(client, state)
		end
	end
	if client.cmdstate and client.cmdstate.draw then
		client.cmdstate.draw(client, client.cmdstate)
	end

	log:render()
end

clients={}	-- key = connID
onconnect=|connID|do
	local client = Client()
	clients[connID] = client

	client.army.affiliation = 'good'
	Player{
		--pos = (stage.size/2):floor(),
		pos = vec3(1, 1, 1),

		army = client.army,
	}
end

--[[
client vs server separation:
draw() is run serverside, per-connection.
--]]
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

	client:update()
	render(client)
end

update=||do
	game.time = game.time + 1
	if not game.paused then
		for _,ent in ipairs(ents) do
			ent:update()
		end

		for _,battle in ipairs(battles) do
			battle:update()
		end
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
