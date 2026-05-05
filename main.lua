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
--#include numo9/lights.lua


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
HD2DFlags &= ~4				-- disable SSAO
HD2DFlags &= ~0x40			-- disable HDR
HD2DFlags &= ~0x80			-- disable DoF

poke(ramaddr'voxelmapCullSideFlags', 0xff)

pokef(ramaddr'dofFocalDist', 9)
pokef(ramaddr'dofFocalRange', 1)
pokef(ramaddr'dofAperature', .3)
pokef(ramaddr'dofBlurMax', 1)

useCullFace = true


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



--#include blobs.lua
--#include autotile.lua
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
--#include jobs.lua					-- has to go before items.lua and charstats.lua because they need to see it
--#include dbgen.lua

-- generated, requires dbgen:
--#include charstats.lua			-- needs to go before items, because items uses job list for flags
--#include items.lua				-- bottom of items will map charBaselineStats.equip* to items
--#include attributes.lua
--#include skills.lua				-- bottom of skills will map jobs.skills to skills[] and map item.cast*  to spells[]
--#include monsterstats.lua			-- needs to go after items and skills
--#include monster.lua
--#include view.lua
--#include client.lua
--#include save.lua					-- must go after client

-- scenes:
--#include scene_1.lua					-- testing scene
--#include scene_2.lua					-- Figaro Castle Library cutscene
--#include scene_3.lua					-- start on the "world map" (flat face stages for now, maybe one giant cube later...)
--#include scene_4.lua					-- FF6 Intro
--#include scene_tutorial_house.lua		-- testing the tutorial house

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

			stage.particles:update()
		end

		threads:update()
	end
end

-- These are currently indexed by stage-index.
-- Allocate them upon request and free them when all client-players have left
-- TODO rename this to `scene` list, and replace 'scenes' with something about loading startup configurations or something
stages = table()
stageArgs = table()
stageArgs:insert{
	name = "Orbonne Monestary",
	voxelmap = "Orbonne Monestary",
	sheet = sheetBlobIndexForName!['generic'],
	palette = paletteBlobIndexForName!['generic'],
	voxelmapCullSideFlags = 0x20,	-- outdoors
	onload=|stage|do
		scene.drawBackground = drawBackground_sky
	end,
}
stageArgs:insert{
	name = "Temp Procedural World",
	voxelmap = "Temp Procedural World",
	sheet = sheetBlobIndexForName!['generic'],
	palette = paletteBlobIndexForName!['generic'],
	voxelmapCullSideFlags = 0x20,	-- outdoors
	onload=|stage|do
		scene.drawBackground = drawBackground_sky
	end,
}

-------------------------------- WOB WORLD MAP --------------------------------

