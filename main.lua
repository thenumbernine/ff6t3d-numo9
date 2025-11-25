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
--HD2DFlags = 0							-- no lighting
--HD2DFlags = 1 | 4						-- SSAO only.  1 = set ssao, 8 = enable lighting
--HD2DFlags = 1 | 2 | 0x10 | 0x20		-- lightmap only without bump-mapping
--HD2DFlags = 1 | 2 | 8 | 0x20			-- bump-mapping but no SSAO and no lightmaps
--HD2DFlags = 1 | 2 | 8 | 0x10			-- lightmaps but no lighting calcs and no SSAO
HD2DFlags = 0xff

-- these don't look so great at the moment:
HD2DFlags &= ~4					-- disable SSAO
HD2DFlags &= ~0x40				-- disable HDR
HD2DFlags &= ~0x80				-- disable DoF

pokef(ramaddr'dofFocalDist', 9)
pokef(ramaddr'dofFocalRange', 1)
pokef(ramaddr'dofAperature', .3)
pokef(ramaddr'dofBlurMax', 1)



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



--#include autotile.lua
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
--#include scene_3.lua				-- start on the "world map" (flat faces for now)

game = {
	time = 0,
	done = false,
	paused = false,
}

battles = table()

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


-- index these by stage-index
-- allocate them upon request and free them when all client-players have left
-- TODO make this 'maps' , and make cached 'mapArgs' that has stage, sheet, and palette, so you can switch them, like the original game.
-- then again, maybe I only ever want this 1:1 stages to maps to palettes to sheets
-- and then I can add extra vars for changing palettes etc later
stages = table()
local stageArgs = {
	--[0] = sabin's house, sheet 8, palette 0
	--[1] = thamasa, sheet 8, palette 0
	--[2] = orbonne, sheet 8, palette 0
	--[3] = temp procedural world
	--[4] = figaro castle library, sheet 8, palette 0
	-- cube-world:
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
		error"don't use the cube world"
		stage:rotateVoxelsZ()	-- why doesn't Z(3) do the same as Z three times?
		stage:rotateVoxelsZ()
		stage:rotateVoxelsZ()
		stage:rotateVoxelsX()
	end},

	-- narshe:
	[6] = {
		sheet=10,
		palette=2,
		--[[
		onExitBorder = |stage, ent|do
			ent.dirIndex += 2
			ent.dirIndex &= 3
			return Stage.onExitBorder(stage, ent)
		end,
		--]]
		onExitTurnDirIndex = 2,
		onload=|stage|do
			-- TODO load NPCs
		end,
	},

	-- cube-world WoB side #1:
	[7] = {
		sheet=29,
		palette=22,
		onload=|stage| do
			-- can't make these until stage exists so gotta make them onload
			-- TODO class=Entrance and then I can populate .stage and I can store them as a table
			Entrance{
				stage = stage,
				standPos = vec3(60, 33, 0),
				destStageIndex = 6,
				--destPos = vec3(1,1,1),
				--destPos = vec3(0x26, 0, 0),
				destPos = vec3(38, 0, 1),
				--viewAngle = 90,
				turnDirIndex = 2,
			}

			-- TODO rest of locations.

			-- TODO walk off edge of map to go to other sides ...
			-- (area trigger?  Entrance with bounds?  add this to other maps too?)
		end,
		-- TODO all sides onExitBorder would be more concise if you had 2D<->3D mapping per-side somewhere ...
		onExitBorder = |stage, ent|do	-- remap edges
			if ent.standPos.x < 0 then
				ent.army:moveToStage(
					loadStage(8),
					vec3(stage.size.x-1, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
				)
			elseif ent.standPos.x >= stage.size.x then
				ent.army:moveToStage(
					loadStage(10),
					vec3(0, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
				)
			elseif ent.standPos.y < 0 then
				ent.army:moveToStage(
					loadStage(11),
					vec3(math.clamp(ent.standPos.x, 0, stage.size.x-1), stage.size.y-1, 0)
				)
			elseif ent.standPos.y >= stage.size.y then
				ent.army:moveToStage(
					loadStage(12),
					vec3(0, math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), 0)
				)
				ent.army:turnView(-1)
			end
		end,
	},
	-- 8-12 are also sheet 29 palette 22
	-- cube-world side #2
	[8] = {
		sheet=29,
		palette=22,
		onExitBorder = |stage, ent|do	-- remap edges
			if ent.standPos.x < 0 then
				ent.army:moveToStage(
					loadStage(9),
					vec3(stage.size.x-1, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
				)
			elseif ent.standPos.x >= stage.size.x then
				ent.army:moveToStage(
					loadStage(7),
					vec3(0, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
				)
			elseif ent.standPos.y < 0 then
				ent.army:moveToStage(
					loadStage(11),
					vec3(0, math.clamp(ent.standPos.x, 0, stage.size.x-1), 0)
				)
				ent.army:turnView(1)
			elseif ent.standPos.y >= stage.size.y then
				ent.army:moveToStage(
					loadStage(12),
					vec3(math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), stage.size.y-1, 0)
				)
				ent.army:turnView(2)
			end
		end,
	},
	-- cube-world side #3
	[9] = {
		sheet=29,
		palette=22,
		onExitBorder = |stage, ent|do	-- remap edges
			if ent.standPos.x < 0 then
				ent.army:moveToStage(
					loadStage(10),
					vec3(stage.size.x-1, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
				)
			elseif ent.standPos.x >= stage.size.x then
				ent.army:moveToStage(
					loadStage(8),
					vec3(0, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
				)
			elseif ent.standPos.y < 0 then
				ent.army:moveToStage(
					loadStage(11),
					vec3(math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), 0, 0)
				)
				ent.army:turnView(2)
			elseif ent.standPos.y >= stage.size.y then
				ent.army:moveToStage(
					loadStage(12),
					vec3(stage.size.x-1, math.clamp(ent.standPos.x, 0, stage.size.x-1), 0)
				)
				ent.army:turnView(1)
			end
		end,
	},
	-- cube-world side #4
	[10] = {
		sheet=29,
		palette=22,
		onExitBorder = |stage, ent|do	-- remap edges
			if ent.standPos.x < 0 then
				ent.army:moveToStage(
					loadStage(7),
					vec3(stage.size.x-1, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
				)
			elseif ent.standPos.x >= stage.size.x then
				ent.army:moveToStage(
					loadStage(9),
					vec3(0, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
				)
			elseif ent.standPos.y < 0 then
				ent.army:moveToStage(
					loadStage(11),
					vec3(stage.size.x-1, math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), 0)
				)
				ent.army:turnView(-1)
			elseif ent.standPos.y >= stage.size.y then
				ent.army:moveToStage(
					loadStage(12),
					vec3(math.clamp(ent.standPos.x, 0, stage.size.x-1), 0, 0)
				)
			end
		end,
	},
	-- cube-world side #5 -- north pole
	[11] = {
		sheet=29,
		palette=22,
		onExitBorder = |stage, ent|do	-- remap edges
			if ent.standPos.x < 0 then
				ent.army:moveToStage(
					loadStage(8),
					vec3(math.clamp(ent.standPos.y, 0, stage.size.y-1), 0, 0)
				)
				ent.army:turnView(-1)
			elseif ent.standPos.x >= stage.size.x then
				ent.army:moveToStage(
					loadStage(10),
					vec3(math.clamp(stage.size.y-1-ent.standPos.y, 0, stage.size.y-1), 0, 0)
				)
				ent.army:turnView(1)
			elseif ent.standPos.y < 0 then
				ent.army:moveToStage(
					loadStage(9),
					vec3(math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), 0, 0)
				)
				ent.army:turnView(2)
			elseif ent.standPos.y >= stage.size.y then
				ent.army:moveToStage(
					loadStage(7),
					vec3(math.clamp(ent.standPos.x, 0, stage.size.x-1), 0, 0)
				)
			end
		end,
	},
	-- cube-world side #6 -- south pole
	[12] = {
		sheet=29,
		palette=22,
		onExitBorder = |stage, ent|do	-- remap edges
			if ent.standPos.x < 0 then
				ent.army:moveToStage(
					loadStage(7),
					vec3(math.clamp(stage.size.y-1-ent.standPos.y, 0, stage.size.y-1), stage.size.x-1, 0)
				)
				ent.army:turnView(1)
			elseif ent.standPos.x >= stage.size.x then
				ent.army:moveToStage(
					loadStage(9),
					vec3(math.clamp(ent.standPos.y, 0, stage.size.y-1), stage.size.y-1, 0)
				)
				ent.army:turnView(-1)
			elseif ent.standPos.y < 0 then
				ent.army:moveToStage(
					loadStage(10),
					vec3(math.clamp(ent.standPos.x, 0, stage.size.x-1), stage.size.y-1, 0)
				)
				--ent.army:turnView(-1)
			elseif ent.standPos.y >= stage.size.y then
				ent.army:moveToStage(
					loadStage(8),
					vec3(math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), stage.size.y-1, 0)
				)
				ent.army:turnView(2)
			end
		end,
	},
}
loadStage = |index|do
	if stages[index] then return stages[index] end
	local args = table(stageArgs[index] or {}, {index=index}):setmetatable(nil)
	-- take out 'onload' before passing to stage
	local onload = args.onload
	args.onload = nil
	stage = Stage(args)
	onload?(stage)
	stages[index] = stage
	return stage
end
unloadStage = |index|do
	-- TODO don't do this if there are players active?
	-- or dont have this function? and only auto-unload when no players are active?
	stages[index] = nil
end


-- TODO game holds multipel stages? idk how should server setup work?
-- then scene:start should be per-client ... i.e. use startClient more
scene = scene_1				-- mess around thamasa
--scene = scene_2			-- sabin in figaro library discovers how Yahweh killed Satan to create Earth
--scene = scene_3			-- WoB flat side outside Narshe
scene:start()
