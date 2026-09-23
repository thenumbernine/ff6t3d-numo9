-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 106 - BATTLE TACTICS
return {
	name = "generated maps #106",
	originalName = "BATTLE TACTICS",
	originalIndex = 106,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1280 >> 8),
	paletteOffset = 0x1280 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[106].npcs[0] = {script=0x23407, palette=0x6, flag=0x390, vramAddr=0x07, masterNPC=0x14, masterOffset=0x1, isSlave=true, x=0x39, y=0x1e, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(57, 33, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map106_npc0", ...)
		}
		-- maps[106].npcs[1] = {script=0x2340b, palette=0x6, flag=0x390, vramAddr=0x0b, masterNPC=0x14, masterOffset=0x1, isSlave=true, x=0x38, y=0x1e, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(56, 33, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map106_npc1", ...)
		}
		-- maps[106].npcs[2] = {script=0x2340f, palette=0x6, flag=0x390, vramAddr=0x0f, masterNPC=0x14, masterOffset=0x1, isSlave=true, x=0x37, y=0x1e, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(55, 33, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map106_npc2", ...)
		}
		-- maps[106].npcs[3] = {script=0x23413, palette=0x6, flag=0x390, vramAddr=0x13, masterNPC=0x14, masterOffset=0x1, isSlave=true, x=0x36, y=0x1e, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(54, 33, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map106_npc3", ...)
		}
		-- maps[106].npcs[4] = {script=0x23417, palette=0x6, flag=0x390, vramAddr=0x17, masterNPC=0x14, masterOffset=0x1, isSlave=true, x=0x3c, y=0x1c, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(60, 35, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map106_npc4", ...)
		}
		-- maps[106].npcs[5] = {script=0x2341b, palette=0x6, flag=0x390, vramAddr=0x1b, masterNPC=0x14, masterOffset=0x1, isSlave=true, x=0x3b, y=0x20, speed=0x1, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(59, 31, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map106_npc5", ...)
		}
		-- maps[106].npcs[6] = {script=0x2341f, palette=0x6, flag=0x390, vramAddr=0x1f, masterNPC=0x14, masterOffset=0x1, isSlave=true, x=0x3d, y=0x1f, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(61, 32, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map106_npc6", ...)
		}
		-- maps[106].npcs[7] = {script=0x23423, palette=0x6, flag=0x390, vramAddr=0x23, masterNPC=0x14, masterOffset=0x1, isSlave=true, x=0x36, y=0x21, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(54, 30, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map106_npc7", ...)
		}

		-- maps[106].treasures[0] = {pos={x=54, y=28}, flag=139, item="Sleeping Bag"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(54, 35, -1),
			treasureFlagIndex = 139,
			items = {items['Sleeping Bag']},
		})

		-- maps[106].doors[0] = {pos={x=57, y=36}, mapIndex=104, destFacingDir=2, unknown_3_6=0, dest={x=99, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 104,
				pos = {99, 47},
				dir = 2,
			},
		})
	end,
}
