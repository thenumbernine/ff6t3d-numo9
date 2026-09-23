-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 346 - INN
return {
	name = "generated maps #346",
	originalName = "INN",
	originalIndex = 346,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1200 >> 8),
	paletteOffset = 0x1200 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[346].npcs[0] = {script=0x1d73f, palette=0x1, flag=0x200, vramAddr=0x3f, masterNPC=0x17, masterOffset=0x6, masterOffsetAxis=true, x=0x18, y=0x0f, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(24, 48, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map346_npc0", ...)
		}
		-- maps[346].npcs[1] = {script=0x1dcb3, palette=0x3, flag=0x207, vramAddr=0x33, hflip=true, masterNPC=0x1c, masterOffset=0x6, masterOffsetAxis=true, x=0x17, y=0x13, speed=0x1, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(23, 44, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map346_npc1", ...)
		}
		-- maps[346].npcs[2] = {script=0x16abf, palette=0x4, flag=0x207, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x0d, y=0x10, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(13, 47, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map346_npc2", ...)
		}

		-- maps[346].touchTriggers[0] = {pos={x=23, y=24}, script={lo=54109, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map346_touch0", ...),
		})

		-- maps[346].doors[0] = {pos={x=23, y=24}, mapIndex=343, destFacingDir=2, unknown_3_6=0, dest={x=12, y=21}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 343,
				pos = {12, 21},
				dir = 2,
			},
		})
	end,
}
