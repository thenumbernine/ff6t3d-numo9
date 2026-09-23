-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 34
return {
	name = "generated maps #34",
	originalName = nil,
	originalIndex = 34,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x680 >> 8),
	paletteOffset = 0x680 & 0xff,
	allowWarp = true,
	randomBattleIndex = 191,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[34].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x05, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(25, 58, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map34_npc0", ...)
		}
		-- maps[34].npcs[1] = {script=0x236df, palette=0x3, flag=0x395, vramAddr=0x5f, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x16, y=0x14, speed=0x3, graphics=57, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(22, 43, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 917,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map34_npc1", ...)
		}

		-- maps[34].touchTriggers[0] = {pos={x=25, y=5}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map34_touch0", ...),
		})

		-- maps[34].bigdoors[0] = {pos={x=16, y=41}, length=0x04, mapIndex=0x021, destFacingDir=0x2, unknown_3_6=0x0, dest={x=36, y=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 22, 0),
			size = vec3(5, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 33,
				pos = {36, 2},
				dir = 2,
			},
		})

		-- maps[34].bigdoors[1] = {pos={x=18, y=1}, length=0x04, mapIndex=0x023, destFacingDir=0x0, unknown_3_6=0x0, dest={x=25, y=30}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 62, 0),
			size = vec3(5, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 35,
				pos = {25, 30},
				dir = 0,
			},
		})
	end,
}
