-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 2
return {
	name = "generated maps #2",
	originalName = nil,
	originalIndex = 2,
	voxelmap = "generated maps #2",
	sheet = sheetBlobIndexForName!["generated maps #2"],
	palette = paletteBlobIndexForName!["generated serpent trench"],
	paletteOffset = 0,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs

		-- maps[2].doors[0] = {pos={x=167, y=18}, mapIndex=175, destFacingDir=0, unknown_3_6=0, dest={x=44, y=15}}
		TouchTrigger{
			stage = stage,
			pos = vec3(167, 109, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 175,
				pos = {44, 15},
				dir = 0,
			},
		}
	end,
}
