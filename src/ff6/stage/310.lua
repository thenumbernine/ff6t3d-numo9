-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 310 - ARMOR SHOP
return {
	name = "generated maps #310",
	originalName = "ARMOR SHOP",
	originalIndex = 310,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	showTimer = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[310].npcs[0] = {script=0x25cee, palette=0x3, flag=0x362, vramAddr=0x6e, hflip=true, masterNPC=0x1c, masterOffset=0x2, isSlave=true, x=0x3a, y=0x2d, speed=0x1, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(58, 18, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 866,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map310_npc0", ...)
		}

		-- maps[310].touchTriggers[0] = {pos={x=56, y=52}, script={lo=23621, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(56, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map310_touch0", ...),
		})
	end,
}
