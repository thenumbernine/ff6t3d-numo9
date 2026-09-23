-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 196
return {
	name = "generated maps #196",
	originalName = nil,
	originalIndex = 196,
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
		-- maps[196].npcs[0] = {script=0x268e8, palette=0x0, flag=0x37a, vramAddr=0x68, hflip=true, masterNPC=0x08, masterOffset=0x3, isSlave=true, x=0x36, y=0x34, speed=0x1, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(54, 11, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 890,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map196_npc0", ...)
		}
		-- maps[196].npcs[1] = {script=0x23d73, palette=0x0, flag=0x37b, vramAddr=0x73, masterNPC=0x1d, masterOffset=0x1, isSlave=true, x=0x37, y=0x33, speed=0x1, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(55, 12, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 891,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map196_npc1", ...)
		}
		-- maps[196].npcs[2] = {script=0x23e00, palette=0x3, flag=0x3a8, vramAddr=0x00, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x36, y=0x32, speed=0x0, graphics=89, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(54, 13, -1),
			anim = anims[1+89],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 936,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map196_npc2", ...)
		}
		-- maps[196].npcs[3] = {script=0x23e41, palette=0x3, flag=0x37b, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x35, y=0x33, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(53, 12, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 891,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map196_npc3", ...)
		}
		-- maps[196].npcs[4] = {script=0x23e41, palette=0x3, flag=0x37b, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x35, y=0x34, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(53, 11, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 891,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map196_npc4", ...)
		}
		-- maps[196].npcs[5] = {script=0x23e41, palette=0x3, flag=0x37b, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x35, y=0x35, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(53, 10, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 891,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map196_npc5", ...)
		}
		-- maps[196].npcs[6] = {script=0x23e41, palette=0x3, flag=0x37b, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x36, y=0x36, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(54, 9, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 891,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map196_npc6", ...)
		}
		-- maps[196].npcs[7] = {script=0x23e41, palette=0x3, flag=0x37b, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x3a, y=0x34, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(58, 11, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 891,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map196_npc7", ...)
		}
		-- maps[196].npcs[8] = {script=0x23e41, palette=0x3, flag=0x37b, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x3a, y=0x35, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(58, 10, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 891,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map196_npc8", ...)
		}
		-- maps[196].npcs[9] = {script=0x23e41, palette=0x3, flag=0x37b, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x3b, y=0x33, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(59, 12, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 891,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map196_npc9", ...)
		}
		-- maps[196].npcs[10] = {script=0x23e41, palette=0x3, flag=0x37b, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x3b, y=0x34, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(59, 11, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 891,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map196_npc10", ...)
		}
		-- maps[196].npcs[11] = {script=0x23e41, palette=0x3, flag=0x37b, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x3b, y=0x35, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(59, 10, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 891,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map196_npc11", ...)
		}
		-- maps[196].npcs[12] = {script=0x23e41, palette=0x3, flag=0x37b, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x3d, y=0x33, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(61, 12, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 891,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map196_npc12", ...)
		}
		-- maps[196].npcs[13] = {script=0x23e41, palette=0x3, flag=0x37b, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x3d, y=0x34, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(61, 11, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 891,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map196_npc13", ...)
		}

		-- maps[196].doors[0] = {pos={x=60, y=62}, mapIndex=284, destFacingDir=2, unknown_3_6=0, dest={x=26, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(60, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 284,
				pos = {26, 13},
				dir = 2,
			},
		})
	end,
}
