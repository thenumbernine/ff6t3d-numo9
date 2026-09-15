-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 66 - BASEMENT 1
return {
	name = "generated maps #66",
	originalName = "BASEMENT 1",
	originalIndex = 66,
	voxelmap = "generated maps #66",
	sheet = sheetBlobIndexForName!["generated maps #66"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs

		-- maps[66].treasures[0] = {pos={x=3, y=53}, flag=154, item="🪖Regal Crown"}
		Treasure{
			stage = stage,
			standPos = vec3(3, 10, 0),
			treasureFlagIndex = 154,
			items = {items['🪖Regal Crown']},
		}

		-- maps[66].doors[0] = {pos={x=3, y=56}, mapIndex=62, destFacingDir=2, unknown_3_6=0, dest={x=4, y=8}}
		TouchTrigger{
			stage = stage,
			pos = vec3(3, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 62,
				pos = {4, 8},
				dir = 2,
			},
		}
	end,
}
