-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 132 - PHANTOM FOREST
return {
	name = "generated maps #132",
	originalName = "PHANTOM FOREST",
	originalIndex = 132,
	size = {32, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xe00 >> 8),
	paletteOffset = 0xe00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 68,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[132].doors[0] = {pos={x=28, y=7}, mapIndex=133, destFacingDir=0, unknown_3_6=0, dest={x=3, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 133,
				pos = {3, 13},
				dir = 0,
			},
		})

		-- maps[132].bigdoors[0] = {pos={x=0, y=0}, length=0x0f, vertical=true, mapIndex=0x000, destFacingDir=0x0, unknown_3_6=0x0, dest={x=178, y=81}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 0, 0),
			size = vec3(1, 16, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {178, 81},
				dir = 0,
			},
		})
	end,
}
