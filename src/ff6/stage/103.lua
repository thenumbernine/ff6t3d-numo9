-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 103
return {
	name = "generated maps #103",
	originalName = nil,
	originalIndex = 103,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	allowWarp = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[103].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x39, y=0x08, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(57, 55, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map103_npc0", ...)
		}

		-- maps[103].touchTriggers[0] = {pos={x=57, y=8}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map103_touch0", ...),
		})

		-- maps[103].doors[0] = {pos={x=60, y=9}, mapIndex=98, destFacingDir=1, unknown_3_6=0, dest={x=11, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(60, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 98,
				pos = {11, 10},
				dir = 1,
			},
		})

		-- maps[103].doors[1] = {pos={x=53, y=9}, mapIndex=97, destFacingDir=3, unknown_3_6=0, dest={x=54, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(53, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 97,
				pos = {54, 10},
				dir = 3,
			},
		})
	end,
}
