-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 295
return {
	name = "generated maps #295",
	originalName = nil,
	originalIndex = 295,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1100 >> 8),
	paletteOffset = 0x1100 & 0xff,
	allowWarp = true,
	randomBattleIndex = 213,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[295].doors[0] = {pos={x=57, y=55}, mapIndex=334, destFacingDir=2, unknown_3_6=0, dest={x=27, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {27, 53},
				dir = 2,
			},
		})

		-- maps[295].doors[1] = {pos={x=52, y=58}, mapIndex=352, destFacingDir=2, unknown_3_6=0, dest={x=31, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 352,
				pos = {31, 28},
				dir = 2,
			},
		})
	end,
}
