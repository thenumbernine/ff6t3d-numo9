-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 194 - GENERAL STORE
return {
	name = "generated maps #194",
	originalName = "GENERAL STORE",
	originalIndex = 194,
	size = {64, 64},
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
		-- maps[194].npcs[0] = {script=0x269a6, palette=0x1, flag=0x34f, vramAddr=0x26, hflip=true, masterNPC=0x09, masterOffset=0x3, isSlave=true, x=0x09, y=0x23, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(9, 28, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map194_npc0", ...)
		}
		-- maps[194].npcs[1] = {script=0x269b2, palette=0x1, flag=0x34f, vramAddr=0x32, hflip=true, masterNPC=0x09, masterOffset=0x3, isSlave=true, x=0x0f, y=0x23, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(15, 28, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map194_npc1", ...)
		}
		-- maps[194].npcs[2] = {script=0x269be, palette=0x1, flag=0x34f, vramAddr=0x3e, hflip=true, masterNPC=0x09, masterOffset=0x3, isSlave=true, x=0x13, y=0x23, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(19, 28, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map194_npc2", ...)
		}

		-- maps[194].touchTriggers[0] = {pos={x=21, y=44}, script={lo=27007, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map194_touch0", ...),
		})

		-- maps[194].touchTriggers[1] = {pos={x=12, y=40}, script={lo=27020, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map194_touch1", ...),
		})

		-- maps[194].doors[0] = {pos={x=12, y=40}, mapIndex=188, destFacingDir=2, unknown_3_6=0, dest={x=11, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 188,
				pos = {11, 13},
				dir = 2,
			},
		})

		-- maps[194].doors[1] = {pos={x=21, y=44}, mapIndex=188, destFacingDir=2, unknown_3_6=0, dest={x=14, y=15}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 188,
				pos = {14, 15},
				dir = 2,
			},
		})
	end,
}
