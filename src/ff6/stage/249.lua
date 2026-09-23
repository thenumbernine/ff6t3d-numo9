-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 249
return {
	name = "generated maps #249",
	originalName = nil,
	originalIndex = 249,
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
		-- maps[249].npcs[0] = {script=0x29371, palette=0x3, flag=0x33c, vramAddr=0x71, masterNPC=0x13, masterOffset=0x4, isSlave=true, x=0x14, y=0x1d, speed=0x1, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(20, 34, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 828,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map249_npc0", ...)
		}
		-- maps[249].npcs[1] = {script=0x05eb3, palette=0x3, flag=0x32b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x1e, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(18, 33, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map249_npc1", ...)
		}
		-- maps[249].npcs[2] = {script=0x05eb3, palette=0x3, flag=0x32b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x16, y=0x1e, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x3, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(22, 33, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map249_npc2", ...)
		}

		-- maps[249].touchTriggers[0] = {pos={x=20, y=33}, script={lo=37641, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map249_touch0", ...),
		})
	end,
}
