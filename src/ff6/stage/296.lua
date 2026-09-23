-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 296
return {
	name = "generated maps #296",
	originalName = nil,
	originalIndex = 296,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 224,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[296].treasures[0] = {pos={x=38, y=12}, flag=225, item="🧥Nutkin Suit"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(38, 51, -1),
			treasureFlagIndex = 225,
			items = {items['🧥Nutkin Suit']},
		})

		-- maps[296].treasures[1] = {pos={x=49, y=12}, flag=235, item="💍Gauntlet"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(49, 51, -1),
			treasureFlagIndex = 235,
			items = {items['💍Gauntlet']},
		})

		-- maps[296].doors[0] = {pos={x=37, y=24}, mapIndex=339, destFacingDir=2, unknown_3_6=0, dest={x=37, y=46}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 339,
				pos = {37, 46},
				dir = 2,
			},
		})
	end,
}
