-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 327 - ARMOR SHOP
return {
	name = "generated maps #327",
	originalName = "ARMOR SHOP",
	originalIndex = 327,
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
		-- maps[327].npcs[0] = {script=0x260c6, palette=0x1, flag=0x35e, vramAddr=0x46, hflip=true, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x66, y=0x12, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(102, 45, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map327_npc0", ...)
		}
		-- maps[327].npcs[1] = {script=0x25faf, palette=0x0, flag=0x35e, vramAddr=0x2f, hflip=true, masterNPC=0x1f, masterOffset=0x2, isSlave=true, x=0x54, y=0x08, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(84, 55, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map327_npc1", ...)
		}

		-- maps[327].treasures[0] = {pos={x=94, y=20}, flag=101, empty=true}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(94, 43, -1),
			treasureFlagIndex = 101,
			treasureEmpty = true,
		})

		-- maps[327].treasures[1] = {pos={x=95, y=20}, flag=102, empty=true}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(95, 43, -1),
			treasureFlagIndex = 102,
			treasureEmpty = true,
		})

		-- maps[327].touchTriggers[0] = {pos={x=101, y=24}, script={lo=24826, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(101, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map327_touch0", ...),
		})
	end,
}
