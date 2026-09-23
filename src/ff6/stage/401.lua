-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 401
return {
	name = "generated maps #401",
	originalName = nil,
	originalIndex = 401,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	randomBattleIndex = 143,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[401].treasures[0] = {pos={x=55, y=21}, flag=196, item="Ether"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(55, 42, -1),
			treasureFlagIndex = 196,
			items = {items['Ether']},
		})

		-- maps[401].treasures[1] = {pos={x=45, y=21}, flag=197, item="♦Wing Edge"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(45, 42, -1),
			treasureFlagIndex = 197,
			items = {items['♦Wing Edge']},
		})

		-- maps[401].treasures[2] = {pos={x=58, y=43}, flag=198, monsterBattle="#312:Master Pug"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(58, 20, -1),
			treasureFlagIndex = 198,
			eventBattleOptionsIndex = 113,
		})

		-- maps[401].treasures[3] = {pos={x=49, y=46}, flag=199, item="🃏Doom Darts"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(49, 17, -1),
			treasureFlagIndex = 199,
			items = {items['🃏Doom Darts']},
		})

		-- maps[401].treasures[4] = {pos={x=18, y=28}, flag=200, item="Magicite"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(18, 35, -1),
			treasureFlagIndex = 200,
			items = {items['Magicite']},
		})

		-- maps[401].treasures[5] = {pos={x=8, y=20}, flag=201, item="X-Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(8, 43, -1),
			treasureFlagIndex = 201,
			items = {items['X-Potion']},
		})

		-- maps[401].doors[0] = {pos={x=42, y=4}, mapIndex=61, destFacingDir=2, unknown_3_6=0, dest={x=35, y=37}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 59, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 61,
				pos = {35, 37},
				dir = 2,
			},
		})

		-- maps[401].doors[1] = {pos={x=43, y=26}, mapIndex=401, destFacingDir=2, unknown_3_6=0, dest={x=43, y=41}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 401,
				pos = {43, 41},
				dir = 2,
			},
		})

		-- maps[401].doors[2] = {pos={x=43, y=39}, mapIndex=401, destFacingDir=0, unknown_3_6=0, dest={x=43, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 401,
				pos = {43, 25},
				dir = 0,
			},
		})

		-- maps[401].doors[3] = {pos={x=50, y=26}, mapIndex=401, destFacingDir=2, unknown_3_6=0, dest={x=50, y=38}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 401,
				pos = {50, 38},
				dir = 2,
			},
		})

		-- maps[401].doors[4] = {pos={x=50, y=36}, mapIndex=401, destFacingDir=0, unknown_3_6=0, dest={x=50, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 401,
				pos = {50, 25},
				dir = 0,
			},
		})

		-- maps[401].doors[5] = {pos={x=58, y=26}, mapIndex=401, destFacingDir=2, unknown_3_6=0, dest={x=58, y=38}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(58, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 401,
				pos = {58, 38},
				dir = 2,
			},
		})

		-- maps[401].doors[6] = {pos={x=58, y=36}, mapIndex=401, destFacingDir=0, unknown_3_6=0, dest={x=58, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(58, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 401,
				pos = {58, 25},
				dir = 0,
			},
		})

		-- maps[401].doors[7] = {pos={x=19, y=16}, mapIndex=402, destFacingDir=2, unknown_3_6=0, dest={x=22, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 402,
				pos = {22, 43},
				dir = 2,
			},
		})

		-- maps[401].bigdoors[0] = {pos={x=33, y=41}, length=0x01, vertical=true, mapIndex=0x191, destFacingDir=0x3, unknown_3_6=0x0, dest={x=27, y=6}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 21, 0),
			size = vec3(1, 2, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 401,
				pos = {27, 6},
				dir = 3,
			},
		})

		-- maps[401].bigdoors[1] = {pos={x=28, y=6}, length=0x01, vertical=true, mapIndex=0x191, destFacingDir=0x1, unknown_3_6=0x0, dest={x=34, y=41}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 56, 0),
			size = vec3(1, 2, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 401,
				pos = {34, 41},
				dir = 1,
			},
		})
	end,
}
