-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 358
return {
	name = "generated maps #358",
	originalName = nil,
	originalIndex = 358,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[358].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x0a, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(8, 5, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map358_npc0", ...)
		}

		-- maps[358].touchTriggers[0] = {pos={x=8, y=10}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map358_touch0", ...),
		})

		-- maps[358].touchTriggers[1] = {pos={x=8, y=8}, script={lo=55616, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map358_touch1", ...),
		})
	end,
}
