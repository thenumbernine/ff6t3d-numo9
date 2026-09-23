-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 65
return {
	name = "generated maps #65",
	originalName = nil,
	originalIndex = 65,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[65].treasures[0] = {pos={x=68, y=10}, flag=155, item="🗡️Soul Sabre"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(68, 53, -1),
			treasureFlagIndex = 155,
			items = {items['🗡️Soul Sabre']},
		})

		-- maps[65].doors[0] = {pos={x=68, y=17}, mapIndex=64, destFacingDir=2, unknown_3_6=0, dest={x=29, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(68, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 64,
				pos = {29, 7},
				dir = 2,
			},
		})
	end,
}
