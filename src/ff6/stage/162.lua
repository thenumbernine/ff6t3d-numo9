-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 162 - RELICS
return {
	name = "generated maps #162",
	originalName = "RELICS",
	originalIndex = 162,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1200 >> 8),
	paletteOffset = 0x1200 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[162].npcs[0] = {script=0x26694, palette=0x1, flag=0x353, vramAddr=0x14, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x1d, y=0x15, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(29, 42, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map162_npc0", ...)
		}

		-- maps[162].touchTriggers[0] = {pos={x=29, y=26}, script={lo=20610, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map162_touch0", ...),
		})

		-- maps[162].touchTriggers[1] = {pos={x=29, y=12}, script={lo=52503, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map162_touch1", ...),
		})
	end,
}
