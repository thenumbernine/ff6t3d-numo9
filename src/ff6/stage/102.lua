-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 102
return {
	name = "generated maps #102",
	originalName = nil,
	originalIndex = 102,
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

		-- maps[102].doors[0] = {pos={x=42, y=50}, mapIndex=100, destFacingDir=3, unknown_3_6=0, dest={x=6, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {6, 29},
				dir = 3,
			},
		})

		-- maps[102].doors[1] = {pos={x=43, y=50}, mapIndex=100, destFacingDir=3, unknown_3_6=0, dest={x=6, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {6, 29},
				dir = 3,
			},
		})

		-- maps[102].doors[2] = {pos={x=35, y=50}, mapIndex=100, destFacingDir=2, unknown_3_6=0, dest={x=30, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {30, 53},
				dir = 2,
			},
		})

		-- maps[102].bigdoors[0] = {pos={x=50, y=46}, length=0x01, vertical=true, mapIndex=0x060, destFacingDir=0x3, unknown_3_6=0x0, dest={x=11, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 16, 0),
			size = vec3(1, 2, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 96,
				pos = {11, 8},
				dir = 3,
			},
		})
	end,
}