stageArgs:insert{
	name = "World of Balance Cube",
	voxelmap = "World of Balance Cube",
		-- TODO rebuild this but with the better world tiles
	sheet = sheetBlobIndexForName!['old quantized world map'],
	palette = paletteBlobIndexForName!['old quantized world map'],
	voxelmapCullSideFlags = 0x20,	-- outdoors
	onload = |stage| do
		scene.drawBackground = drawBackground_sky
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
		error"don't use the cube world, use individual sides, until I get walking-on-walls implemented"
		stage:rotateVoxelsZ()	-- why doesn't Z(3) do the same as Z three times?
		stage:rotateVoxelsZ()
		stage:rotateVoxelsZ()
		stage:rotateVoxelsX()
	end,
}
stageArgs:insert{
	name = "World of Balance Cube Side 1",
	voxelmap = "World of Balance Cube Side 1",
	sheet = sheetBlobIndexForName!['World of Balance'],
	palette = paletteBlobIndexForName!['World of Balance'],
	onClientStep = Stage.onClientStepWorld,
	voxelmapCullSideFlags = 0x20,	-- outdoors
	-- TODO all sides onClientExitBorder would be more concise if you had 2D<->3D mapping per-side somewhere ...
	onClientExitBorder = |stage, ent|do	-- remap edges
		local client = ent!.army!.client
		if ent.standPos.x < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 2"], client),
				vec3(stage.size.x-1, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.x >= stage.size.x then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 4"], client),
				vec3(0, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.y < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube North Pole"], client),
				vec3(math.clamp(ent.standPos.x, 0, stage.size.x-1), stage.size.y-1, 0)
			)
		elseif ent.standPos.y >= stage.size.y then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube South Pole"], client),
				vec3(0, math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), 0)
			)
			ent.army:turnView(-1)
		end
	end,
	onload = |stage|do
		scene.drawBackground = drawBackground_sky
		-- can't make these until stage exists so gotta make them onload
		-- TODO class=Entrance and then I can populate .stage and I can store them as a table
		Entrance{
			stage = stage,
			-- TODO it's not working...
			-- maybe because the tile below is empty?
			standPos = vec3(60, 33, 0),	-- solid?
			destStageIndex = stageIndexForName!["Narshe"],
			destPos = vec3(38, 0, 1),
			turnDirIndex = 2,
		}

		Entrance{
			stage = stage,
			standPos = vec3(54, 99, 0),
			destStageIndex = stageIndexForName!["Sabin's House"],
			destPos = vec3(7, 0, 1),
			turnDirIndex = 2,
		}

		Entrance{
			stage = stage,
			standPos = vec3(80, 76, 0),
			size = vec3(2, 1, 2),
			offsetDest = true,	-- 3x1 entrance => 3x1 exit
			destStageIndex = stageIndexForName!["Figaro Castle Library"],
			destPos = vec3(8, 0, 0),
			turnDirIndex = 2,
		}
	end,
}
stageArgs:insert{
	name = "World of Balance Cube Side 2",
	voxelmap = "World of Balance Cube Side 2",
	sheet = sheetBlobIndexForName!['World of Balance'],
	palette = paletteBlobIndexForName!['World of Balance'],
	onClientStep = Stage.onClientStepWorld,
	voxelmapCullSideFlags = 0x20,	-- outdoors
	onload = |stage|do
		scene.drawBackground = drawBackground_sky
	end,
	onClientExitBorder = |stage, ent|do	-- remap edges
		local client = ent!.army!.client
		if ent.standPos.x < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 3"], client),
				vec3(stage.size.x-1, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.x >= stage.size.x then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 1"], client),
				vec3(0, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.y < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube North Pole"], client),
				vec3(0, math.clamp(ent.standPos.x, 0, stage.size.x-1), 0)
			)
			ent.army:turnView(1)
		elseif ent.standPos.y >= stage.size.y then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube South Pole"], client),
				vec3(math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), stage.size.y-1, 0)
			)
			ent.army:turnView(2)
		end
	end,
	onload = |stage|do
		Entrance{
			stage = stage,
			standPos = vec3(36, 128, 0),	-- where in the world map it is
			destStageIndex = stageIndexForName!["Thamasa"],
			destPos = vec3(24, 0, 3),		-- where it takes you to
			turnDirIndex = 2,
		}
	end,
}
stageArgs:insert{
	name = "World of Balance Cube Side 3",
	voxelmap = "World of Balance Cube Side 3",
	sheet = sheetBlobIndexForName!['World of Balance'],
	palette = paletteBlobIndexForName!['World of Balance'],
	onClientStep = Stage.onClientStepWorld,
	voxelmapCullSideFlags = 0x20,	-- outdoors
	onload = |stage|do
		scene.drawBackground = drawBackground_sky
	end,
	onClientExitBorder = |stage, ent|do	-- remap edges
		local client = ent!.army!.client
		if ent.standPos.x < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 4"], clietn),
				vec3(stage.size.x-1, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.x >= stage.size.x then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 2"], client),
				vec3(0, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.y < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube North Pole"], client),
				vec3(math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), 0, 0)
			)
			ent.army:turnView(2)
		elseif ent.standPos.y >= stage.size.y then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube South Pole"], client),
				vec3(stage.size.x-1, math.clamp(ent.standPos.x, 0, stage.size.x-1), 0)
			)
			ent.army:turnView(1)
		end
	end,
}
stageArgs:insert{
	name = "World of Balance Cube Side 4",
	voxelmap = "World of Balance Cube Side 4",
	sheet = sheetBlobIndexForName!['World of Balance'],
	palette = paletteBlobIndexForName!['World of Balance'],
	onClientStep = Stage.onClientStepWorld,
	voxelmapCullSideFlags = 0x20,	-- outdoors
	onload = |stage|do
		scene.drawBackground = drawBackground_sky
	end,
	onClientExitBorder = |stage, ent|do	-- remap edges
		local client = ent!.army!.client
		if ent.standPos.x < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 1"], client),
				vec3(stage.size.x-1, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.x >= stage.size.x then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 3"], client),
				vec3(0, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.y < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube North Pole"], client),
				vec3(stage.size.x-1, math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), 0)
			)
			ent.army:turnView(-1)
		elseif ent.standPos.y >= stage.size.y then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube South Pole"], client),
				vec3(math.clamp(ent.standPos.x, 0, stage.size.x-1), 0, 0)
			)
		end
	end,
}
stageArgs:insert{
	name = "World of Balance Cube North Pole",
	voxelmap = "World of Balance Cube North Pole",
	sheet = sheetBlobIndexForName!['World of Balance'],
	palette = paletteBlobIndexForName!['World of Balance'],
	onClientStep = Stage.onClientStepWorld,
	voxelmapCullSideFlags = 0x20,	-- outdoors
	onload = |stage|do
		scene.drawBackground = drawBackground_sky
	end,
	onClientExitBorder = |stage, ent|do	-- remap edges
		local client = ent!.army!.client
		if ent.standPos.x < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 2"], client),
				vec3(math.clamp(ent.standPos.y, 0, stage.size.y-1), 0, 0)
			)
			ent.army:turnView(-1)
		elseif ent.standPos.x >= stage.size.x then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 4"], client),
				vec3(math.clamp(stage.size.y-1-ent.standPos.y, 0, stage.size.y-1), 0, 0)
			)
			ent.army:turnView(1)
		elseif ent.standPos.y < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 3"], client),
				vec3(math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), 0, 0)
			)
			ent.army:turnView(2)
		elseif ent.standPos.y >= stage.size.y then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 1"], client),
				vec3(math.clamp(ent.standPos.x, 0, stage.size.x-1), 0, 0)
			)
		end
	end,
}
stageArgs:insert{
	name = "World of Balance Cube South Pole",
	voxelmap = "World of Balance Cube South Pole",
	sheet = sheetBlobIndexForName!['World of Balance'],
	palette = paletteBlobIndexForName!['World of Balance'],
	onClientStep = Stage.onClientStepWorld,
	voxelmapCullSideFlags = 0x20,	-- outdoors
	onload = |stage|do
		scene.drawBackground = drawBackground_sky
	end,
	onClientExitBorder = |stage, ent|do	-- remap edges
		local client = ent!.army!.client
		if ent.standPos.x < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 1"], client),
				vec3(math.clamp(stage.size.y-1-ent.standPos.y, 0, stage.size.y-1), stage.size.x-1, 0)
			)
			ent.army:turnView(1)
		elseif ent.standPos.x >= stage.size.x then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 3"], client),
				vec3(math.clamp(ent.standPos.y, 0, stage.size.y-1), stage.size.y-1, 0)
			)
			ent.army:turnView(-1)
		elseif ent.standPos.y < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 4"], client),
				vec3(math.clamp(ent.standPos.x, 0, stage.size.x-1), stage.size.y-1, 0)
			)
			--ent.army:turnView(-1)
		elseif ent.standPos.y >= stage.size.y then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 2"], client),
				vec3(math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), stage.size.y-1, 0)
			)
			ent.army:turnView(2)
		end
	end,
}

