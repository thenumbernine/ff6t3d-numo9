-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 0
return {
	name = "generated maps #0",
	originalName = nil,
	originalIndex = 0,
	size = {256, 256},
	palette = paletteBlobIndexForName!["generated world"],
	paletteOffset = 0,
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

		-- maps[0].touchTriggers[0] = {pos={x=179, y=71}, script={lo=2999, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(179, 184, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map0_touch0", ...),
		})

		-- maps[0].touchTriggers[1] = {pos={x=64, y=76}, script={lo=24245, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(64, 179, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map0_touch1", ...),
		})

		-- maps[0].touchTriggers[2] = {pos={x=65, y=76}, script={lo=24245, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(65, 179, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map0_touch2", ...),
		})

		-- maps[0].touchTriggers[3] = {pos={x=30, y=48}, script={lo=24258, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 207, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map0_touch3", ...),
		})

		-- maps[0].touchTriggers[4] = {pos={x=31, y=48}, script={lo=24258, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 207, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map0_touch4", ...),
		})

		-- maps[0].touchTriggers[5] = {pos={x=250, y=128}, script={lo=53998, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(250, 127, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map0_touch5", ...),
		})

		-- maps[0].touchTriggers[6] = {pos={x=120, y=187}, script={lo=24271, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(120, 68, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map0_touch6", ...),
		})

		-- maps[0].touchTriggers[7] = {pos={x=121, y=187}, script={lo=24271, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(121, 68, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map0_touch7", ...),
		})

		-- maps[0].touchTriggers[8] = {pos={x=75, y=102}, script={lo=24291, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(75, 153, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map0_touch8", ...),
		})

		-- maps[0].doors[0] = {pos={x=30, y=6}, mapIndex=14, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 249, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 14,
				pos = {8, 12},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[1] = {pos={x=54, y=85}, mapIndex=14, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 170, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 14,
				pos = {8, 12},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[2] = {pos={x=125, y=150}, mapIndex=14, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(125, 105, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 14,
				pos = {8, 12},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[3] = {pos={x=77, y=235}, mapIndex=14, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(77, 20, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 14,
				pos = {8, 12},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[4] = {pos={x=84, y=33}, mapIndex=20, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=38, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(84, 222, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 20,
				pos = {38, 61},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[5] = {pos={x=73, y=93}, mapIndex=71, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=10, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(73, 162, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 71,
				pos = {10, 54},
				dir = 0,
				setParentMap = true,
			},
		})

		-- maps[0].doors[6] = {pos={x=86, y=111}, mapIndex=75, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=1, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(86, 144, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {1, 28},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[7] = {pos={x=85, y=112}, mapIndex=75, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=1, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(85, 143, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {1, 28},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[8] = {pos={x=86, y=112}, mapIndex=75, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=1, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(86, 143, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {1, 28},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[9] = {pos={x=85, y=113}, mapIndex=75, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=1, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(85, 142, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {1, 28},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[10] = {pos={x=90, y=99}, mapIndex=93, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=7, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(90, 156, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 93,
				pos = {7, 14},
				dir = 0,
				setParentMap = true,
			},
		})

		-- maps[0].doors[11] = {pos={x=102, y=100}, mapIndex=95, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=14, y=35}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(102, 155, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 95,
				pos = {14, 35},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[12] = {pos={x=98, y=92}, mapIndex=101, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=10, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(98, 163, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 101,
				pos = {10, 55},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[13] = {pos={x=104, y=64}, mapIndex=108, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=11, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(104, 191, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 108,
				pos = {11, 55},
				dir = 0,
				setParentMap = true,
			},
		})

		-- maps[0].doors[14] = {pos={x=165, y=35}, mapIndex=115, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=7, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(165, 220, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 115,
				pos = {7, 13},
				dir = 0,
				setParentMap = true,
			},
		})

		-- maps[0].doors[15] = {pos={x=185, y=93}, mapIndex=166, destFacingDir=0, unknown_3_6=0, dest={x=9, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(185, 162, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 166,
				pos = {9, 13},
				dir = 0,
			},
		})

		-- maps[0].doors[16] = {pos={x=117, y=61}, mapIndex=169, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=1, y=35}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(117, 194, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 169,
				pos = {1, 35},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[17] = {pos={x=118, y=61}, mapIndex=169, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=1, y=35}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(118, 194, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 169,
				pos = {1, 35},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[18] = {pos={x=156, y=84}, mapIndex=285, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=33, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(156, 171, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 285,
				pos = {33, 61},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[19] = {pos={x=157, y=84}, mapIndex=285, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=33, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(157, 171, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 285,
				pos = {33, 61},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[20] = {pos={x=178, y=82}, mapIndex=132, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=1, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(178, 173, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 132,
				pos = {1, 9},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[21] = {pos={x=177, y=92}, mapIndex=134, setParentMap=true, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=11, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(177, 163, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 134,
				pos = {11, 8},
				dir = 2,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[22] = {pos={x=178, y=92}, mapIndex=134, setParentMap=true, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=11, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(178, 163, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 134,
				pos = {11, 8},
				dir = 2,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[23] = {pos={x=214, y=148}, mapIndex=167, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=12, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(214, 107, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 167,
				pos = {12, 25},
				dir = 0,
				setParentMap = true,
			},
		})

		-- maps[0].doors[24] = {pos={x=26, y=39}, mapIndex=188, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 216, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 188,
				pos = {23, 29},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[25] = {pos={x=27, y=39}, mapIndex=188, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 216, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 188,
				pos = {23, 29},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[26] = {pos={x=220, y=115}, mapIndex=157, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=18, y=40}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(220, 140, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 157,
				pos = {18, 40},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[27] = {pos={x=33, y=9}, mapIndex=185, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=7, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 246, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 185,
				pos = {7, 13},
				dir = 0,
				setParentMap = true,
			},
		})

		-- maps[0].doors[28] = {pos={x=27, y=130}, mapIndex=198, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=15, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 125, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 198,
				pos = {15, 61},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[29] = {pos={x=26, y=131}, mapIndex=198, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=15, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 124, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 198,
				pos = {15, 61},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[30] = {pos={x=28, y=131}, mapIndex=198, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=15, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 124, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 198,
				pos = {15, 61},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[31] = {pos={x=66, y=226}, mapIndex=284, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=11, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(66, 29, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 284,
				pos = {11, 29},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[32] = {pos={x=66, y=227}, mapIndex=284, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=11, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(66, 28, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 284,
				pos = {11, 29},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[33] = {pos={x=119, y=149}, mapIndex=306, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(119, 106, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 306,
				pos = {23, 29},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[34] = {pos={x=120, y=149}, mapIndex=306, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(120, 106, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 306,
				pos = {23, 29},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[35] = {pos={x=138, y=203}, mapIndex=323, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=2, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(138, 52, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 323,
				pos = {2, 17},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[36] = {pos={x=139, y=203}, mapIndex=323, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=2, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(139, 52, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 323,
				pos = {2, 17},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[37] = {pos={x=21, y=92}, mapIndex=221, setParentMap=true, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=61, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 163, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {61, 44},
				dir = 3,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[38] = {pos={x=22, y=92}, mapIndex=221, setParentMap=true, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=61, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 163, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {61, 44},
				dir = 3,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[39] = {pos={x=22, y=93}, mapIndex=221, setParentMap=true, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=61, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 162, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {61, 44},
				dir = 3,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[40] = {pos={x=45, y=154}, mapIndex=237, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=60, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 101, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 237,
				pos = {60, 51},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[41] = {pos={x=166, y=194}, mapIndex=377, setParentMap=true, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=30, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(166, 61, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 377,
				pos = {30, 13},
				dir = 3,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[42] = {pos={x=165, y=194}, mapIndex=377, setParentMap=true, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=6, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(165, 61, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 377,
				pos = {6, 17},
				dir = 1,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[43] = {pos={x=169, y=194}, mapIndex=382, setParentMap=true, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=25, y=37}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(169, 61, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 382,
				pos = {25, 37},
				dir = 0,
				setParentMap = true,
				showDestName = true,
			},
		})

		-- maps[0].doors[44] = {pos={x=229, y=130}, mapIndex=375, setParentMap=true, destFacingDir=0, unknown_3_6=0, dest={x=55, y=31}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(229, 125, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 375,
				pos = {55, 31},
				dir = 0,
				setParentMap = true,
			},
		})
	end,
}
