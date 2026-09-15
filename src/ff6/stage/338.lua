-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 338
return {
	name = "generated maps #338",
	originalName = nil,
	originalIndex = 338,
	voxelmap = "generated maps #338",
	sheet = sheetBlobIndexForName!["generated maps #338"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1100 >> 8),
	paletteOffset = 0x1100 & 0xff,
	allowWarp = true,
	randomBattleIndex = 214,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs

		-- maps[338].treasures[0] = {pos={x=5, y=39}, flag=223, item="🧥Minerva"}
		Treasure{
			stage = stage,
			standPos = vec3(5, 24, 0),
			treasureFlagIndex = 223,
			items = {items['🧥Minerva']},
		}

		-- maps[338].treasures[1] = {pos={x=58, y=27}, flag=224, item="𖣘Tack Star"}
		Treasure{
			stage = stage,
			standPos = vec3(58, 36, 0),
			treasureFlagIndex = 224,
			items = {items['𖣘Tack Star']},
		}

		-- maps[338].touchTriggers[0] = {pos={x=54, y=29}, script={lo=5144, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(54, 34, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map338_touch0", ...),
		}

		-- maps[338].doors[0] = {pos={x=16, y=52}, mapIndex=334, destFacingDir=1, unknown_3_6=0, dest={x=40, y=27}}
		TouchTrigger{
			stage = stage,
			pos = vec3(16, 11, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {40, 27},
				dir = 1,
			},
		}

		-- maps[338].doors[1] = {pos={x=5, y=52}, mapIndex=338, destFacingDir=0, unknown_3_6=0, dest={x=58, y=33}}
		TouchTrigger{
			stage = stage,
			pos = vec3(5, 11, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 338,
				pos = {58, 33},
				dir = 0,
			},
		}

		-- maps[338].doors[2] = {pos={x=5, y=60}, mapIndex=331, destFacingDir=2, unknown_3_6=0, dest={x=86, y=49}}
		TouchTrigger{
			stage = stage,
			pos = vec3(5, 3, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 331,
				pos = {86, 49},
				dir = 2,
			},
		}

		-- maps[338].doors[3] = {pos={x=58, y=34}, mapIndex=338, destFacingDir=2, unknown_3_6=0, dest={x=5, y=54}}
		TouchTrigger{
			stage = stage,
			pos = vec3(58, 29, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 338,
				pos = {5, 54},
				dir = 2,
			},
		}

		-- maps[338].doors[4] = {pos={x=53, y=29}, mapIndex=409, destFacingDir=3, unknown_3_6=0, dest={x=14, y=5}}
		TouchTrigger{
			stage = stage,
			pos = vec3(53, 34, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 409,
				pos = {14, 5},
				dir = 3,
			},
		}
	end,
}
