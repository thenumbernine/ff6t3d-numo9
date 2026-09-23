-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 98
return {
	name = "generated maps #98",
	originalName = nil,
	originalIndex = 98,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb80 >> 8),
	paletteOffset = 0xb80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 62,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[98].npcs[0] = {script=0x0828f, palette=0x4, flag=0x01c, vramAddr=0x0f, hflip=true, masterNPC=0x02, masterOffset=0x4, x=0x17, y=0x20, speed=0x2, graphics=50, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(23, 31, -1),
			anim = anims[1+50],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 28,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map98_npc0", ...)
		}

		-- maps[98].touchTriggers[0] = {pos={x=11, y=32}, script={lo=33383, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map98_touch0", ...),
		})

		-- maps[98].touchTriggers[1] = {pos={x=10, y=32}, script={lo=33383, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map98_touch1", ...),
		})

		-- maps[98].doors[0] = {pos={x=10, y=10}, mapIndex=103, destFacingDir=3, unknown_3_6=0, dest={x=59, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 103,
				pos = {59, 9},
				dir = 3,
			},
		})

		-- maps[98].doors[1] = {pos={x=23, y=32}, mapIndex=100, destFacingDir=1, unknown_3_6=0, dest={x=8, y=48}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {8, 48},
				dir = 1,
			},
		})
	end,
}
