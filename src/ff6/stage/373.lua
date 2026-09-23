-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 373
return {
	name = "generated maps #373",
	originalName = nil,
	originalIndex = 373,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb80 >> 8),
	paletteOffset = 0xb80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 89,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[373].npcs[0] = {script=0x05eb3, palette=0x3, flag=0x221, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x17, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(16, 8, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 545,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map373_npc0", ...)
		}

		-- maps[373].treasures[0] = {pos={x=14, y=9}, flag=107, item="🧥Tabby Suit"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(14, 22, -1),
			treasureFlagIndex = 107,
			items = {items['🧥Tabby Suit']},
		})

		-- maps[373].touchTriggers[0] = {pos={x=20, y=17}, script={lo=61251, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map373_touch0", ...),
		})

		-- maps[373].doors[0] = {pos={x=16, y=23}, mapIndex=375, destFacingDir=3, unknown_3_6=0, dest={x=59, y=16}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 375,
				pos = {59, 16},
				dir = 3,
			},
		})

		-- maps[373].doors[1] = {pos={x=25, y=15}, mapIndex=375, destFacingDir=0, unknown_3_6=0, dest={x=42, y=62}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 375,
				pos = {42, 62},
				dir = 0,
			},
		})

		-- maps[373].doors[2] = {pos={x=18, y=9}, mapIndex=375, destFacingDir=1, unknown_3_6=0, dest={x=33, y=50}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 375,
				pos = {33, 50},
				dir = 1,
			},
		})
	end,
}
