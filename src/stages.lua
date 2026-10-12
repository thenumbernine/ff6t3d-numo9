local vec2 = require 'vec.vec2'
local vec3 = require 'vec.vec3'
local box3 = require 'vec.box3'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local voxelmapIndexForName = require 'blobs'.voxelmapIndexForName
local dataBlobIndexForName = require 'blobs'.dataBlobIndexForName
local Stage = require 'stage'
local AutogenStage = require 'ff6.autogen-stage'
-- all for random monster battles in vanilla game...
local fork = require 'util'.fork
local Army = require 'army'
local ClientAbs = require 'clientabs'
local PointLight = require 'entity.pointlight'
local NarsheDoor = require 'entity.narshedoor'
local ChimneySmoke = require 'entity.chimneysmoke'
local PipeSteam = require 'entity.pipesteam'
local MineGears = require 'entity.minegears'
local NarsheWindmill = require 'entity.narshewindmill'
local NarsheMinesTorch = require 'entity.narsheminestorch'
local NarsheMinesLamp = require 'entity.narshemineslamp'
local TouchTrigger = require 'entity.touchtrigger'
local Entrance = require 'entity.entrance'
local Battle = require 'battle'
local Monster = require 'entity.monster'
local monsterStats = require 'monsterstats'.monsterStats
local getMonsterRandomBattleArgs = require 'monsterstats'.getMonsterRandomBattleArgs
local randomBattleOptions = require 'ff6.monster-formations'.randomBattleOptions
local worldSectorRandomBattlesPerTerrain = require 'ff6.monster-formations'.worldSectorRandomBattlesPerTerrain


-- used for the autogen 2D WoB WoR monsters
local tilePropsDataBlobBaseIndex = dataBlobIndexForName!['generated world 0 tile props']

-- defined later
local loadStage, unloadStage

-- These are currently indexed by stage-index.
-- Allocate them upon request and free them when all client-players have left
-- TODO rename this to `scene` list, and replace 'scenes' with something about loading startup configurations or something
local stages = table()
local stageIndexForName = {}
local stageArgs = table()

stageArgs:insert{
	name = "Orbonne Monestary",
	voxelmap = "Orbonne Monestary",
	sheet = sheetBlobIndexForName!['generic'],
	palette = paletteBlobIndexForName!['generic'],
	voxelmapCullSideFlags = 0x20,	-- outdoors
	drawBackground = Stage.drawBackground_sky,
}

stageArgs:insert{
	name = "Temp Procedural World",
	voxelmap = "Temp Procedural World",
	sheet = sheetBlobIndexForName!['generic'],
	palette = paletteBlobIndexForName!['generic'],
	voxelmapCullSideFlags = 0x20,	-- outdoors
	drawBackground = Stage.drawBackground_sky,
}

-------------------------------- WOB WORLD MAP --------------------------------

-- used here and in the autogen levels onClientStep
local entStepShouldBattle = |leader, rateModifier|do
	local army = leader.army
	if not army then
		return print('!!! DANGER !!! Stages.entStepShouldBattle leader lost army !!!\n'..traceback())
	end
	local client = leader.client
	if not client then
		return print('!!! DANGER !!! Stages.entStepShouldBattle leader lost client !!!\n'..traceback())
	end
	-- encounter rate is based on tile properties (rarely ... but it is at least in the first Narshe & Figaro zones ...)
	-- and on whether you have charm bangle equipped.
	client.worldEncounterStepCounter += 192 * (rateModifier or 1) * army:getEncounterRate()
	-- I think this doesn't get reset until the next battle...
	if client.worldEncounterNext >= (client.worldEncounterStepCounter >> 8) then return false end

	-- reset
	client.worldEncounterStepCounter = 0
	client.worldEncounterNext = math.random(0,255)

	return true
end

