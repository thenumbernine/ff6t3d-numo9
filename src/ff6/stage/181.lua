-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 181
return {
	name = "generated maps #181",
	originalName = nil,
	originalIndex = 181,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb80 >> 8),
	paletteOffset = 0xb80 & 0xff,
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
		-- maps[181].npcs[0] = {script=0x05eb3, palette=0x4, flag=0x382, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x0a, speed=0x2, graphics=40, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(13, 21, -1),
			anim = anims[1+40],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 898,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map181_npc0", ...)
		}
		-- maps[181].npcs[1] = {script=0x05eb3, palette=0x4, flag=0x383, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x09, speed=0x2, graphics=103, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(13, 22, -1),
			anim = anims[1+103],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 899,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map181_npc1", ...)
		}
		-- maps[181].npcs[2] = {script=0x23b11, palette=0x4, flag=0x382, vramAddr=0x11, masterNPC=0x1b, masterOffset=0x1, isSlave=true, x=0x0e, y=0x0a, speed=0x2, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(14, 21, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 898,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map181_npc2", ...)
		}
		-- maps[181].npcs[3] = {script=0x24355, palette=0x6, flag=0x385, vramAddr=0x55, masterNPC=0x03, masterOffset=0x2, isSlave=true, x=0x09, y=0x0b, speed=0x0, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(9, 20, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 901,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map181_npc3", ...)
		}

		-- maps[181].bigdoors[0] = {pos={x=8, y=21}, length=0x0e, mapIndex=0x0b4, destFacingDir=0x3, unknown_3_6=0x0, dest={x=43, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 10, 0),
			size = vec3(15, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 180,
				pos = {43, 55},
				dir = 3,
			},
		})
	end,
}
