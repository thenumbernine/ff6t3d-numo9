-- require these at least once for their initial setup.
require 'jobs'					-- first?
require 'charstats'				-- needs to go before items, because items uses job list for flags
require 'items'					-- bottom of items will map charBaselineStats.equip* to items
require 'spells'				-- goes before skills
require 'skills'				-- bottom of skills will map jobs.skills to skills[] and map item.cast*  to spells[]
--require 'attributes' here?
require 'monsterstats'			-- needs to go after items and skills and spells
require 'autotile'				-- setup FC API autotile

local vec2 = require 'vec.vec2'
local vec3 = require 'vec.vec3'
local getAspectRatio = require 'numo9.screen'.getAspectRatio
local threads = require 'util'.threads
local fork = require 'util'.fork
local Window = require 'window'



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

-- font fixed-width
-- TODO auto build this at cart load based on font[0] ?
local fontWidthAddr = ramaddr'fontWidth'
for i=0,255 do
	poke(fontWidthAddr+i,8)
end

math.randomseed(tstamp())

--mode(42)	-- 16:9 480x270x8bpp-indexed
mode(255)	-- native-resolution mode
--local screenSize = vec2(480, 270)

-- only used in main
local game = {
	time = 0,
	done = false,
	paused = false,
}

-- global for console's sake.  only used in main.
clients = {}	-- key = connID

-- FC API:
onconnect=|connID|do
	local Client = require 'client'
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
					text = ' Auto-Generated Game',
					onSelect = |win|do
						-- close = continue
						win:close()

						-- global
						scene = require 'ff6.scene'		-- my attempt to auto-generated the whole game
						scene?:start()
					end,
				},
				{
					text = ' Voxel Handmade Game',
					onSelect = |win|do
						-- close = continue
						win:close()

						-- global
						scene = require 'scene_4'			-- my start at a Narshe Intro
						scene?:start()
					end,
				},
				-- [[ TODO
				-- put treasures and npcs on the entrance side
				-- put the formation-battle guy at the doorway
				-- and upon talking to him
				--  have him pop up the formation select
				-- and upon ok, teleport to the colosseum (or delay until you walk out yourself)
				{
					text = ' Colosseum Fight',
					onSelect = |win|do
						win:close()
						scene = require 'scene_colosseum_testing'
						scene?:start()
					end,
				},
				--]]
				{
					text = ' Testing',
					onSelect = |win|do
						-- how come doing a second modal window is messing things up?
						fork(||do
							local scene_1 = require 'scene_1'
							local monsterStats = require 'monsterstats'
							local range = require 'ext.range'

							local formationNames = range(-1,0x240-1)	-- numMonsterBattleFormations
							:mapi(|formationIndex|do
								if formationIndex == -1 then return '-1: none' end
								return '#'..formationIndex..': '
								..monsterStats.getFormationMonsters(formationIndex)
									.monsters:mapi(|monster| monster.name)
									:concat', '
							end)

							scene_1.formationIndex = 432
							local formationName = formationNames[2+(scene_1.formationIndex or -1)]

							local monsterCountIndex = 1	-- none
							local treasureCountIndex = 2
							local npcCountIndex = 4
							local options = table{0,5,10,20,40}

							local optionsWin, refresh
							refresh=||do
								scene_1.monsterCount = options[monsterCountIndex]
								scene_1.treasureCount = options[treasureCountIndex]
								scene_1.npcCount = options[npcCountIndex]
								optionsWin:setLines(
									table{
										{
											text = 'Monsters: '..scene_1.monsterCount,
											onSelect = ||do
												monsterCountIndex %= #options
												monsterCountIndex += 1
												refresh()
											end,
										},
										{
											text = 'Formation Battle: '..formationName,
											onSelect = ||do
												fork(||do
													local formationIndexPlus2
													formationName, formationIndexPlus2 = client:prompt(formationNames)
													scene_1.formationIndex = formationIndexPlus2-2
													if scene_1.formationIndex == -1 then scene_1.formationIndex = nil end
													refresh()
												end)
											end,
										},
										{
											text = 'Treasures: : '..scene_1.treasureCount,
											onSelect = ||do
												treasureCountIndex %= #options
												treasureCountIndex += 1
												refresh()
											end,
										},
										{
											text = 'NPCs : : '..scene_1.npcCount,
											onSelect = ||do
												npcCountIndex %= #options
												npcCountIndex += 1
												refresh()
											end,
										},
										{
											text = scene_1.isDay and 'day' or 'night',
											onSelect = ||do
												scene_1.isDay = not scene_1.isDay
												refresh()
											end,
										},
										{},
									}:append(table{
										"Colosseum",
										"Sabin's House",
										"Thamasa",
										"Orbonne Monestary",
										"Figaro Castle Library",
										"Narshe",
										"World of Balance Cube Side 1",
									}:mapi(|text|{
										text = text,
										onSelect = |optionsWin|do
											-- close = continue
											optionsWin:close()
											win:close()

											scene_1.stageName = text

											-- set global
											scene = scene_1

											--[[ TODO options:
											... and then options for day vs night
											... and then options for monsters or not
											--]]
											scene?:start()
										end,
									}))
								)
							end
							optionsWin = Window{
								client = client,
							}
							refresh()
							optionsWin:doModal()
						end)
					end,
				},
				{
					text = ' Tutorial House',
					onSelect = |win|do
						-- close = continue
						win:close()

						-- global
						scene = require 'scene_tutorial_house'
						scene?:start()
					end,
				},
				{
					text = ' Sabin in Figaro Library',
					onSelect = |win|do
						-- close = continue
						win:close()

						-- global
						scene = require 'scene_2'			-- sabin in figaro library discovers how Yahweh killed Satan to create Earth
						scene?:start()
					end,
				},
				{
					text = ' WoB Outside Narshe',
					onSelect = |win|do
						-- close = continue
						win:close()

						-- global
						scene = require 'scene_3'			-- WoB flat side outside Narshe
						scene?:start()
					end,
				},
			}:append(hasSaveData and {
				{
					text = 'Load Game',
					onSelect = |win|do
						-- does this still work?
						client:load()
						loaded = true

						-- TODO FIXME scene vs stage...
						-- I want to get rid of the 'scene' object...
						-- but what to do with it ...
						-- atm now you need to know what scene you saved with ...
						-- I'll just do the autogen one for now ...
						scene = require 'ff6.scene'		-- my attempt to auto-generated the whole game
						-- ... but don't run start() ... cuz thatll start the script...
						-- oh it doesn't have start anyways...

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

local UI = require 'ui'

--[[
client vs server separation:
draw() is run serverside, per-connection.
--]]
-- FC API:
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

	if scene and scene.updateClient then scene:updateClient(client) end

	-- update here or in update()?
	client:update()

	client:render()
end

local stages = require 'stages'.stages

-- FC API:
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

		if scene and scene.update then scene:update() end
		threads:update()
	end
end
