-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 152
return {
	name = "generated maps #152",
	originalName = nil,
	originalIndex = 152,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x780 >> 8),
	paletteOffset = 0x780 & 0xff,
	randomBattleIndex = 74,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[152].npcs[0] = {script=0x1aafe, palette=0x0, flag=0x201, vramAddr=0x7e, hflip=true, masterNPC=0x0a, masterOffset=0x5, masterOffsetAxis=true, x=0x0b, y=0x09, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(11, 6, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map152_npc0", ...)
		}

		-- maps[152].doors[0] = {pos={x=1, y=8}, mapIndex=142, destFacingDir=3, unknown_3_6=0, dest={x=82, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 142,
				pos = {82, 8},
				dir = 3,
			},
		})

		-- maps[152].doors[1] = {pos={x=14, y=8}, mapIndex=142, destFacingDir=1, unknown_3_6=0, dest={x=87, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 142,
				pos = {87, 8},
				dir = 1,
			},
		})

		-- maps[152].doors[2] = {pos={x=1, y=9}, mapIndex=142, destFacingDir=3, unknown_3_6=0, dest={x=82, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 142,
				pos = {82, 8},
				dir = 3,
			},
		})

		-- maps[152].doors[3] = {pos={x=14, y=9}, mapIndex=142, destFacingDir=1, unknown_3_6=0, dest={x=87, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 142,
				pos = {87, 8},
				dir = 1,
			},
		})

		-- maps[152].doors[4] = {pos={x=9, y=12}, mapIndex=142, destFacingDir=2, unknown_3_6=0, dest={x=85, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 142,
				pos = {85, 9},
				dir = 2,
			},
		})

		-- maps[152].doors[5] = {pos={x=8, y=7}, mapIndex=146, destFacingDir=0, unknown_3_6=0, dest={x=23, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 146,
				pos = {23, 12},
				dir = 0,
			},
		})
	end,
}
