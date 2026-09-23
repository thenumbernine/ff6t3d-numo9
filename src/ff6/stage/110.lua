-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 110
return {
	name = "generated maps #110",
	originalName = nil,
	originalIndex = 110,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x900 >> 8),
	paletteOffset = 0x900 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[110].npcs[0] = {script=0x0f79c, palette=0x3, flag=0x11d, vramAddr=0x1c, hflip=true, masterNPC=0x17, masterOffset=0x7, x=0x33, y=0x32, speed=0x1, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(51, 13, -1),
			anim = anims[1+17],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 285,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map110_npc0", ...)
		}
		-- maps[110].npcs[1] = {script=0x0f999, palette=0x1, flag=0x11e, vramAddr=0x19, hflip=true, masterNPC=0x19, masterOffset=0x7, x=0x2c, y=0x0e, speed=0x1, graphics=30, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(44, 49, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 286,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map110_npc1", ...)
		}
		-- maps[110].npcs[2] = {script=0x0f9a9, palette=0x0, flag=0x11f, vramAddr=0x29, hflip=true, masterNPC=0x19, masterOffset=0x7, x=0x34, y=0x30, speed=0x1, graphics=4, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(52, 15, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 287,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map110_npc2", ...)
		}
		-- maps[110].npcs[3] = {script=0x0f9cf, palette=0x1, flag=0x120, vramAddr=0x4f, hflip=true, masterNPC=0x19, masterOffset=0x7, x=0x1b, y=0x30, speed=0x1, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(27, 15, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 288,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map110_npc3", ...)
		}
		-- maps[110].npcs[4] = {script=0x10404, palette=0x1, flag=0x123, vramAddr=0x04, masterNPC=0x04, masterOffset=0x0, masterOffsetAxis=true, x=0x15, y=0x30, speed=0x1, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(21, 15, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 291,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map110_npc4", ...)
		}
		-- maps[110].npcs[5] = {script=0x103fa, palette=0x1, flag=0x124, vramAddr=0x7a, hflip=true, masterNPC=0x03, masterOffset=0x0, masterOffsetAxis=true, x=0x33, y=0x31, speed=0x1, graphics=30, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(51, 14, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 292,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map110_npc5", ...)
		}
		-- maps[110].npcs[6] = {script=0x05eb3, palette=0x0, flag=0x197, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x32, y=0x36, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(50, 9, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 407,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map110_npc6", ...)
		}
		-- maps[110].npcs[7] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x32, y=0x27, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(50, 24, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map110_npc7", ...)
		}

		-- maps[110].treasures[0] = {pos={x=28, y=49}, flag=42, item="Fenix Down"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(28, 14, -1),
			treasureFlagIndex = 42,
			items = {items['Fenix Down']},
		})

		-- maps[110].treasures[1] = {pos={x=42, y=9}, flag=43, item="Antidote"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(42, 54, -1),
			treasureFlagIndex = 43,
			items = {items['Antidote']},
		})

		-- maps[110].treasures[2] = {pos={x=43, y=9}, flag=44, item="Tincture"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(43, 54, -1),
			treasureFlagIndex = 44,
			items = {items['Tincture']},
		})

		-- maps[110].treasures[3] = {pos={x=43, y=11}, flag=45, item="💍True Knight"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(43, 52, -1),
			treasureFlagIndex = 45,
			items = {items['💍True Knight']},
		})

		-- maps[110].treasures[4] = {pos={x=43, y=13}, flag=46, item="Fenix Down"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(43, 50, -1),
			treasureFlagIndex = 46,
			items = {items['Fenix Down']},
		})

		-- maps[110].treasures[5] = {pos={x=45, y=13}, flag=47, item="🔪Air Lancet"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(45, 50, -1),
			treasureFlagIndex = 47,
			items = {items['🔪Air Lancet']},
		})

		-- maps[110].treasures[6] = {pos={x=55, y=48}, flag=48, item="Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(55, 15, -1),
			treasureFlagIndex = 48,
			items = {items['Potion']},
		})

		-- maps[110].treasures[7] = {pos={x=60, y=19}, flag=49, item="💍White Cape"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(60, 44, -1),
			treasureFlagIndex = 49,
			items = {items['💍White Cape']},
		})

		-- maps[110].touchTriggers[0] = {pos={x=27, y=50}, script={lo=1042, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map110_touch0", ...),
		})

		-- maps[110].touchTriggers[1] = {pos={x=50, y=39}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map110_touch1", ...),
		})

		-- maps[110].doors[0] = {pos={x=44, y=28}, mapIndex=109, destFacingDir=2, unknown_3_6=0, dest={x=11, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 109,
				pos = {11, 10},
				dir = 2,
			},
		})

		-- maps[110].doors[1] = {pos={x=42, y=45}, mapIndex=109, destFacingDir=2, unknown_3_6=0, dest={x=25, y=16}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 109,
				pos = {25, 16},
				dir = 2,
			},
		})

		-- maps[110].doors[2] = {pos={x=50, y=54}, mapIndex=112, destFacingDir=2, unknown_3_6=0, dest={x=7, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 112,
				pos = {7, 43},
				dir = 2,
			},
		})

		-- maps[110].doors[3] = {pos={x=22, y=54}, mapIndex=109, destFacingDir=2, unknown_3_6=0, dest={x=14, y=18}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 109,
				pos = {14, 18},
				dir = 2,
			},
		})
	end,
}
