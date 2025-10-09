useHardwareLighting = 1
--useHardwareLighting = 0	-- for testing

do
	-- font fixed-width
	-- TODO auto build this at cart load based on font[0] ?
	local fontWidthAddr = ramaddr'fontWidth'
	for i=0,255 do
		poke(fontWidthAddr+i,8)
	end
end

local dt = 1/60
math.randomseed(tstamp())

--#include ext/class.lua
--#include ext/range.lua
--#include vec/vec2.lua
--#include vec/box2.lua
--#include vec/vec3.lua
--#include vec/box3.lua
--#include numo9/matstack.lua
--#include numo9/screen.lua

-- make this numo9/threads ? ext/threads ? idk?
threads = {
	threads = table(),
	add = |:, f, ...| do
		local th = coroutine.create(f)
		self.threads:insert(th)
		local res, err = coroutine.resume(th, ...)
		if not res then
			trace(err)
			trace(traceback(th))
		end
		return th
	end,
	update = |:|do
		local i = 1
		while i <= #self.threads do
			local th = self.threads[i]
			local res, err
			if coroutine.status(th) == 'dead' then
				res, err = false, 'dead'
			else
				res, err = coroutine.resume(th)
				if not res then
					trace(err..'\n'..traceback(th))
				end
			end
			if not res then
				self.threads:remove(i)
			else
				i = i + 1
			end
		end
	end,
}
fork = |...| threads:add(...)

--mode(42)	-- 16:9 480x270x8bpp-indexed
mode(255)	-- native-resolution mode
--local screenSize = vec2(480, 270)

local epsilon = 1e-7

colors = {
	clear = 0,
	black = 1,
	white = 0xe8,
	darkgrey = 0x38,
	grey = 0xd0,
	green = 0xe1,
	yellow = 0xe4,
	red = 0x2d,
	blue = 0x3c,
	lightGreen = 0xd4,
	lightBlue = 0xd5,
	lightPurple = 0xb2,
}
colors.healsHP = colors.lightGreen
colors.healsMP = colors.lightBlue
colors.damageHP = colors.white
colors.damageMP = colors.lightPurple 

dirNameForIndex = table{
	[0] = 'right',
	'up',
	'left',
	'down',
}

dirIndexForName = dirNameForIndex:map(|name,dirIndex| (dirIndex,name))

dirForName = {
	right = vec3(1,0,0),
	up = vec3(0,1,0),
	left = vec3(-1,0,0),
	down = vec3(0,-1,0),
}

dirForIndex = dirNameForIndex:map(|name,dirIndex| (dirForName[name], dirIndex))

applyNamedFields = |t| do
	for _,x in ipairs(t) do
		t[x!.name] = x
	end
end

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

--#include defs.lua
--#include anim.lua
--#include voxelplanes.lua
--#include stage.lua
--#include battle.lua
--#include entity.lua
--#include army.lua
--#include battleent.lua
--#include calc.lua
--#include player.lua
--#include treasure.lua
--#include items.lua
--#include attributes.lua
--#include skills.lua
--#include jobs.lua
--#include monster.lua
--#include view.lua
--#include client.lua

game = {
	time = 0,
	done = false,
	paused = false,
}

ents = table()
battles = table()

local findPos=||do
	for try=1,100 do
		local x,y,z = stage.standPos:pickRandom():unpack()
		if #entsAtPos(x,y,z) == 0 then
			return vec3(x,y,z)
		end
	end
error'failed to find a place to stand'
end

for i=1,5 do
	local e = Monster{
		standPos = findPos(),
		dirIndex = math.random(0, 3),
		army = Army{
			affiliation = 'evil'..math.random(4),
		},
		anim = anims![1],
	}
end

-- TODO enumerate stand-able-surfaces, or flood-fill by movement ...
for i=1,5 do
	local e = Treasure{
		standPos = findPos(),
		gold = math.random(100) + 10,
		items = {table.pickRandom(items)},
	}
end

for i=1,20 do
	Player{
		standPos = findPos(),
		dirIndex = math.random(0, 3),
		gold = math.random(10),
		job = table.pickRandom(jobs),
		onAct = |ent, otherEnt, client| do
			if ent.army == client.army then return end
			fork(||do
				if ent.army.affiliation ~= client.army.affiliation then
					client:dialog("TODO start a battle")
					return
				end
				-- TODO how about progressively adding lines?
				client:dialog("Hello from #"..i)
				local result = client:prompt(
					{'Yes', 'No'},
					"Can I join your party?"
				)
				if result == 'Yes' then
					if #client.army.ents >= Client.maxArmySize then
						client:dialog"Sorry, your party is full."
					else
						-- TODO don't just add the whole army
						-- only add one ent
						-- and then add items/gold if it's the last ent of the army
						client.army:addArmy(ent.army)
					end
				end
			end)
		end,
		army = Army{
			affiliation = 'good',	-- TODO more affiliations than this, like teams
			items = range(20):mapi(|| table.pickRandom(items)),
		},
	}
end

clients={}	-- key = connID
onconnect=|connID|do
	local client = Client()
	clients[connID] = client

	client.army.affiliation = 'good'
	--client.army:addItems(range(20):mapi(|| table.pickRandom(items)))
	client.army:addItems(items)

	local player = Player{
		standPos = findPos(),
		dirIndex = math.random(0, 3),
		army = client.army,
		job = table.pickRandom(jobs),
		
		-- playtesting skill-Fight vs old Fight
		skillCommand = skills.Fight,
	}

	assert.eq(player, player.army.leader)
trace('created player with sprite', player.anim.name)
end

--[[
client vs server separation:
draw() is run serverside, per-connection.
--]]
draw=|connID, ...|do
	
	-- resize ui 
	-- fun fact, server handles rendering and streams down commands to render
	-- so the ui needs update once here
	-- it also means for native mode the clients native wont necessarily match the servers native
	-- welp do this here to match its clients native mode
	UI.size.y = UI.size.x / getAspectRatio()
	UI.bbox.max:set(UI.size:unpack())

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
	client:render()
end

update=||do
	game.time = game.time + 1
	if not game.paused then
		for _,ent in ipairs(ents) do
			ent:update()
		end
		for i=#ents,1,-1 do
			if ents[i].removeMe then
				ents:remove(i)
			end
		end

		threads:update()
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
	|x,y,w,h| _9patch(x,y,w,h, 384, 385, 386),	-- for sheet 8...
}
