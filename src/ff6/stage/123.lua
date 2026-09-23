-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 123 - KING'S ROOM
return {
	name = "generated maps #123",
	originalName = "KING'S ROOM",
	originalIndex = 123,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[123].npcs[0] = {script=0x1a386, palette=0x0, flag=0x211, vramAddr=0x06, hflip=true, masterNPC=0x03, masterOffset=0x5, masterOffsetAxis=true, x=0x28, y=0x09, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(40, 54, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 529,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map123_npc0", ...)
		}
		-- maps[123].npcs[1] = {script=0x1a37e, palette=0x2, flag=0x211, vramAddr=0x7e, masterNPC=0x03, masterOffset=0x5, masterOffsetAxis=true, x=0x18, y=0x0a, speed=0x0, graphics=68, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(24, 53, -1),
			anim = anims[1+68],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 529,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map123_npc1", ...)
		}
		-- maps[123].npcs[2] = {script=0x05eb3, palette=0x0, flag=0x211, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x36, y=0x06, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(54, 57, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 529,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map123_npc2", ...)
		}
		-- maps[123].npcs[3] = {script=0x05eb3, palette=0x4, flag=0x223, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x0a, speed=0x0, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(6, 53, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 547,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map123_npc3", ...)
		}
		-- maps[123].npcs[4] = {script=0x05eb3, palette=0x3, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x0e, speed=0x0, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(4, 49, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map123_npc4", ...)
		}
		-- maps[123].npcs[5] = {script=0x05eb3, palette=0x3, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x0e, speed=0x0, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(4, 49, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map123_npc5", ...)
		}
		-- maps[123].npcs[6] = {script=0x05eb3, palette=0x3, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x0e, speed=0x0, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(4, 49, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map123_npc6", ...)
		}
		-- maps[123].npcs[7] = {script=0x05eb3, palette=0x2, flag=0x249, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x05, speed=0x1, graphics=91, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(25, 58, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 585,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map123_npc7", ...)
		}
		-- maps[123].npcs[8] = {script=0x19a7a, palette=0x5, flag=0x249, vramAddr=0x7a, masterNPC=0x1a, masterOffset=0x4, masterOffsetAxis=true, x=0x19, y=0x05, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(25, 58, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 585,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map123_npc8", ...)
		}
		-- maps[123].npcs[9] = {script=0x19e98, palette=0x0, flag=0x26a, vramAddr=0x18, hflip=true, masterNPC=0x1e, masterOffset=0x4, masterOffsetAxis=true, x=0x0a, y=0x29, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(10, 22, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 618,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map123_npc9", ...)
		}
		-- maps[123].npcs[10] = {script=0x19e98, palette=0x0, flag=0x26a, vramAddr=0x18, hflip=true, masterNPC=0x1e, masterOffset=0x4, masterOffsetAxis=true, x=0x0a, y=0x33, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(10, 12, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 618,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map123_npc10", ...)
		}

		-- maps[123].treasures[0] = {pos={x=52, y=47}, flag=51, item="Elixir"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(52, 16, -1),
			treasureFlagIndex = 51,
			items = {items['Elixir']},
		})

		-- maps[123].treasures[1] = {pos={x=55, y=5}, flag=52, item="Remedy"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(55, 58, -1),
			treasureFlagIndex = 52,
			items = {items['Remedy']},
		})

		-- maps[123].treasures[2] = {pos={x=28, y=49}, flag=53, item="Fenix Down"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(28, 14, -1),
			treasureFlagIndex = 53,
			items = {items['Fenix Down']},
		})

		-- maps[123].treasures[3] = {pos={x=31, y=50}, flag=54, item="💍Beads"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(31, 13, -1),
			treasureFlagIndex = 54,
			items = {items['💍Beads']},
		})

		-- maps[123].treasures[4] = {pos={x=33, y=34}, flag=96, item="X-Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(33, 29, -1),
			treasureFlagIndex = 96,
			items = {items['X-Potion']},
		})

		-- maps[123].treasures[5] = {pos={x=56, y=47}, flag=179, item="Ether"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(56, 16, -1),
			treasureFlagIndex = 179,
			items = {items['Ether']},
		})

		-- maps[123].touchTriggers[0] = {pos={x=4, y=34}, script={lo=41631, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map123_touch0", ...),
		})

		-- maps[123].touchTriggers[1] = {pos={x=42, y=8}, script={lo=41877, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map123_touch1", ...),
		})

		-- maps[123].touchTriggers[2] = {pos={x=4, y=12}, script={lo=33405, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map123_touch2", ...),
		})

		-- maps[123].touchTriggers[3] = {pos={x=51, y=31}, script={lo=41157, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(51, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map123_touch3", ...),
		})

		-- maps[123].touchTriggers[4] = {pos={x=17, y=39}, script={lo=41170, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map123_touch4", ...),
		})

		-- maps[123].touchTriggers[5] = {pos={x=10, y=50}, script={lo=41183, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map123_touch5", ...),
		})

		-- maps[123].doors[0] = {pos={x=51, y=31}, mapIndex=121, destFacingDir=2, unknown_3_6=0, dest={x=28, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(51, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 121,
				pos = {28, 14},
				dir = 2,
			},
		})

		-- maps[123].doors[1] = {pos={x=10, y=50}, mapIndex=121, destFacingDir=2, unknown_3_6=0, dest={x=28, y=33}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 121,
				pos = {28, 33},
				dir = 2,
			},
		})

		-- maps[123].doors[2] = {pos={x=17, y=39}, mapIndex=121, destFacingDir=2, unknown_3_6=0, dest={x=37, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 121,
				pos = {37, 13},
				dir = 2,
			},
		})

		-- maps[123].doors[3] = {pos={x=28, y=55}, mapIndex=285, destFacingDir=2, unknown_3_6=0, dest={x=50, y=39}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 285,
				pos = {50, 39},
				dir = 2,
			},
		})

		-- maps[123].doors[4] = {pos={x=4, y=14}, mapIndex=123, destFacingDir=2, unknown_3_6=0, dest={x=42, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {42, 9},
				dir = 2,
			},
		})

		-- maps[123].doors[5] = {pos={x=42, y=7}, mapIndex=123, destFacingDir=0, unknown_3_6=0, dest={x=4, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {4, 13},
				dir = 0,
			},
		})

		-- maps[123].doors[6] = {pos={x=25, y=18}, mapIndex=123, destFacingDir=2, unknown_3_6=0, dest={x=10, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {10, 36},
				dir = 2,
			},
		})

		-- maps[123].doors[7] = {pos={x=10, y=34}, mapIndex=123, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=25, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {25, 17},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[123].doors[8] = {pos={x=40, y=7}, mapIndex=123, destFacingDir=0, unknown_3_6=0, dest={x=56, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {56, 53},
				dir = 0,
			},
		})

		-- maps[123].doors[9] = {pos={x=56, y=54}, mapIndex=123, destFacingDir=2, unknown_3_6=0, dest={x=40, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(56, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {40, 9},
				dir = 2,
			},
		})

		-- maps[123].doors[10] = {pos={x=40, y=12}, mapIndex=123, destFacingDir=2, unknown_3_6=0, dest={x=5, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {5, 45},
				dir = 2,
			},
		})

		-- maps[123].doors[11] = {pos={x=5, y=43}, mapIndex=123, destFacingDir=0, unknown_3_6=0, dest={x=40, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {40, 11},
				dir = 0,
			},
		})

		-- maps[123].doors[12] = {pos={x=49, y=12}, mapIndex=123, destFacingDir=2, unknown_3_6=0, dest={x=15, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {15, 45},
				dir = 2,
			},
		})

		-- maps[123].doors[13] = {pos={x=15, y=43}, mapIndex=123, destFacingDir=0, unknown_3_6=0, dest={x=49, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {49, 11},
				dir = 0,
			},
		})

		-- maps[123].doors[14] = {pos={x=6, y=24}, mapIndex=123, destFacingDir=1, unknown_3_6=0, dest={x=49, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {49, 27},
				dir = 1,
			},
		})

		-- maps[123].doors[15] = {pos={x=48, y=28}, mapIndex=123, destFacingDir=3, unknown_3_6=0, dest={x=5, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {5, 25},
				dir = 3,
			},
		})

		-- maps[123].doors[16] = {pos={x=16, y=32}, mapIndex=124, destFacingDir=0, unknown_3_6=0, dest={x=28, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 124,
				pos = {28, 36},
				dir = 0,
			},
		})
	end,
}
