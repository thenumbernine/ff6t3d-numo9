-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 366
return {
	name = "generated maps #366",
	originalName = nil,
	originalIndex = 366,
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

		-- maps[366].treasures[0] = {pos={x=7, y=7}, flag=184, item="💍Gem Box"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(7, 8, -1),
			treasureFlagIndex = 184,
			items = {items['💍Gem Box']},
		})

		-- maps[366].touchTriggers[0] = {pos={x=7, y=8}, script={lo=21568, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map366_touch0", ...),
		})

		-- maps[366].doors[0] = {pos={x=7, y=13}, mapIndex=364, destFacingDir=2, unknown_3_6=0, dest={x=7, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 364,
				pos = {7, 7},
				dir = 2,
			},
		})
	end,
}
