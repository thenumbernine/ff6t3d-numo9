--[[ verify this works:
LIGHTING_APPLY_TO_SURFACE = 1,
LIGHTING_CAST_SHADOWS = 2,
LIGHTING_USE_SSAO = 4,
LIGHTING_USE_BUMP_MAPPING = 8,
LIGHTING_CALC_FROM_LIGHTMAP = 0x10,		// disable for no lightmap depth-testing
LIGHTING_CALC_FROM_LIGHTS = 0x20,		// disable to avoid the Light struct calcs.  TODO components?  one being diffuse , another being attenuation , another being angle/spotlight?
--]]
--useHardwareLighting = 0	-- no lighting
--useHardwareLighting = 1 | 4	-- SSAO only.  1 = set ssao, 8 = enable lighting
--useHardwareLighting = 1 | 2 | 0x10 | 0x20			-- lightmap only without bump-mapping
--useHardwareLighting = 1 | 2 | 8 | 0x20		-- bump-mapping but no SSAO and no lightmaps
--useHardwareLighting = 1 | 2 | 8 | 0x10		-- lightmaps but no lighting calcs and no SSAO
useHardwareLighting = 0xff & ~4					-- disable SSAO
--useHardwareLighting = 0xff



-- autotile will vary per sheet
-- I could pass the current sheet as an extra arg ... or make the sheet a table key ...
-- I'll make this for the world map (sheet 9 / palette 1)
-- TODO make an include/numo9/autotile.lua for all this functionality
local buildAutotileInv = |t| do
	local tinv = {}
	for k,v in pairs(t) do
		if type(v) == 'number' then
			tinv[v] = k
		elseif type(v) == 'table' then
			for _,i in ipairs(v) do
				tinv[i] = k
			end
		end
	end
	return tinv
end

--[[ ? : operator has parnethesis / parsing order problems
local autotileChoose = |v| type(v) == 'table' ? table.pickRandom(v) : v
--]]
-- [[
local autotileChoose = |v| do
	if type(v) == 'table' then
		return table.pickRandom(v)
	end
	return v
end
--]]

-- autotile between sand and dark-green grass
local autotile_sheet9_sand_corners4bit = {
	-- 0 = no corners = undefined
	[ 1] = 0x102,	-- 1 = UL corner
	[ 2] = 0x106,	-- 2 = UR corner
	[ 4] = 0x104,	-- 4 = LL corner
	[ 8] = 0x0de,	-- 8 = LR corner
	[12] = 0x112,	--       LL LR
	[10] = 0x11c,	--    UR    LR
	[ 5] = 0x118,	-- UL    LL
	[ 3] = 0x110,	-- UL UR
	-- 6 = UR & LL = undefined
	-- 9 = UL & LR = undefined
	[ 7] = 0x10a,	-- UL UR LL
	[11] = 0x10e,	-- UL UR    LR
	[13] = 0x10c,	-- UL    LL LR
	[14] = 0x108,	--    UR LL LR
	[15] = 0x00c,	-- UL UR LL LR
}
local autotile_sheet9_sand_corners4bit_inv = buildAutotileInv(autotile_sheet9_sand_corners4bit)

autotile_sheet9_field_corners4bit = {
	[15] = 0x006,	-- UL UR LL LR
	[ 7] = 0x094,	-- UL UR LL
	[11] = 0x096,	-- UL UR    LR
	[13] = 0x098,	-- UL    LL LR
	[14] = 0x08e,	--    UR LL LR
	[ 3] = 0x0cc,	-- UL UR
	[ 5] = 0x084,	-- UL    LL
	[10] = 0x088,	--    UR    LR
	[12] = 0x0ce,   --       LL LR
	[ 1] = 0x08a,	-- UL
	[ 2] = 0x090,	--    UR
	[ 4] = 0x092,	--       LL
	[ 8] = 0x086,	--          LR
}
local autotile_sheet9_field_corners4bit_inv = buildAutotileInv(autotile_sheet9_field_corners4bit)

-- water
autotile_sheet9_water_corners4bit = {
	[15] = 0,				-- UL UR LL LR
	[ 7] = {0x4e, 0xd0},	-- UL UR LL
	[11] = {0x48, 0xca},	-- UL UR    LR
	[13] = {0x18, 0xd2},	-- UL    LL LR
	[14] = {0x4c, 0xc8},	--    UR LL LR
	[ 3] = 0x58,			-- UL UR
	[ 5] = {0x4a, 0xc2},	-- UL    LL
	[10] = {0x46, 0x9c},	--    UR    LR
	[12] = 0x5a, 			--       LL LR
	[ 1] = 0x1e,			-- UL
	[ 2] = 0x14,			--    UR
	[ 4] = 0x12,			--       LL
	[ 8] = 0x16,			--          LR
}
local autotile_sheet9_water_corners4bit_inv = buildAutotileInv(autotile_sheet9_water_corners4bit)

