-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 1
return {
	name = "generated maps #1",
	originalName = nil,
	originalIndex = 1,
	size = {256, 256},
	palette = paletteBlobIndexForName!["generated world"],
	paletteOffset = 0x80,
	worldRandomBattles = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[1].touchTriggers[0] = {pos={x=81, y=85}, script={lo=24331, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(81, 170, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map1_touch0", ...),
		})

		-- maps[1].touchTriggers[1] = {pos={x=82, y=85}, script={lo=24331, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(82, 170, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map1_touch1", ...),
		})

		-- maps[1].touchTriggers[2] = {pos={x=53, y=58}, script={lo=24344, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(53, 197, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map1_touch2", ...),
		})

		-- maps[1].touchTriggers[3] = {pos={x=54, y=58}, script={lo=24344, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 197, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map1_touch3", ...),
		})

		-- maps[1].touchTriggers[4] = {pos={x=73, y=231}, script={lo=24377, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(73, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map1_touch4", ...),
		})

		-- maps[1].doors[0] = {pos={x=229, y=156}, mapIndex=16, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(229, 99, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 16,
				pos = {8, 12},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[1] = {pos={x=112, y=165}, mapIndex=16, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(112, 90, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 16,
				pos = {8, 12},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[2] = {pos={x=62, y=39}, mapIndex=16, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(62, 216, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 16,
				pos = {8, 12},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[3] = {pos={x=76, y=240}, mapIndex=396, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(76, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 396,
				pos = {8, 12},
				dir = 0,
				setParentMap = true,
			},
		})

		-- maps[1].doors[4] = {pos={x=140, y=209}, mapIndex=324, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=2, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(140, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 324,
				pos = {2, 17},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[5] = {pos={x=141, y=209}, mapIndex=324, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=2, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(141, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 324,
				pos = {2, 17},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[6] = {pos={x=130, y=179}, mapIndex=305, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(130, 76, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 305,
				pos = {23, 29},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[7] = {pos={x=237, y=135}, mapIndex=158, setParentMap=true, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=31, y=18}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(237, 120, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 158,
				pos = {31, 18},
				dir = 3,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[8] = {pos={x=25, y=52}, mapIndex=297, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 203, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 297,
				pos = {8, 12},
				dir = 0,
				setParentMap = true,
			},
		})

		-- maps[1].doors[9] = {pos={x=146, y=76}, mapIndex=169, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=1, y=35}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(146, 179, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 169,
				pos = {1, 35},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[10] = {pos={x=147, y=76}, mapIndex=169, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=1, y=35}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(147, 179, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 169,
				pos = {1, 35},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[11] = {pos={x=50, y=17}, mapIndex=413, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=15}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 238, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 413,
				pos = {23, 15},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[12] = {pos={x=106, y=98}, mapIndex=68, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=16, y=42}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(106, 157, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 68,
				pos = {16, 42},
				dir = 0,
				setParentMap = true,
			},
		})

		-- maps[1].doors[13] = {pos={x=113, y=95}, mapIndex=74, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=1, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(113, 160, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 74,
				pos = {1, 28},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[14] = {pos={x=38, y=45}, mapIndex=189, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 210, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 189,
				pos = {23, 29},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[15] = {pos={x=39, y=45}, mapIndex=189, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 210, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 189,
				pos = {23, 29},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[16] = {pos={x=207, y=89}, mapIndex=353, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=33, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(207, 166, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {33, 61},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[17] = {pos={x=31, y=183}, mapIndex=237, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=60, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 72, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 237,
				pos = {60, 51},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[18] = {pos={x=69, y=184}, mapIndex=284, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=11, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(69, 71, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 284,
				pos = {11, 29},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[19] = {pos={x=70, y=184}, mapIndex=284, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=11, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(70, 71, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 284,
				pos = {11, 29},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[20] = {pos={x=146, y=76}, mapIndex=169, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=1, y=35}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(146, 179, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 169,
				pos = {1, 35},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[21] = {pos={x=147, y=76}, mapIndex=169, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=1, y=35}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(147, 179, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 169,
				pos = {1, 35},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[22] = {pos={x=115, y=33}, mapIndex=32, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=38, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(115, 222, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 32,
				pos = {38, 61},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[23] = {pos={x=178, y=45}, mapIndex=131, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=7, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(178, 210, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 131,
				pos = {7, 13},
				dir = 0,
				setParentMap = true,
			},
		})

		-- maps[1].doors[24] = {pos={x=160, y=126}, mapIndex=362, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(160, 129, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 362,
				pos = {8, 13},
				dir = 0,
				setParentMap = true,
			},
		})

		-- maps[1].doors[25] = {pos={x=43, y=130}, mapIndex=221, setParentMap=true, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=61, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 125, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {61, 44},
				dir = 3,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[26] = {pos={x=43, y=131}, mapIndex=221, setParentMap=true, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=61, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 124, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {61, 44},
				dir = 3,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[27] = {pos={x=44, y=130}, mapIndex=221, setParentMap=true, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=61, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 125, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {61, 44},
				dir = 3,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[28] = {pos={x=34, y=156}, mapIndex=198, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=15, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 99, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 198,
				pos = {15, 61},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[29] = {pos={x=35, y=156}, mapIndex=198, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=15, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 99, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 198,
				pos = {15, 61},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[30] = {pos={x=251, y=230}, mapIndex=344, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=46}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(251, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 344,
				pos = {23, 46},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[31] = {pos={x=171, y=75}, mapIndex=285, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=33, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(171, 180, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 285,
				pos = {33, 61},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[32] = {pos={x=172, y=75}, mapIndex=285, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=33, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(172, 180, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 285,
				pos = {33, 61},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[1].doors[33] = {pos={x=249, y=223}, mapIndex=405, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=7, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(249, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 405,
				pos = {7, 23},
				dir = 0,
				setParentMap = true,
			},
		})

		-- maps[1].doors[34] = {pos={x=140, y=20}, mapIndex=127, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=7, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(140, 235, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 127,
				pos = {7, 13},
				dir = 0,
				setParentMap = true,
			},
		})
	end,
}
