-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 62 - BASEMENT 2
return {
	name = "generated maps #62",
	originalName = "BASEMENT 2",
	originalIndex = 62,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
	randomBattleIndex = 137,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[62].npcs[0] = {script=0x06a28, palette=0x2, flag=0x082, vramAddr=0x28, masterNPC=0x0a, masterOffset=0x3, x=0x0c, y=0x10, speed=0x2, graphics=82, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(12, 47, -1),
			anim = anims[1+82],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 130,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map62_npc0", ...)
		}

		-- maps[62].doors[0] = {pos={x=13, y=12}, mapIndex=61, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=3, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 61,
				pos = {3, 36},
				dir = 1,
				showDestName = true,
			},
		})

		-- maps[62].doors[1] = {pos={x=14, y=8}, mapIndex=63, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=54, y=6}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 63,
				pos = {54, 6},
				dir = 1,
				showDestName = true,
			},
		})

		-- maps[62].doors[2] = {pos={x=2, y=13}, mapIndex=63, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=46, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(2, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 63,
				pos = {46, 9},
				dir = 3,
				showDestName = true,
			},
		})

		-- maps[62].doors[3] = {pos={x=4, y=6}, mapIndex=66, destFacingDir=0, unknown_3_6=0, dest={x=3, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 57, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 66,
				pos = {3, 55},
				dir = 0,
			},
		})

		-- maps[62].doors[4] = {pos={x=8, y=18}, mapIndex=63, destFacingDir=2, unknown_3_6=0, dest={x=84, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 63,
				pos = {84, 5},
				dir = 2,
			},
		})

		-- maps[62].doors[5] = {pos={x=8, y=6}, mapIndex=64, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=29, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 57, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 64,
				pos = {29, 20},
				dir = 0,
				showDestName = true,
			},
		})
	end,
}
