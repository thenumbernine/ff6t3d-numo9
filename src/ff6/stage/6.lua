-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 6
return {
	name = "generated maps #6",
	originalName = nil,
	originalIndex = 6,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc80 >> 8),
	paletteOffset = 0xc80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[6].npcs[0] = {script=0x0f47b, palette=0x4, flag=0x159, vramAddr=0x7b, masterNPC=0x14, masterOffset=0x7, x=0x0e, y=0x04, speed=0x1, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(14, 27, -1),
			anim = anims[1+9],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 345,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map6_npc0", ...)
		}
		-- maps[6].npcs[1] = {script=0x0a6c0, palette=0x0, flag=0x15c, vramAddr=0x40, hflip=true, masterNPC=0x06, masterOffset=0x5, x=0x0f, y=0x06, speed=0x1, graphics=92, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(15, 25, -1),
			anim = anims[1+92],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 348,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map6_npc1", ...)
		}

		-- maps[6].touchTriggers[0] = {pos={x=14, y=6}, script={lo=62770, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map6_touch0", ...),
		})

		-- maps[6].doors[0] = {pos={x=20, y=6}, mapIndex=7, destFacingDir=0, unknown_3_6=0, dest={x=40, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 7,
				pos = {40, 11},
				dir = 0,
			},
		})
	end,
}