do
	-------------------------------- NARSHE - COMMON --------------------------------
	-- stuff shared between Intro, WOB, and WOR

	local replaceNarsheDoors = |stage|do
		-- turn all map type 0x4a bottom 0xa for top (i.e. doors) into a touch-trigger that erases their voxels
		-- or better, replace them with an entity that displays the door, and touch-to-delete
		stage:voxeliter(|b,x,y,z|do
			if 0x3ff & b == 0xa then
				return 0xffffffff
			elseif 0x3ff & b == 0x4a then
				NarsheDoor{
					stage = stage,
					pos = vec3(x+.5, y+.5, z),
				}
				return 0xffffffff
			end
		end)

	end

	local Narshe_onload = |stage| do
		scene.drawBackground = drawBackground_sky

		replaceNarsheDoors(stage)

		-- for all chimneys, add steam animation overhead...
		-- TODO same with pipes, and then extra for the first boiler
		-- TODO here and in Narshe main
		stage:voxeliter(|b,x,y,z|do
			-- mesh == 20 i.e. chimeny, tex == 832 i.e. chimney
			if b & 0x3ffffff == 832 | (20 << 10) then
				ChimneySmoke{
					stage = stage,
					pos = {x,y,z},
				}
			end
		end)

		-- one boiler steaming
		ChimneySmoke{
			stage = stage,
			pos = {40, 7.9, 2},
		}

		for _,v in ipairs{
			vec3(44,8,2) + .5,
			vec3(45,38,7) + .5,
			vec3(34,40,6) + .5,
			vec3(31,43,8) + .5,
			vec3(39,48,9) + .5,
			vec3(37.5,50,8) + .5,
		} do
			PipeSteam{
				stage = stage,
				pos = v,
			}
		end

		-- top-center anchor points:
		for _,v in ipairs{
			vec3(38 + .5, 14, 9 + .5),
			vec3(38 + .5, 30, 7 + .5),
			vec3(44 + .5, 41, 10 + .5),
		} do
			NarsheWindmill{
				stage = stage,
				pos = v,
			}
		end

		-- lower-left anchor points, big wheel on the right:
		for _,v in ipairs{
			vec3(48, 13, 10),
			vec3(54, 36, 11),
			vec3(47, 53, 14),
		} do
			MineGears{
				stage = stage,
				pos = v + vec3(1.5, .5, 0),
				spriteScale = vec2(-1, 1),	-- specify hflip ...
			}
		end

		-- lower-right anchor points, big wheel on the left:
		for _,v in ipairs{
			vec3(37, 12, 2),
			vec3(16, 29, 10),	-- will change
			vec3(16, 33, 10),	-- will change
			vec3(28, 47, 9),
		} do
			MineGears{
				stage = stage,
				pos = v + vec3(-.5, .5, 0),
			}
		end
	end

	local Narshe2_onload = |stage|do
		scene.drawBackground = drawBackground_sky
	end

	local NarsheNorthCaves_onload = |stage|do
		scene.drawBackground = drawBackground_black

		-- where there's torch voxels,
		-- insert PointLight's over them.
		stage:addLightsFor(|voxelIndex| voxelIndex == 0x50000b6c)

		-- lower-left anchor points, big wheel on the right:
		for _,v in ipairs{
			vec3(29, 19, 1),
		} do
			MineGears{
				stage = stage,
				pos = v + vec3(1.5, .5, 0),
				spriteScale = vec2(-1, 1),	-- specify hflip ...
			}
		end

		-- lower-right anchor points, big wheel on the left:
		for _,v in ipairs{
			vec3(21, 18, 8),
		} do
			MineGears{
				stage = stage,
				pos = v + vec3(-.5, .5, 0),
			}
		end

		stage:voxeliter(|b,x,y,z|do
			-- mesh == 2 i.e. billboard, tex == 0 i.e. torch
			if b & 0x3ffffff == 0 | (2 << 10) then
				NarsheMinesTorch{
					stage = stage,
					pos = {x+.5,y+.5,z},
				}

				-- TODO or add the light-insertion to the lamp update
				PointLight{
					stage = stage,
					pos = vec3(x,y,z) + .5,
					ambient = {0, 0, 0}, --{1, .7, .2},
					diffuse = {1, .7, .5},
					diffuseNoise = {.5, 1},	-- noise range.
					specular = {1, 1, 1, 5},
					distAtten = {.7, 0, .05},
				}
				return 0xffffffff
			end
			-- mesh == 2 i.e. billboard, tex == 3<<5 i.e. lamp
			if b & 0x3ffffff == 0 | (4 << 5) | (2 << 10) then
				NarsheMinesLamp{
					stage = stage,
					pos = {x+.5,y+.5,z},
				}

				-- TODO or add the light-insertion to the lamp update
				PointLight{
					stage = stage,
					pos = vec3(x,y,z) + .5,
					ambient = {0, 0, 0}, --{1, .7, .2},
					diffuse = {1, .7, .5},
					diffuseNoise = {.5, 1},	-- noise range.
					specular = {1, 1, 1, 5},
					distAtten = {.7, 0, .05},
				}
				return 0xffffffff
			end
		end)
	end


	-------------------------------- WOB NARSHE --------------------------------

	stageArgs:insert{
		name = "Narshe",
		voxelmap = "Narshe",
		sheet = sheetBlobIndexForName!['Narshe'],
		palette = paletteBlobIndexForName!['Narshe'],
		voxelmapCullSideFlags = 0x20,	-- outdoors
		useSunlight = true,
		onload = |stage|do
			Narshe_onload(stage)

			Entrance{
				stage = stage,
				standPos = vec3(32, 32, 5),
				destStageIndex = stageIndexForName!["Narshe Weapon Shop"],
				destPos = vec3(3, 15, 0),
			}
			Entrance{
				stage = stage,
				standPos = vec3(43, 47, 11),
				destStageIndex = stageIndexForName!["Narshe Armor Shop"],
				destPos = vec3(3, 11, 0),
			}
			Entrance{
				stage = stage,
				standPos = vec3(46, 48, 11),
				destStageIndex = stageIndexForName!["Narshe Armor Shop"],
				destPos = vec3(8, 15, 0),
			}
			Entrance{
				stage = stage,
				standPos = vec3(41, 40, 5),
				destStageIndex = stageIndexForName!["Narshe Item Shop"],
				destPos = vec3(3, 2, 0),
			}
			Entrance{
				stage = stage,
				standPos = vec3(29, 37, 5),
				destStageIndex = stageIndexForName!["Narshe Relic Shop"],
				destPos = vec3(10, 4, 0),
			}
			Entrance{
				stage = stage,
				standPos = vec3(41, 26, 2),
				destStageIndex = stageIndexForName!["Narshe Inn"],
				destPos = vec3(6, 2, 0),
			}
			Entrance{
				stage = stage,
				standPos = vec3(18, 39, 13),
				destStageIndex = stageIndexForName!["Narshe Elder's House"],
				destPos = vec3(8, 2, 0),
			}
			Entrance{
				stage = stage,
				standPos = vec3(52, 21, 11),
				destStageIndex = stageIndexForName!["Narshe Treasure House"],
				destPos = vec3(4, 2, 0),
			}
			Entrance{
				stage = stage,
				standPos = vec3(49, 46, 11),
				destStageIndex = stageIndexForName!["Narshe Arvis' House"],
				destPos = vec3(3, 7, 0),
			}
			Entrance{
				stage = stage,
				standPos = vec3(32, 46, 7),
				destStageIndex = stageIndexForName!["Narshe Old Man's House"],
				destPos = vec3(3, 13, 3),
			}
			Entrance{
				stage = stage,
				standPos = vec3(33, 8, 1),
				destStageIndex = stageIndexForName!["Narshe Tutorial House"],
				destPos = vec3(26, 2, 0),
			}
		end,
		onClientExitBorder = |stage, ent|do	-- remap edges
			local client = ent!.army!.client
			if ent.standPos.x < 0
			or ent.standPos.x >= stage.size.x
			or ent.standPos.y < 0
			then
				ent.army:moveToStage(
					loadStage(stageIndexForName!["World of Balance Cube Side 1"], client),
					vec3(60, 34, 0)
				)
				ent.army:turnView(2)
			elseif ent.standPos.y >= stage.size.y then
				ent.army:moveToStage(
					loadStage(stageIndexForName!["Narshe 2"], client),
					vec3(10, 0, 1)
				)
			end
		end,
	}

	-- tempted to merge this with Narshe ...
	stageArgs:insert{
		name = "Narshe 2",
		voxelmap = "Narshe 2",
		sheet = sheetBlobIndexForName!['Narshe'],
		palette = paletteBlobIndexForName!['Narshe'],
		voxelmapCullSideFlags = 0x20,	-- outdoors
		useSunlight = true,
		onload = |stage|do
			Narshe2_onload(stage)

			Entrance{
				stage = stage,
				standPos = vec3(14, 29, 3),
				size = vec3(3, 1, 2),
				offsetDest = true,	-- 3x1 entrance => 3x1 exit
				destStageIndex = stageIndexForName!["Narshe North Caves"],
				destPos = vec3(10, 3, 0),
			}

			-- upper bridge exit, to caves loop-around-stairs
			Entrance{
				stage = stage,
				standPos = vec3(22, 19, 8),
				destStageIndex = stageIndexForName!["Narshe North Caves"],
				destPos = vec3(17, 15, 4),
			}

			-- exit bypass of the collapsed bridge, Narshe side
			Entrance{
				stage = stage,
				standPos = vec3(9, 31, 11),
				destStageIndex = stageIndexForName!["Narshe North Caves"],
				destPos = vec3(21, 31, 4),
			}

			-- exit bypass of the collapsed bridge, Cliff side
			Entrance{
				stage = stage,
				standPos = vec3(14, 31, 11),
				destStageIndex = stageIndexForName!["Narshe North Caves"],
				destPos = vec3(29, 31, 4),
			}
		end,
		exitBorderDestStageIndex = "Narshe",
		exitBorderDestPos = vec3(38, 63, 7),
	}
	stageArgs:insert{
		name = "Narshe Weapon Shop",
		voxelmap = "Narshe Weapon Shop",
		sheet = sheetBlobIndexForName!['Narshe Indoors'],
		palette = paletteBlobIndexForName!['Narshe Indoors'],
		exitBorderDestStageIndex = "Narshe",
		exitBorderDestPos = vec3(32, 31, 5),	-- can I do same as where I came from?
		voxelmapCullSideFlags = 0xff,	-- indoors
		useSunlight = false,
		onload = |stage|do
			scene.drawBackground = drawBackground_black

			replaceNarsheDoors(stage)
			stage:addLightsFor(|voxelIndex|
				voxelIndex & 0x3ff == 0x84
				or voxelIndex & 0x3ff == 0x296
			)

			Entrance{
				stage = stage,
				standPos = vec3(3, 14, 0),
				destStageIndex = stageIndexForName!["Narshe"],
				destPos = vec3(32, 31, 5),
			}
		end,
	}
	stageArgs:insert{
		name = "Narshe Armor Shop",
		voxelmap = "Narshe Armor Shop",
		sheet = sheetBlobIndexForName!['Narshe Indoors'],
		palette = paletteBlobIndexForName!['Narshe Indoors'],
		exitBorderDestStageIndex = "Narshe",
		exitBorderDestPos = vec3(43, 46, 11),
		voxelmapCullSideFlags = 0xff,	-- indoors
		useSunlight = false,
		onload = |stage|do
			scene.drawBackground = drawBackground_black

			replaceNarsheDoors(stage)
			stage:addLightsFor(|voxelIndex|
				voxelIndex & 0x3ff == 0x84
				or voxelIndex & 0x3ff == 0x296
			)

			Entrance{
				stage = stage,
				standPos = vec3(3, 10, 0),
				destStageIndex = stageIndexForName!["Narshe"],
				destPos = vec3(43, 46, 11),
			}
			Entrance{
				stage = stage,
				standPos = vec3(8, 14, 0),
				destStageIndex = stageIndexForName!["Narshe"],
				destPos = vec3(46, 47, 11),
			}
		end,
	}
	stageArgs:insert{
		name = "Narshe Item Shop",
		voxelmap = "Narshe Item Shop",
		sheet = sheetBlobIndexForName!['Narshe Indoors'],
		palette = paletteBlobIndexForName!['Narshe Indoors'],
		exitBorderDestStageIndex = "Narshe",
		exitBorderDestPos = vec3(41, 39, 5),
		voxelmapCullSideFlags = 0xff,	-- indoors
		useSunlight = false,
		onload = |stage|do
			scene.drawBackground = drawBackground_black

			replaceNarsheDoors(stage)
			stage:addLightsFor(|voxelIndex|
				voxelIndex & 0x3ff == 0x84
				or voxelIndex & 0x3ff == 0x296
			)

			Entrance{
				stage = stage,
				standPos = vec3(3, 1, 0),
				destStageIndex = stageIndexForName!["Narshe"],
				destPos = vec3(41, 39, 5),
			}
		end,
	}
	stageArgs:insert{
		name = "Narshe Relic Shop",
		voxelmap = "Narshe Relic Shop",
		sheet = sheetBlobIndexForName!['Narshe Indoors'],
		palette = paletteBlobIndexForName!['Narshe Indoors'],
		exitBorderDestStageIndex = "Narshe",
		exitBorderDestPos = vec3(29, 36, 5),
		voxelmapCullSideFlags = 0xff,	-- indoors
		useSunlight = false,
		onload = |stage|do
			scene.drawBackground = drawBackground_black

			replaceNarsheDoors(stage)
			stage:addLightsFor(|voxelIndex|
				voxelIndex & 0x3ff == 0x84
				or voxelIndex & 0x3ff == 0x296
			)

			Entrance{
				stage = stage,
				standPos = vec3(10, 3, 0),
				destStageIndex = stageIndexForName!["Narshe"],
				destPos = vec3(29, 36, 5),
			}
		end,
	}
	stageArgs:insert{
		name = "Narshe Inn",
		voxelmap = "Narshe Inn",
		sheet = sheetBlobIndexForName!['Narshe Indoors'],
		palette = paletteBlobIndexForName!['Narshe Indoors'],
		exitBorderDestStageIndex = "Narshe",
		exitBorderDestPos = vec3(41, 25, 2),
		voxelmapCullSideFlags = 0xff,	-- indoors
		useSunlight = false,
		onload = |stage|do
			scene.drawBackground = drawBackground_black

			replaceNarsheDoors(stage)
			stage:addLightsFor(|voxelIndex|
				voxelIndex & 0x3ff == 0x84
				or voxelIndex & 0x3ff == 0x296
			)

			Entrance{
				stage = stage,
				standPos = vec3(6, 1, 0),
				destStageIndex = stageIndexForName!["Narshe"],
				destPos = vec3(41, 25, 2),
			}
		end,
	}
	stageArgs:insert{
		name = "Narshe Elder's House",
		voxelmap = "Narshe Elder's House",
		sheet = sheetBlobIndexForName!['Narshe Indoors'],
		palette = paletteBlobIndexForName!['Narshe Indoors'],
		exitBorderDestStageIndex = "Narshe",
		exitBorderDestPos = vec3(18, 38, 13),
		voxelmapCullSideFlags = 0xff,	-- indoors
		useSunlight = false,
		onload = |stage|do
			scene.drawBackground = drawBackground_black

			replaceNarsheDoors(stage)
			stage:addLightsFor(|voxelIndex|
				voxelIndex & 0x3ff == 0x84
				or voxelIndex & 0x3ff == 0x296
			)

			Entrance{
				stage = stage,
				standPos = vec3(8, 1, 0),
				destStageIndex = stageIndexForName!["Narshe"],
				destPos = vec3(18, 39, 12),
			}
		end,
	}
	stageArgs:insert{
		name = "Narshe Treasure House",
		voxelmap = "Narshe Treasure House",
		sheet = sheetBlobIndexForName!['Narshe Indoors'],
		palette = paletteBlobIndexForName!['Narshe Indoors'],
		exitBorderDestStageIndex = "Narshe",
		exitBorderDestPos = vec3(52, 20, 11),
		voxelmapCullSideFlags = 0xff,	-- indoors
		useSunlight = false,
		onload = |stage|do
			scene.drawBackground = drawBackground_black

			replaceNarsheDoors(stage)
			stage:addLightsFor(|voxelIndex|
				voxelIndex & 0x3ff == 0x84
				or voxelIndex & 0x3ff == 0x296
			)

			Entrance{
				stage = stage,
				standPos = vec3(4, 1, 0),
				destStageIndex = stageIndexForName!["Narshe"],
				destPos = vec3(52, 20, 11),
			}
		end,
	}
	stageArgs:insert{
		name = "Narshe Arvis' House",
		voxelmap = "Narshe Arvis' House",
		sheet = sheetBlobIndexForName!['Narshe Indoors'],
		palette = paletteBlobIndexForName!['Narshe Indoors'],
		exitBorderDestStageIndex = "Narshe",
		exitBorderDestPos = vec3(49, 45, 11),
		voxelmapCullSideFlags = 0xff,	-- indoors
		useSunlight = false,
		onload = |stage|do
			scene.drawBackground = drawBackground_black

			replaceNarsheDoors(stage)
			stage:addLightsFor(|voxelIndex|
				voxelIndex & 0x3ff == 0x84
				or voxelIndex & 0x3ff == 0x296
			)

			Entrance{
				stage = stage,
				standPos = vec3(3, 6, 0),
				destStageIndex = stageIndexForName!["Narshe"],
				destPos = vec3(49, 45, 11),
			}
		end,
	}
	stageArgs:insert{
		name = "Narshe Old Man's House",
		voxelmap = "Narshe Old Man's House",
		sheet = sheetBlobIndexForName!['Narshe Indoors'],
		palette = paletteBlobIndexForName!['Narshe Indoors'],
		exitBorderDestStageIndex = "Narshe",
		exitBorderDestPos = vec3(32, 45, 7),
		voxelmapCullSideFlags = 0xff,	-- indoors
		useSunlight = false,
		onload = |stage|do
			scene.drawBackground = drawBackground_black

			replaceNarsheDoors(stage)
			stage:addLightsFor(|voxelIndex|
				voxelIndex & 0x3ff == 0x84
				or voxelIndex & 0x3ff == 0x296
			)

			Entrance{
				stage = stage,
				standPos = vec3(3, 12, 3),
				destStageIndex = stageIndexForName!["Narshe"],
				destPos = vec3(32, 45, 7),
			}
		end,
	}

