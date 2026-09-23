-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 374
return {
	name = "generated maps #374",
	originalName = nil,
	originalIndex = 374,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb80 >> 8),
	paletteOffset = 0xb80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 89,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[374].treasures[0] = {pos={x=18, y=9}, flag=108, item="🧥Chocobo Suit"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(18, 22, -1),
			treasureFlagIndex = 108,
			items = {items['🧥Chocobo Suit']},
		})

		-- maps[374].doors[0] = {pos={x=10, y=12}, mapIndex=375, destFacingDir=2, unknown_3_6=0, dest={x=36, y=42}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 375,
				pos = {36, 42},
				dir = 2,
			},
		})
	end,
}
