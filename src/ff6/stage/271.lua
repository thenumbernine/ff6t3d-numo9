-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 271 - MAGITEK RES. FACILITY
return {
	name = "generated maps #271",
	originalName = "MAGITEK RES. FACILITY",
	originalIndex = 271,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 106,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[271].treasures[0] = {pos={x=8, y=37}, flag=94, item="🗡️Break Blade"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(8, 26, -1),
			treasureFlagIndex = 94,
			items = {items['🗡️Break Blade']},
		})

		-- maps[271].doors[0] = {pos={x=31, y=27}, mapIndex=269, destFacingDir=0, unknown_3_6=0, dest={x=42, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 269,
				pos = {42, 11},
				dir = 0,
			},
		})

		-- maps[271].doors[1] = {pos={x=3, y=27}, mapIndex=273, destFacingDir=0, unknown_3_6=0, dest={x=30, y=60}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 273,
				pos = {30, 60},
				dir = 0,
			},
		})
	end,
}
