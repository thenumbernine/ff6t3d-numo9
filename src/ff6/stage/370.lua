-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 370
return {
	name = "generated maps #370",
	originalName = nil,
	originalIndex = 370,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa00 >> 8),
	paletteOffset = 0xa00 & 0xff,
	randomBattleIndex = 159,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[370].treasures[0] = {pos={x=7, y=6}, flag=185, item="🏹Air Anchor"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(7, 9, -1),
			treasureFlagIndex = 185,
			items = {items['🏹Air Anchor']},
		})

		-- maps[370].doors[0] = {pos={x=7, y=13}, mapIndex=363, destFacingDir=2, unknown_3_6=0, dest={x=10, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 363,
				pos = {10, 14},
				dir = 2,
			},
		})
	end,
}
