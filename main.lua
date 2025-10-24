useHardwareLighting = 1
--useHardwareLighting = 0	-- for testing

-- TODO but need to flip all spirites without culling them
-- this does get 10%-20% more perf but hides a lot of sprites, haha maybe thats why.
--poke(ramaddr'cullFace', 1)

-- TODO FIXME atm depth of field only works over allthe screen
poke(ramaddr'useDepthOfField', 0)
do
	local addr = ramaddr'depthOfFieldAtten'
	pokef(addr, 0)		-- const
	pokef(addr+4, 1)	-- linear
	pokef(addr+8, 0)	-- quadratic
end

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
	remove = |:, th| do
		self.threads:removeObject(th)
	end,
	update = |:| do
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

sleep = |dt| do
	local endTime = time() + dt
	repeat flip() until time() >= endTime
end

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

compassDirs = {
	E = 'right',
	N = 'up',
	W = 'left',
	S = 'down',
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


local Particle = class()

Particle.color = colors.red
Particle.thickness = 2
Particle.radius = 1
Particle.blend = 0
Particle.draw = |:, view|do
	blend(self.blend)

	line3d(
		self.pos.x,
		self.pos.y,
		self.pos.z,
		self.lastPos.x,
		self.lastPos.y,
		self.lastPos.z,
		self.thickness,
		self.color)

	matpush()
	mattrans(self.pos:unpack())
	matrot(math.rad(view.angle + 90), 0, 0, 1)
	matrot(-math.rad(view.tiltUpAngle), 1, 0, 0)

	elli(-.5 * self.radius, -.5 * self.radius, self.radius, self.radius, self.color)

	matpop()
end


local particles = table()

particles.add = |:, args| do
	setmetatable(args, Particle)
	args.endTime = args.endTime or (time() + 3)
	assert.index(args, 'pos')
	assert.index(args, 'vel')
	args.lastPos = args.pos:clone()
	self:insert(args)
end

particles.update = |:|do
	for i=#self,1,-1 do
		local p = self[i]
		if p.endTime < time() then
			self:remove(i)
		else
			p.lastPos.x = p.pos.x
			p.lastPos.y = p.pos.y
			p.lastPos.z = p.pos.z

			p.pos.x += p.vel.x * dt
			p.pos.y += p.vel.y * dt
			p.pos.z += p.vel.z * dt

			if p.update then p:update() end
		end
	end
end


--#include defs.lua
--#include anim.lua
--#include voxelplanes.lua
--#include stage.lua
--#include lights.lua
--#include battle.lua
--#include entity.lua
--#include army.lua
--#include battleent.lua
--#include calc.lua
--#include player.lua
--#include treasure.lua

-- has to go before items.lua and charstats.lua because they need to see it
--#include jobs.lua

--#include dbgen.lua

-- generated, requires dbgen
--#include items.lua
--#include attributes.lua

-- bottom of skills will map jobs.skills to skills[]
-- and map item.cast*  to spells[]
--#include skills.lua

-- needs to go after items and skills:
--#include monsterstats.lua

--#include monster-sheet-info.lua
--#include charstats.lua

--#include monster.lua
--#include view.lua
--#include client.lua

-- must go after client:
--#include save.lua

-- scenes:
--#include scene_1.lua
--#include scene_2.lua

game = {
	time = 0,
	done = false,
	paused = false,
}

ents = table()
battles = table()

-- TODO game holds multipel stages? idk how should server setup work?
-- then scene:start should be per-client ... i.e. use startClient more
scene = scene_1		-- mess around thamasa
--scene = scene_2	-- sabin in figaro library discovers how Yahweh killed Satan to create Earth
scene:start()

clients={}	-- key = connID
onconnect=|connID|do
	local client = Client()
	clients[connID] = client

	-- TODO test persist file for contents to see if theres a file to load
	local hasSaveData = client:canLoad()

	-- don't do cutscenes until you 'start game' or 'load game' from the menu
	fork(||do
		flip()

		-- start the client in main menu system

		Window{
			client = client,
			canCancel = false,
			lines = table{
				{
					text = 'Welcome to FF6T3D',
					-- TODO default cantSelect?
					cantSelect = true,
				},
				{
					text = 'New Game',
					onSelect = |win|do
						-- close = continue
						win:close()
					end,
				},
			}:append(hasSaveData and {
				{
					text = 'Load Game',
					onSelect = |win|do
						client:load()

						-- TODO load
						win:close()
					end,
				},
			} or nil),
		}:doModal()

		-- then when main menu is done, start hte scene
		-- start vs load
		-- load means no more 'scene_*' files I guess, instead I'll have to have story state or something

		scene:startClient(client)
	end)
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
	UI.size.y = math.floor(UI.size.x / getAspectRatio())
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

	-- update here or in update()?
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

		particles:update()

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
