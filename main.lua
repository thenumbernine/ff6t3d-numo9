--#include ext/class.lua
--#include ext/range.lua
--#include ext/threads.lua
--#include vec/vec2.lua
--#include vec/box2.lua
--#include vec/vec3.lua
--#include vec/box3.lua
--#include numo9/matstack.lua
--#include numo9/screen.lua
--#include numo9/autotile.lua


-- verify this works:
HD2DFlags_lightingApplyToSurface = 1
HD2DFlags_lightingCastShadows = 2
HD2DFlags_useSSAO = 4
HD2DFlags_useBumpMap = 8
HD2DFlags_calcFromLightMap = 0x10
HD2DFlags_calcFromLights = 0x20
HD2DFlags_useHDR = 0x40
HD2DFlags_useDoF = 0x80
--HD2DFlags = 0	-- no lighting
--HD2DFlags = 1 | 4	-- SSAO only.  1 = set ssao, 8 = enable lighting
--HD2DFlags = 1 | 2 | 0x10 | 0x20			-- lightmap only without bump-mapping
--HD2DFlags = 1 | 2 | 8 | 0x20		-- bump-mapping but no SSAO and no lightmaps
--HD2DFlags = 1 | 2 | 8 | 0x10		-- lightmaps but no lighting calcs and no SSAO
HD2DFlags = 0xff & ~4					-- disable SSAO
--HD2DFlags = 0xff

pokef(ramaddr'dofFocalDist', 9)
pokef(ramaddr'dofFocalRange', 1)
pokef(ramaddr'dofAperature', .3)
pokef(ramaddr'dofBlurMax', 1)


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
	[13] = 0xda,	-- R   L D
	[11] = 0xd4,	-- R U   D
	[ 7] = 0xd8,	-- R U L
	-- 2 sides:
	[ 3] = 0xc4,	-- R U
	--  5 is R L is undefined
	[ 9] = 0x9e,	-- R     D
	[ 6] = 0xc0,	---  U L
	-- 10 is U D is undefined
	[12] = 0xc6,	--     L D
	-- any 1 side is undefined
}
local autotile_sheet9_forest_sides4bit_inv = buildAutotileInv(autotile_sheet9_forest_sides4bit)


numo9_autotile = {
	AutotileCorners4bit{
		t = autotile_sheet9_sand_corners4bit,
		tinv = autotile_sheet9_sand_corners4bit_inv,
	},
	AutotileCorners4bit{
		t = autotile_sheet9_field_corners4bit,
		tinv = autotile_sheet9_field_corners4bit_inv,
	},
	AutotileCorners4bit{
		t = autotile_sheet9_water_corners4bit,
		tinv = autotile_sheet9_water_corners4bit_inv,
	},
	AutotileSides4bit{
		t = autotile_sheet9_mountains_sides4bit,
		tinv = autotile_sheet9_mountains_sides4bit_inv,
	},
	AutotileSides4bit{
		t = autotile_sheet9_forest_sides4bit,
		tinv = autotile_sheet9_forest_sides4bit_inv,
	},
}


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

threads = Threads()
fork = |...| threads:add(...)

sleep = |dt| do
	local endTime = time() + dt
	repeat yield() until time() >= endTime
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
		yield()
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



-- index these by stage-index
-- allocate them upon request and free them when all client-players have left
-- TODO make this 'maps' , and make cached 'mapArgs' that has stage, sheet, and palette, so you can switch them, like the original game.
-- then again, maybe I only ever want this 1:1 stages to maps to palettes to sheets
-- and then I can add extra vars for changing palettes etc later
stages = table()
local stageArgs = {
	[5] = {sheet=9, palette=1, onload=|stage| do
-- TODO TODO TODO
-- onload here is temporary
-- instead to be truly multiplayer, I can't rotate the world stage...
-- I could make one world per cube side
-- or I could change the up-direction (that'd require a lot of underlying monkeying around)
		-- world of balance as a cube (needs the lightmap to step back a bit)
		-- so i could rotate the voxelmap model and then rotate the stand direction and rotate the surfaces or...
		-- ... or just rotate the voxels inside
		-- rot ident = north side
		-- rot X = idk which longitude side
		-- rot Z X = vector side
		-- rot Z(2) X = veldt side
		-- rot Z(3) X = west / dragon side
		stage:rotateVoxelsZ()	-- why doesn't Z(3) do the same as Z three times?
		stage:rotateVoxelsZ()
		stage:rotateVoxelsZ()
		stage:rotateVoxelsX()
	end},
	[6] = {sheet=10, palette=2},
}
local loadStage = |index|do
	if stages[index] then return stages[index] end
	local args = table(stageArgs[index] or {}, {index=index}):setmetatable(nil)
	local onload = args.onload
	args.onload = nil
	stage = Stage(args)
	onload?(stage)
	-- TODO don't do this, it's slow? do I only use canStand for spawn or do I use it for movement too?
	stage:buildCanStand()
	stages[index] = stage
	return stage
end
local unloadStage = |index|do
	-- TODO don't do this if there are players active?
	-- or dont have this function? and only auto-unload when no players are active?
	stages[index] = nil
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
		yield()

		-- start the client in main menu system

		local loaded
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
						loaded = true

						win:close()
					end,
				},
			} or nil),
		}:doModal()

		-- then when main menu is done, start hte scene
		-- start vs load
		-- load means no more 'scene_*' files I guess, instead I'll have to have story state or something

		scene:startClient(client, loaded)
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
		for _,stage in pairs(stages) do
			local ents = stage.ents
			for _,ent in ipairs(ents) do
				ent:update()
			end
			for i=#ents,1,-1 do
				if ents[i].removeMe then
					ents:remove(i)
				end
			end
		end
		
		-- TODO this per stage?
		stage.particles:update()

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
