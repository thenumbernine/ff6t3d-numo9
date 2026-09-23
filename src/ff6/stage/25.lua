-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 25 - ARMOR SHOP
return {
	name = "generated maps #25",
	originalName = "ARMOR SHOP",
	originalIndex = 25,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1280 >> 8),
	paletteOffset = 0x1280 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[25].npcs[0] = {script=0x2d262, palette=0x1, flag=0x300, vramAddr=0x62, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x06, y=0x07, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(6, 56, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 768,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map25_npc0", ...)
		}

		-- maps[25].touchTriggers[0] = {pos={x=11, y=12}, script={lo=14539, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map25_touch0", ...),
		})

		-- maps[25].touchTriggers[1] = {pos={x=6, y=15}, script={lo=14552, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map25_touch1", ...),
		})

		-- maps[25].doors[0] = {pos={x=6, y=15}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=43, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 20,
				pos = {43, 13},
				dir = 2,
			},
		})

		-- maps[25].doors[1] = {pos={x=11, y=12}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=46, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 20,
				pos = {46, 12},
				dir = 2,
			},
		})
	end,
}
