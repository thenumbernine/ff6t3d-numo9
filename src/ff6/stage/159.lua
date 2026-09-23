-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 159
return {
	name = "generated maps #159",
	originalName = nil,
	originalIndex = 159,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x80 >> 8),
	paletteOffset = 0x80 & 0xff,
	wavyLayer3 = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[159].npcs[0] = {script=0x05eb3, palette=0x3, flag=0x20c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x0f, speed=0x0, graphics=11, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(4, 0, -1),
			anim = anims[1+11],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 524,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map159_npc0", ...)
		}

		-- maps[159].bigdoors[0] = {pos={x=0, y=14}, length=0x0f, mapIndex=0x000, destFacingDir=0x2, unknown_3_6=0x0, dest={x=192, y=105}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 1, 0),
			size = vec3(16, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {192, 105},
				dir = 2,
			},
		})

		-- maps[159].bigdoors[1] = {pos={x=15, y=0}, length=0x0f, vertical=true, mapIndex=0x000, destFacingDir=0x1, unknown_3_6=0x0, dest={x=192, y=105}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 0, 0),
			size = vec3(1, 16, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {192, 105},
				dir = 1,
			},
		})
	end,
}
