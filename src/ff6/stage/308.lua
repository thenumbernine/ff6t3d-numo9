-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 308 - INN
return {
	name = "generated maps #308",
	originalName = "INN",
	originalIndex = 308,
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
		-- maps[308].npcs[0] = {script=0x25c8d, palette=0x3, flag=0x362, vramAddr=0x0d, hflip=true, masterNPC=0x1c, masterOffset=0x2, isSlave=true, x=0x0e, y=0x35, speed=0x1, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(14, 10, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 866,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map308_npc0", ...)
		}

		-- maps[308].touchTriggers[0] = {pos={x=18, y=58}, script={lo=23581, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map308_touch0", ...),
		})
	end,
}
