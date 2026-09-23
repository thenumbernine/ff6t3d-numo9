-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 402
return {
	name = "generated maps #402",
	originalName = nil,
	originalIndex = 402,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[402].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x16, y=0x33, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(22, 12, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map402_npc0", ...)
		}

		-- maps[402].touchTriggers[0] = {pos={x=22, y=51}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map402_touch0", ...),
		})

		-- maps[402].doors[0] = {pos={x=22, y=42}, mapIndex=401, destFacingDir=0, unknown_3_6=0, dest={x=19, y=15}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 401,
				pos = {19, 15},
				dir = 0,
			},
		})

		-- maps[402].doors[1] = {pos={x=15, y=41}, mapIndex=407, destFacingDir=0, unknown_3_6=0, dest={x=16, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 407,
				pos = {16, 45},
				dir = 0,
			},
		})
	end,
}
