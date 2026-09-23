-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 206 - INN
return {
	name = "generated maps #206",
	originalName = "INN",
	originalIndex = 206,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[206].npcs[0] = {script=0x14490, palette=0x1, flag=0x000, vramAddr=0x10, hflip=true, masterNPC=0x04, masterOffset=0x2, masterOffsetAxis=true, x=0x0e, y=0x35, speed=0x0, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(14, 10, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map206_npc0", ...)
		}
		-- maps[206].npcs[1] = {script=0x145a8, palette=0x1, flag=0x000, vramAddr=0x28, hflip=true, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x0c, y=0x37, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(12, 8, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map206_npc1", ...)
		}
		-- maps[206].npcs[2] = {script=0x05eb3, palette=0x2, flag=0x1a4, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x29, speed=0x1, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(17, 22, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 420,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map206_npc2", ...)
		}
		-- maps[206].npcs[3] = {script=0x05eb3, palette=0x1, flag=0x1a5, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x2b, speed=0x1, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(18, 20, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 421,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map206_npc3", ...)
		}
		-- maps[206].npcs[4] = {script=0x05eb3, palette=0x4, flag=0x1a6, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x2b, speed=0x1, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(20, 20, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 422,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map206_npc4", ...)
		}
		-- maps[206].npcs[5] = {script=0x05eb3, palette=0x4, flag=0x1a7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x2d, speed=0x1, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(15, 18, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 423,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map206_npc5", ...)
		}
		-- maps[206].npcs[6] = {script=0x05eb3, palette=0x0, flag=0x1a8, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x27, speed=0x1, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(17, 24, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 424,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map206_npc6", ...)
		}
		-- maps[206].npcs[7] = {script=0x05eb3, palette=0x0, flag=0x1a9, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x2c, speed=0x1, graphics=6, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(17, 19, -1),
			anim = anims[1+6],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 425,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map206_npc7", ...)
		}
		-- maps[206].npcs[8] = {script=0x05eb3, palette=0x3, flag=0x1aa, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x2e, speed=0x1, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 426,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map206_npc8", ...)
		}
		-- maps[206].npcs[9] = {script=0x05eb3, palette=0x3, flag=0x1ab, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x2e, speed=0x1, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(18, 17, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 427,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map206_npc9", ...)
		}
		-- maps[206].npcs[10] = {script=0x05eb3, palette=0x4, flag=0x1ac, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x28, speed=0x1, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(14, 23, -1),
			anim = anims[1+9],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 428,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map206_npc10", ...)
		}

		-- maps[206].doors[0] = {pos={x=18, y=58}, mapIndex=198, destFacingDir=2, unknown_3_6=0, dest={x=10, y=41}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 198,
				pos = {10, 41},
				dir = 2,
			},
		})
	end,
}