-- mountains
-- mountain template is up, down, left, right
autotile_sheet9_mountains_sides4bit = {
	[15] = {4, 8, 0xa, 0x10, 0x40, 0x50, 0x52, 0x54, 0x56},	-- R U L D ... lots of solid mountain tiles, proly to make white caps in certain places ... they proly should get their own autotile ...
	[ 1] = 0x80,	-- R
	[ 2] = 0x82,	--   U
	[ 4] = 0x5e,	--     L
	[ 8] = 0x8c,	--       D

	[ 3] = 0x1a,	-- R U
	--  5 is R L is undefined
	[ 9] = 0x42,	-- R     D
	[ 6] = 0x44,	---  U L
	-- 10 is U D is undefined
	[12] = 0x1c,	--     L D
	-- any 3 sides is undefined
}
local autotile_sheet9_mountains_sides4bit_inv = buildAutotileInv(autotile_sheet9_mountains_sides4bit)

-- forest - 4bit-side template ... has the opposite 3bit vs 1bit than mountains provided ...
autotile_sheet9_forest_sides4bit = {
	-- 4 sides:
	[15] = 0x0e,	-- R U L D
	-- 3 sides:
	[14] = 0xd6,	--   U L D
	[13] = 0xd8,	-- R   L D
	[11] = 0xd4,	-- R U   D
	[ 7] = 0xda,	-- R U L
	-- 2 sides:
	[ 3] = 0x9e,	-- R U
	--  5 is R L is undefined
	[ 9] = 0xc4,	-- R     D
	[ 6] = 0xc6,	---  U L
	-- 10 is U D is undefined
	[12] = 0xc0,	--     L D
	-- any 1 side is undefined
}
local autotile_sheet9_forest_sides4bit_inv = buildAutotileInv(autotile_sheet9_forest_sides4bit)




-- should return a 3x3 around the desert tile ...
-- dx, dy will be from -1 to 1
-- or TODO I could just have this return the autotile for the neighbors, and then have the numo9_autotile table hold the central value plus this callback for neighbor filtering...
local autotileCorners4bit = |t, tinv, x,y,dx,dy,tilemapIndex| do
	-- now to detect the bitflags per each tile
	if dx == 0 and dy == 0 then
		return autotileChoose(t[15])
	end

	-- how to get corner bits ...
	-- its gonna be consensus of 3 dif tiles ...
	-- TODO I could just return a central tile value and a single function that does this kernel, instead of doing a kernel twice...
	local x1 = x + dx
	local y1 = y + dy
	-- store the neighbors around x+dx, y+dy
	local neighbors = {}
	for dx1=-1,1 do
		neighbors[dx1] = {}
		for dy1=-1,1 do
			neighbors[dx1][dy1] = tinv[mget(x1+dx1,y1+dy1,tilemapIndex)]
				or 0
		end
	end
	-- now we use our consensus
	local corners = {}
	for xlr=0,1 do
		corners[xlr] = {}
		for ylr=0,1 do
			-- consensus will be if any is set to our autotile type then consider the corner to be set
			-- I could do 'all' or 'average' as well
			corners[xlr][ylr] = 1 & (
				  (neighbors[xlr-1][ylr-1] >> 3)	-- upper-left neighbor's lower-right bit
				| (neighbors[xlr  ][ylr-1] >> 2)	-- upper-right neighbor's lower-left bit
				| (neighbors[xlr-1][ylr  ] >> 1)	-- lower-left neighbor's upper-right bit
				| (neighbors[xlr  ][ylr  ]     )	-- lower-right neighbor's upper-left bit
			)
		end
	end
	local cornerFlags =
		   corners[0][0]		-- upper-left
		| (corners[1][0] << 1)	-- upper-right
		| (corners[0][1] << 2)	-- lower-left
		| (corners[1][1] << 3)	-- lower-right
	return autotileChoose(t[cornerFlags])	-- can be nil in the case that we dont have a replacing autotile
end

-- I could merge 4bit corners and 4bit sides into 8bit ... hmm ... and prioritize by bit counts i.e. number of tiles valid ... but for now only one or the other is used ...
autotileSides4bit = |t, tinv, x, y, dx, dy, tilemapIndex| do
	if dx == 0 and dy == 0 then
		return autotileChoose(t[15])
	end

	local x1 = x + dx
	local y1 = y + dy

