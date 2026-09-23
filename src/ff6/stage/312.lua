-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 312 - RELICS
return {
	name = "generated maps #312",
	originalName = "RELICS",
	originalIndex = 312,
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
		-- maps[312].npcs[0] = {script=0x25cfa, palette=0x3, flag=0x362, vramAddr=0x7a, hflip=true, masterNPC=0x1c, masterOffset=0x2, isSlave=true, x=0x50, y=0x10, speed=0x1, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(80, 47, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 866,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map312_npc0", ...)
		}

		-- maps[312].touchTriggers[0] = {pos={x=81, y=22}, script={lo=23661, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(81, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map312_touch0", ...),
		})
	end,
}
