-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 326 - WEAPON SHOP
return {
	name = "generated maps #326",
	originalName = "WEAPON SHOP",
	originalIndex = 326,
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
		-- maps[326].npcs[0] = {script=0x260a2, palette=0x1, flag=0x35e, vramAddr=0x22, hflip=true, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x03, y=0x33, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(3, 12, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map326_npc0", ...)
		}
		-- maps[326].npcs[1] = {script=0x25c05, palette=0x1, flag=0x35e, vramAddr=0x05, masterNPC=0x1c, masterOffset=0x2, isSlave=true, x=0x09, y=0x33, speed=0x0, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(9, 12, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map326_npc1", ...)
		}

		-- maps[326].treasures[0] = {pos={x=11, y=49}, flag=100, item="Tincture"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(11, 14, -1),
			treasureFlagIndex = 100,
			items = {items['Tincture']},
		})

		-- maps[326].touchTriggers[0] = {pos={x=4, y=56}, script={lo=24806, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map326_touch0", ...),
		})
	end,
}
