-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 66 - BASEMENT 1
return {
	name = "generated maps #66",
	originalName = "BASEMENT 1",
	originalIndex = 66,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[66].treasures[0] = {pos={x=3, y=53}, flag=154, item="🪖Regal Crown"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(3, 10, -1),
			treasureFlagIndex = 154,
			items = {items['🪖Regal Crown']},
		})

		-- maps[66].doors[0] = {pos={x=3, y=56}, mapIndex=62, destFacingDir=2, unknown_3_6=0, dest={x=4, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 62,
				pos = {4, 8},
				dir = 2,
			},
		})
	end,
}
