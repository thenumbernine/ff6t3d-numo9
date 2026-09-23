-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 150
return {
	name = "generated maps #150",
	originalName = nil,
	originalIndex = 150,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x900 >> 8),
	paletteOffset = 0x900 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[150].npcs[0] = {script=0x24c0b, palette=0x2, flag=0x374, vramAddr=0x0b, masterNPC=0x0c, masterOffset=0x2, isSlave=true, x=0x24, y=0x37, speed=0x1, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(36, 8, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 884,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map150_npc0", ...)
		}
		-- maps[150].npcs[1] = {script=0x24c13, palette=0x4, flag=0x374, vramAddr=0x13, masterNPC=0x0c, masterOffset=0x2, isSlave=true, x=0x23, y=0x37, speed=0x1, graphics=42, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(35, 8, -1),
			anim = anims[1+42],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 884,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map150_npc1", ...)
		}
		-- maps[150].npcs[2] = {script=0x24c0f, palette=0x1, flag=0x36e, vramAddr=0x0f, masterNPC=0x0c, masterOffset=0x2, isSlave=true, x=0x28, y=0x31, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(40, 14, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map150_npc2", ...)
		}
		-- maps[150].npcs[3] = {script=0x24c17, palette=0x0, flag=0x36e, vramAddr=0x17, masterNPC=0x0c, masterOffset=0x2, isSlave=true, x=0x28, y=0x31, speed=0x1, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(40, 14, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map150_npc3", ...)
		}
		-- maps[150].npcs[4] = {script=0x2707f, palette=0x4, flag=0x374, vramAddr=0x7f, masterNPC=0x10, masterOffset=0x3, isSlave=true, x=0x21, y=0x39, speed=0x2, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(33, 6, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 884,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map150_npc4", ...)
		}

		-- maps[150].treasures[0] = {pos={x=34, y=49}, flag=167, item="Ether"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(34, 14, -1),
			treasureFlagIndex = 167,
			items = {items['Ether']},
		})

		-- maps[150].touchTriggers[0] = {pos={x=40, y=52}, script={lo=19275, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map150_touch0", ...),
		})

		-- maps[150].touchTriggers[1] = {pos={x=40, y=50}, script={lo=19483, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map150_touch1", ...),
		})

		-- maps[150].doors[0] = {pos={x=40, y=49}, mapIndex=165, destFacingDir=0, unknown_3_6=0, dest={x=7, y=16}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 165,
				pos = {7, 16},
				dir = 0,
			},
		})
	end,
}
