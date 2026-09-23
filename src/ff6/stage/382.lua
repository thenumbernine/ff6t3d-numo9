-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 382 - CAVE TO THE SEALED GATE
return {
	name = "generated maps #382",
	originalName = "CAVE TO THE SEALED GATE",
	originalIndex = 382,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	allowWarp = true,
	randomBattleIndex = 92,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[382].treasures[0] = {pos={x=36, y=39}, flag=122, item="🔪Assassin"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(36, 24, -1),
			treasureFlagIndex = 122,
			items = {items['🔪Assassin']},
		})

		-- maps[382].doors[0] = {pos={x=25, y=38}, mapIndex=511, destFacingDir=3, unknown_3_6=0, dest={x=169, y=194}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {169, 194},
				dir = 3,
			},
		})

		-- maps[382].doors[1] = {pos={x=31, y=43}, mapIndex=383, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=50, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 383,
				pos = {50, 43},
				dir = 2,
				showDestName = true,
			},
		})
	end,
}
