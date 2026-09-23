-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 100
return {
	name = "generated maps #100",
	originalName = nil,
	originalIndex = 100,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	allowWarp = true,
	randomBattleIndex = 63,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[100].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x350, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1e, y=0x35, speed=0x2, graphics=41, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(30, 10, -1),
			anim = anims[1+41],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 848,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map100_npc0", ...)
		}

		-- maps[100].treasures[0] = {pos={x=30, y=33}, flag=39, item="💍Atlas Armlet"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(30, 30, -1),
			treasureFlagIndex = 39,
			items = {items['💍Atlas Armlet']},
		})

		-- maps[100].treasures[1] = {pos={x=8, y=52}, flag=40, item="Tent"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(8, 11, -1),
			treasureFlagIndex = 40,
			items = {items['Tent']},
		})

		-- maps[100].doors[0] = {pos={x=7, y=13}, mapIndex=95, destFacingDir=3, unknown_3_6=0, dest={x=10, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 95,
				pos = {10, 26},
				dir = 3,
			},
		})

		-- maps[100].doors[1] = {pos={x=19, y=17}, mapIndex=96, destFacingDir=2, unknown_3_6=0, dest={x=16, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 96,
				pos = {16, 22},
				dir = 2,
			},
		})

		-- maps[100].doors[2] = {pos={x=43, y=24}, mapIndex=96, destFacingDir=3, unknown_3_6=0, dest={x=21, y=21}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 96,
				pos = {21, 21},
				dir = 3,
			},
		})

		-- maps[100].doors[3] = {pos={x=50, y=33}, mapIndex=96, destFacingDir=3, unknown_3_6=0, dest={x=28, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 96,
				pos = {28, 25},
				dir = 3,
			},
		})

		-- maps[100].doors[4] = {pos={x=34, y=7}, mapIndex=96, destFacingDir=3, unknown_3_6=0, dest={x=14, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 96,
				pos = {14, 12},
				dir = 3,
			},
		})

		-- maps[100].doors[5] = {pos={x=7, y=29}, mapIndex=102, destFacingDir=1, unknown_3_6=0, dest={x=43, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 102,
				pos = {43, 51},
				dir = 1,
			},
		})

		-- maps[100].doors[6] = {pos={x=9, y=37}, mapIndex=96, destFacingDir=2, unknown_3_6=0, dest={x=25, y=16}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 96,
				pos = {25, 16},
				dir = 2,
			},
		})

		-- maps[100].doors[7] = {pos={x=30, y=52}, mapIndex=102, destFacingDir=3, unknown_3_6=0, dest={x=34, y=50}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 102,
				pos = {34, 50},
				dir = 3,
			},
		})

		-- maps[100].doors[8] = {pos={x=58, y=45}, mapIndex=97, destFacingDir=1, unknown_3_6=0, dest={x=34, y=24}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(58, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 97,
				pos = {34, 24},
				dir = 1,
			},
		})

		-- maps[100].doors[9] = {pos={x=7, y=48}, mapIndex=98, destFacingDir=3, unknown_3_6=0, dest={x=22, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 98,
				pos = {22, 32},
				dir = 3,
			},
		})

		-- maps[100].doors[10] = {pos={x=17, y=59}, mapIndex=101, destFacingDir=2, unknown_3_6=0, dest={x=10, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 101,
				pos = {10, 49},
				dir = 2,
			},
		})

		-- maps[100].doors[11] = {pos={x=56, y=7}, mapIndex=100, destFacingDir=3, unknown_3_6=0, dest={x=30, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(56, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {30, 36},
				dir = 3,
			},
		})

		-- maps[100].doors[12] = {pos={x=31, y=36}, mapIndex=100, destFacingDir=1, unknown_3_6=0, dest={x=57, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {57, 7},
				dir = 1,
			},
		})
	end,
}
