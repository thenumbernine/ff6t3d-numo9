-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 38 - MOOGLE'S CAVE
return {
	name = "generated maps #38",
	originalName = "MOOGLE'S CAVE",
	originalIndex = 38,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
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

		-- maps[38].treasures[0] = {pos={x=65, y=28}, flag=11, item="💍Pod Bracelet"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(65, 35, -1),
			treasureFlagIndex = 11,
			items = {items['💍Pod Bracelet']},
		})

		-- maps[38].treasures[1] = {pos={x=52, y=33}, flag=12, item="Elixir"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(52, 30, -1),
			treasureFlagIndex = 12,
			items = {items['Elixir']},
		})

		-- maps[38].doors[0] = {pos={x=37, y=24}, mapIndex=38, destFacingDir=2, unknown_3_6=0, dest={x=111, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 38,
				pos = {111, 12},
				dir = 2,
			},
		})

		-- maps[38].doors[1] = {pos={x=49, y=11}, mapIndex=37, destFacingDir=2, unknown_3_6=0, dest={x=20, y=37}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 37,
				pos = {20, 37},
				dir = 2,
			},
		})

		-- maps[38].doors[2] = {pos={x=49, y=21}, mapIndex=44, destFacingDir=2, unknown_3_6=0, dest={x=105, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 44,
				pos = {105, 55},
				dir = 2,
			},
		})

		-- maps[38].doors[3] = {pos={x=79, y=58}, mapIndex=32, destFacingDir=1, unknown_3_6=0, dest={x=27, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(79, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 32,
				pos = {27, 8},
				dir = 1,
			},
		})

		-- maps[38].doors[4] = {pos={x=111, y=10}, mapIndex=38, destFacingDir=0, unknown_3_6=0, dest={x=37, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(111, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 38,
				pos = {37, 23},
				dir = 0,
			},
		})

		-- maps[38].doors[5] = {pos={x=111, y=29}, mapIndex=38, destFacingDir=2, unknown_3_6=0, dest={x=79, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(111, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 38,
				pos = {79, 11},
				dir = 2,
			},
		})

		-- maps[38].doors[6] = {pos={x=79, y=9}, mapIndex=38, destFacingDir=0, unknown_3_6=0, dest={x=111, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(79, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 38,
				pos = {111, 28},
				dir = 0,
			},
		})

		-- maps[38].doors[7] = {pos={x=87, y=32}, mapIndex=32, destFacingDir=1, unknown_3_6=0, dest={x=11, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(87, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 32,
				pos = {11, 36},
				dir = 1,
			},
		})
	end,
}
