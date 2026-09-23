-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 393
return {
	name = "generated maps #393",
	originalName = nil,
	originalIndex = 393,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x980 >> 8),
	paletteOffset = 0x980 & 0xff,
	showTimer = true,
	randomBattleIndex = 123,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[393].npcs[0] = {script=0x0da48, palette=0x6, flag=0x061, vramAddr=0x48, masterNPC=0x1a, masterOffset=0x6, x=0x6c, y=0x0f, speed=0x2, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(108, 48, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 97,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map393_npc0", ...)
		}
		-- maps[393].npcs[1] = {script=0x05eb3, palette=0x4, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x7c, y=0x0d, speed=0x2, graphics=81, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(124, 50, -1),
			anim = anims[1+81],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map393_npc1", ...)
		}

		-- maps[393].treasures[0] = {pos={x=103, y=12}, flag=137, item="Elixir"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(103, 51, -1),
			treasureFlagIndex = 137,
			items = {items['Elixir']},
		})

		-- maps[393].touchTriggers[0] = {pos={x=73, y=11}, script={lo=59565, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(73, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch0", ...),
		})

		-- maps[393].touchTriggers[1] = {pos={x=86, y=10}, script={lo=59588, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(86, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch1", ...),
		})

		-- maps[393].touchTriggers[2] = {pos={x=90, y=13}, script={lo=59611, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(90, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch2", ...),
		})

		-- maps[393].touchTriggers[3] = {pos={x=73, y=21}, script={lo=58496, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(73, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch3", ...),
		})

		-- maps[393].touchTriggers[4] = {pos={x=73, y=22}, script={lo=58496, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(73, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch4", ...),
		})

		-- maps[393].touchTriggers[5] = {pos={x=77, y=16}, script={lo=58525, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(77, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch5", ...),
		})

		-- maps[393].touchTriggers[6] = {pos={x=77, y=8}, script={lo=58586, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(77, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch6", ...),
		})

		-- maps[393].touchTriggers[7] = {pos={x=77, y=9}, script={lo=58586, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(77, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch7", ...),
		})

		-- maps[393].touchTriggers[8] = {pos={x=80, y=9}, script={lo=58612, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(80, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch8", ...),
		})

		-- maps[393].touchTriggers[9] = {pos={x=80, y=10}, script={lo=58612, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(80, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch9", ...),
		})

		-- maps[393].touchTriggers[10] = {pos={x=87, y=10}, script={lo=58650, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(87, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch10", ...),
		})

		-- maps[393].touchTriggers[11] = {pos={x=90, y=16}, script={lo=58665, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(90, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch11", ...),
		})

		-- maps[393].touchTriggers[12] = {pos={x=97, y=16}, script={lo=58699, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(97, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch12", ...),
		})

		-- maps[393].touchTriggers[13] = {pos={x=99, y=17}, script={lo=58718, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(99, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch13", ...),
		})

		-- maps[393].touchTriggers[14] = {pos={x=99, y=18}, script={lo=58718, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(99, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch14", ...),
		})

		-- maps[393].touchTriggers[15] = {pos={x=115, y=17}, script={lo=22398, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(115, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch15", ...),
		})

		-- maps[393].touchTriggers[16] = {pos={x=112, y=15}, script={lo=58370, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(112, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch16", ...),
		})

		-- maps[393].touchTriggers[17] = {pos={x=111, y=15}, script={lo=58379, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(111, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map393_touch17", ...),
		})
	end,
}
