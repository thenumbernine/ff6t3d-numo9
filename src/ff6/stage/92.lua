-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 92
return {
	name = "generated maps #92",
	originalName = nil,
	originalIndex = 92,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	allowWarp = true,
	randomBattleIndex = 137,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[92].doors[0] = {pos={x=47, y=11}, mapIndex=53, destFacingDir=3, unknown_3_6=0, dest={x=43, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 53,
				pos = {43, 54},
				dir = 3,
			},
		})

		-- maps[92].doors[1] = {pos={x=68, y=12}, mapIndex=90, destFacingDir=2, unknown_3_6=0, dest={x=47, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(68, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 90,
				pos = {47, 25},
				dir = 2,
			},
		})
	end,
}
