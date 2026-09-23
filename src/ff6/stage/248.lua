-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 248 - ARMOR SHOP
return {
	name = "generated maps #248",
	originalName = "ARMOR SHOP",
	originalIndex = 248,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	allowWarp = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[248].npcs[0] = {script=0x2d2a4, palette=0x1, flag=0x33c, vramAddr=0x24, hflip=true, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x08, y=0x0a, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(8, 53, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 828,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map248_npc0", ...)
		}

		-- maps[248].touchTriggers[0] = {pos={x=8, y=15}, script={lo=37681, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map248_touch0", ...),
		})
	end,
}
