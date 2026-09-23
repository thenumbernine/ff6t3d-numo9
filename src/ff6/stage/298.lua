-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 298 - DARILL'S TOMB/B1
return {
	name = "generated maps #298",
	originalName = "DARILL'S TOMB/B1",
	originalIndex = 298,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1400 >> 8),
	paletteOffset = 0x1400 & 0xff,
	allowWarp = true,
	wavyLayer3 = true,
	randomBattleIndex = 149,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[298].doors[0] = {pos={x=13, y=10}, mapIndex=297, destFacingDir=2, unknown_3_6=0, dest={x=8, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 297,
				pos = {8, 10},
				dir = 2,
			},
		})

		-- maps[298].doors[1] = {pos={x=13, y=24}, mapIndex=299, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=37, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 299,
				pos = {37, 12},
				dir = 2,
				showDestName = true,
			},
		})
	end,
}
