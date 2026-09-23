-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 262 - MAGITEK FACTORY
return {
	name = "generated maps #262",
	originalName = "MAGITEK FACTORY",
	originalIndex = 262,
	size = {32, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	randomBattleIndex = 80,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[262].npcs[0] = {script=0x00000, palette=0x7, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x18, showRider_or_specialGraphics=true, y=0x19, speed=0x0, graphics=133, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(24, 38, -1),
			anim = anims[1+133],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map262_npc0", ...)
		}
		-- maps[262].npcs[1] = {script=0x00000, palette=0x7, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x18, showRider_or_specialGraphics=true, y=0x1c, speed=0x0, graphics=133, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(24, 35, -1),
			anim = anims[1+133],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map262_npc1", ...)
		}
		-- maps[262].npcs[2] = {script=0x00000, palette=0x7, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x18, showRider_or_specialGraphics=true, y=0x1f, speed=0x0, graphics=133, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(24, 32, -1),
			anim = anims[1+133],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map262_npc2", ...)
		}
		-- maps[262].npcs[3] = {script=0x00000, palette=0x7, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x18, showRider_or_specialGraphics=true, y=0x22, speed=0x0, graphics=133, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(24, 29, -1),
			anim = anims[1+133],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map262_npc3", ...)
		}
		-- maps[262].npcs[4] = {script=0x00020, palette=0x6, flag=0x344, vramAddr=0x20, masterNPC=0x00, masterOffset=0x0, x=0x05, showRider_or_specialGraphics=true, y=0x10, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(5, 47, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map262_npc4", ...)
		}
		-- maps[262].npcs[5] = {script=0x32420, palette=0x6, flag=0x344, vramAddr=0x20, masterNPC=0x04, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x05, showRider_or_specialGraphics=true, y=0x11, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(5, 46, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map262_npc5", ...)
		}
		-- maps[262].npcs[6] = {script=0x34420, palette=0x6, flag=0x344, vramAddr=0x20, masterNPC=0x04, masterOffset=0x2, masterOffsetAxis=true, isSlave=true, x=0x05, showRider_or_specialGraphics=true, y=0x12, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(5, 45, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map262_npc6", ...)
		}
		-- maps[262].npcs[7] = {script=0x36420, palette=0x6, flag=0x344, vramAddr=0x20, masterNPC=0x04, masterOffset=0x3, masterOffsetAxis=true, isSlave=true, x=0x05, showRider_or_specialGraphics=true, y=0x13, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(5, 44, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map262_npc7", ...)
		}
		-- maps[262].npcs[8] = {script=0x38421, palette=0x6, flag=0x344, vramAddr=0x21, masterNPC=0x04, masterOffset=0x4, masterOffsetAxis=true, isSlave=true, x=0x05, showRider_or_specialGraphics=true, y=0x14, speed=0x1, graphics=128, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(5, 43, -1),
			anim = anims[1+128],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map262_npc8", ...)
		}
		-- maps[262].npcs[9] = {script=0x3a422, palette=0x6, flag=0x344, vramAddr=0x22, masterNPC=0x04, masterOffset=0x5, masterOffsetAxis=true, isSlave=true, x=0x05, showRider_or_specialGraphics=true, y=0x15, speed=0x1, graphics=132, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(5, 42, -1),
			anim = anims[1+132],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map262_npc9", ...)
		}
		-- maps[262].npcs[10] = {script=0x00084, palette=0x6, flag=0x344, vramAddr=0x04, hflip=true, masterNPC=0x00, masterOffset=0x0, x=0x06, showRider_or_specialGraphics=true, y=0x1f, speed=0x1, graphics=120, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(6, 32, -1),
			anim = anims[1+120],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map262_npc10", ...)
		}
		-- maps[262].npcs[11] = {script=0x00004, palette=0x6, flag=0x344, vramAddr=0x04, masterNPC=0x00, masterOffset=0x0, x=0x09, showRider_or_specialGraphics=true, y=0x36, speed=0x1, graphics=120, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(9, 9, -1),
			anim = anims[1+120],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map262_npc11", ...)
		}

		-- maps[262].treasures[0] = {pos={x=3, y=25}, flag=82, item="🗡️Flame Sabre"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(3, 38, -1),
			treasureFlagIndex = 82,
			items = {items['🗡️Flame Sabre']},
		})

		-- maps[262].treasures[1] = {pos={x=17, y=27}, flag=83, item="Tincture"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(17, 36, -1),
			treasureFlagIndex = 83,
			items = {items['Tincture']},
		})

		-- maps[262].treasures[2] = {pos={x=7, y=44}, flag=84, item="X-Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(7, 19, -1),
			treasureFlagIndex = 84,
			items = {items['X-Potion']},
		})

		-- maps[262].treasures[3] = {pos={x=25, y=52}, flag=85, item="Remedy"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(25, 11, -1),
			treasureFlagIndex = 85,
			items = {items['Remedy']},
		})

		-- maps[262].treasures[4] = {pos={x=14, y=53}, flag=86, item="🛡️Gold Shld"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(14, 10, -1),
			treasureFlagIndex = 86,
			items = {items['🛡️Gold Shld']},
		})

		-- maps[262].treasures[5] = {pos={x=25, y=44}, flag=87, item="🗡️ThunderBlade"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(25, 19, -1),
			treasureFlagIndex = 87,
			items = {items['🗡️ThunderBlade']},
		})

		-- maps[262].touchTriggers[0] = {pos={x=22, y=53}, script={lo=30289, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch0", ...),
		})

		-- maps[262].touchTriggers[1] = {pos={x=22, y=54}, script={lo=30303, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch1", ...),
		})

		-- maps[262].touchTriggers[2] = {pos={x=10, y=54}, script={lo=30338, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch2", ...),
		})

		-- maps[262].touchTriggers[3] = {pos={x=6, y=31}, script={lo=30375, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch3", ...),
		})

		-- maps[262].touchTriggers[4] = {pos={x=4, y=22}, script={lo=30412, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch4", ...),
		})

		-- maps[262].touchTriggers[5] = {pos={x=9, y=22}, script={lo=30449, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch5", ...),
		})

		-- maps[262].touchTriggers[6] = {pos={x=5, y=12}, script={lo=30486, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch6", ...),
		})

		-- maps[262].touchTriggers[7] = {pos={x=3, y=21}, script={lo=30508, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch7", ...),
		})

		-- maps[262].touchTriggers[8] = {pos={x=4, y=21}, script={lo=30508, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch8", ...),
		})

		-- maps[262].touchTriggers[9] = {pos={x=19, y=24}, script={lo=30517, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch9", ...),
		})

		-- maps[262].touchTriggers[10] = {pos={x=19, y=23}, script={lo=30547, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch10", ...),
		})

		-- maps[262].touchTriggers[11] = {pos={x=19, y=25}, script={lo=30577, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch11", ...),
		})

		-- maps[262].touchTriggers[12] = {pos={x=21, y=24}, script={lo=30640, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch12", ...),
		})

		-- maps[262].touchTriggers[13] = {pos={x=21, y=23}, script={lo=30670, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch13", ...),
		})

		-- maps[262].touchTriggers[14] = {pos={x=21, y=25}, script={lo=30700, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch14", ...),
		})

		-- maps[262].touchTriggers[15] = {pos={x=21, y=27}, script={lo=30747, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch15", ...),
		})

		-- maps[262].touchTriggers[16] = {pos={x=11, y=17}, script={lo=30794, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch16", ...),
		})

		-- maps[262].touchTriggers[17] = {pos={x=11, y=16}, script={lo=30818, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch17", ...),
		})

		-- maps[262].touchTriggers[18] = {pos={x=11, y=18}, script={lo=30842, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch18", ...),
		})

		-- maps[262].touchTriggers[19] = {pos={x=11, y=21}, script={lo=30885, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch19", ...),
		})

		-- maps[262].touchTriggers[20] = {pos={x=11, y=45}, script={lo=30928, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch20", ...),
		})

		-- maps[262].touchTriggers[21] = {pos={x=28, y=9}, script={lo=29385, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map262_touch21", ...),
		})

		-- maps[262].doors[0] = {pos={x=12, y=60}, mapIndex=263, destFacingDir=2, unknown_3_6=0, dest={x=12, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 263,
				pos = {12, 7},
				dir = 2,
			},
		})

		-- maps[262].doors[1] = {pos={x=28, y=9}, mapIndex=242, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=58, y=3}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 242,
				pos = {58, 3},
				dir = 2,
				showDestName = true,
			},
		})

		-- maps[262].bigdoors[0] = {pos={x=15, y=60}, length=0x01, mapIndex=0x107, destFacingDir=0x2, unknown_3_6=0x0, dest={x=15, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 3, 0),
			size = vec3(2, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 263,
				pos = {15, 9},
				dir = 2,
			},
		})
	end,
}
