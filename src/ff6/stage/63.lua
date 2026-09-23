-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 63 - BASEMENT 3
return {
	name = "generated maps #63",
	originalName = "BASEMENT 3",
	originalIndex = 63,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
	randomBattleIndex = 138,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[63].npcs[0] = {script=0x06a28, palette=0x2, flag=0x082, vramAddr=0x28, masterNPC=0x0a, masterOffset=0x3, x=0x35, y=0x0a, speed=0x2, graphics=82, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(53, 53, -1),
			anim = anims[1+82],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 130,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map63_npc0", ...)
		}

		-- maps[63].treasures[0] = {pos={x=80, y=14}, flag=150, item="Ether"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(80, 49, -1),
			treasureFlagIndex = 150,
			items = {items['Ether']},
		})

		-- maps[63].treasures[1] = {pos={x=82, y=14}, flag=151, item="X-Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(82, 49, -1),
			treasureFlagIndex = 151,
			items = {items['X-Potion']},
		})

		-- maps[63].treasures[2] = {pos={x=86, y=14}, flag=152, item="🪄Gravity Rod"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(86, 49, -1),
			treasureFlagIndex = 152,
			items = {items['🪄Gravity Rod']},
		})

		-- maps[63].treasures[3] = {pos={x=88, y=14}, flag=153, item="🪖Crystal Helm"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(88, 49, -1),
			treasureFlagIndex = 153,
			items = {items['🪖Crystal Helm']},
		})

		-- maps[63].doors[0] = {pos={x=53, y=5}, mapIndex=62, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=13, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(53, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 62,
				pos = {13, 7},
				dir = 3,
				showDestName = true,
			},
		})

		-- maps[63].doors[1] = {pos={x=47, y=8}, mapIndex=62, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=3, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 62,
				pos = {3, 12},
				dir = 1,
				showDestName = true,
			},
		})

		-- maps[63].doors[2] = {pos={x=56, y=15}, mapIndex=63, destFacingDir=2, unknown_3_6=0, dest={x=87, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(56, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 63,
				pos = {87, 7},
				dir = 2,
			},
		})

		-- maps[63].doors[3] = {pos={x=44, y=15}, mapIndex=63, destFacingDir=2, unknown_3_6=0, dest={x=81, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 63,
				pos = {81, 7},
				dir = 2,
			},
		})

		-- maps[63].doors[4] = {pos={x=87, y=5}, mapIndex=63, destFacingDir=0, unknown_3_6=0, dest={x=56, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(87, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 63,
				pos = {56, 14},
				dir = 0,
			},
		})

		-- maps[63].doors[5] = {pos={x=81, y=5}, mapIndex=63, destFacingDir=0, unknown_3_6=0, dest={x=44, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(81, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 63,
				pos = {44, 14},
				dir = 0,
			},
		})

		-- maps[63].doors[6] = {pos={x=84, y=3}, mapIndex=62, destFacingDir=0, unknown_3_6=0, dest={x=8, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(84, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 62,
				pos = {8, 17},
				dir = 0,
			},
		})
	end,
}
