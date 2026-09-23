-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 311
return {
	name = "generated maps #311",
	originalName = nil,
	originalIndex = 311,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	showTimer = true,
	randomBattleIndex = 128,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[311].npcs[0] = {script=0x2d3ca, palette=0x5, flag=0x367, vramAddr=0x4a, hflip=true, masterNPC=0x13, masterOffset=0x6, isSlave=true, x=0x7c, y=0x36, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(124, 9, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 871,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map311_npc0", ...)
		}
		-- maps[311].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x36d, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x75, y=0x0a, speed=0x2, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(117, 53, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 877,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map311_npc1", ...)
		}

		-- maps[311].treasures[0] = {pos={x=123, y=43}, flag=142, item="🪄Heal Rod"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(123, 20, -1),
			treasureFlagIndex = 142,
			items = {items['🪄Heal Rod']},
		})

		-- maps[311].treasures[1] = {pos={x=104, y=43}, flag=143, item="Tincture"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(104, 20, -1),
			treasureFlagIndex = 143,
			items = {items['Tincture']},
		})

		-- maps[311].treasures[2] = {pos={x=102, y=49}, flag=144, monsterBattle="#192:Pm Stalker x4"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(102, 14, -1),
			treasureFlagIndex = 144,
			eventBattleOptionsIndex = 150,
		})

		-- maps[311].treasures[3] = {pos={x=112, y=49}, flag=145, item="🪄Pearl Rod"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(112, 14, -1),
			treasureFlagIndex = 145,
			items = {items['🪄Pearl Rod']},
		})

		-- maps[311].treasures[4] = {pos={x=103, y=58}, flag=146, item="💍Hyper Wrist"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(103, 5, -1),
			treasureFlagIndex = 146,
			items = {items['💍Hyper Wrist']},
		})

		-- maps[311].treasures[5] = {pos={x=125, y=12}, flag=147, item="Magicite"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(125, 51, -1),
			treasureFlagIndex = 147,
			items = {items['Magicite']},
		})

		-- maps[311].treasures[6] = {pos={x=111, y=12}, flag=148, monsterBattle="#192:Pm Stalker x4"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(111, 51, -1),
			treasureFlagIndex = 148,
			eventBattleOptionsIndex = 150,
		})

		-- maps[311].treasures[7] = {pos={x=118, y=26}, flag=149, item="🗡️Drainer"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(118, 37, -1),
			treasureFlagIndex = 149,
			items = {items['🗡️Drainer']},
		})

		-- maps[311].touchTriggers[0] = {pos={x=123, y=61}, script={lo=23641, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(123, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map311_touch0", ...),
		})

		-- maps[311].touchTriggers[1] = {pos={x=117, y=12}, script={lo=22872, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(117, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map311_touch1", ...),
		})

		-- maps[311].doors[0] = {pos={x=102, y=53}, mapIndex=311, destFacingDir=3, unknown_3_6=0, dest={x=125, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(102, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 311,
				pos = {125, 23},
				dir = 3,
			},
		})

		-- maps[311].doors[1] = {pos={x=126, y=22}, mapIndex=311, destFacingDir=1, unknown_3_6=0, dest={x=103, y=52}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(126, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 311,
				pos = {103, 52},
				dir = 1,
			},
		})
	end,
}
