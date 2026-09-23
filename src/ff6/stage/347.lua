-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 347 - ITEM SHOP
return {
	name = "generated maps #347",
	originalName = "ITEM SHOP",
	originalIndex = 347,
	size = {128, 64},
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
		-- maps[347].npcs[0] = {script=0x1d730, palette=0x1, flag=0x200, vramAddr=0x30, masterNPC=0x17, masterOffset=0x6, masterOffsetAxis=true, x=0x24, y=0x27, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(36, 24, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map347_npc0", ...)
		}
		-- maps[347].npcs[1] = {script=0x1d88b, palette=0x3, flag=0x21b, vramAddr=0x0b, hflip=true, masterNPC=0x18, masterOffset=0x6, masterOffsetAxis=true, x=0x2a, y=0x29, speed=0x0, graphics=36, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(42, 22, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 539,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map347_npc1", ...)
		}

		-- maps[347].touchTriggers[0] = {pos={x=36, y=45}, script={lo=54148, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map347_touch0", ...),
		})

		-- maps[347].doors[0] = {pos={x=36, y=45}, mapIndex=343, destFacingDir=2, unknown_3_6=0, dest={x=26, y=39}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 343,
				pos = {26, 39},
				dir = 2,
			},
		})
	end,
}
