-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 290 - ARMOR SHOP
return {
	name = "generated maps #290",
	originalName = "ARMOR SHOP",
	originalIndex = 290,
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
		-- maps[290].npcs[0] = {script=0x2657b, palette=0x1, flag=0x356, vramAddr=0x7b, masterNPC=0x05, masterOffset=0x3, isSlave=true, x=0x2c, y=0x08, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(44, 55, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 854,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map290_npc0", ...)
		}

		-- maps[290].doors[0] = {pos={x=44, y=14}, mapIndex=284, destFacingDir=2, unknown_3_6=0, dest={x=6, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 284,
				pos = {6, 14},
				dir = 2,
			},
		})
	end,
}
