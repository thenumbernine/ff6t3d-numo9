-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 127
return {
	name = "generated maps #127",
	originalName = nil,
	originalIndex = 127,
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
		-- maps[127].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x3ac, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x08, speed=0x2, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(7, 7, -1),
			anim = anims[1+17],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 940,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map127_npc0", ...)
		}

		-- maps[127].touchTriggers[0] = {pos={x=7, y=11}, script={lo=3032, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map127_touch0", ...),
		})

		-- maps[127].doors[0] = {pos={x=7, y=1}, mapIndex=511, destFacingDir=0, unknown_3_6=0, dest={x=140, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {140, 19},
				dir = 0,
			},
		})

		-- maps[127].doors[1] = {pos={x=7, y=9}, mapIndex=128, destFacingDir=0, unknown_3_6=0, dest={x=80, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 128,
				pos = {80, 36},
				dir = 0,
			},
		})

		-- maps[127].bigdoors[0] = {pos={x=0, y=15}, length=0x0f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=140, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 0, 0),
			size = vec3(16, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {140, 20},
				dir = 2,
			},
		})
	end,
}
