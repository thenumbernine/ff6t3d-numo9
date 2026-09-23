-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 116
return {
	name = "generated maps #116",
	originalName = nil,
	originalIndex = 116,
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
		-- maps[116].npcs[0] = {script=0x16828, palette=0x0, flag=0x125, vramAddr=0x28, masterNPC=0x08, masterOffset=0x3, masterOffsetAxis=true, x=0x73, y=0x09, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(115, 54, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 293,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map116_npc0", ...)
		}

		-- maps[116].touchTriggers[0] = {pos={x=118, y=9}, script={lo=26898, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(118, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map116_touch0", ...),
		})

		-- maps[116].touchTriggers[1] = {pos={x=113, y=9}, script={lo=26964, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(113, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map116_touch1", ...),
		})

		-- maps[116].touchTriggers[2] = {pos={x=116, y=15}, script={lo=24443, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(116, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map116_touch2", ...),
		})

		-- maps[116].doors[0] = {pos={x=116, y=15}, mapIndex=115, destFacingDir=2, unknown_3_6=0, dest={x=7, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(116, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 115,
				pos = {7, 7},
				dir = 2,
			},
		})
	end,
}
