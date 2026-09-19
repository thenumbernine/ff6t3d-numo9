-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 48
return {
	name = "generated maps #48",
	originalName = nil,
	originalIndex = 48,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
	randomBattleIndex = 121,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[48].doors[0] = {pos={x=87, y=32}, mapIndex=20, destFacingDir=1, unknown_3_6=0, dest={x=11, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(87, 31, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 20,
				pos = {11, 36},
				dir = 1,
			},
		})

		-- maps[48].doors[1] = {pos={x=79, y=9}, mapIndex=49, destFacingDir=0, unknown_3_6=0, dest={x=111, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(79, 54, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 49,
				pos = {111, 28},
				dir = 0,
			},
		})
	end,
}
