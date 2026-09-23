-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 112
return {
	name = "generated maps #112",
	originalName = nil,
	originalIndex = 112,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x900 >> 8),
	paletteOffset = 0x900 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[112].doors[0] = {pos={x=7, y=42}, mapIndex=110, destFacingDir=0, unknown_3_6=0, dest={x=50, y=52}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 110,
				pos = {50, 52},
				dir = 0,
			},
		})

		-- maps[112].doors[1] = {pos={x=8, y=60}, mapIndex=113, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=30, y=50}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 113,
				pos = {30, 50},
				dir = 2,
				showDestName = true,
			},
		})
	end,
}
