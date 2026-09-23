-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 85 - ITEM SHOP
return {
	name = "generated maps #85",
	originalName = "ITEM SHOP",
	originalIndex = 85,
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
		-- maps[85].npcs[0] = {script=0x085e6, palette=0x1, flag=0x00c, vramAddr=0x66, hflip=true, masterNPC=0x05, masterOffset=0x4, x=0x67, y=0x33, speed=0x1, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(103, 12, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map85_npc0", ...)
		}
		-- maps[85].npcs[1] = {script=0x07f03, palette=0x0, flag=0x00c, vramAddr=0x03, masterNPC=0x1f, masterOffset=0x3, x=0x6b, y=0x37, speed=0x0, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(107, 8, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map85_npc1", ...)
		}
		-- maps[85].npcs[2] = {script=0x07884, palette=0x1, flag=0x000, vramAddr=0x04, hflip=true, masterNPC=0x18, masterOffset=0x3, x=0x6a, y=0x34, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(106, 11, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map85_npc2", ...)
		}

		-- maps[85].touchTriggers[0] = {pos={x=104, y=58}, script={lo=32775, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(104, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map85_touch0", ...),
		})

		-- maps[85].doors[0] = {pos={x=104, y=58}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=44, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(104, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {44, 32},
				dir = 2,
			},
		})
	end,
}
