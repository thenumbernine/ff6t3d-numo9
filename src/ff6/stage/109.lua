-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 109 - RETURNERS' HIDEOUT
return {
	name = "generated maps #109",
	originalName = "RETURNERS' HIDEOUT",
	originalIndex = 109,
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
		-- maps[109].npcs[0] = {script=0x0f68a, palette=0x1, flag=0x113, vramAddr=0x0a, hflip=true, masterNPC=0x16, masterOffset=0x7, x=0x09, y=0x19, speed=0x2, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(9, 38, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 275,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map109_npc0", ...)
		}
		-- maps[109].npcs[1] = {script=0x0f76e, palette=0x1, flag=0x114, vramAddr=0x6e, masterNPC=0x17, masterOffset=0x7, x=0x0b, y=0x0f, speed=0x2, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(11, 48, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 276,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map109_npc1", ...)
		}
		-- maps[109].npcs[2] = {script=0x0f784, palette=0x1, flag=0x115, vramAddr=0x04, hflip=true, masterNPC=0x17, masterOffset=0x7, x=0x1b, y=0x19, speed=0x1, graphics=30, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(27, 38, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 277,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map109_npc2", ...)
		}
		-- maps[109].npcs[3] = {script=0x0f9af, palette=0x0, flag=0x116, vramAddr=0x2f, hflip=true, masterNPC=0x19, masterOffset=0x7, x=0x1a, y=0x1c, speed=0x2, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(26, 35, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 278,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map109_npc3", ...)
		}
		-- maps[109].npcs[4] = {script=0x10080, palette=0x3, flag=0x117, vramAddr=0x00, hflip=true, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x16, y=0x13, speed=0x1, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(22, 44, -1),
			anim = anims[1+17],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 279,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map109_npc4", ...)
		}
		-- maps[109].npcs[5] = {script=0x10080, palette=0x1, flag=0x118, vramAddr=0x00, hflip=true, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x17, y=0x18, speed=0x2, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(23, 39, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 280,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map109_npc5", ...)
		}
		-- maps[109].npcs[6] = {script=0x10080, palette=0x1, flag=0x119, vramAddr=0x00, hflip=true, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x1a, y=0x19, speed=0x2, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(26, 38, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 281,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map109_npc6", ...)
		}
		-- maps[109].npcs[7] = {script=0x10080, palette=0x1, flag=0x11a, vramAddr=0x00, hflip=true, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x1a, y=0x1a, speed=0x2, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(26, 37, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 282,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map109_npc7", ...)
		}
		-- maps[109].npcs[8] = {script=0x10080, palette=0x1, flag=0x11b, vramAddr=0x00, hflip=true, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x17, y=0x19, speed=0x2, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(23, 38, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 283,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map109_npc8", ...)
		}
		-- maps[109].npcs[9] = {script=0x10080, palette=0x1, flag=0x11c, vramAddr=0x00, hflip=true, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x09, y=0x1d, speed=0x1, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(9, 34, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 284,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map109_npc9", ...)
		}
		-- maps[109].npcs[10] = {script=0x0f64b, palette=0x1, flag=0x13a, vramAddr=0x4b, masterNPC=0x16, masterOffset=0x7, x=0x19, y=0x1f, speed=0x1, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(25, 32, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 314,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map109_npc10", ...)
		}

		-- maps[109].treasures[0] = {pos={x=26, y=21}, flag=41, item="Green Cherry"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(26, 42, -1),
			treasureFlagIndex = 41,
			items = {items['Green Cherry']},
		})

		-- maps[109].touchTriggers[0] = {pos={x=15, y=22}, script={lo=63216, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map109_touch0", ...),
		})

		-- maps[109].touchTriggers[1] = {pos={x=22, y=21}, script={lo=63301, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map109_touch1", ...),
		})

		-- maps[109].touchTriggers[2] = {pos={x=15, y=24}, script={lo=63255, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map109_touch2", ...),
		})

		-- maps[109].touchTriggers[3] = {pos={x=25, y=23}, script={lo=43, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map109_touch3", ...),
		})

		-- maps[109].doors[0] = {pos={x=9, y=30}, mapIndex=108, destFacingDir=2, unknown_3_6=0, dest={x=10, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 108,
				pos = {10, 49},
				dir = 2,
			},
		})

		-- maps[109].doors[1] = {pos={x=11, y=8}, mapIndex=110, destFacingDir=0, unknown_3_6=0, dest={x=44, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 110,
				pos = {44, 27},
				dir = 0,
			},
		})

		-- maps[109].doors[2] = {pos={x=14, y=17}, mapIndex=110, destFacingDir=0, unknown_3_6=0, dest={x=22, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 110,
				pos = {22, 53},
				dir = 0,
			},
		})

		-- maps[109].doors[3] = {pos={x=25, y=15}, mapIndex=110, destFacingDir=0, unknown_3_6=0, dest={x=42, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 110,
				pos = {42, 44},
				dir = 0,
			},
		})

		-- maps[109].doors[4] = {pos={x=22, y=34}, mapIndex=111, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=42, y=50}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 111,
				pos = {42, 50},
				dir = 2,
				showDestName = true,
			},
		})
	end,
}
