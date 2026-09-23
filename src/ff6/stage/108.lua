-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 108
return {
	name = "generated maps #108",
	originalName = nil,
	originalIndex = 108,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb80 >> 8),
	paletteOffset = 0xb80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[108].npcs[0] = {script=0x0fab8, palette=0x3, flag=0x121, vramAddr=0x38, hflip=true, masterNPC=0x1a, masterOffset=0x7, x=0x0e, y=0x31, speed=0x1, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(14, 14, -1),
			anim = anims[1+17],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 289,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map108_npc0", ...)
		}

		-- maps[108].bigdoors[0] = {pos={x=10, y=48}, length=0x01, mapIndex=0x06d, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=9, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 15, 0),
			size = vec3(2, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 109,
				pos = {9, 29},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[108].bigdoors[1] = {pos={x=6, y=57}, length=0x11, mapIndex=0x000, showDestName=true, destFacingDir=0x2, unknown_3_6=0x0, dest={x=104, y=65}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 6, 0),
			size = vec3(18, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {104, 65},
				dir = 2,
				showDestName = true,
			},
		})
	end,
}
