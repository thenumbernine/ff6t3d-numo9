-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 329
return {
	name = "generated maps #329",
	originalName = nil,
	originalIndex = 329,
	voxelmap = "generated maps #329",
	sheet = sheetBlobIndexForName!["generated maps #329"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xe80 >> 8),
	paletteOffset = 0xe80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 216,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs

		-- maps[329].doors[0] = {pos={x=112, y=6}, mapIndex=331, destFacingDir=0, unknown_3_6=0, dest={x=81, y=59}}
		TouchTrigger{
			stage = stage,
			pos = vec3(112, 57, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 331,
				pos = {81, 59},
				dir = 0,
			},
		}

		-- maps[329].doors[1] = {pos={x=109, y=8}, mapIndex=409, destFacingDir=0, unknown_3_6=0, dest={x=12, y=10}}
		TouchTrigger{
			stage = stage,
			pos = vec3(109, 55, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 409,
				pos = {12, 10},
				dir = 0,
			},
		}
	end,
}
