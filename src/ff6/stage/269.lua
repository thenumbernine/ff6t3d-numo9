-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 269
return {
	name = "generated maps #269",
	originalName = nil,
	originalIndex = 269,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	randomBattleIndex = 105,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[269].doors[0] = {pos={x=44, y=54}, mapIndex=264, destFacingDir=2, unknown_3_6=0, dest={x=9, y=6}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 264,
				pos = {9, 6},
				dir = 2,
			},
		})

		-- maps[269].doors[1] = {pos={x=42, y=12}, mapIndex=271, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=31, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 271,
				pos = {31, 28},
				dir = 2,
				showDestName = true,
			},
		})
	end,
}
