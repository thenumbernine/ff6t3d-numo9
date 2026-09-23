-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 124
return {
	name = "generated maps #124",
	originalName = nil,
	originalIndex = 124,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[124].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x211, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x20, y=0x1d, speed=0x0, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(32, 34, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 529,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map124_npc0", ...)
		}
		-- maps[124].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x211, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x22, y=0x1f, speed=0x0, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(34, 32, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 529,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map124_npc1", ...)
		}

		-- maps[124].treasures[0] = {pos={x=33, y=34}, flag=96, item="X-Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(33, 29, -1),
			treasureFlagIndex = 96,
			items = {items['X-Potion']},
		})

		-- maps[124].touchTriggers[0] = {pos={x=28, y=36}, script={lo=4739, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map124_touch0", ...),
		})

		-- maps[124].doors[0] = {pos={x=28, y=37}, mapIndex=123, destFacingDir=2, unknown_3_6=0, dest={x=16, y=34}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {16, 34},
				dir = 2,
			},
		})
	end,
}
