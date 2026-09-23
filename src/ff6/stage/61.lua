-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 61 - BASEMENT 1
return {
	name = "generated maps #61",
	originalName = "BASEMENT 1",
	originalIndex = 61,
	size = {128, 64},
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
		-- maps[61].npcs[0] = {script=0x06807, palette=0x2, flag=0x081, vramAddr=0x07, masterNPC=0x08, masterOffset=0x3, x=0x1d, y=0x28, speed=0x1, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(29, 23, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 129,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map61_npc0", ...)
		}
		-- maps[61].npcs[1] = {script=0x0681f, palette=0x3, flag=0x080, vramAddr=0x1f, masterNPC=0x08, masterOffset=0x3, x=0x1a, y=0x26, speed=0x0, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(26, 25, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 128,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map61_npc1", ...)
		}
		-- maps[61].npcs[2] = {script=0x06823, palette=0x3, flag=0x080, vramAddr=0x23, masterNPC=0x08, masterOffset=0x3, x=0x17, y=0x26, speed=0x3, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(23, 25, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 128,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map61_npc2", ...)
		}
		-- maps[61].npcs[3] = {script=0x06827, palette=0x3, flag=0x080, vramAddr=0x27, masterNPC=0x08, masterOffset=0x3, x=0x20, y=0x26, speed=0x1, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(32, 25, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 128,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map61_npc3", ...)
		}
		-- maps[61].npcs[4] = {script=0x0682b, palette=0x4, flag=0x059, vramAddr=0x2b, masterNPC=0x08, masterOffset=0x3, x=0x23, y=0x27, speed=0x1, graphics=56, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(35, 24, -1),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 89,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map61_npc4", ...)
		}
		-- maps[61].npcs[5] = {script=0x0682f, palette=0x0, flag=0x000, vramAddr=0x2f, masterNPC=0x08, masterOffset=0x3, x=0x06, y=0x21, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(6, 30, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map61_npc5", ...)
		}
		-- maps[61].npcs[6] = {script=0x06a28, palette=0x2, flag=0x082, vramAddr=0x28, masterNPC=0x0a, masterOffset=0x3, x=0x1c, y=0x29, speed=0x2, graphics=82, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(28, 22, -1),
			anim = anims[1+82],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 130,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map61_npc6", ...)
		}
		-- maps[61].npcs[7] = {script=0x05eb3, palette=0x1, flag=0x083, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1d, y=0x29, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(29, 22, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 131,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map61_npc7", ...)
		}

		-- maps[61].touchTriggers[0] = {pos={x=5, y=35}, script={lo=27085, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 28, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map61_touch0", ...),
		})

		-- maps[61].touchTriggers[1] = {pos={x=35, y=40}, script={lo=27180, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map61_touch1", ...),
		})

		-- maps[61].touchTriggers[2] = {pos={x=35, y=35}, script={lo=24357, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 28, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map61_touch2", ...),
		})

		-- maps[61].doors[0] = {pos={x=11, y=32}, mapIndex=59, destFacingDir=1, unknown_3_6=0, dest={x=10, y=48}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {10, 48},
				dir = 1,
			},
		})

		-- maps[61].doors[1] = {pos={x=27, y=31}, mapIndex=59, destFacingDir=3, unknown_3_6=0, dest={x=14, y=48}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {14, 48},
				dir = 3,
			},
		})

		-- maps[61].doors[2] = {pos={x=2, y=37}, mapIndex=62, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=12, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(2, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 62,
				pos = {12, 13},
				dir = 3,
				showDestName = true,
			},
		})
	end,
}
