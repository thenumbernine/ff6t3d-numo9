-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 272
return {
	name = "generated maps #272",
	originalName = nil,
	originalIndex = 272,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[272].npcs[0] = {script=0x28022, palette=0x3, flag=0x344, vramAddr=0x22, masterNPC=0x00, masterOffset=0x4, isSlave=true, x=0x09, y=0x33, speed=0x1, graphics=47, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(9, 12, -1),
			anim = anims[1+47],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map272_npc0", ...)
		}
		-- maps[272].npcs[1] = {script=0x00080, palette=0x7, flag=0x344, vramAddr=0x00, hflip=true, masterNPC=0x00, masterOffset=0x0, x=0x08, showRider_or_specialGraphics=true, y=0x32, speed=0x1, graphics=120, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(8, 13, -1),
			anim = anims[1+120],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map272_npc1", ...)
		}
		-- maps[272].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x03, y=0x37, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(3, 8, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map272_npc2", ...)
		}
		-- maps[272].npcs[3] = {script=0x18302, palette=0x7, flag=0x344, vramAddr=0x02, masterNPC=0x03, masterOffset=0x4, masterOffsetAxis=true, x=0x0b, showRider_or_specialGraphics=true, y=0x34, speed=0x1, graphics=139, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(11, 11, -1),
			anim = anims[1+139],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map272_npc3", ...)
		}
		-- maps[272].npcs[4] = {script=0x18303, palette=0x7, flag=0x344, vramAddr=0x03, masterNPC=0x03, masterOffset=0x4, masterOffsetAxis=true, x=0x0b, showRider_or_specialGraphics=true, y=0x35, speed=0x1, graphics=141, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(11, 10, -1),
			anim = anims[1+141],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map272_npc4", ...)
		}
		-- maps[272].npcs[5] = {script=0x18504, palette=0x7, flag=0x344, vramAddr=0x04, masterNPC=0x05, masterOffset=0x4, masterOffsetAxis=true, x=0x0c, showRider_or_specialGraphics=true, y=0x34, speed=0x1, graphics=140, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(12, 11, -1),
			anim = anims[1+140],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map272_npc5", ...)
		}
		-- maps[272].npcs[6] = {script=0x18505, palette=0x7, flag=0x344, vramAddr=0x05, masterNPC=0x05, masterOffset=0x4, masterOffsetAxis=true, x=0x0c, showRider_or_specialGraphics=true, y=0x35, speed=0x1, graphics=142, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(12, 10, -1),
			anim = anims[1+142],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map272_npc6", ...)
		}

		-- maps[272].touchTriggers[0] = {pos={x=3, y=55}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map272_touch0", ...),
		})
	end,
}
