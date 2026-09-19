-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 178
return {
	name = "generated maps #178",
	originalName = nil,
	originalIndex = 178,
	size = {32, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb80 >> 8),
	paletteOffset = 0xb80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 162,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[178].doors[0] = {pos={x=9, y=11}, mapIndex=179, destFacingDir=3, unknown_3_6=0, dest={x=50, y=40}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 52, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 179,
				pos = {50, 40},
				dir = 3,
			},
		})

		-- maps[178].doors[1] = {pos={x=22, y=10}, mapIndex=180, destFacingDir=1, unknown_3_6=0, dest={x=36, y=56}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 53, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 180,
				pos = {36, 56},
				dir = 1,
			},
		})
	end,
}
