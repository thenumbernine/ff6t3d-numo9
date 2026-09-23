-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 208 - OWZER'S HOUSE
return {
	name = "generated maps #208",
	originalName = "OWZER'S HOUSE",
	originalIndex = 208,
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
		-- maps[208].npcs[0] = {script=0x08000, palette=0x6, flag=0x18f, vramAddr=0x00, masterNPC=0x00, masterOffset=0x4, x=0x4a, showRider_or_specialGraphics=true, y=0x08, speed=0x0, graphics=148, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(74, 55, -1),
			anim = anims[1+148],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 399,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map208_npc0", ...)
		}
		-- maps[208].npcs[1] = {script=0x08102, palette=0x6, flag=0x190, vramAddr=0x02, masterNPC=0x01, masterOffset=0x4, x=0x4a, showRider_or_specialGraphics=true, y=0x0a, speed=0x0, graphics=146, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(74, 53, -1),
			anim = anims[1+146],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 400,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map208_npc1", ...)
		}
		-- maps[208].npcs[2] = {script=0x08203, palette=0x6, flag=0x191, vramAddr=0x03, masterNPC=0x02, masterOffset=0x4, x=0x4b, showRider_or_specialGraphics=true, y=0x0a, speed=0x0, graphics=147, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(75, 53, -1),
			anim = anims[1+147],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 401,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map208_npc2", ...)
		}
		-- maps[208].npcs[3] = {script=0x05eb3, palette=0x3, flag=0x187, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4b, y=0x0b, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(75, 52, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 391,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map208_npc3", ...)
		}
		-- maps[208].npcs[4] = {script=0x14cfa, palette=0x3, flag=0x188, vramAddr=0x7a, hflip=true, masterNPC=0x0c, masterOffset=0x2, masterOffsetAxis=true, x=0x4b, y=0x0e, speed=0x0, graphics=79, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(75, 49, -1),
			anim = anims[1+79],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 392,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map208_npc4", ...)
		}
		-- maps[208].npcs[5] = {script=0x05eb3, palette=0x3, flag=0x188, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4c, y=0x0e, speed=0x0, graphics=80, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(76, 49, -1),
			anim = anims[1+80],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 392,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map208_npc5", ...)
		}

		-- maps[208].touchTriggers[0] = {pos={x=80, y=14}, script={lo=19910, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(80, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map208_touch0", ...),
		})

		-- maps[208].touchTriggers[1] = {pos={x=75, y=20}, script={lo=19681, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(75, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map208_touch1", ...),
		})

		-- maps[208].doors[0] = {pos={x=75, y=37}, mapIndex=207, destFacingDir=2, unknown_3_6=0, dest={x=88, y=37}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(75, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 207,
				pos = {88, 37},
				dir = 2,
			},
		})
	end,
}
