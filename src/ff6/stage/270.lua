-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 270
return {
	name = "generated maps #270",
	originalName = nil,
	originalIndex = 270,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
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
		-- maps[270].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x0a, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(25, 53, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map270_npc0", ...)
		}

		-- maps[270].touchTriggers[0] = {pos={x=25, y=10}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map270_touch0", ...),
		})

		-- maps[270].doors[0] = {pos={x=25, y=15}, mapIndex=264, destFacingDir=2, unknown_3_6=0, dest={x=3, y=6}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 264,
				pos = {3, 6},
				dir = 2,
			},
		})
	end,
}
