-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 197
return {
	name = "generated maps #197",
	originalName = nil,
	originalIndex = 197,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1200 >> 8),
	paletteOffset = 0x1200 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[197].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x350, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x25, y=0x0b, speed=0x1, graphics=41, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x3, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(37, 52, -1),
			anim = anims[1+41],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 848,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map197_npc0", ...)
		}
		-- maps[197].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x350, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x2a, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(16, 21, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 848,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map197_npc1", ...)
		}
		-- maps[197].npcs[2] = {script=0x26d78, palette=0x1, flag=0x34f, vramAddr=0x78, masterNPC=0x0d, masterOffset=0x3, isSlave=true, x=0x09, y=0x37, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(9, 8, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map197_npc2", ...)
		}
		-- maps[197].npcs[3] = {script=0x26d91, palette=0x0, flag=0x34f, vramAddr=0x11, hflip=true, masterNPC=0x0d, masterOffset=0x3, isSlave=true, x=0x08, y=0x39, speed=0x0, graphics=41, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(8, 6, -1),
			anim = anims[1+41],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map197_npc3", ...)
		}

		-- maps[197].treasures[0] = {pos={x=42, y=10}, flag=69, item="Elixir"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(42, 53, -1),
			treasureFlagIndex = 69,
			items = {items['Elixir']},
		})

		-- maps[197].touchTriggers[0] = {pos={x=39, y=17}, script={lo=27182, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map197_touch0", ...),
		})

		-- maps[197].touchTriggers[1] = {pos={x=39, y=19}, script={lo=26968, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map197_touch1", ...),
		})

		-- maps[197].doors[0] = {pos={x=39, y=19}, mapIndex=188, destFacingDir=2, unknown_3_6=0, dest={x=4, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 188,
				pos = {4, 9},
				dir = 2,
			},
		})
	end,
}
