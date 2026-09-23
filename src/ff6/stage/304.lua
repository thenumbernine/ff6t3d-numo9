-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 304
return {
	name = "generated maps #304",
	originalName = nil,
	originalIndex = 304,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xf80 >> 8),
	paletteOffset = 0xf80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 210,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[304].treasures[0] = {pos={x=33, y=35}, flag=215, item="🃏Fixed Dice"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(33, 28, -1),
			treasureFlagIndex = 215,
			items = {items['🃏Fixed Dice']},
		})

		-- maps[304].doors[0] = {pos={x=40, y=46}, mapIndex=303, destFacingDir=2, unknown_3_6=0, dest={x=21, y=21}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 303,
				pos = {21, 21},
				dir = 2,
			},
		})

		-- maps[304].doors[1] = {pos={x=32, y=51}, mapIndex=334, destFacingDir=2, unknown_3_6=0, dest={x=11, y=33}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {11, 33},
				dir = 2,
			},
		})
	end,
}
