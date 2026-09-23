-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 135
return {
	name = "generated maps #135",
	originalName = nil,
	originalIndex = 135,
	size = {32, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xe00 >> 8),
	paletteOffset = 0xe00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 69,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[135].doors[0] = {pos={x=3, y=13}, mapIndex=134, destFacingDir=2, unknown_3_6=0, dest={x=11, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 134,
				pos = {11, 8},
				dir = 2,
			},
		})

		-- maps[135].doors[1] = {pos={x=23, y=7}, mapIndex=140, destFacingDir=0, unknown_3_6=0, dest={x=79, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 140,
				pos = {79, 14},
				dir = 0,
			},
		})
	end,
}
