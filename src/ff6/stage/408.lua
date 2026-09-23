-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 408 - BASEMENT 1
return {
	name = "generated maps #408",
	originalName = "BASEMENT 1",
	originalIndex = 408,
	size = {64, 64},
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
		-- maps[408].npcs[0] = {script=0x21ede, palette=0x6, flag=0x39b, vramAddr=0x5e, hflip=true, masterNPC=0x1e, masterOffset=0x0, isSlave=true, x=0x34, y=0x29, speed=0x1, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(52, 22, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map408_npc0", ...)
		}
		-- maps[408].npcs[1] = {script=0x21f49, palette=0x7, flag=0x397, vramAddr=0x49, masterNPC=0x1f, masterOffset=0x0, isSlave=true, x=0x34, y=0x29, speed=0x2, graphics=26, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(52, 22, -1),
			anim = anims[1+26],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 919,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map408_npc1", ...)
		}
		-- maps[408].npcs[2] = {script=0x21ede, palette=0x6, flag=0x3a0, vramAddr=0x5e, hflip=true, masterNPC=0x1e, masterOffset=0x0, isSlave=true, x=0x1c, y=0x2b, speed=0x0, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(28, 20, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 928,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map408_npc2", ...)
		}
		-- maps[408].npcs[3] = {script=0x2205b, palette=0x3, flag=0x3a1, vramAddr=0x5b, masterNPC=0x00, masterOffset=0x1, isSlave=true, x=0x34, y=0x31, speed=0x1, graphics=57, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(52, 14, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 929,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map408_npc3", ...)
		}

		-- maps[408].treasures[0] = {pos={x=34, y=43}, flag=204, item="X-Ether"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(34, 20, -1),
			treasureFlagIndex = 204,
			items = {items['X-Ether']},
		})

		-- maps[408].doors[0] = {pos={x=25, y=41}, mapIndex=406, destFacingDir=0, unknown_3_6=0, dest={x=42, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 406,
				pos = {42, 19},
				dir = 0,
			},
		})

		-- maps[408].doors[1] = {pos={x=36, y=52}, mapIndex=408, destFacingDir=1, unknown_3_6=0, dest={x=46, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 408,
				pos = {46, 57},
				dir = 1,
			},
		})

		-- maps[408].doors[2] = {pos={x=45, y=56}, mapIndex=408, destFacingDir=3, unknown_3_6=0, dest={x=35, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 408,
				pos = {35, 51},
				dir = 3,
			},
		})
	end,
}