-- [[ only test the bit for the side next to us
-- hmm doesnt always work ...
	local sideflags =
		  (((tinv[mget(x1+1, y1  , tilemapIndex)] or 0) >> 2) & 1)	-- find the right tile's bitflags, shift its left tile (2) into our right tile (0) bit ...
		| (((tinv[mget(x1  , y1+1, tilemapIndex)] or 0) >> 2) & 2)	-- find the up tile's bitflags, shift its down bit (3) into our up bit (1) ...
		| (((tinv[mget(x1-1, y1  , tilemapIndex)] or 0) << 2) & 4)	-- find the left tile's bitflags, shift its right bit (0) into our right bit (2)
		| (((tinv[mget(x1  , y1-1, tilemapIndex)] or 0) << 2) & 8)	-- find the down tile's bitflags, shift its up bit (1) into our down bit (3)
--]]
--[[ if any exists then we have a neighbor
-- doesn't do so well for corners ...
	local sideflags =
		  (tinv[mget(x1+1, y1  , tilemapIndex)] and 1 or 0)
		| (tinv[mget(x1  , y1+1, tilemapIndex)] and 2 or 0)
		| (tinv[mget(x1-1, y1  , tilemapIndex)] and 4 or 0)
		| (tinv[mget(x1  , y1-1, tilemapIndex)] and 8 or 0)
--]]
	return autotileChoose(t[sideflags])
end

numo9_autotile = {
	|x, y, dx, dy, tilemapIndex| autotileCorners4bit(autotile_sheet9_sand_corners4bit, autotile_sheet9_sand_corners4bit_inv, x, y, dx, dy, tilemapIndex),
	|x, y, dx, dy, tilemapIndex| autotileCorners4bit(autotile_sheet9_field_corners4bit, autotile_sheet9_field_corners4bit_inv, x, y, dx, dy, tilemapIndex),
	|x, y, dx, dy, tilemapIndex| autotileCorners4bit(autotile_sheet9_water_corners4bit, autotile_sheet9_water_corners4bit_inv, x, y, dx, dy, tilemapIndex),
	|x, y, dx, dy, tilemapIndex| autotileSides4bit(autotile_sheet9_mountains_sides4bit, autotile_sheet9_mountains_sides4bit_inv, x, y, dx, dy, tilemapIndex),
	|x, y, dx, dy, tilemapIndex| autotileSides4bit(autotile_sheet9_forest_sides4bit, autotile_sheet9_forest_sides4bit_inv, x, y, dx, dy, tilemapIndex),
}



-- TODO but need to flip all spirites without culling them
-- this does get 10%-20% more perf but hides a lot of sprites, haha maybe thats why.
--poke(ramaddr'cullFace', 1)

-- TODO FIXME atm depth of field only works over all the screen.  TODO give it one of the lighting flags.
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
--#include ext/threads.lua
--#include vec/vec2.lua
--#include vec/box2.lua
--#include vec/vec3.lua
--#include vec/box3.lua
--#include numo9/matstack.lua
--#include numo9/screen.lua

threads = Threads()
fork = |...| threads:add(...)

sleep = |dt| do
	local endTime = time() + dt
	repeat flip() until time() >= endTime
end

join = |...| do
	local threads = setmetatable({...}, table)
	while #threads > 0 do
		for i=#threads,1,-1 do
			local status = coroutine.status(threads[i])
			-- wait until thread is done
			if status == 'dead' then
				threads:remove(i)
			end
		end
		flip()
	end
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
--#include jobs.lua					-- has to go before items.lua and charstats.lua because they need to see it
--#include dbgen.lua

-- generated, requires dbgen:
--#include charstats.lua			-- needs to go before items, because items uses job list for flags
--#include items.lua				-- bottom of items will map charBaselineStats.equip* to items
--#include attributes.lua
--#include skills.lua				-- bottom of skills will map jobs.skills to skills[] and map item.cast*  to spells[]
--#include monsterstats.lua			-- needs to go after items and skills
--#include monster-sheet-info.lua
--#include monster.lua
--#include view.lua
--#include client.lua
--#include save.lua					-- must go after client

-- scenes:
--#include scene_1.lua				-- testing scene
--#include scene_2.lua				-- Figaro Castle Library cutscene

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
--scene = scene_2			-- sabin in figaro library discovers how Yahweh killed Satan to create Earth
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
