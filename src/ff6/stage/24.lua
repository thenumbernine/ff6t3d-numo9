-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 24 - WEAPON SHOP
return {
	name = "generated maps #24",
	originalName = "WEAPON SHOP",
	originalIndex = 24,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1280 >> 8),
	paletteOffset = 0x1280 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[24].npcs[0] = {script=0x2d24d, palette=0x0, flag=0x300, vramAddr=0x4d, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x1c, y=0x0a, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(28, 53, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 768,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map24_npc0", ...)
		}
		-- maps[24].npcs[1] = {script=0x05eb3, palette=0x2, flag=0x38a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2b, y=0x32, speed=0x1, graphics=91, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(43, 13, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 906,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map24_npc1", ...)
		}
		-- maps[24].npcs[2] = {script=0x20b1e, palette=0x0, flag=0x3ad, vramAddr=0x1e, masterNPC=0x0b, masterOffset=0x0, isSlave=true, x=0x2b, y=0x32, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(43, 13, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 941,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map24_npc2", ...)
		}

		-- maps[24].touchTriggers[0] = {pos={x=25, y=14}, script={lo=14526, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map24_touch0", ...),
		})

		-- maps[24].touchTriggers[1] = {pos={x=45, y=51}, script={lo=52503, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map24_touch1", ...),
		})

		-- maps[24].doors[0] = {pos={x=25, y=14}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=32, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 20,
				pos = {32, 32},
				dir = 2,
			},
		})

		-- maps[24].doors[1] = {pos={x=31, y=13}, mapIndex=24, destFacingDir=2, unknown_3_6=0, dest={x=46, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 24,
				pos = {46, 47},
				dir = 2,
			},
		})

		-- maps[24].doors[2] = {pos={x=46, y=45}, mapIndex=24, destFacingDir=0, unknown_3_6=0, dest={x=31, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 24,
				pos = {31, 12},
				dir = 0,
			},
		})
	end,
}
