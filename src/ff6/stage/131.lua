-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 131
return {
	name = "generated maps #131",
	originalName = nil,
	originalIndex = 131,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb00 >> 8),
	paletteOffset = 0xb00 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[131].npcs[0] = {script=0x05eb3, palette=0x3, flag=0x18e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x0c, speed=0x2, graphics=32, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(7, 3, -1),
			anim = anims[1+32],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 398,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map131_npc0", ...)
		}

		-- maps[131].touchTriggers[0] = {pos={x=7, y=7}, script={lo=25669, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map131_touch0", ...),
		})

		-- maps[131].doors[0] = {pos={x=7, y=6}, mapIndex=116, destFacingDir=0, unknown_3_6=0, dest={x=116, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 116,
				pos = {116, 14},
				dir = 0,
			},
		})

		-- maps[131].bigdoors[0] = {pos={x=0, y=15}, length=0x0f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=165, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 0, 0),
			size = vec3(16, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {165, 36},
				dir = 2,
			},
		})
	end,
}
