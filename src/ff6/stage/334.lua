-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 334
return {
	name = "generated maps #334",
	originalName = nil,
	originalIndex = 334,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1100 >> 8),
	paletteOffset = 0x1100 & 0xff,
	allowWarp = true,
	enableSpotlights = true,
	randomBattleIndex = 208,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[334].npcs[0] = {script=0x08004, palette=0x7, flag=0x3b2, vramAddr=0x04, masterNPC=0x00, masterOffset=0x4, x=0x1d, showRider_or_specialGraphics=true, y=0x0d, speed=0x0, graphics=157, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(29, 50, -1),
			anim = anims[1+157],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 946,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map334_npc0", ...)
		}
		-- maps[334].npcs[1] = {script=0x08006, palette=0x7, flag=0x3b2, vramAddr=0x06, masterNPC=0x00, masterOffset=0x4, x=0x1d, showRider_or_specialGraphics=true, y=0x0f, speed=0x0, graphics=160, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(29, 48, -1),
			anim = anims[1+160],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 946,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map334_npc1", ...)
		}
		-- maps[334].npcs[2] = {script=0x08007, palette=0x7, flag=0x3b2, vramAddr=0x07, masterNPC=0x00, masterOffset=0x4, x=0x1e, showRider_or_specialGraphics=true, y=0x0f, speed=0x0, graphics=161, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(30, 48, -1),
			anim = anims[1+161],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 946,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map334_npc2", ...)
		}
		-- maps[334].npcs[3] = {script=0x00300, palette=0x6, flag=0x3a4, vramAddr=0x00, masterNPC=0x03, masterOffset=0x0, x=0x45, showRider_or_specialGraphics=true, y=0x0a, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(69, 53, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map334_npc3", ...)
		}
		-- maps[334].npcs[4] = {script=0x32300, palette=0x6, flag=0x3a4, vramAddr=0x00, masterNPC=0x03, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x45, showRider_or_specialGraphics=true, y=0x0b, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(69, 52, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map334_npc4", ...)
		}
		-- maps[334].npcs[5] = {script=0x34300, palette=0x6, flag=0x3a4, vramAddr=0x00, masterNPC=0x03, masterOffset=0x2, masterOffsetAxis=true, isSlave=true, x=0x45, showRider_or_specialGraphics=true, y=0x0c, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(69, 51, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map334_npc5", ...)
		}
		-- maps[334].npcs[6] = {script=0x36300, palette=0x6, flag=0x3a4, vramAddr=0x00, masterNPC=0x03, masterOffset=0x3, masterOffsetAxis=true, isSlave=true, x=0x45, showRider_or_specialGraphics=true, y=0x0d, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(69, 50, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map334_npc6", ...)
		}
		-- maps[334].npcs[7] = {script=0x38300, palette=0x6, flag=0x3a4, vramAddr=0x00, masterNPC=0x03, masterOffset=0x4, masterOffsetAxis=true, isSlave=true, x=0x45, showRider_or_specialGraphics=true, y=0x0e, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(69, 49, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map334_npc7", ...)
		}
		-- maps[334].npcs[8] = {script=0x3a300, palette=0x6, flag=0x3a4, vramAddr=0x00, masterNPC=0x03, masterOffset=0x5, masterOffsetAxis=true, isSlave=true, x=0x45, showRider_or_specialGraphics=true, y=0x0f, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(69, 48, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map334_npc8", ...)
		}
		-- maps[334].npcs[9] = {script=0x3c301, palette=0x6, flag=0x3a4, vramAddr=0x01, masterNPC=0x03, masterOffset=0x6, masterOffsetAxis=true, isSlave=true, x=0x45, showRider_or_specialGraphics=true, y=0x10, speed=0x1, graphics=128, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(69, 47, -1),
			anim = anims[1+128],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map334_npc9", ...)
		}
		-- maps[334].npcs[10] = {script=0x3e302, palette=0x6, flag=0x3a4, vramAddr=0x02, masterNPC=0x03, masterOffset=0x7, masterOffsetAxis=true, isSlave=true, x=0x45, showRider_or_specialGraphics=true, y=0x11, speed=0x1, graphics=132, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(69, 46, -1),
			anim = anims[1+132],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map334_npc10", ...)
		}
		-- maps[334].npcs[11] = {script=0x05eb3, palette=0x5, flag=0x3af, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x35, speed=0x0, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(33, 10, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 943,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map334_npc11", ...)
		}

		-- maps[334].treasures[0] = {pos={x=23, y=14}, flag=214, item="🪖Coronet"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(23, 49, -1),
			treasureFlagIndex = 214,
			items = {items['🪖Coronet']},
		})

		-- maps[334].treasures[1] = {pos={x=11, y=39}, flag=217, item="🛡️Force Shld"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(11, 24, -1),
			treasureFlagIndex = 217,
			items = {items['🛡️Force Shld']},
		})

		-- maps[334].treasures[2] = {pos={x=5, y=51}, flag=218, item="🧥Force Armor"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(5, 12, -1),
			treasureFlagIndex = 218,
			items = {items['🧥Force Armor']},
		})

		-- maps[334].treasures[3] = {pos={x=37, y=45}, flag=219, item="🖌️Rainbow Brsh"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(37, 18, -1),
			treasureFlagIndex = 219,
			items = {items['🖌️Rainbow Brsh']},
		})

		-- maps[334].treasures[4] = {pos={x=23, y=41}, flag=220, item="𖣘Tack Star"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(23, 22, -1),
			treasureFlagIndex = 220,
			items = {items['𖣘Tack Star']},
		})

		-- maps[334].treasures[5] = {pos={x=47, y=40}, flag=221, item="🪖Red Cap"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(47, 23, -1),
			treasureFlagIndex = 221,
			items = {items['🪖Red Cap']},
		})

		-- maps[334].treasures[6] = {pos={x=48, y=48}, flag=222, item="Megalixir"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(48, 15, -1),
			treasureFlagIndex = 222,
			items = {items['Megalixir']},
		})

		-- maps[334].treasures[7] = {pos={x=29, y=29}, flag=242, item="💍Ribbon"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(29, 34, -1),
			treasureFlagIndex = 242,
			items = {items['💍Ribbon']},
		})

		-- maps[334].touchTriggers[0] = {pos={x=57, y=44}, script={lo=954, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch0", ...),
		})

		-- maps[334].touchTriggers[1] = {pos={x=35, y=21}, script={lo=969, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch1", ...),
		})

		-- maps[334].touchTriggers[2] = {pos={x=8, y=37}, script={lo=984, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch2", ...),
		})

		-- maps[334].touchTriggers[3] = {pos={x=34, y=53}, script={lo=5248, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch3", ...),
		})

		-- maps[334].touchTriggers[4] = {pos={x=33, y=54}, script={lo=5267, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch4", ...),
		})

		-- maps[334].touchTriggers[5] = {pos={x=30, y=16}, script={lo=5967, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch5", ...),
		})

		-- maps[334].touchTriggers[6] = {pos={x=56, y=22}, script={lo=4035, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(56, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch6", ...),
		})

		-- maps[334].touchTriggers[7] = {pos={x=41, y=18}, script={lo=4052, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch7", ...),
		})

		-- maps[334].touchTriggers[8] = {pos={x=14, y=17}, script={lo=4069, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch8", ...),
		})

		-- maps[334].touchTriggers[9] = {pos={x=6, y=20}, script={lo=4124, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch9", ...),
		})

		-- maps[334].touchTriggers[10] = {pos={x=6, y=21}, script={lo=4114, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch10", ...),
		})

		-- maps[334].touchTriggers[11] = {pos={x=7, y=20}, script={lo=4104, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch11", ...),
		})

		-- maps[334].touchTriggers[12] = {pos={x=7, y=21}, script={lo=4131, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch12", ...),
		})

		-- maps[334].touchTriggers[13] = {pos={x=16, y=42}, script={lo=4138, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch13", ...),
		})

		-- maps[334].touchTriggers[14] = {pos={x=16, y=44}, script={lo=4114, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch14", ...),
		})

		-- maps[334].touchTriggers[15] = {pos={x=11, y=45}, script={lo=4104, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch15", ...),
		})

		-- maps[334].touchTriggers[16] = {pos={x=11, y=50}, script={lo=4152, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch16", ...),
		})

		-- maps[334].touchTriggers[17] = {pos={x=55, y=24}, script={lo=4159, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch17", ...),
		})

		-- maps[334].touchTriggers[18] = {pos={x=55, y=28}, script={lo=4114, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch18", ...),
		})

		-- maps[334].touchTriggers[19] = {pos={x=56, y=24}, script={lo=4104, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(56, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch19", ...),
		})

		-- maps[334].touchTriggers[20] = {pos={x=56, y=28}, script={lo=4166, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(56, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch20", ...),
		})

		-- maps[334].touchTriggers[21] = {pos={x=34, y=50}, script={lo=4104, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch21", ...),
		})

		-- maps[334].touchTriggers[22] = {pos={x=34, y=51}, script={lo=4131, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch22", ...),
		})

		-- maps[334].touchTriggers[23] = {pos={x=39, y=42}, script={lo=4104, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch23", ...),
		})

		-- maps[334].touchTriggers[24] = {pos={x=39, y=43}, script={lo=4131, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map334_touch24", ...),
		})

		-- maps[334].doors[0] = {pos={x=18, y=20}, mapIndex=303, destFacingDir=3, unknown_3_6=0, dest={x=14, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 303,
				pos = {14, 14},
				dir = 3,
			},
		})

		-- maps[334].doors[1] = {pos={x=11, y=31}, mapIndex=304, destFacingDir=0, unknown_3_6=0, dest={x=32, y=50}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 304,
				pos = {32, 50},
				dir = 0,
			},
		})

		-- maps[334].doors[2] = {pos={x=7, y=48}, mapIndex=292, destFacingDir=1, unknown_3_6=0, dest={x=81, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 292,
				pos = {81, 7},
				dir = 1,
			},
		})

		-- maps[334].doors[3] = {pos={x=27, y=51}, mapIndex=295, destFacingDir=0, unknown_3_6=0, dest={x=57, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 295,
				pos = {57, 54},
				dir = 0,
			},
		})

		-- maps[334].doors[4] = {pos={x=23, y=47}, mapIndex=294, destFacingDir=0, unknown_3_6=0, dest={x=52, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 294,
				pos = {52, 14},
				dir = 0,
			},
		})

		-- maps[334].doors[5] = {pos={x=37, y=51}, mapIndex=293, destFacingDir=0, unknown_3_6=0, dest={x=52, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 293,
				pos = {52, 14},
				dir = 0,
			},
		})

		-- maps[334].doors[6] = {pos={x=17, y=50}, mapIndex=292, destFacingDir=3, unknown_3_6=0, dest={x=89, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 292,
				pos = {89, 7},
				dir = 3,
			},
		})

		-- maps[334].doors[7] = {pos={x=29, y=36}, mapIndex=337, destFacingDir=0, unknown_3_6=0, dest={x=8, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 337,
				pos = {8, 29},
				dir = 0,
			},
		})

		-- maps[334].doors[8] = {pos={x=39, y=27}, mapIndex=338, destFacingDir=3, unknown_3_6=0, dest={x=15, y=52}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 338,
				pos = {15, 52},
				dir = 3,
			},
		})

		-- maps[334].doors[9] = {pos={x=18, y=35}, mapIndex=409, destFacingDir=1, unknown_3_6=0, dest={x=1, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 28, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 409,
				pos = {1, 7},
				dir = 1,
			},
		})

		-- maps[334].doors[10] = {pos={x=43, y=37}, mapIndex=293, destFacingDir=0, unknown_3_6=0, dest={x=29, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 293,
				pos = {29, 57},
				dir = 0,
			},
		})

		-- maps[334].doors[11] = {pos={x=48, y=36}, mapIndex=339, destFacingDir=0, unknown_3_6=0, dest={x=39, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 339,
				pos = {39, 57},
				dir = 0,
			},
		})

		-- maps[334].doors[12] = {pos={x=52, y=47}, mapIndex=339, destFacingDir=0, unknown_3_6=0, dest={x=36, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 339,
				pos = {36, 14},
				dir = 0,
			},
		})

		-- maps[334].doors[13] = {pos={x=27, y=22}, mapIndex=287, destFacingDir=0, unknown_3_6=0, dest={x=33, y=31}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 287,
				pos = {33, 31},
				dir = 0,
			},
		})

		-- maps[334].doors[14] = {pos={x=30, y=11}, mapIndex=412, destFacingDir=0, unknown_3_6=0, dest={x=82, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 412,
				pos = {82, 49},
				dir = 0,
			},
		})
	end,
}
