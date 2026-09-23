-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 352
return {
	name = "generated maps #352",
	originalName = nil,
	originalIndex = 352,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 212,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[352].doors[0] = {pos={x=3, y=27}, mapIndex=292, destFacingDir=0, unknown_3_6=0, dest={x=85, y=18}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 292,
				pos = {85, 18},
				dir = 0,
			},
		})

		-- maps[352].doors[1] = {pos={x=31, y=27}, mapIndex=295, destFacingDir=0, unknown_3_6=0, dest={x=52, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 295,
				pos = {52, 57},
				dir = 0,
			},
		})
	end,
}