--#include stageargs_tutorial_house.lua

	stageArgs:insert{
		name = "Narshe North Caves",
		voxelmap = "Narshe North Caves",
		sheet = sheetBlobIndexForName!['Narshe Mines'],
		palette = paletteBlobIndexForName!['Narshe Mines'],
		exitBorderDestStageIndex = "Narshe 2",
		exitBorderDestPos = vec3(15, 28, 1),
		voxelmapCullSideFlags = 0xff,	-- indoors
		onload = |stage|do
			NarsheNorthCaves_onload(stage)

			-- exit front door to outside
			Entrance{
				stage = stage,
				standPos = vec3(10, 2, 0),
				size = vec3(3, 1, 2),
				offsetDest = true,	-- 3x1 entrance => 3x1 exit
				destStageIndex = stageIndexForName!["Narshe 2"],
				destPos = vec3(14, 28, 3),
			}

			-- exit loop-around-stairs to upper bridge
			Entrance{
				stage = stage,
				standPos = vec3(16, 15, 4),
				destStageIndex = stageIndexForName!["Narshe 2"],
				destPos = vec3(21, 19, 8),
			}

			-- exit bypass of the collapsed bridge Narshe-to-Cliff, Narshe-side
			Entrance{
				stage = stage,
				standPos = vec3(20, 31, 4),
				destStageIndex = stageIndexForName!["Narshe 2"],
				destPos = vec3(8, 31, 11),
			}

			-- exit bypass of the collapsed bridge Narshe-to-Cliff, Cliff-side
			Entrance{
				stage = stage,
				standPos = vec3(30, 31, 4),
				destStageIndex = stageIndexForName!["Narshe 2"],
				destPos = vec3(15, 31, 11),
			}

		end,
	}

	-------------------------------- INTRO NARSHE --------------------------------

	stageArgs:insert{
		name = 'Narshe Intro Cliff - Intro',
		voxelmap = 'Narshe Intro Cliff',
		sheet = sheetBlobIndexForName!['Narshe'],
		palette = paletteBlobIndexForName!['Narshe'],
		exitBorderDestStageIndex = "Narshe",
		exitBorderDestPos = vec3(38, 0, 1),
		turnDirIndex = 2,
		voxelmapCullSideFlags = 0x20,	-- outdoors voxelmap = render all sides (except bottom)
		useSunlight = true,
	}
	stageArgs:insert{
		name = "Narshe - Intro",
		voxelmap = "Narshe",
		sheet = sheetBlobIndexForName!['Narshe'],
		palette = paletteBlobIndexForName!['Narshe'],
		voxelmapCullSideFlags = 0x20,	-- outdoors
		useSunlight = true,
		onload = |stage|do
			Narshe_onload(stage)

			-- TODO ... touch triggers dont want to stand, they will need to float in the air or something
			TouchTrigger{
				stage = stage,
				pos = vec3(37, 25, 2),
				size = vec3(3, 1, 2),
				once = true,
				onPlayerTouch = |triggerEnt,playerEnt|do
					local client = playerEnt!.army!.client
					playerFightRandomPlacement(client, 'Guard', 'Guard')	-- TODO use formation #? meh.
				end,
			}

			TouchTrigger{
				stage = stage,
				pos = vec3(42, 24, 2),
				size = vec3(1, 2, 2),
				once = true,
				onPlayerTouch = |triggerEnt,playerEnt|do
					local client = playerEnt!.army!.client
					playerFightRandomPlacement(client, 'Lobo')
				end,
			}

			TouchTrigger{
				stage = stage,
				pos = vec3(37, 37, 5),
				size = vec3(3, 3, 2),
				once = true,
				onPlayerTouch = |triggerEnt, playerEnt|do
					local client = playerEnt!.army!.client
					playerFightRandomPlacement(client, 'Lobo', 'Lobo')
				end,
			}

			TouchTrigger{
				stage = stage,
				pos = vec3(37, 46, 6),
				size = vec3(3, 1, 2),
				once = true,
				onPlayerTouch = |triggerEnt, playerEnt|do
					local client = playerEnt!.army!.client
					playerFightRandomPlacement(client, 'Guard', 'Lobo', 'Lobo')
				end,
			}
		end,
		onClientExitBorder = |stage, ent|do	-- remap edges
			local client = ent!.army!.client
			if ent.standPos.x < 0
			or ent.standPos.x >= stage.size.x
			or ent.standPos.y < 0
			then
				-- can't leave.
				-- TODO do this but at the arch entrance of the city
				ent.standPos:set(ent.lastStandPos)
			elseif ent.standPos.y >= stage.size.y then
				ent.army:moveToStage(
					loadStage(stageIndexForName!["Narshe 2 - Intro"], client),
					vec3(10, 0, 1)
				)
			end
		end,
	}
	-- merge this and Narshe?
	stageArgs:insert{
		name = "Narshe 2 - Intro",
		voxelmap = "Narshe 2",
		sheet = sheetBlobIndexForName!['Narshe'],
		palette = paletteBlobIndexForName!['Narshe'],
		voxelmapCullSideFlags = 0x20,	-- outdoors
		useSunlight = true,
		onload = |stage|do
			Narshe2_onload(stage)

			Entrance{
				stage = stage,
				standPos = vec3(14, 29, 3),
				size = vec3(3, 1, 2),
				offsetDest = true,	-- 3x1 entrance => 3x1 exit

				-- TODO make this the intro version of this stage:
				destStageIndex = stageIndexForName!["Narshe North Caves - Intro"],
				destPos = vec3(10, 3, 0),
			}

			TouchTrigger{
				stage = stage,
				pos = vec3(13, 16, 1),
				size = vec3(3, 1, 3),
				once = true,
				onPlayerTouch = |triggerEnt, playerEnt|do
					local client = playerEnt!.army!.client
					playerFightRandomPlacement(client, 'Guard', 'Guard', 'Vomammoth', 'Vomammoth')
				end,
			}
		end,
	}

	stageArgs:insert{
		name = "Narshe North Caves - Intro",
		voxelmap = "Narshe North Caves",
		sheet = sheetBlobIndexForName!['Narshe Mines'],
		palette = paletteBlobIndexForName!['Narshe Mines'],
		exitBorderDestStageIndex = "Narshe 2",
		exitBorderDestPos = vec3(15, 28, 1),
		voxelmapCullSideFlags = 0xff,	-- indoors
		useSunlight = false,

		onClientStep = |:, playerEnt|do
			-- that has uint16[4],
			-- and the lower 10 bits are the formation #
			-- into formations[]
			-- which has .monster1 thru .monster6
			-- TODO rip those blobs and use them here
			-- and then support battle-groups and batlte-formations
			-- until then ...
			local army = playerEnt!.army
			local client = army!.client
			-- encounter rate is based on tile properties (rarely ... but it is at least in the first Narshe & Figaro zones ...)
			-- and on whether you have charm bangle equipped.
			client.worldEncounterStepCounter += 192 * army:getEncounterRate()
			local r = math.random(0,255)
			if r >= (client.worldEncounterStepCounter >> 8) then return end
			client.worldEncounterStepCounter = 0

			-- pick from monsterRandomBattles[0x39]
			playerFightRandomPlacement(client, getMonsterRandomBattle(0x39):unpack())
		end,

		onload = |stage|do
			NarsheNorthCaves_onload(stage)

			-- add the wall to the esper
			-- hmm if voxels are in stages are shared in multiplayer,
			-- maybe I should add this as an ent that is only drawn in client update?
			local setTritochCaveDoor = |v|do
				for i=0,2 do
					for j=0,2 do
						vset(stage.voxelmapIndex, 14+i, 32, 1+j, v)
					end
				end
			end
			setTritochCaveDoor(0x40000bda)

			-- exit outside
			Entrance{
				stage = stage,
				standPos = vec3(10, 2, 0),
				size = vec3(3, 1, 2),
				offsetDest = true,	-- 3x1 entrance => 3x1 exit
				destStageIndex = stageIndexForName!["Narshe 2 - Intro"],
				destPos = vec3(14, 28, 3),
			}

			-- break down the wall
			TouchTrigger{
				stage = stage,
				pos = vec3(14, 31, 0),
				size = vec3(3, 1, 2),
				once = true,
				onPlayerTouch = |triggerEnt, playerEnt|do
					local client = playerEnt!.army!.client
					-- TODO "let me handle this" etc
					setTritochCaveDoor(0xffffffff)
				end,
			}

			-- fight whelk
			TouchTrigger{
				stage = stage,
				pos = vec3(14, 33, 0),
				size = vec3(3, 1, 2),
				once = true,
				onPlayerTouch = |triggerEnt, playerEnt|do
					local client = playerEnt!.army!.client
					playerFightRandomPlacement(client, 'Whelk', 'Head')
				end,
			}

			-- TODO put Tritoch up there too, doing nothing
		end,
	}

	-------------------------------- WOB REST --------------------------------

	stageArgs:insert{
		name = "Sabin's House",
		voxelmap = "Sabin's House",
		sheet = sheetBlobIndexForName!['generic'],
		palette = paletteBlobIndexForName!['generic'],
		exitBorderDestStageIndex = "World of Balance Cube Side 1",	-- Entrance's map
		onExitTurnDirIndex = 2,	-- opposite the Entrance's turnDirIndex
		exitBorderDestPos = vec3(54, 100, 0),	-- Entrance's standPos - 1
		voxelmapCullSideFlags = 0x20,	-- outdoors
		onload=|stage|do
			scene.drawBackground = drawBackground_sky
		end,
	}
	stageArgs:insert{
		name = "Thamasa",
		voxelmap = "Thamasa",
		sheet = sheetBlobIndexForName!['generic'],
		palette = paletteBlobIndexForName!['generic'],
		exitBorderDestStageIndex = "World of Balance Cube Side 2",	-- Entrance's map
		onExitTurnDirIndex = 2,	-- opposite the Entrance's turnDirIndex
		exitBorderDestPos = vec3(36, 127, 0),	-- Entrance's standPos - 1
		voxelmapCullSideFlags = 0x20,	-- outdoors
		onload=|stage|do
			scene.drawBackground = drawBackground_sky
			-- TODO load NPCs
		end,
	}

	stageArgs:insert{
		name = "Figaro Castle Library",
		voxelmap = "Figaro Castle Library",
		sheet = sheetBlobIndexForName!['generic'],
		palette = paletteBlobIndexForName!['generic'],
		exitBorderDestStageIndex = "World of Balance Cube Side 1",	-- Entrance's map
		onExitTurnDirIndex = 2,	-- opposite the Entrance's turnDirIndex
		exitBorderDestPos = vec3(80, 77, 0),	-- Entrance's standPos - 1
		voxelmapCullSideFlags = 0xff,	-- indoors
		onload=|stage|do
			scene.drawBackground = drawBackground_black
		end,
	}
