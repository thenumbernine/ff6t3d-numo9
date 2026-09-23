-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 198 - JIDOOR
return {
	name = "generated maps #198",
	originalName = "JIDOOR",
	originalIndex = 198,
	size = {32, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x180 >> 8),
	paletteOffset = 0x180 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[198].npcs[0] = {script=0x1450c, palette=0x3, flag=0x000, vramAddr=0x0c, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x11, y=0x39, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(17, 6, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map198_npc0", ...)
		}
		-- maps[198].npcs[1] = {script=0x14519, palette=0x1, flag=0x000, vramAddr=0x19, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x10, y=0x1a, speed=0x1, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(16, 37, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map198_npc1", ...)
		}
		-- maps[198].npcs[2] = {script=0x14531, palette=0x4, flag=0x000, vramAddr=0x31, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x08, y=0x2d, speed=0x0, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(8, 18, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map198_npc2", ...)
		}
		-- maps[198].npcs[3] = {script=0x1453f, palette=0x2, flag=0x000, vramAddr=0x3f, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x19, y=0x1d, speed=0x0, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(25, 34, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map198_npc3", ...)
		}
		-- maps[198].npcs[4] = {script=0x14558, palette=0x1, flag=0x000, vramAddr=0x58, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x06, y=0x1d, speed=0x1, graphics=39, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(6, 34, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map198_npc4", ...)
		}
		-- maps[198].npcs[5] = {script=0x14570, palette=0x0, flag=0x000, vramAddr=0x70, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x15, y=0x1f, speed=0x0, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(21, 32, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map198_npc5", ...)
		}
		-- maps[198].npcs[6] = {script=0x14592, palette=0x1, flag=0x000, vramAddr=0x12, hflip=true, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x06, y=0x07, speed=0x0, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(6, 56, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map198_npc6", ...)
		}
		-- maps[198].npcs[7] = {script=0x145f3, palette=0x1, flag=0x000, vramAddr=0x73, hflip=true, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x1b, y=0x2d, speed=0x0, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(27, 18, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map198_npc7", ...)
		}
		-- maps[198].npcs[8] = {script=0x145a4, palette=0x0, flag=0x186, vramAddr=0x24, hflip=true, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x08, y=0x2a, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(8, 21, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 390,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map198_npc8", ...)
		}
		-- maps[198].npcs[9] = {script=0x145a0, palette=0x1, flag=0x1b1, vramAddr=0x20, hflip=true, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x11, y=0x34, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(17, 11, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 433,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map198_npc9", ...)
		}

		-- maps[198].doors[0] = {pos={x=16, y=12}, mapIndex=209, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=118, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 209,
				pos = {118, 28},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[198].doors[1] = {pos={x=6, y=56}, mapIndex=203, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=56, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 203,
				pos = {56, 51},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[198].doors[2] = {pos={x=5, y=25}, mapIndex=202, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=54, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 202,
				pos = {54, 22},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[198].doors[3] = {pos={x=10, y=39}, mapIndex=206, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=18, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 206,
				pos = {18, 57},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[198].doors[4] = {pos={x=26, y=27}, mapIndex=200, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=18, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 200,
				pos = {18, 25},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[198].doors[5] = {pos={x=16, y=41}, mapIndex=204, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=39, y=50}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 204,
				pos = {39, 50},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[198].doors[6] = {pos={x=27, y=41}, mapIndex=201, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=34, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 201,
				pos = {34, 20},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[198].bigdoors[0] = {pos={x=0, y=63}, length=0x1f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=27, y=132}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 0, 0),
			size = vec3(32, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {27, 132},
				dir = 2,
			},
		})

		-- maps[198].bigdoors[1] = {pos={x=0, y=0}, length=0x3f, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=25, y=131}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 0, 0),
			size = vec3(1, 64, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {25, 131},
				dir = 3,
			},
		})

		-- maps[198].bigdoors[2] = {pos={x=32, y=0}, length=0x3f, vertical=true, mapIndex=0x1ff, destFacingDir=0x1, unknown_3_6=0x0, dest={x=29, y=131}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 0, 0),
			size = vec3(1, 64, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {29, 131},
				dir = 1,
			},
		})

		-- maps[198].bigdoors[3] = {pos={x=23, y=54}, length=0x02, mapIndex=0x0cd, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=88, y=46}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 9, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 205,
				pos = {88, 46},
				dir = 0,
				showDestName = true,
			},
		})
	end,
}