-- in my hand-made world maps
-- not called unless you assign onClientStep to this:
-- TODO just use Stage.battleAgainstFormation like vanilla does?
local onClientStepWorld = |:,leader| do
	if not entStepShouldBattle(leader) then return end

	-- insert some random monsters
	-- start up a random battle

	local x,y,z = leader.standPos:unpack()
	local cubeSideSize = 144
	x = math.clamp(x, 0, cubeSideSize-1)
	y = math.clamp(y, 0, cubeSideSize-1)
	local worldSide = self.voxelmapIndex - voxelmapIndexForName['World of Balance Cube Side 1']
	local addr = blobaddr('data', dataBlobIndexForName.worldTilePropLayout) + ((x + cubeSideSize * (y + cubeSideSize * worldSide)) << 2)
	local v = peekl(addr)

	-- WorldMapTileProps_t:
	local blocksChocobo = 0 ~= (v & 1)
	local airshipCantLand = 0 ~= (v & 2)
	local airshipShadow = (v >> 2) & 3
	local blocksWalking = 0 ~= (v & 0x10)
	local forest = 0 ~= (v & 0x20)
	local monsters = 0 ~= (v & 0x40)
	local unknown07 = 0 ~= (v & 0x80)
	local battleBG = (v >> 8) & 0xF
	local unknown = 0 ~= (v & 0x1000)
	local veldt = 0 ~= (v & 0x2000)
	local phoenixCave = 0 ~= (v & 0x4000)
	local kefkasTower = 0 ~= (v & 0x8000)
	-- battle group ... points into data 29 ... which then points into data in 26, 27, 28
	local encounterOptionsIndex = (v >> 16) & 0xFF


	--pick a random formation ... (is it 5:5:5:1? I have this in a function somewhere else...)
	local randomBattleOption = randomBattleOptions![1+encounterOptionsIndex]
	local formationIndex = table.pickRandom(randomBattleOption)
	if not formationIndex then return end	-- I think it's always there...
	local formations = require 'ff6.monster-formations'.formations
	local formation = formations![1+formationIndex]
	local chooseFromNextFour = randomBattleOption.chooseFromNextFour

	local monsterArmy = Army{
		affiliation = 'evil',
		client = ClientAbs(),	-- dummy client for enemies
	}
	local battleBox = box3(
		(leader.standPos - Battle.radius):floor(),
		(leader.standPos + Battle.radius):floor()
	)

	local s = ''
	local sep = ''
	for j=1,6 do
		local monsterIndex = formation.monsters[j]
		if monsterIndex
		and monsterIndex < 384	-- filter out inactive monsters
		then
			-- add this monster
			local e = Monster(
				table.union(
					{},
					monsterStats[monsterIndex+1],
					{
						stage = self,
						standPos = leader.standPos + vec3(math.random(-5,5), math.random(-5, 5), 0),
						dirIndex = math.random(0, 3),
						army = monsterArmy,
					}
				)
			)
			-- TODO monster jobs
			-- until then, just clear the anim to use the spriteIndex
			e.anim = nil
			if not battleBox:contains(e.standPos) then
				battleBox:stretch(e.standPos)
			end
		end
	end

	if #monsterArmy.ents == 0 then return end

	--[[ force only our new monters into our battle
	Battle{
		stage = self,
		bbox = battleBBox,
		armies = {
			leader!.army,
			monsterArmy,
			-- TODO include neighboring players ...
			-- TODO use
		},
	}
	--]]
	-- [[ rope in other players nearby
	-- (notice this might not create the battle if the monsters were placed too far away or something)
	leader:checkForBattleByProximity(5)
	--]]
end

