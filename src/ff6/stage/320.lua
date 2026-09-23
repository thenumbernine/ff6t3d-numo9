-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 320
return {
	name = "generated maps #320",
	originalName = nil,
	originalIndex = 320,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
	randomBattleIndex = 182,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[320].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x08, speed=0x0, graphics=94, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(6, 23, -1),
			anim = anims[1+94],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map320_npc0", ...)
		}
		-- maps[320].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x244, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x16, speed=0x0, graphics=2, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(6, 9, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 580,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map320_npc1", ...)
		}
		-- maps[320].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x244, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x05, y=0x08, speed=0x0, graphics=14, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(5, 23, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 580,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map320_npc2", ...)
		}
		-- maps[320].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x244, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x08, speed=0x0, graphics=14, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(6, 23, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 580,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map320_npc3", ...)
		}
		-- maps[320].npcs[4] = {script=0x05eb3, palette=0x6, flag=0x244, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x08, speed=0x0, graphics=14, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(7, 23, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 580,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map320_npc4", ...)
		}

		-- maps[320].touchTriggers[0] = {pos={x=22, y=24}, script={lo=38049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map320_touch0", ...),
		})

		-- maps[320].doors[0] = {pos={x=6, y=22}, mapIndex=319, destFacingDir=2, unknown_3_6=0, dest={x=6, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 319,
				pos = {6, 8},
				dir = 2,
			},
		})

		-- maps[320].doors[1] = {pos={x=18, y=13}, mapIndex=319, destFacingDir=2, unknown_3_6=0, dest={x=6, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 319,
				pos = {6, 8},
				dir = 2,
			},
		})

		-- maps[320].doors[2] = {pos={x=22, y=25}, mapIndex=319, destFacingDir=3, unknown_3_6=0, dest={x=24, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 319,
				pos = {24, 25},
				dir = 3,
			},
		})
	end,
}
