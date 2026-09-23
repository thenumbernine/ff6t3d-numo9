-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 309 - WEAPON SHOP
return {
	name = "generated maps #309",
	originalName = "WEAPON SHOP",
	originalIndex = 309,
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
		-- maps[309].npcs[0] = {script=0x25ce2, palette=0x0, flag=0x362, vramAddr=0x62, hflip=true, masterNPC=0x1c, masterOffset=0x2, isSlave=true, x=0x26, y=0x2b, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(38, 20, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 866,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map309_npc0", ...)
		}

		-- maps[309].touchTriggers[0] = {pos={x=39, y=51}, script={lo=23601, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map309_touch0", ...),
		})
	end,
}
