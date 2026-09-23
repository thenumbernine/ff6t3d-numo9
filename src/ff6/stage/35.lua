-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 35
return {
	name = "generated maps #35",
	originalName = nil,
	originalIndex = 35,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x680 >> 8),
	paletteOffset = 0x680 & 0xff,
	allowWarp = true,
	randomBattleIndex = 191,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[35].npcs[0] = {script=0x08000, palette=0x2, flag=0x38c, vramAddr=0x00, masterNPC=0x00, masterOffset=0x4, x=0x08, showRider_or_specialGraphics=true, y=0x0b, speed=0x3, graphics=153, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(8, 20, -1),
			anim = anims[1+153],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 908,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map35_npc0", ...)
		}
		-- maps[35].npcs[1] = {script=0x05eb3, palette=0x2, flag=0x38a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x09, y=0x0b, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(9, 20, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 906,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map35_npc1", ...)
		}

		-- maps[35].touchTriggers[0] = {pos={x=9, y=14}, script={lo=14105, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map35_touch0", ...),
		})

		-- maps[35].touchTriggers[1] = {pos={x=9, y=12}, script={lo=14311, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map35_touch1", ...),
		})

		-- maps[35].bigdoors[0] = {pos={x=23, y=32}, length=0x04, mapIndex=0x022, destFacingDir=0x2, unknown_3_6=0x0, dest={x=20, y=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, -1, 0),
			size = vec3(5, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 34,
				pos = {20, 2},
				dir = 2,
			},
		})
	end,
}