stageArgs:insert{
	name = "World of Balance Cube",
	voxelmap = "World of Balance Cube",
		-- TODO rebuild this but with the better world tiles
	sheet = sheetBlobIndexForName!['old quantized world map'],
	palette = paletteBlobIndexForName!['old quantized world map'],
	voxelmapCullSideFlags = 0x20,	-- outdoors
	drawBackground = Stage.drawBackground_sky,
	onload = |stage| do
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
	palette = paletteBlobIndexForName!['generated world'],
	onClientStep = onClientStepWorld,
	voxelmapCullSideFlags = 0x20,	-- outdoors
	drawBackground = Stage.drawBackground_sky,
	-- TODO all sides onClientExitBorder would be more concise if you had 2D<->3D mapping per-side somewhere ...
	onClientExitBorder = |stage, ent|do	-- remap edges
		local client = ent!.army!.client
		if ent.standPos.x < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 2"]),
				vec3(stage.size.x-1, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.x >= stage.size.x then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 4"]),
				vec3(0, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.y < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube North Pole"]),
				vec3(math.clamp(ent.standPos.x, 0, stage.size.x-1), stage.size.y-1, 0)
			)
		elseif ent.standPos.y >= stage.size.y then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube South Pole"]),
				vec3(0, math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), 0)
			)
			ent.army:turnView(-1)
		end
	end,
	onload = |stage|do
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
	palette = paletteBlobIndexForName!['generated world'],
	onClientStep = onClientStepWorld,
	voxelmapCullSideFlags = 0x20,	-- outdoors
	drawBackground = Stage.drawBackground_sky,
	onClientExitBorder = |stage, ent|do	-- remap edges
		local client = ent!.army!.client
		if ent.standPos.x < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 3"]),
				vec3(stage.size.x-1, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.x >= stage.size.x then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 1"]),
				vec3(0, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.y < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube North Pole"]),
				vec3(0, math.clamp(ent.standPos.x, 0, stage.size.x-1), 0)
			)
			ent.army:turnView(1)
		elseif ent.standPos.y >= stage.size.y then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube South Pole"]),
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
	palette = paletteBlobIndexForName!['generated world'],
	onClientStep = onClientStepWorld,
	voxelmapCullSideFlags = 0x20,	-- outdoors
	drawBackground = Stage.drawBackground_sky,
	onClientExitBorder = |stage, ent|do	-- remap edges
		local client = ent!.army!.client
		if ent.standPos.x < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 4"]),
				vec3(stage.size.x-1, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.x >= stage.size.x then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 2"]),
				vec3(0, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.y < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube North Pole"]),
				vec3(math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), 0, 0)
			)
			ent.army:turnView(2)
		elseif ent.standPos.y >= stage.size.y then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube South Pole"]),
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
	palette = paletteBlobIndexForName!['generated world'],
	onClientStep = onClientStepWorld,
	voxelmapCullSideFlags = 0x20,	-- outdoors
	drawBackground = Stage.drawBackground_sky,
	onClientExitBorder = |stage, ent|do	-- remap edges
		local client = ent!.army!.client
		if ent.standPos.x < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 1"]),
				vec3(stage.size.x-1, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.x >= stage.size.x then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 3"]),
				vec3(0, math.clamp(ent.standPos.y, 0, stage.size.y-1), 0)
			)
		elseif ent.standPos.y < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube North Pole"]),
				vec3(stage.size.x-1, math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), 0)
			)
			ent.army:turnView(-1)
		elseif ent.standPos.y >= stage.size.y then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube South Pole"]),
				vec3(math.clamp(ent.standPos.x, 0, stage.size.x-1), 0, 0)
			)
		end
	end,
}
stageArgs:insert{
	name = "World of Balance Cube North Pole",
	voxelmap = "World of Balance Cube North Pole",
	sheet = sheetBlobIndexForName!['World of Balance'],
	palette = paletteBlobIndexForName!['generated world'],
	onClientStep = onClientStepWorld,
	voxelmapCullSideFlags = 0x20,	-- outdoors
	drawBackground = Stage.drawBackground_sky,
	onClientExitBorder = |stage, ent|do	-- remap edges
		local client = ent!.army!.client
		if ent.standPos.x < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 2"]),
				vec3(math.clamp(ent.standPos.y, 0, stage.size.y-1), 0, 0)
			)
			ent.army:turnView(-1)
		elseif ent.standPos.x >= stage.size.x then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 4"]),
				vec3(math.clamp(stage.size.y-1-ent.standPos.y, 0, stage.size.y-1), 0, 0)
			)
			ent.army:turnView(1)
		elseif ent.standPos.y < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 3"]),
				vec3(math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), 0, 0)
			)
			ent.army:turnView(2)
		elseif ent.standPos.y >= stage.size.y then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 1"]),
				vec3(math.clamp(ent.standPos.x, 0, stage.size.x-1), 0, 0)
			)
		end
	end,
}
stageArgs:insert{
	name = "World of Balance Cube South Pole",
	voxelmap = "World of Balance Cube South Pole",
	sheet = sheetBlobIndexForName!['World of Balance'],
	palette = paletteBlobIndexForName!['generated world'],
	onClientStep = onClientStepWorld,
	voxelmapCullSideFlags = 0x20,	-- outdoors
	drawBackground = Stage.drawBackground_sky,
	onClientExitBorder = |stage, ent|do	-- remap edges
		local client = ent!.army!.client
		if ent.standPos.x < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 1"]),
				vec3(math.clamp(stage.size.y-1-ent.standPos.y, 0, stage.size.y-1), stage.size.x-1, 0)
			)
			ent.army:turnView(1)
		elseif ent.standPos.x >= stage.size.x then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 3"]),
				vec3(math.clamp(ent.standPos.y, 0, stage.size.y-1), stage.size.y-1, 0)
			)
			ent.army:turnView(-1)
		elseif ent.standPos.y < 0 then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 4"]),
				vec3(math.clamp(ent.standPos.x, 0, stage.size.x-1), stage.size.y-1, 0)
			)
			--ent.army:turnView(-1)
		elseif ent.standPos.y >= stage.size.y then
			ent.army:moveToStage(
				loadStage(stageIndexForName!["World of Balance Cube Side 2"]),
				vec3(math.clamp(stage.size.x-1-ent.standPos.x, 0, stage.size.x-1), stage.size.y-1, 0)
			)
			ent.army:turnView(2)
		end
	end,
}

