-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 200 - AUCTION HOUSE
return {
	name = "generated maps #200",
	originalName = "AUCTION HOUSE",
	originalIndex = 200,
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
		-- maps[200].npcs[0] = {script=0x145c5, palette=0x1, flag=0x000, vramAddr=0x45, hflip=true, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x0f, y=0x14, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(15, 43, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map200_npc0", ...)
		}
		-- maps[200].npcs[1] = {script=0x145c9, palette=0x1, flag=0x000, vramAddr=0x49, hflip=true, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x0b, y=0x12, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(11, 45, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map200_npc1", ...)
		}
		-- maps[200].npcs[2] = {script=0x145d7, palette=0x1, flag=0x000, vramAddr=0x57, hflip=true, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x0a, y=0x14, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(10, 43, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map200_npc2", ...)
		}
		-- maps[200].npcs[3] = {script=0x145ef, palette=0x0, flag=0x000, vramAddr=0x6f, hflip=true, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x0d, y=0x12, speed=0x0, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(13, 45, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map200_npc3", ...)
		}
		-- maps[200].npcs[4] = {script=0x05eb3, palette=0x0, flag=0x1f9, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x0e, speed=0x0, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(14, 49, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 505,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map200_npc4", ...)
		}
		-- maps[200].npcs[5] = {script=0x14e43, palette=0x3, flag=0x1fa, vramAddr=0x43, masterNPC=0x0e, masterOffset=0x2, masterOffsetAxis=true, x=0x12, y=0x14, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(18, 43, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 506,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map200_npc5", ...)
		}
		-- maps[200].npcs[6] = {script=0x14e35, palette=0x3, flag=0x000, vramAddr=0x35, masterNPC=0x0e, masterOffset=0x2, masterOffsetAxis=true, x=0x0c, y=0x14, speed=0x1, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(12, 43, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map200_npc6", ...)
		}
		-- maps[200].npcs[7] = {script=0x05eb3, palette=0x0, flag=0x1f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0e, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(17, 49, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 503,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			eventVehicle = vehicleNames[1],
			vehicleHideRider = true,
			onAct = |...| npcAct("map200_npc7", ...)
		}
		-- maps[200].npcs[8] = {script=0x05eb3, palette=0x4, flag=0x1f5, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0e, speed=0x2, graphics=81, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x1}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(17, 49, -1),
			anim = anims[1+81],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 501,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map200_npc8", ...)
		}
		-- maps[200].npcs[9] = {script=0x15ec9, palette=0x4, flag=0x1f6, vramAddr=0x49, hflip=true, masterNPC=0x1e, masterOffset=0x2, masterOffsetAxis=true, x=0x11, y=0x12, speed=0x2, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(17, 45, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 502,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map200_npc9", ...)
		}
		-- maps[200].npcs[10] = {script=0x15ed4, palette=0x3, flag=0x1f6, vramAddr=0x54, hflip=true, masterNPC=0x1e, masterOffset=0x2, masterOffsetAxis=true, x=0x10, y=0x12, speed=0x2, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(16, 45, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 502,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map200_npc10", ...)
		}
		-- maps[200].npcs[11] = {script=0x14e47, palette=0x1, flag=0x000, vramAddr=0x47, masterNPC=0x0e, masterOffset=0x2, masterOffsetAxis=true, x=0x13, y=0x18, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(19, 39, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map200_npc11", ...)
		}
		-- maps[200].npcs[12] = {script=0x05eb3, palette=0x2, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x0d, speed=0x2, graphics=33, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x1, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(16, 50, -1),
			anim = anims[1+33],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map200_npc12", ...)
		}
		-- maps[200].npcs[13] = {script=0x05eb3, palette=0x2, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x0d, speed=0x2, graphics=33, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x1, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(18, 50, -1),
			anim = anims[1+33],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map200_npc13", ...)
		}
		-- maps[200].npcs[14] = {script=0x05eb3, palette=0x2, flag=0x1f4, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0f, speed=0x2, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(17, 48, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 500,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map200_npc14", ...)
		}
		-- maps[200].npcs[15] = {script=0x05eb3, palette=0x0, flag=0x1f3, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0e, speed=0x2, graphics=15, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(17, 49, -1),
			anim = anims[1+15],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 499,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map200_npc15", ...)
		}
		-- maps[200].npcs[16] = {script=0x05eb3, palette=0x2, flag=0x1f1, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0e, speed=0x2, graphics=31, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(17, 49, -1),
			anim = anims[1+31],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 497,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map200_npc16", ...)
		}
		-- maps[200].npcs[17] = {script=0x05eb3, palette=0x7, flag=0x1f0, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0e, speed=0x2, graphics=84, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(17, 49, -1),
			anim = anims[1+84],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 496,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map200_npc17", ...)
		}

		-- maps[200].doors[0] = {pos={x=18, y=26}, mapIndex=198, destFacingDir=2, unknown_3_6=0, dest={x=26, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 198,
				pos = {26, 29},
				dir = 2,
			},
		})
	end,
}
