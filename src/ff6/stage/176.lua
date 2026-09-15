-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 176
return {
	name = "generated maps #176",
	originalName = nil,
	originalIndex = 176,
	voxelmap = "generated maps #176",
	sheet = sheetBlobIndexForName!["generated maps #176"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb80 >> 8),
	paletteOffset = 0xb80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 161,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs

		-- maps[176].doors[0] = {pos={x=8, y=11}, mapIndex=179, destFacingDir=3, unknown_3_6=0, dest={x=55, y=16}}
		TouchTrigger{
			stage = stage,
			pos = vec3(8, 20, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 179,
				pos = {55, 16},
				dir = 3,
			},
		}

		-- maps[176].doors[1] = {pos={x=9, y=11}, mapIndex=179, destFacingDir=3, unknown_3_6=0, dest={x=55, y=16}}
		TouchTrigger{
			stage = stage,
			pos = vec3(9, 20, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 179,
				pos = {55, 16},
				dir = 3,
			},
		}

		-- maps[176].doors[2] = {pos={x=36, y=15}, mapIndex=179, destFacingDir=2, unknown_3_6=0, dest={x=18, y=6}}
		TouchTrigger{
			stage = stage,
			pos = vec3(36, 16, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 179,
				pos = {18, 6},
				dir = 2,
			},
		}
	end,
}