local replaceNarsheDoors
do
	-------------------------------- NARSHE - COMMON --------------------------------
	-- stuff shared between Intro, WOB, and WOR

	replaceNarsheDoors = |stage|do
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

	local NarsheNorthCaves_onload = |stage|do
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
		drawBackground = Stage.drawBackground_sky,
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
					loadStage(stageIndexForName!["World of Balance Cube Side 1"]),
					vec3(60, 34, 0)
				)
				ent.army:turnView(2)
			elseif ent.standPos.y >= stage.size.y then
				ent.army:moveToStage(
					loadStage(stageIndexForName!["Narshe 2"]),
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
		drawBackground = Stage.drawBackground_sky,
		onload = |stage|do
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
		drawBackground = Stage.drawBackground_black,
		onload = |stage|do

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
		drawBackground = Stage.drawBackground_black,
		onload = |stage|do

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
		drawBackground = Stage.drawBackground_black,
		onload = |stage|do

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
		drawBackground = Stage.drawBackground_black,
		onload = |stage|do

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
		drawBackground = Stage.drawBackground_black,
		onload = |stage|do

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
		drawBackground = Stage.drawBackground_black,
		onload = |stage|do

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
		drawBackground = Stage.drawBackground_black,
		onload = |stage|do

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
		drawBackground = Stage.drawBackground_black,
		onload = |stage|do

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
		drawBackground = Stage.drawBackground_black,
		onload = |stage|do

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

require 'stageargs_tutorial_house'(stageArgs)

	stageArgs:insert{
		name = "Narshe North Caves",
		voxelmap = "Narshe North Caves",
		sheet = sheetBlobIndexForName!['Narshe Mines'],
		palette = paletteBlobIndexForName!['Narshe Mines'],
		exitBorderDestStageIndex = "Narshe 2",
		exitBorderDestPos = vec3(15, 28, 1),
		voxelmapCullSideFlags = 0xff,	-- indoors
		drawBackground = Stage.drawBackground_black,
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
		drawBackground = Stage.drawBackground_narsheIntro,
	}
	stageArgs:insert{
		name = "Narshe - Intro",
		voxelmap = "Narshe",
		sheet = sheetBlobIndexForName!['Narshe'],
		palette = paletteBlobIndexForName!['Narshe'],
		voxelmapCullSideFlags = 0x20,	-- outdoors
		useSunlight = true,
		drawBackground = Stage.drawBackground_sky,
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
					Stage.placeMonstersAndFightClient{
						client = client,
						monsters = {'Guard', 'Guard'},
					}	-- TODO use formation #? meh.
				end,
			}

			TouchTrigger{
				stage = stage,
				pos = vec3(42, 24, 2),
				size = vec3(1, 2, 2),
				once = true,
				onPlayerTouch = |triggerEnt,playerEnt|do
					local client = playerEnt!.army!.client
					Stage.placeMonstersAndFightClient{
						client = client,
						monsters = {'Lobo'},
					}
				end,
			}

			TouchTrigger{
				stage = stage,
				pos = vec3(37, 37, 5),
				size = vec3(3, 3, 2),
				once = true,
				onPlayerTouch = |triggerEnt, playerEnt|do
					local client = playerEnt!.army!.client
					Stage.placeMonstersAndFightClient{
						client = client,
						monsters = {'Lobo', 'Lobo'},
					}
				end,
			}

			TouchTrigger{
				stage = stage,
				pos = vec3(37, 46, 6),
				size = vec3(3, 1, 2),
				once = true,
				onPlayerTouch = |triggerEnt, playerEnt|do
					local client = playerEnt!.army!.client
					Stage.placeMonstersAndFightClient{
						client = client,
						monsters = {'Guard', 'Lobo', 'Lobo'},
					}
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
					loadStage(stageIndexForName!["Narshe 2 - Intro"]),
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
		drawBackground = Stage.drawBackground_sky,
		onload = |stage|do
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
					Stage.placeMonstersAndFightClient{
						client = client,
						monsters = {'Guard', 'Guard', 'Vomammoth', 'Vomammoth'},
					}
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
		drawBackground = Stage.drawBackground_black,

		onClientStep = |:, playerEnt|do
			if entStepShouldBattle(playerEnt) then
				-- pick from randomBattleOptions[1+0x39]
				Stage.battleAgainstFormation(client, 0x39)
			end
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
					Stage.placeMonstersAndFightClient{
						client = client,
						monsters = {'Whelk', 'Head'},
					}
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
		drawBackground = Stage.drawBackground_sky,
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
		drawBackground = Stage.drawBackground_black,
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
		drawBackground = Stage.drawBackground_sky,
		onload=|stage|do
			-- TODO load NPCs
		end,
	}

	stageArgs:insert{
		name = 'Colosseum',
		voxelmap = 'Colosseum',
		sheet = sheetBlobIndexForName!['generic'],
		palette = paletteBlobIndexForName!['generic'],
		--exitBorderDestStageIndex = "World of Ruin Cube Side idk",
		--exitBorderDestPos = idk
		--onExitTurnDirIndex = idk
		voxelmapCullSideFlags = 0x20,	-- outdoors? or nah? idk
		drawBackground = Stage.drawBackground_sky,
		onload=|stage|do
			-- TODO load NPCs
		end,
	}

	-- store the voxelmapIndex for these
	-- TODO does stage-args ever need voxelmapIndex?
	--  or can I just save it in Stage in ctor only?
	for index,args in ipairs(stageArgs) do
		args.voxelmapIndex = voxelmapIndexForName![args.voxelmap]
	end

	-- add autogen 2D game levels:
	require 'ff6.stageargs'(stageArgs)
end

-- save all indexes
for index,args in ipairs(stageArgs) do
	args.index = index
end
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
loadStage = |index|do
	local args = stageArgs![index]

	-- already loaded
	if stages[index] then
		return stages[index]
	end

	args = table.union({}, args)

	local stage
	if args.makeAutogenTilemaps then
		stage = AutogenStage(args)
	else
		stage = Stage(args)
	end

	stages[index] = stage

	stage?:onload()

	-- autogen stage battle stuff
	if args.randomBattleIndex
	or args.worldRandomBattles
	then
		assert.eq(stage.onClientStep, nil, "can't randomBattleIndex and onClientStep, TODO just fwd one to the other")

		local getVeldtRandomBattle = ||do
			-- pick a random formation flag that has been set
			local gameState = require 'ff6.gamestate'
			local formationFlags = table()
			--for i=0,575 do	-- all formations ever
			for i=0,383 do		-- is 384 the limit in vanilla game?
				local formation = require 'ff6.monster-formations'.formations[1+i]
				if gameState.formationFlag[i]
				and not (formation and formation.notOnVeldt)
				then
					formationFlags:insert(i)
				end
			end
			local randomBattleIndex = formationFlags:pickRandom()
print('picking veldt battle', randomBattleIndex)
			return randomBattleIndex
		end

		-- helper for all autogen stages:
		stage.doRandomBattleIndex = |:, randomBattleIndex, isVeldt|do
			local formationIndex
			if isVeldt then
				formationIndex = getVeldtRandomBattle()
			else
				if not randomBattleIndex then return end
				formationIndex, chooseNextFour = getMonsterRandomBattleArgs(randomBattleIndex)
			end
			if not formationIndex then
				print('!!! WARNING !!! doRandomBattleIndex failed to find a formationIndex')
			end
			local gameState = require 'ff6.gamestate'
			gameState.formationBattle(formationIndex, isVeldt)
		end

		-- script calls this to invoke a random-battle
		--  so this runs an extra getter on the randomBattleIndex
		-- (unlike above with grabs the index and encounter-rate in one fell swoop)
		stage.doRandomBattle = |:| do
			local playerEnt = gameState.client.army.leader
			local randomBattleIndex, rateModifier, isVeldt = self:getRandomBattleIndexAndRateModifier(playerEnt)
			self:doRandomBattleIndex(randomBattleIndex, isVeldt)
		end

		stage.onClientStep = |:, playerEnt|do
			local randomBattleIndex, rateModifier, isVeldt = self:getRandomBattleIndexAndRateModifier(playerEnt)
			if entStepShouldBattle(playerEnt, rateModifier) then
				-- TODO here lookup the world tile info and determine if it's veldt or not
				fork(||do
					self:doRandomBattleIndex(randomBattleIndex, isVeldt)
				end)
			end
		end

		-- currently only for autogen stages, so I'll use some generated-stage-specific stuff here ...
		local randomBattleIndex = args.randomBattleIndex
		if randomBattleIndex then
			stage.getRandomBattleIndexAndRateModifier = |:, playerEnt|(randomBattleIndex, nil)

		elseif args.worldRandomBattles then
			-- mapIndex = 0 or 1
			local mapIndex = args.originalIndex
			assert(mapIndex == 0 or mapIndex == 1, "worldRandomBattles only works for mapIndex 0 or 1, got "..tostring(mapIndex))
			local terrainForBattleBG = {[0]=0, 1, 2, 1, 0, 3, 0, 0}
			-- 0-3: <-> {normal, low, high, none}
			local rateModifierForEncounterRate = {[0]=1, .5, 2, 0}

			stage.getRandomBattleIndexAndRateModifier = |:, playerEnt|do
				local x = math.floor(math.clamp(playerEnt.pos.x, 0, 255))
				local y = math.floor(math.clamp(255 - playerEnt.pos.y, 0, 255))

				-- so the layout data is a lookup per-tile into the tileprops, which is a uint16 of flags
				local aux = stage.aux
				local zAndLayer = aux.zAndLayers[1]
				local layerInfo = aux.layerTilemaps[zAndLayer.layer]
				local tile55 = tget(layerInfo.tilemap, x + layerInfo.tilemapOfsX, y + layerInfo.tilemapOfsY)
				local tileIndex = ((tile55 >> 1) & 0xf) | ((tile55 >> 2) & 0xf0)

				local tilePropsDataBlobIndex = aux.tilePropsDataRelIndex + tilePropsDataBlobBaseIndex
				local tilePropsBlobAddr = blobaddr('data', tilePropsDataBlobIndex)
				-- "WorldTileProps" in ff6/ff6.lua
				local tileProps = peekw(tilePropsBlobAddr + (tileIndex << 1))
				local battleBG = 0xf & (tileProps >> 8)
				local isVeldt = 0 ~= 0x2000 & tileProps
				--local hasMonsterBattles = 0 ~= 0x40 & tileProps	-- this is everywhere tho, right?
				--local blocksWalking = 0 ~= 0x10 & tileProps		-- TODO this but not here
				--local isPhoenixCave = 0 ~= 0x4000 & tileProps		-- TODO this but not here... as a touch trigger?
				--local isKefkasTower = 0 ~= 0x8000 & tileProps		-- TODO this but not here... as a touch trigger?

				-- this is {grass, forest, desert, dirt}
				-- and now I have to export the terrain/tile data of the original world maps ...
				local terrainIndex = terrainForBattleBG![battleBG]

				local sx = x >> 5
				local sy = y >> 5
				local sectorIndex = sx | (sy << 3) | (mapIndex << 6)
				local worldSectorRandomBattleInfo = worldSectorRandomBattlesPerTerrain![1+sectorIndex]

				local encounterRate = 3 & (worldSectorRandomBattleInfo![5] >> (terrainIndex << 1))

				-- 0-255: lookup into randomBattleOptions / game.monsterRandomBattles
				local randomBattleIndex = worldSectorRandomBattleInfo![1+terrainIndex]

				return randomBattleIndex, rateModifierForEncounterRate![encounterRate], isVeldt
			end
		end
	end

	return stage, true
end
unloadStage = |index|do
	-- TODO don't do this if there are players active?
	-- or dont have this function? and only auto-unload when no players are active?
	stages[index] = nil
end

-- TODO make this a single master list and put everything else in Stage ...
return {
	stages = stages,	-- only used by main's update loop:
	loadStage = loadStage,
	unloadStage = unloadStage,
	stageArgs = stageArgs,
	stageIndexForName = stageIndexForName,
	replaceNarsheDoors = replaceNarsheDoors,
}
