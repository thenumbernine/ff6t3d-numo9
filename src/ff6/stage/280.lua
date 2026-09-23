-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 280
return {
	name = "generated maps #280",
	originalName = nil,
	originalIndex = 280,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	allowWarp = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[280].treasures[0] = {pos={x=1, y=45}, flag=228, item="🛡️Thunder Shld"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(1, 18, -1),
			treasureFlagIndex = 228,
			items = {items['🛡️Thunder Shld']},
		})

		-- maps[280].treasures[1] = {pos={x=46, y=47}, flag=232, item="💍Zephyr Cape"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(46, 16, -1),
			treasureFlagIndex = 232,
			items = {items['💍Zephyr Cape']},
		})

		-- maps[280].treasures[2] = {pos={x=41, y=43}, flag=233, item="💍Hero Ring"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(41, 20, -1),
			treasureFlagIndex = 233,
			items = {items['💍Hero Ring']},
		})

		-- maps[280].treasures[3] = {pos={x=27, y=44}, flag=234, item="𖣘Tack Star"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(27, 19, -1),
			treasureFlagIndex = 234,
			items = {items['𖣘Tack Star']},
		})

		-- maps[280].touchTriggers[0] = {pos={x=30, y=42}, script={lo=33186, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch0", ...),
		})

		-- maps[280].touchTriggers[1] = {pos={x=35, y=46}, script={lo=33186, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch1", ...),
		})

		-- maps[280].touchTriggers[2] = {pos={x=41, y=44}, script={lo=33186, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch2", ...),
		})

		-- maps[280].touchTriggers[3] = {pos={x=46, y=48}, script={lo=33186, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch3", ...),
		})

		-- maps[280].touchTriggers[4] = {pos={x=46, y=49}, script={lo=33186, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch4", ...),
		})

		-- maps[280].touchTriggers[5] = {pos={x=47, y=48}, script={lo=33186, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch5", ...),
		})

		-- maps[280].touchTriggers[6] = {pos={x=47, y=49}, script={lo=33186, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch6", ...),
		})

		-- maps[280].touchTriggers[7] = {pos={x=50, y=43}, script={lo=33186, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch7", ...),
		})

		-- maps[280].touchTriggers[8] = {pos={x=49, y=43}, script={lo=33186, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch8", ...),
		})

		-- maps[280].touchTriggers[9] = {pos={x=54, y=45}, script={lo=33186, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch9", ...),
		})

		-- maps[280].touchTriggers[10] = {pos={x=54, y=46}, script={lo=33195, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch10", ...),
		})

		-- maps[280].touchTriggers[11] = {pos={x=35, y=47}, script={lo=33195, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch11", ...),
		})

		-- maps[280].touchTriggers[12] = {pos={x=30, y=43}, script={lo=33195, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch12", ...),
		})

		-- maps[280].touchTriggers[13] = {pos={x=50, y=44}, script={lo=33195, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch13", ...),
		})

		-- maps[280].touchTriggers[14] = {pos={x=25, y=49}, script={lo=33204, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch14", ...),
		})

		-- maps[280].touchTriggers[15] = {pos={x=26, y=49}, script={lo=33204, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch15", ...),
		})

		-- maps[280].touchTriggers[16] = {pos={x=27, y=48}, script={lo=33204, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch16", ...),
		})

		-- maps[280].touchTriggers[17] = {pos={x=53, y=48}, script={lo=33204, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(53, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch17", ...),
		})

		-- maps[280].touchTriggers[18] = {pos={x=54, y=48}, script={lo=33204, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch18", ...),
		})

		-- maps[280].touchTriggers[19] = {pos={x=55, y=48}, script={lo=33204, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch19", ...),
		})

		-- maps[280].touchTriggers[20] = {pos={x=53, y=49}, script={lo=33213, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(53, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch20", ...),
		})

		-- maps[280].touchTriggers[21] = {pos={x=54, y=49}, script={lo=33213, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch21", ...),
		})

		-- maps[280].touchTriggers[22] = {pos={x=55, y=49}, script={lo=33213, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch22", ...),
		})

		-- maps[280].touchTriggers[23] = {pos={x=25, y=50}, script={lo=33213, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch23", ...),
		})

		-- maps[280].touchTriggers[24] = {pos={x=26, y=50}, script={lo=33213, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch24", ...),
		})

		-- maps[280].touchTriggers[25] = {pos={x=27, y=49}, script={lo=33213, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch25", ...),
		})

		-- maps[280].touchTriggers[26] = {pos={x=26, y=54}, script={lo=32922, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch26", ...),
		})

		-- maps[280].touchTriggers[27] = {pos={x=54, y=53}, script={lo=32937, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch27", ...),
		})

		-- maps[280].touchTriggers[28] = {pos={x=26, y=53}, script={lo=32952, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch28", ...),
		})

		-- maps[280].touchTriggers[29] = {pos={x=54, y=52}, script={lo=32952, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch29", ...),
		})

		-- maps[280].touchTriggers[30] = {pos={x=14, y=54}, script={lo=32433, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch30", ...),
		})

		-- maps[280].touchTriggers[31] = {pos={x=8, y=52}, script={lo=32466, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch31", ...),
		})

		-- maps[280].touchTriggers[32] = {pos={x=10, y=48}, script={lo=32513, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch32", ...),
		})

		-- maps[280].touchTriggers[33] = {pos={x=8, y=46}, script={lo=32546, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch33", ...),
		})

		-- maps[280].touchTriggers[34] = {pos={x=6, y=48}, script={lo=32593, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch34", ...),
		})

		-- maps[280].touchTriggers[35] = {pos={x=12, y=48}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch35", ...),
		})

		-- maps[280].touchTriggers[36] = {pos={x=14, y=51}, script={lo=32401, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch36", ...),
		})

		-- maps[280].touchTriggers[37] = {pos={x=6, y=54}, script={lo=32626, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch37", ...),
		})

		-- maps[280].touchTriggers[38] = {pos={x=1, y=52}, script={lo=32659, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch38", ...),
		})

		-- maps[280].touchTriggers[39] = {pos={x=1, y=48}, script={lo=32692, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch39", ...),
		})

		-- maps[280].touchTriggers[40] = {pos={x=10, y=54}, script={lo=32725, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch40", ...),
		})

		-- maps[280].touchTriggers[41] = {pos={x=2, y=54}, script={lo=32758, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(2, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch41", ...),
		})

		-- maps[280].touchTriggers[42] = {pos={x=12, y=50}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch42", ...),
		})

		-- maps[280].touchTriggers[43] = {pos={x=12, y=51}, script={lo=32894, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map280_touch43", ...),
		})

		-- maps[280].doors[0] = {pos={x=15, y=47}, mapIndex=277, destFacingDir=0, unknown_3_6=0, dest={x=4, y=34}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 277,
				pos = {4, 34},
				dir = 0,
			},
		})

		-- maps[280].doors[1] = {pos={x=5, y=43}, mapIndex=278, destFacingDir=0, unknown_3_6=0, dest={x=8, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 278,
				pos = {8, 12},
				dir = 0,
			},
		})
	end,
}
