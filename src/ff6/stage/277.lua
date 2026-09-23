-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 277
return {
	name = "generated maps #277",
	originalName = nil,
	originalIndex = 277,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	allowWarp = true,
	randomBattleIndex = 170,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[277].doors[0] = {pos={x=5, y=27}, mapIndex=280, destFacingDir=0, unknown_3_6=0, dest={x=26, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 280,
				pos = {26, 53},
				dir = 0,
			},
		})

		-- maps[277].doors[1] = {pos={x=4, y=35}, mapIndex=280, destFacingDir=2, unknown_3_6=0, dest={x=15, y=48}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 28, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 280,
				pos = {15, 48},
				dir = 2,
			},
		})
	end,
}
