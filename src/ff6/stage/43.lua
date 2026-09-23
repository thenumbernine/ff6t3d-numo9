-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 43
return {
	name = "generated maps #43",
	originalName = nil,
	originalIndex = 43,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[43].doors[0] = {pos={x=113, y=45}, mapIndex=41, destFacingDir=1, unknown_3_6=0, dest={x=58, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(113, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 41,
				pos = {58, 11},
				dir = 1,
			},
		})

		-- maps[43].doors[1] = {pos={x=108, y=60}, mapIndex=21, destFacingDir=2, unknown_3_6=0, dest={x=31, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(108, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 21,
				pos = {31, 22},
				dir = 2,
			},
		})

		-- maps[43].doors[2] = {pos={x=73, y=61}, mapIndex=43, destFacingDir=2, unknown_3_6=0, dest={x=112, y=30}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(73, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 43,
				pos = {112, 30},
				dir = 2,
			},
		})

		-- maps[43].bigdoors[0] = {pos={x=111, y=29}, length=0x02, mapIndex=0x02b, destFacingDir=0x0, unknown_3_6=0x0, dest={x=73, y=60}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(111, 34, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 43,
				pos = {73, 60},
				dir = 0,
			},
		})
	end,
}
