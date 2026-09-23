-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 57
return {
	name = "generated maps #57",
	originalName = nil,
	originalIndex = 57,
	size = {128, 64},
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
		-- maps[57].npcs[0] = {script=0x06c76, palette=0x1, flag=0x00f, vramAddr=0x76, masterNPC=0x0c, masterOffset=0x3, x=0x40, y=0x13, speed=0x2, graphics=39, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(64, 44, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 15,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map57_npc0", ...)
		}
		-- maps[57].npcs[1] = {script=0x06c85, palette=0x4, flag=0x00f, vramAddr=0x05, hflip=true, masterNPC=0x0c, masterOffset=0x3, x=0x3a, y=0x15, speed=0x2, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(58, 42, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 15,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map57_npc1", ...)
		}
		-- maps[57].npcs[2] = {script=0x05eb3, palette=0x0, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3b, y=0x16, speed=0x3, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(59, 41, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map57_npc2", ...)
		}
		-- maps[57].npcs[3] = {script=0x05eb3, palette=0x2, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3e, y=0x0f, speed=0x2, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(62, 48, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map57_npc3", ...)
		}

		-- maps[57].doors[0] = {pos={x=65, y=13}, mapIndex=55, destFacingDir=1, unknown_3_6=0, dest={x=13, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(65, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 55,
				pos = {13, 19},
				dir = 1,
			},
		})

		-- maps[57].doors[1] = {pos={x=67, y=28}, mapIndex=55, destFacingDir=2, unknown_3_6=0, dest={x=12, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(67, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 55,
				pos = {12, 28},
				dir = 2,
			},
		})
	end,
}
