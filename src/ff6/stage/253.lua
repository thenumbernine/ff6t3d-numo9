-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 253 - VECTOR
return {
	name = "generated maps #253",
	originalName = "VECTOR",
	originalIndex = 253,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x880 >> 8),
	paletteOffset = 0x880 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[253].npcs[0] = {script=0x2928d, palette=0x0, flag=0x336, vramAddr=0x0d, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x16, y=0x06, speed=0x1, graphics=5, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(22, 57, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 822,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc0", ...)
		}
		-- maps[253].npcs[1] = {script=0x292b5, palette=0x3, flag=0x352, vramAddr=0x35, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x21, y=0x05, speed=0x1, graphics=17, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(33, 58, -1),
			anim = anims[1+17],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc1", ...)
		}
		-- maps[253].npcs[2] = {script=0x292c3, palette=0x4, flag=0x352, vramAddr=0x43, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x19, y=0x06, speed=0x1, graphics=29, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(25, 57, -1),
			anim = anims[1+29],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc2", ...)
		}
		-- maps[253].npcs[3] = {script=0x292d1, palette=0x1, flag=0x352, vramAddr=0x51, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x1d, y=0x05, speed=0x1, graphics=30, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(29, 58, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc3", ...)
		}
		-- maps[253].npcs[4] = {script=0x292d1, palette=0x1, flag=0x352, vramAddr=0x51, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x17, y=0x14, speed=0x1, graphics=30, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(23, 43, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc4", ...)
		}
		-- maps[253].npcs[5] = {script=0x292d1, palette=0x1, flag=0x352, vramAddr=0x51, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x14, y=0x2b, speed=0x1, graphics=30, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(20, 20, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc5", ...)
		}
		-- maps[253].npcs[6] = {script=0x292d1, palette=0x1, flag=0x352, vramAddr=0x51, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x13, y=0x30, speed=0x1, graphics=30, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(19, 15, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc6", ...)
		}
		-- maps[253].npcs[7] = {script=0x292d1, palette=0x1, flag=0x352, vramAddr=0x51, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x23, y=0x34, speed=0x1, graphics=30, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(35, 11, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc7", ...)
		}
		-- maps[253].npcs[8] = {script=0x292d1, palette=0x1, flag=0x352, vramAddr=0x51, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x00, y=0x00, speed=0x1, graphics=30, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc8", ...)
		}
		-- maps[253].npcs[9] = {script=0x292df, palette=0x1, flag=0x352, vramAddr=0x5f, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x15, y=0x17, speed=0x1, graphics=52, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(21, 40, -1),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc9", ...)
		}
		-- maps[253].npcs[10] = {script=0x292df, palette=0x1, flag=0x352, vramAddr=0x5f, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x15, y=0x1d, speed=0x1, graphics=52, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(21, 34, -1),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc10", ...)
		}
		-- maps[253].npcs[11] = {script=0x292df, palette=0x1, flag=0x352, vramAddr=0x5f, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x13, y=0x27, speed=0x1, graphics=52, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(19, 24, -1),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc11", ...)
		}
		-- maps[253].npcs[12] = {script=0x292df, palette=0x1, flag=0x352, vramAddr=0x5f, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x12, y=0x25, speed=0x1, graphics=52, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(18, 26, -1),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc12", ...)
		}
		-- maps[253].npcs[13] = {script=0x292df, palette=0x1, flag=0x352, vramAddr=0x5f, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x19, y=0x32, speed=0x1, graphics=52, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(25, 13, -1),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc13", ...)
		}
		-- maps[253].npcs[14] = {script=0x292df, palette=0x1, flag=0x352, vramAddr=0x5f, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x13, y=0x1d, speed=0x1, graphics=52, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(19, 34, -1),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 850,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map253_npc14", ...)
		}

		-- maps[253].doors[0] = {pos={x=10, y=24}, mapIndex=247, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=47, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 247,
				pos = {47, 19},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[253].doors[1] = {pos={x=11, y=41}, mapIndex=248, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 248,
				pos = {8, 14},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[253].doors[2] = {pos={x=11, y=52}, mapIndex=246, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=27, y=15}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 246,
				pos = {27, 15},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[253].doors[3] = {pos={x=17, y=54}, mapIndex=249, destFacingDir=0, unknown_3_6=0, dest={x=20, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 249,
				pos = {20, 32},
				dir = 0,
			},
		})

		-- maps[253].doors[4] = {pos={x=30, y=50}, mapIndex=245, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=7, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 245,
				pos = {7, 57},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[253].bigdoors[0] = {pos={x=28, y=1}, length=0x02, mapIndex=0x0f3, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=15, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 62, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 243,
				pos = {15, 29},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[253].bigdoors[1] = {pos={x=30, y=63}, length=0x0c, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=120, y=188}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 0, 0),
			size = vec3(13, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {120, 188},
				dir = 2,
			},
		})
	end,
}
