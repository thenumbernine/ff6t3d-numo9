-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 53
return {
	name = "generated maps #53",
	originalName = nil,
	originalIndex = 53,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	allowWarp = true,
	randomBattleIndex = 137,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[53].npcs[0] = {script=0x05eb3, palette=0x4, flag=0x099, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1f, y=0x2a, speed=0x3, graphics=46, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(31, 21, -1),
			anim = anims[1+46],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 153,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map53_npc0", ...)
		}

		-- maps[53].touchTriggers[0] = {pos={x=32, y=44}, script={lo=30594, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map53_touch0", ...),
		})

		-- maps[53].doors[0] = {pos={x=44, y=54}, mapIndex=92, destFacingDir=1, unknown_3_6=0, dest={x=48, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 92,
				pos = {48, 11},
				dir = 1,
			},
		})

		-- maps[53].doors[1] = {pos={x=21, y=56}, mapIndex=61, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=35, y=37}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 61,
				pos = {35, 37},
				dir = 2,
				showDestName = true,
			},
		})
	end,
}
