-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 161 - ARSENAL
return {
	name = "generated maps #161",
	originalName = "ARSENAL",
	originalIndex = 161,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1200 >> 8),
	paletteOffset = 0x1200 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[161].npcs[0] = {script=0x26645, palette=0x1, flag=0x353, vramAddr=0x45, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x0b, y=0x25, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(11, 26, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map161_npc0", ...)
		}
		-- maps[161].npcs[1] = {script=0x2664c, palette=0x1, flag=0x353, vramAddr=0x4c, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x16, y=0x25, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(22, 26, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map161_npc1", ...)
		}

		-- maps[161].doors[0] = {pos={x=10, y=48}, mapIndex=157, destFacingDir=2, unknown_3_6=0, dest={x=8, y=31}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 157,
				pos = {8, 31},
				dir = 2,
			},
		})

		-- maps[161].doors[1] = {pos={x=23, y=48}, mapIndex=157, destFacingDir=2, unknown_3_6=0, dest={x=12, y=31}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 157,
				pos = {12, 31},
				dir = 2,
			},
		})
	end,
}
