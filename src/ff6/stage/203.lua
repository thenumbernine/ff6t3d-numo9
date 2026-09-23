-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 203 - ARMOR SHOP
return {
	name = "generated maps #203",
	originalName = "ARMOR SHOP",
	originalIndex = 203,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[203].npcs[0] = {script=0x14478, palette=0x1, flag=0x000, vramAddr=0x78, masterNPC=0x04, masterOffset=0x2, masterOffsetAxis=true, x=0x3a, y=0x2d, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(58, 18, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map203_npc0", ...)
		}

		-- maps[203].doors[0] = {pos={x=56, y=52}, mapIndex=198, destFacingDir=2, unknown_3_6=0, dest={x=6, y=58}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(56, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 198,
				pos = {6, 58},
				dir = 2,
			},
		})
	end,
}
