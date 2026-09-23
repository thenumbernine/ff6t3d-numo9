-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 263
return {
	name = "generated maps #263",
	originalName = nil,
	originalIndex = 263,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 81,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[263].npcs[0] = {script=0x00000, palette=0x7, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x19, showRider_or_specialGraphics=true, y=0x16, speed=0x0, graphics=133, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(25, 41, -1),
			anim = anims[1+133],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map263_npc0", ...)
		}
		-- maps[263].npcs[1] = {script=0x00000, palette=0x7, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x1e, showRider_or_specialGraphics=true, y=0x1b, speed=0x0, graphics=133, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(30, 36, -1),
			anim = anims[1+133],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map263_npc1", ...)
		}
		-- maps[263].npcs[2] = {script=0x00000, palette=0x7, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x1c, showRider_or_specialGraphics=true, y=0x1b, speed=0x0, graphics=133, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(28, 36, -1),
			anim = anims[1+133],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map263_npc2", ...)
		}
		-- maps[263].npcs[3] = {script=0x00000, palette=0x7, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x1a, showRider_or_specialGraphics=true, y=0x1b, speed=0x0, graphics=133, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(26, 36, -1),
			anim = anims[1+133],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map263_npc3", ...)
		}
		-- maps[263].npcs[4] = {script=0x00000, palette=0x7, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x18, showRider_or_specialGraphics=true, y=0x1d, speed=0x0, graphics=133, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(24, 34, -1),
			anim = anims[1+133],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map263_npc4", ...)
		}
		-- maps[263].npcs[5] = {script=0x00000, palette=0x7, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x16, showRider_or_specialGraphics=true, y=0x1f, speed=0x0, graphics=133, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(22, 32, -1),
			anim = anims[1+133],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map263_npc5", ...)
		}
		-- maps[263].npcs[6] = {script=0x00000, palette=0x7, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x20, showRider_or_specialGraphics=true, y=0x1b, speed=0x0, graphics=133, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(32, 36, -1),
			anim = anims[1+133],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map263_npc6", ...)
		}
		-- maps[263].npcs[7] = {script=0x05eb3, palette=0x3, flag=0x345, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x28, y=0x27, speed=0x2, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(40, 24, -1),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 837,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map263_npc7", ...)
		}
		-- maps[263].npcs[8] = {script=0x27937, palette=0x3, flag=0x345, vramAddr=0x37, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x24, y=0x29, speed=0x2, graphics=72, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(36, 22, -1),
			anim = anims[1+72],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 837,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map263_npc8", ...)
		}
		-- maps[263].npcs[9] = {script=0x27992, palette=0x0, flag=0x345, vramAddr=0x12, hflip=true, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x25, y=0x28, speed=0x2, graphics=74, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(37, 23, -1),
			anim = anims[1+74],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 837,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map263_npc9", ...)
		}
		-- maps[263].npcs[10] = {script=0x10002, palette=0x6, flag=0x344, vramAddr=0x02, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x11, showRider_or_specialGraphics=true, y=0x1a, speed=0x1, graphics=128, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(17, 37, -1),
			anim = anims[1+128],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map263_npc10", ...)
		}
		-- maps[263].npcs[11] = {script=0x32a12, palette=0x6, flag=0x344, vramAddr=0x12, masterNPC=0x0a, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x11, showRider_or_specialGraphics=true, y=0x1c, speed=0x1, graphics=132, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(17, 35, -1),
			anim = anims[1+132],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map263_npc11", ...)
		}
		-- maps[263].npcs[12] = {script=0x00084, palette=0x6, flag=0x344, vramAddr=0x04, hflip=true, masterNPC=0x00, masterOffset=0x0, x=0x2a, showRider_or_specialGraphics=true, y=0x29, speed=0x1, graphics=120, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(42, 22, -1),
			anim = anims[1+120],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map263_npc12", ...)
		}

		-- maps[263].treasures[0] = {pos={x=5, y=31}, flag=88, item="💍DragoonBoots"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(5, 32, -1),
			treasureFlagIndex = 88,
			items = {items['💍DragoonBoots']},
		})

		-- maps[263].treasures[1] = {pos={x=14, y=55}, flag=89, item="🪖Gold Helmet"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(14, 8, -1),
			treasureFlagIndex = 89,
			items = {items['🪖Gold Helmet']},
		})

		-- maps[263].treasures[2] = {pos={x=55, y=34}, flag=90, item="🗡️Blizzard"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(55, 29, -1),
			treasureFlagIndex = 90,
			items = {items['🗡️Blizzard']},
		})

		-- maps[263].treasures[3] = {pos={x=60, y=33}, flag=91, item="💍Zephyr Cape"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(60, 30, -1),
			treasureFlagIndex = 91,
			items = {items['💍Zephyr Cape']},
		})

		-- maps[263].treasures[4] = {pos={x=42, y=46}, flag=92, item="Tent"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(42, 17, -1),
			treasureFlagIndex = 92,
			items = {items['Tent']},
		})

		-- maps[263].treasures[5] = {pos={x=32, y=57}, flag=93, item="🧥Gold Armor"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(32, 6, -1),
			treasureFlagIndex = 93,
			items = {items['🧥Gold Armor']},
		})

		-- maps[263].touchTriggers[0] = {pos={x=40, y=32}, script={lo=29745, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map263_touch0", ...),
		})

		-- maps[263].touchTriggers[1] = {pos={x=41, y=32}, script={lo=29665, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map263_touch1", ...),
		})

		-- maps[263].touchTriggers[2] = {pos={x=42, y=32}, script={lo=29705, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map263_touch2", ...),
		})

		-- maps[263].touchTriggers[3] = {pos={x=36, y=44}, script={lo=30053, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map263_touch3", ...),
		})

		-- maps[263].touchTriggers[4] = {pos={x=37, y=44}, script={lo=30081, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map263_touch4", ...),
		})

		-- maps[263].touchTriggers[5] = {pos={x=38, y=44}, script={lo=30067, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map263_touch5", ...),
		})

		-- maps[263].touchTriggers[6] = {pos={x=24, y=17}, script={lo=30139, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map263_touch6", ...),
		})

		-- maps[263].touchTriggers[7] = {pos={x=24, y=18}, script={lo=30153, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map263_touch7", ...),
		})

		-- maps[263].touchTriggers[8] = {pos={x=42, y=41}, script={lo=30944, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map263_touch8", ...),
		})

		-- maps[263].touchTriggers[9] = {pos={x=49, y=48}, script={lo=30981, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map263_touch9", ...),
		})

		-- maps[263].doors[0] = {pos={x=12, y=6}, mapIndex=262, destFacingDir=0, unknown_3_6=0, dest={x=12, y=59}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 57, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 262,
				pos = {12, 59},
				dir = 0,
			},
		})

		-- maps[263].bigdoors[0] = {pos={x=18, y=5}, length=0x01, mapIndex=0x106, destFacingDir=0x0, unknown_3_6=0x0, dest={x=11, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 58, 0),
			size = vec3(2, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 262,
				pos = {11, 61},
				dir = 0,
			},
		})
	end,
}
