-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 383 - BASEMENT 1
return {
	name = "generated maps #383",
	originalName = "BASEMENT 1",
	originalIndex = 383,
	voxelmap = "generated maps #383",
	sheet = sheetBlobIndexForName!["generated maps #383"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	allowWarp = true,
	randomBattleIndex = 93,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs

		-- maps[383].treasures[0] = {pos={x=48, y=56}, flag=123, item="🔱Tempest"}
		Treasure{
			stage = stage,
			standPos = vec3(48, 7, 0),
			treasureFlagIndex = 123,
			items = {items['🔱Tempest']},
		}

		-- maps[383].doors[0] = {pos={x=50, y=42}, mapIndex=382, destFacingDir=0, unknown_3_6=0, dest={x=31, y=42}}
		TouchTrigger{
			stage = stage,
			pos = vec3(50, 21, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 382,
				pos = {31, 42},
				dir = 0,
			},
		}

		-- maps[383].doors[1] = {pos={x=53, y=58}, mapIndex=385, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=1, y=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(53, 5, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 385,
				pos = {1, 2},
				dir = 2,
				showDestName = true,
			},
		}
	end,
}
