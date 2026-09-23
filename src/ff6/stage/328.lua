-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 328 - ITEM SHOP
return {
	name = "generated maps #328",
	originalName = "ITEM SHOP",
	originalIndex = 328,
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
		-- maps[328].npcs[0] = {script=0x260ba, palette=0x1, flag=0x35e, vramAddr=0x3a, hflip=true, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x25, y=0x2f, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(37, 16, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map328_npc0", ...)
		}

		-- maps[328].touchTriggers[0] = {pos={x=37, y=55}, script={lo=24846, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map328_touch0", ...),
		})
	end,
}
