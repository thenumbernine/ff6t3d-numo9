-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 267
return {
	name = "generated maps #267",
	originalName = nil,
	originalIndex = 267,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 0,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[267].doors[0] = {pos={x=44, y=54}, mapIndex=334, destFacingDir=2, unknown_3_6=0, dest={x=30, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 9, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {30, 13},
				dir = 2,
			},
		})

		-- maps[267].doors[1] = {pos={x=42, y=12}, mapIndex=412, destFacingDir=0, unknown_3_6=0, dest={x=82, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 51, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 412,
				pos = {82, 49},
				dir = 0,
			},
		})
	end,
}
