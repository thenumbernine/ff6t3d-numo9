-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 348 - ELDER'S HOUSE
return {
	name = "generated maps #348",
	originalName = "ELDER'S HOUSE",
	originalIndex = 348,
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
		-- maps[348].npcs[0] = {script=0x1d805, palette=0x3, flag=0x21b, vramAddr=0x05, masterNPC=0x18, masterOffset=0x6, masterOffsetAxis=true, x=0x3d, y=0x22, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(61, 29, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 539,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map348_npc0", ...)
		}
		-- maps[348].npcs[1] = {script=0x209a1, palette=0x3, flag=0x259, vramAddr=0x21, hflip=true, masterNPC=0x09, masterOffset=0x0, isSlave=true, x=0x3d, y=0x22, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(61, 29, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 601,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map348_npc1", ...)
		}

		-- maps[348].touchTriggers[0] = {pos={x=60, y=43}, script={lo=54187, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(60, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map348_touch0", ...),
		})

		-- maps[348].doors[0] = {pos={x=60, y=43}, mapIndex=343, destFacingDir=2, unknown_3_6=0, dest={x=16, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(60, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 343,
				pos = {16, 9},
				dir = 2,
			},
		})
	end,
}
