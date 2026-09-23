-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 322
return {
	name = "generated maps #322",
	originalName = nil,
	originalIndex = 322,
	size = {32, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x780 >> 8),
	paletteOffset = 0x780 & 0xff,
	randomBattleIndex = 181,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[322].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1c, y=0x05, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(28, 10, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map322_npc0", ...)
		}

		-- maps[322].touchTriggers[0] = {pos={x=28, y=5}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map322_touch0", ...),
		})

		-- maps[322].doors[0] = {pos={x=1, y=7}, mapIndex=143, destFacingDir=3, unknown_3_6=0, dest={x=90, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 143,
				pos = {90, 8},
				dir = 3,
			},
		})

		-- maps[322].doors[1] = {pos={x=1, y=8}, mapIndex=143, destFacingDir=3, unknown_3_6=0, dest={x=90, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 143,
				pos = {90, 8},
				dir = 3,
			},
		})

		-- maps[322].doors[2] = {pos={x=30, y=7}, mapIndex=143, destFacingDir=1, unknown_3_6=0, dest={x=101, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 143,
				pos = {101, 8},
				dir = 1,
			},
		})

		-- maps[322].doors[3] = {pos={x=30, y=8}, mapIndex=143, destFacingDir=1, unknown_3_6=0, dest={x=101, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 143,
				pos = {101, 8},
				dir = 1,
			},
		})
	end,
}
