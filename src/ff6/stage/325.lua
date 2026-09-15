-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 325 - INN
return {
	name = "generated maps #325",
	originalName = "INN",
	originalIndex = 325,
	voxelmap = "generated maps #325",
	sheet = sheetBlobIndexForName!["generated maps #325"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
		-- maps[325].npcs[0] = {script=0x2614a, palette=0x1, flag=0x35e, vramAddr=0x4a, masterNPC=0x01, masterOffset=0x3, isSlave=true, x=0x38, y=0x33, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(56, 12, 0),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map325_npc0", ...)
		}

		-- maps[325].touchTriggers[0] = {pos={x=58, y=57}, script={lo=24786, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(58, 6, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map325_touch0", ...),
		}
	end,
}
