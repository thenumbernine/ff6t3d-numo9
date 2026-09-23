-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 314
return {
	name = "generated maps #314",
	originalName = nil,
	originalIndex = 314,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1000 >> 8),
	paletteOffset = 0x1000 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[314].doors[0] = {pos={x=73, y=59}, mapIndex=315, destFacingDir=2, unknown_3_6=0, dest={x=13, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(73, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 315,
				pos = {13, 8},
				dir = 2,
			},
		})
	end,
}