end

for index,args in ipairs(stageArgs) do
	args.index = index
	args.voxelmapIndex = voxelmapIndexForName![args.voxelmap]
end
stageIndexForName = {}
for index,args in ipairs(stageArgs) do
	assert(not stageIndexForName[args.name], "got two "..tostring(args.name))
	stageIndexForName[args.name] = index
end

-- [[ remap since I can't remap sooner due to chicken-and-the-egg problem
for _,args in pairs(stageArgs) do
	if args.exitBorderDestStageIndex then
		args.exitBorderDestStageIndex = stageIndexForName![args.exitBorderDestStageIndex]
	end
end
--]]

-- hmm, should loadStage be for server pre-client (as 'scene' has been designed so far?)
-- but then we still want a separate 'onClientLoad' or whatever for assigning 'useSunlight' etc client properties ...
loadStage = |index, client|do
	local args = stageArgs![index]

	-- lazy hack for now, if a client enters a stage then set its lighting stuff up
	if client then
		client.useSunlight = args.useSunlight ?? true	-- default to true? or only set if args has set?
	end

	-- already loaded
	if stages[index] then
		return stages[index]
	end

	args = table(args)
	-- take out 'onload' before passing to stage
	local onload = args.onload
	args.onload = nil
	local stage = Stage(args)

	if args.voxelmapCullSideFlags then
		poke(ramaddr'voxelmapCullSideFlags', args.voxelmapCullSideFlags)
	end

	onload?(stage)
	stages[index] = stage
	return stage
