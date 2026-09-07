-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 104 - CLASSROOM
return {
	name = "generated maps #104",
	voxelmap = "generated maps #104",
	sheet = sheetBlobIndexForName!["generated maps #104"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1280 >> 8),
	paletteOffset = 0x1280 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
		-- maps[104].npcs[0] = {script=0x2339c, palette=0x1, flag=0x390, vramAddr=0x1c, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x68, y=0x2f, speed=0x1, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(104, 16, 0),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map104_npc0", ...)
		}
		-- maps[104].npcs[1] = {script=0x233aa, palette=0x1, flag=0x390, vramAddr=0x2a, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x6b, y=0x2f, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(107, 16, 0),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map104_npc1", ...)
		}
		-- maps[104].npcs[2] = {script=0x233ae, palette=0x5, flag=0x390, vramAddr=0x2e, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x6a, y=0x2f, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(106, 16, 0),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map104_npc2", ...)
		}
		-- maps[104].npcs[3] = {script=0x2369e, palette=0x1, flag=0x390, vramAddr=0x1e, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x5e, y=0x2f, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(94, 16, 0),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map104_npc3", ...)
		}
		-- maps[104].npcs[4] = {script=0x236a6, palette=0x0, flag=0x391, vramAddr=0x26, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x6d, y=0x31, speed=0x1, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(109, 14, 0),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 913,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map104_npc4", ...)
		}
		-- maps[104].npcs[5] = {script=0x23403, palette=0x1, flag=0x390, vramAddr=0x03, masterNPC=0x14, masterOffset=0x1, isSlave=true, x=0x62, y=0x2f, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(98, 16, 0),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map104_npc5", ...)
		}

		-- maps[104].touchTriggers[0] = {pos={x=108, y=53}, script={lo=14656, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(108, 10, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map104_touch0", ...),
		}

		-- maps[104].doors[0] = {pos={x=108, y=53}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=33, y=56}}
		TouchTrigger{
			stage = stage,
			pos = vec3(108, 10, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 20,
				pos = {33, 56},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[104].doors[1] = {pos={x=93, y=45}, mapIndex=105, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=57, y=35}}
		TouchTrigger{
			stage = stage,
			pos = vec3(93, 18, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 105,
				pos = {57, 35},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 1,
			},
		}

		-- maps[104].doors[2] = {pos={x=99, y=45}, mapIndex=106, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=57, y=35}}
		TouchTrigger{
			stage = stage,
			pos = vec3(99, 18, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 106,
				pos = {57, 35},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 1,
			},
		}

		-- maps[104].doors[3] = {pos={x=108, y=45}, mapIndex=107, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=57, y=35}}
		TouchTrigger{
			stage = stage,
			pos = vec3(108, 18, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 107,
				pos = {57, 35},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 1,
			},
		}
	end,
}
