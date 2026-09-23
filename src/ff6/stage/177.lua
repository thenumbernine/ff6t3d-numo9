-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 177
return {
	name = "generated maps #177",
	originalName = nil,
	originalIndex = 177,
	size = {16, 16},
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

		-- maps[177].treasures[0] = {pos={x=9, y=7}, flag=166, item="💍Gold Hairpin"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(9, 8, -1),
			treasureFlagIndex = 166,
			items = {items['💍Gold Hairpin']},
		})

		-- maps[177].doors[0] = {pos={x=8, y=5}, mapIndex=179, destFacingDir=2, unknown_3_6=0, dest={x=11, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 179,
				pos = {11, 11},
				dir = 2,
			},
		})
	end,
}
