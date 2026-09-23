-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 292
return {
	name = "generated maps #292",
	originalName = nil,
	originalIndex = 292,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 211,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[292].npcs[0] = {script=0x14004, palette=0x4, flag=0x3a4, vramAddr=0x04, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, x=0x57, showRider_or_specialGraphics=true, y=0x0c, speed=0x0, graphics=117, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(87, 51, -1),
			anim = anims[1+117],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map292_npc0", ...)
		}

		-- maps[292].treasures[0] = {pos={x=89, y=12}, flag=216, item="💍Ribbon"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(89, 51, -1),
			treasureFlagIndex = 216,
			items = {items['💍Ribbon']},
		})

		-- maps[292].touchTriggers[0] = {pos={x=87, y=12}, script={lo=5191, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(87, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map292_touch0", ...),
		})

		-- maps[292].doors[0] = {pos={x=90, y=7}, mapIndex=334, destFacingDir=1, unknown_3_6=0, dest={x=18, y=50}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(90, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {18, 50},
				dir = 1,
			},
		})

		-- maps[292].doors[1] = {pos={x=80, y=7}, mapIndex=334, destFacingDir=3, unknown_3_6=0, dest={x=6, y=48}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(80, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {6, 48},
				dir = 3,
			},
		})

		-- maps[292].doors[2] = {pos={x=85, y=19}, mapIndex=352, destFacingDir=2, unknown_3_6=0, dest={x=3, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(85, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 352,
				pos = {3, 28},
				dir = 2,
			},
		})
	end,
}
