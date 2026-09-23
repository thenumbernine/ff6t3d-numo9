-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 259
return {
	name = "generated maps #259",
	originalName = nil,
	originalIndex = 259,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1100 >> 8),
	paletteOffset = 0x1100 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[259].npcs[0] = {script=0x00010, palette=0x7, flag=0x000, vramAddr=0x10, masterNPC=0x00, masterOffset=0x0, x=0x0c, showRider_or_specialGraphics=true, y=0x07, speed=0x0, graphics=149, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(12, 8, -1),
			anim = anims[1+149],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map259_npc0", ...)
		}
		-- maps[259].npcs[1] = {script=0x00001, palette=0x7, flag=0x000, vramAddr=0x01, masterNPC=0x00, masterOffset=0x0, x=0x0e, showRider_or_specialGraphics=true, y=0x07, speed=0x0, graphics=150, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(14, 8, -1),
			anim = anims[1+150],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map259_npc1", ...)
		}
		-- maps[259].npcs[2] = {script=0x00002, palette=0x7, flag=0x000, vramAddr=0x02, masterNPC=0x00, masterOffset=0x0, x=0x0e, showRider_or_specialGraphics=true, y=0x08, speed=0x0, graphics=151, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(14, 7, -1),
			anim = anims[1+151],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map259_npc2", ...)
		}
	end,
}
