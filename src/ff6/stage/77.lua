-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 77 - ARSENAL
return {
	name = "generated maps #77",
	originalName = "ARSENAL",
	originalIndex = 77,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[77].npcs[0] = {script=0x07eef, palette=0x1, flag=0x00c, vramAddr=0x6f, hflip=true, masterNPC=0x1e, masterOffset=0x3, x=0x6d, y=0x0b, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(109, 52, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map77_npc0", ...)
		}
		-- maps[77].npcs[1] = {script=0x07ef9, palette=0x0, flag=0x00c, vramAddr=0x79, hflip=true, masterNPC=0x1e, masterOffset=0x3, x=0x66, y=0x0c, speed=0x1, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(102, 51, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map77_npc1", ...)
		}
		-- maps[77].npcs[2] = {script=0x07860, palette=0x1, flag=0x000, vramAddr=0x60, masterNPC=0x18, masterOffset=0x3, x=0x67, y=0x09, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(103, 54, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map77_npc2", ...)
		}
		-- maps[77].npcs[3] = {script=0x0786c, palette=0x1, flag=0x000, vramAddr=0x6c, masterNPC=0x18, masterOffset=0x3, x=0x72, y=0x0a, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(114, 53, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map77_npc3", ...)
		}

		-- maps[77].touchTriggers[0] = {pos={x=103, y=17}, script={lo=32710, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(103, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map77_touch0", ...),
		})

		-- maps[77].touchTriggers[1] = {pos={x=114, y=17}, script={lo=32723, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(114, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map77_touch1", ...),
		})

		-- maps[77].doors[0] = {pos={x=103, y=17}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=29, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(103, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {29, 19},
				dir = 2,
			},
		})

		-- maps[77].doors[1] = {pos={x=114, y=17}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=35, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(114, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {35, 19},
				dir = 2,
			},
		})
	end,
}
