-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 361
return {
	name = "generated maps #361",
	originalName = nil,
	originalIndex = 361,
	size = {16, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1500 >> 8),
	paletteOffset = 0x1500 & 0xff,
	randomBattleIndex = 155,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[361].doors[0] = {pos={x=10, y=10}, mapIndex=369, destFacingDir=0, unknown_3_6=0, dest={x=7, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 369,
				pos = {7, 12},
				dir = 0,
			},
		})

		-- maps[361].doors[1] = {pos={x=7, y=29}, mapIndex=360, destFacingDir=3, unknown_3_6=0, dest={x=7, y=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 360,
				pos = {7, 2},
				dir = 3,
			},
		})

		-- maps[361].doors[2] = {pos={x=8, y=1}, mapIndex=364, destFacingDir=1, unknown_3_6=0, dest={x=8, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 364,
				pos = {8, 13},
				dir = 1,
			},
		})
	end,
}
