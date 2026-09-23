-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 87 - BASEMENT 1
return {
	name = "generated maps #87",
	originalName = "BASEMENT 1",
	originalIndex = 87,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	randomBattleIndex = 65,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[87].treasures[0] = {pos={x=32, y=42}, flag=32, item="🧥Iron Armor"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(32, 21, -1),
			treasureFlagIndex = 32,
			items = {items['🧥Iron Armor']},
		})

		-- maps[87].treasures[1] = {pos={x=33, y=56}, flag=33, item="💍Earrings"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(33, 7, -1),
			treasureFlagIndex = 33,
			items = {items['💍Earrings']},
		})

		-- maps[87].treasures[2] = {pos={x=47, y=33}, flag=34, item="🗡️RegalCutlass"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(47, 30, -1),
			treasureFlagIndex = 34,
			items = {items['🗡️RegalCutlass']},
		})

		-- maps[87].treasures[3] = {pos={x=48, y=33}, flag=35, item="🛡️Heavy Shld"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(48, 30, -1),
			treasureFlagIndex = 35,
			items = {items['🛡️Heavy Shld']},
		})

		-- maps[87].doors[0] = {pos={x=33, y=51}, mapIndex=89, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=96, y=42}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 89,
				pos = {96, 42},
				dir = 3,
				showDestName = true,
			},
		})

		-- maps[87].doors[1] = {pos={x=57, y=48}, mapIndex=86, destFacingDir=1, unknown_3_6=0, dest={x=49, y=31}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 86,
				pos = {49, 31},
				dir = 1,
			},
		})

		-- maps[87].doors[2] = {pos={x=20, y=34}, mapIndex=84, destFacingDir=2, unknown_3_6=0, dest={x=15, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 84,
				pos = {15, 54},
				dir = 2,
			},
		})
	end,
}