end
unloadStage = |index|do
	-- TODO don't do this if there are players active?
	-- or dont have this function? and only auto-unload when no players are active?
	stages[index] = nil
end


-- where to put backgrounds...
drawBackground_black = |:, screenWidth, screenHeight| do
	cls(colors.black)
end
drawBackground_narsheIntro = |:, screenWidth, screenHeight| do
	--cls(colors.black)
	local pushPal = peek(ramaddr'paletteBlobIndex', magitechPalette)
	poke(ramaddr'paletteBlobIndex', 26)
	spr(
		sheetBlobIndexForName!['Narshe Cliff Background'] << 10,
		0, -4,		-- x, y
		32, 32,		-- w, h
		0,
		screenWidth / 256,			-- scaleX
		screenHeight / 256 * 1.25	-- scaleY
	)
	poke(ramaddr'paletteBlobIndex', pushPal)
end
drawBackground_sky = |:, screenWidth, screenHeight| do
	spr(
		716 | (sheetBlobIndexForName!['generic'] << 10),
		0, 0, 20, 10,
		0,
		screenWidth / 160,
		screenHeight / 80
	)
end

-- TODO game holds multipel stages? idk how should server setup work?
-- then scene:start should be per-client ... i.e. use startClient more
--scene = scene_1			-- testing map, in Narshe atm
--scene = scene_2			-- sabin in figaro library discovers how Yahweh killed Satan to create Earth
--scene = scene_3			-- WoB flat side outside Narshe
--scene = scene_4			-- Narshe Intro
scene = scene_tutorial_house

scene:start()
