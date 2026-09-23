-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 95 - MT. KOLTS
return {
	name = "generated maps #95",
	originalName = "MT. KOLTS",
	originalIndex = 95,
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
		-- maps[95].npcs[0] = {script=0x0847e, palette=0x1, flag=0x01d, vramAddr=0x7e, masterNPC=0x04, masterOffset=0x4, x=0x0b, y=0x1a, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(11, 37, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 29,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map95_npc0", ...)
		}

		-- maps[95].doors[0] = {pos={x=11, y=26}, mapIndex=100, destFacingDir=1, unknown_3_6=0, dest={x=8, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {8, 13},
				dir = 1,
			},
		})

		-- maps[95].bigdoors[0] = {pos={x=0, y=37}, length=0x1b, mapIndex=0x000, destFacingDir=0x2, unknown_3_6=0x0, dest={x=102, y=101}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 26, 0),
			size = vec3(28, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {102, 101},
				dir = 2,
			},
		})
	end,
}
