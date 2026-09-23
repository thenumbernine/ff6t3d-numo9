-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 191 - INN
return {
	name = "generated maps #191",
	originalName = "INN",
	originalIndex = 191,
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
		-- maps[191].npcs[0] = {script=0x26f84, palette=0x4, flag=0x351, vramAddr=0x04, hflip=true, masterNPC=0x0f, masterOffset=0x3, isSlave=true, x=0x19, y=0x0f, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(25, 48, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 849,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map191_npc0", ...)
		}
		-- maps[191].npcs[1] = {script=0x2707f, palette=0x4, flag=0x351, vramAddr=0x7f, masterNPC=0x10, masterOffset=0x3, isSlave=true, x=0x1a, y=0x10, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(26, 47, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 849,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map191_npc1", ...)
		}
		-- maps[191].npcs[2] = {script=0x26f07, palette=0x1, flag=0x34f, vramAddr=0x07, masterNPC=0x0f, masterOffset=0x3, isSlave=true, x=0x19, y=0x0d, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(25, 50, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map191_npc2", ...)
		}
		-- maps[191].npcs[3] = {script=0x269ca, palette=0x1, flag=0x34f, vramAddr=0x4a, hflip=true, masterNPC=0x09, masterOffset=0x3, isSlave=true, x=0x11, y=0x0b, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(17, 52, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map191_npc3", ...)
		}
		-- maps[191].npcs[4] = {script=0x26f29, palette=0x1, flag=0x34f, vramAddr=0x29, masterNPC=0x0f, masterOffset=0x3, isSlave=true, x=0x18, y=0x0b, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(24, 52, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map191_npc4", ...)
		}
		-- maps[191].npcs[5] = {script=0x23bf8, palette=0x4, flag=0x37f, vramAddr=0x78, hflip=true, masterNPC=0x1b, masterOffset=0x1, isSlave=true, x=0x17, y=0x0f, speed=0x0, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(23, 48, -1),
			anim = anims[1+9],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 895,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map191_npc5", ...)
		}

		-- maps[191].touchTriggers[0] = {pos={x=17, y=21}, script={lo=27033, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map191_touch0", ...),
		})

		-- maps[191].doors[0] = {pos={x=17, y=21}, mapIndex=188, destFacingDir=2, unknown_3_6=0, dest={x=16, y=24}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 188,
				pos = {16, 24},
				dir = 2,
			},
		})
	end,
}
