-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 367
return {
	name = "generated maps #367",
	originalName = nil,
	originalIndex = 367,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa00 >> 8),
	paletteOffset = 0xa00 & 0xff,
	randomBattleIndex = 156,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[367].treasures[0] = {pos={x=7, y=6}, flag=181, item="🛡️Genji Shld"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(7, 9, -1),
			treasureFlagIndex = 181,
			items = {items['🛡️Genji Shld']},
		})

		-- maps[367].doors[0] = {pos={x=7, y=13}, mapIndex=359, destFacingDir=2, unknown_3_6=0, dest={x=10, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 359,
				pos = {10, 11},
				dir = 2,
			},
		})
	end,
}
