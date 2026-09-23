-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 411
return {
	name = "generated maps #411",
	originalName = nil,
	originalIndex = 411,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1100 >> 8),
	paletteOffset = 0x1100 & 0xff,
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
		-- maps[411].npcs[0] = {script=0x14007, palette=0x4, flag=0x3a4, vramAddr=0x07, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, x=0x67, showRider_or_specialGraphics=true, y=0x2b, speed=0x2, graphics=117, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(103, 20, -1),
			anim = anims[1+117],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map411_npc0", ...)
		}
		-- maps[411].npcs[1] = {script=0x14007, palette=0x4, flag=0x3a4, vramAddr=0x07, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, x=0x6d, showRider_or_specialGraphics=true, y=0x28, speed=0x2, graphics=117, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(109, 23, -1),
			anim = anims[1+117],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map411_npc1", ...)
		}
		-- maps[411].npcs[2] = {script=0x14007, palette=0x4, flag=0x3a4, vramAddr=0x07, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, x=0x73, showRider_or_specialGraphics=true, y=0x2a, speed=0x2, graphics=117, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(115, 21, -1),
			anim = anims[1+117],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map411_npc2", ...)
		}

		-- maps[411].touchTriggers[0] = {pos={x=103, y=43}, script={lo=6463, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(103, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map411_touch0", ...),
		})

		-- maps[411].touchTriggers[1] = {pos={x=109, y=40}, script={lo=6463, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(109, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map411_touch1", ...),
		})

		-- maps[411].touchTriggers[2] = {pos={x=115, y=42}, script={lo=6463, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(115, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map411_touch2", ...),
		})

		-- maps[411].doors[0] = {pos={x=103, y=49}, mapIndex=355, destFacingDir=2, unknown_3_6=0, dest={x=64, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(103, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 355,
				pos = {64, 7},
				dir = 2,
			},
		})

		-- maps[411].doors[1] = {pos={x=109, y=46}, mapIndex=287, destFacingDir=2, unknown_3_6=0, dest={x=36, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(109, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 287,
				pos = {36, 27},
				dir = 2,
			},
		})

		-- maps[411].doors[2] = {pos={x=115, y=48}, mapIndex=354, destFacingDir=2, unknown_3_6=0, dest={x=12, y=31}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(115, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 354,
				pos = {12, 31},
				dir = 2,
			},
		})
	end,
}
