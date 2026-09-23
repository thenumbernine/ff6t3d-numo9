-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 386 - BASEMENT 4
return {
	name = "generated maps #386",
	originalName = "BASEMENT 4",
	originalIndex = 386,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1000 >> 8),
	paletteOffset = 0x1000 & 0xff,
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
		-- maps[386].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4a, y=0x35, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(74, 10, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map386_npc0", ...)
		}

		-- maps[386].treasures[0] = {pos={x=77, y=52}, flag=68, item="Tent"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(77, 11, -1),
			treasureFlagIndex = 68,
			items = {items['Tent']},
		})

		-- maps[386].touchTriggers[0] = {pos={x=74, y=53}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(74, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map386_touch0", ...),
		})

		-- maps[386].doors[0] = {pos={x=73, y=59}, mapIndex=384, destFacingDir=2, unknown_3_6=0, dest={x=64, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(73, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 384,
				pos = {64, 12},
				dir = 2,
			},
		})
	end,
}
