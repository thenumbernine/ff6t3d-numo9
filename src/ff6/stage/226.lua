-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 226
return {
	name = "generated maps #226",
	originalName = nil,
	originalIndex = 226,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa00 >> 8),
	paletteOffset = 0xa00 & 0xff,
	allowWarp = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[226].npcs[0] = {script=0x09749, palette=0x6, flag=0x014, vramAddr=0x49, masterNPC=0x17, masterOffset=0x4, x=0x51, y=0x11, speed=0x3, graphics=18, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(81, 46, -1),
			anim = anims[1+18],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 20,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map226_npc0", ...)
		}
		-- maps[226].npcs[1] = {script=0x05eb3, palette=0x4, flag=0x01e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x54, y=0x11, speed=0x1, graphics=63, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(84, 46, -1),
			anim = anims[1+63],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 30,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map226_npc1", ...)
		}
		-- maps[226].npcs[2] = {script=0x0a7f5, palette=0x2, flag=0x01f, vramAddr=0x75, hflip=true, masterNPC=0x07, masterOffset=0x5, x=0x54, y=0x11, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(84, 46, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 31,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map226_npc2", ...)
		}
		-- maps[226].npcs[3] = {script=0x0ac91, palette=0x2, flag=0x020, vramAddr=0x11, hflip=true, masterNPC=0x0c, masterOffset=0x5, x=0x52, y=0x0b, speed=0x0, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(82, 52, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 32,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map226_npc3", ...)
		}
		-- maps[226].npcs[4] = {script=0x0aca0, palette=0x2, flag=0x021, vramAddr=0x20, hflip=true, masterNPC=0x0c, masterOffset=0x5, x=0x51, y=0x0c, speed=0x0, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(81, 51, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 33,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map226_npc4", ...)
		}
		-- maps[226].npcs[5] = {script=0x0acaf, palette=0x2, flag=0x022, vramAddr=0x2f, hflip=true, masterNPC=0x0c, masterOffset=0x5, x=0x53, y=0x0c, speed=0x0, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(83, 51, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 34,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map226_npc5", ...)
		}
		-- maps[226].npcs[6] = {script=0x0a890, palette=0x1, flag=0x023, vramAddr=0x10, hflip=true, masterNPC=0x08, masterOffset=0x5, x=0x52, y=0x20, speed=0x2, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(82, 31, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 35,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map226_npc6", ...)
		}
		-- maps[226].npcs[7] = {script=0x0a890, palette=0x4, flag=0x024, vramAddr=0x10, hflip=true, masterNPC=0x08, masterOffset=0x5, x=0x53, y=0x21, speed=0x2, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(83, 30, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 36,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map226_npc7", ...)
		}
		-- maps[226].npcs[8] = {script=0x0a890, palette=0x0, flag=0x025, vramAddr=0x10, hflip=true, masterNPC=0x08, masterOffset=0x5, x=0x52, y=0x23, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(82, 28, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 37,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map226_npc8", ...)
		}
		-- maps[226].npcs[9] = {script=0x0a890, palette=0x0, flag=0x026, vramAddr=0x10, hflip=true, masterNPC=0x08, masterOffset=0x5, x=0x50, y=0x22, speed=0x2, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(80, 29, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 38,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map226_npc9", ...)
		}
		-- maps[226].npcs[10] = {script=0x0a890, palette=0x0, flag=0x027, vramAddr=0x10, hflip=true, masterNPC=0x08, masterOffset=0x5, x=0x51, y=0x23, speed=0x2, graphics=6, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(81, 28, -1),
			anim = anims[1+6],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 39,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map226_npc10", ...)
		}
		-- maps[226].npcs[11] = {script=0x0a890, palette=0x3, flag=0x028, vramAddr=0x10, hflip=true, masterNPC=0x08, masterOffset=0x5, x=0x52, y=0x24, speed=0x2, graphics=11, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(82, 27, -1),
			anim = anims[1+11],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 40,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map226_npc11", ...)
		}
		-- maps[226].npcs[12] = {script=0x05eb3, palette=0x4, flag=0x033, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x50, y=0x11, speed=0x2, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(80, 46, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 51,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map226_npc12", ...)
		}
		-- maps[226].npcs[13] = {script=0x05eb3, palette=0x0, flag=0x034, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x51, y=0x0e, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(81, 49, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 52,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map226_npc13", ...)
		}
		-- maps[226].npcs[14] = {script=0x05eb3, palette=0x0, flag=0x035, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x52, y=0x0f, speed=0x2, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(82, 48, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 53,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map226_npc14", ...)
		}
		-- maps[226].npcs[15] = {script=0x05eb3, palette=0x3, flag=0x036, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4f, y=0x12, speed=0x2, graphics=11, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(79, 45, -1),
			anim = anims[1+11],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 54,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map226_npc15", ...)
		}

		-- maps[226].treasures[0] = {pos={x=72, y=26}, flag=70, item="💍RunningShoes"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(72, 37, -1),
			treasureFlagIndex = 70,
			items = {items['💍RunningShoes']},
		})

		-- maps[226].treasures[1] = {pos={x=92, y=27}, flag=71, item="X-Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(92, 36, -1),
			treasureFlagIndex = 71,
			items = {items['X-Potion']},
		})

		-- maps[226].bigdoors[0] = {pos={x=81, y=38}, length=0x02, mapIndex=0x0dd, destFacingDir=0x2, unknown_3_6=0x0, dest={x=33, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(81, 25, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {33, 10},
				dir = 2,
			},
		})
	end,
}
