-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 3
return {
	name = "generated maps #3",
	originalName = nil,
	originalIndex = 3,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x780 >> 8),
	paletteOffset = 0x780 & 0xff,
	randomBattleIndex = 0,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[3].npcs[0] = {script=0x00000, palette=0x7, flag=0x0a0, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x04, showRider_or_specialGraphics=true, y=0x04, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(4, 11, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map3_npc0", ...)
		}
		-- maps[3].npcs[1] = {script=0x00002, palette=0x7, flag=0x0a0, vramAddr=0x02, masterNPC=0x00, masterOffset=0x0, x=0x06, showRider_or_specialGraphics=true, y=0x04, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(6, 11, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map3_npc1", ...)
		}
		-- maps[3].npcs[2] = {script=0x00020, palette=0x7, flag=0x0a0, vramAddr=0x20, masterNPC=0x00, masterOffset=0x0, x=0x04, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(4, 9, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map3_npc2", ...)
		}
		-- maps[3].npcs[3] = {script=0x00022, palette=0x7, flag=0x0a0, vramAddr=0x22, masterNPC=0x00, masterOffset=0x0, x=0x06, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(6, 9, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map3_npc3", ...)
		}

		-- maps[3].touchTriggers[0] = {pos={x=8, y=8}, script={lo=350, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map3_touch0", ...),
		})

		-- maps[3].touchTriggers[1] = {pos={x=8, y=9}, script={lo=23262, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map3_touch1", ...),
		})
	end,
}
