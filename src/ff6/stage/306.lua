-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 306 - TZEN
return {
	name = "generated maps #306",
	originalName = "TZEN",
	originalIndex = 306,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x180 >> 8),
	paletteOffset = 0x180 & 0xff,
	showTimer = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[306].npcs[0] = {script=0x25d89, palette=0x3, flag=0x362, vramAddr=0x09, hflip=true, masterNPC=0x1d, masterOffset=0x2, isSlave=true, x=0x11, y=0x16, speed=0x0, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(17, 9, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 866,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map306_npc0", ...)
		}
		-- maps[306].npcs[1] = {script=0x25d93, palette=0x0, flag=0x362, vramAddr=0x13, hflip=true, masterNPC=0x1d, masterOffset=0x2, isSlave=true, x=0x13, y=0x08, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(19, 23, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 866,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map306_npc1", ...)
		}
		-- maps[306].npcs[2] = {script=0x25d9d, palette=0x0, flag=0x362, vramAddr=0x1d, hflip=true, masterNPC=0x1d, masterOffset=0x2, isSlave=true, x=0x0e, y=0x15, speed=0x1, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(14, 10, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 866,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map306_npc2", ...)
		}
		-- maps[306].npcs[3] = {script=0x25da7, palette=0x0, flag=0x362, vramAddr=0x27, hflip=true, masterNPC=0x1d, masterOffset=0x2, isSlave=true, x=0x14, y=0x0f, speed=0x1, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(20, 16, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 866,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map306_npc3", ...)
		}
		-- maps[306].npcs[4] = {script=0x25dbb, palette=0x0, flag=0x362, vramAddr=0x3b, hflip=true, masterNPC=0x1d, masterOffset=0x2, isSlave=true, x=0x10, y=0x09, speed=0x2, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(16, 22, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 866,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map306_npc4", ...)
		}
		-- maps[306].npcs[5] = {script=0x25db1, palette=0x0, flag=0x362, vramAddr=0x31, hflip=true, masterNPC=0x1d, masterOffset=0x2, isSlave=true, x=0x0d, y=0x16, speed=0x2, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(13, 9, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 866,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map306_npc5", ...)
		}
		-- maps[306].npcs[6] = {script=0x25ddd, palette=0x3, flag=0x366, vramAddr=0x5d, hflip=true, masterNPC=0x1d, masterOffset=0x2, isSlave=true, x=0x1d, y=0x03, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(29, 28, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 870,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map306_npc6", ...)
		}
		-- maps[306].npcs[7] = {script=0x25e2b, palette=0x1, flag=0x363, vramAddr=0x2b, masterNPC=0x1e, masterOffset=0x2, isSlave=true, x=0x14, showRider_or_specialGraphics=true, y=0x1c, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(20, 3, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 867,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map306_npc7", ...)
		}
		-- maps[306].npcs[8] = {script=0x25e2f, palette=0x1, flag=0x363, vramAddr=0x2f, masterNPC=0x1e, masterOffset=0x2, isSlave=true, x=0x19, showRider_or_specialGraphics=true, y=0x1c, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(25, 3, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 867,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map306_npc8", ...)
		}
		-- maps[306].npcs[9] = {script=0x25e33, palette=0x1, flag=0x363, vramAddr=0x33, masterNPC=0x1e, masterOffset=0x2, isSlave=true, x=0x12, showRider_or_specialGraphics=true, y=0x0d, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(18, 18, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 867,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map306_npc9", ...)
		}
		-- maps[306].npcs[10] = {script=0x25e37, palette=0x1, flag=0x363, vramAddr=0x37, masterNPC=0x1e, masterOffset=0x2, isSlave=true, x=0x0b, y=0x1b, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(11, 4, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 867,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map306_npc10", ...)
		}
		-- maps[306].npcs[11] = {script=0x25e3b, palette=0x1, flag=0x363, vramAddr=0x3b, masterNPC=0x1e, masterOffset=0x2, isSlave=true, x=0x1b, y=0x0a, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(27, 21, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 867,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map306_npc11", ...)
		}

		-- maps[306].doors[0] = {pos={x=8, y=17}, mapIndex=310, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=56, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 310,
				pos = {56, 51},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[306].doors[1] = {pos={x=6, y=22}, mapIndex=309, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=39, y=50}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 309,
				pos = {39, 50},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[306].doors[2] = {pos={x=28, y=18}, mapIndex=308, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=18, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 308,
				pos = {18, 57},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[306].doors[3] = {pos={x=21, y=21}, mapIndex=307, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=34, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 307,
				pos = {34, 20},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[306].doors[4] = {pos={x=25, y=7}, mapIndex=312, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=81, y=21}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 312,
				pos = {81, 21},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[306].bigdoors[0] = {pos={x=13, y=31}, length=0x12, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=119, y=151}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 0, 0),
			size = vec3(19, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {119, 151},
				dir = 2,
			},
		})
	end,
}
