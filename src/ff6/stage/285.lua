-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 285 - DOMA CASTLE
return {
	name = "generated maps #285",
	originalName = "DOMA CASTLE",
	originalIndex = 285,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x100 >> 8),
	paletteOffset = 0x100 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[285].npcs[0] = {script=0x1a3c0, palette=0x1, flag=0x212, vramAddr=0x40, hflip=true, masterNPC=0x03, masterOffset=0x5, masterOffsetAxis=true, x=0x21, y=0x30, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(33, 15, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 530,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map285_npc0", ...)
		}
		-- maps[285].npcs[1] = {script=0x1a3c0, palette=0x1, flag=0x212, vramAddr=0x40, hflip=true, masterNPC=0x03, masterOffset=0x5, masterOffsetAxis=true, x=0x20, y=0x2f, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(32, 16, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 530,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map285_npc1", ...)
		}
		-- maps[285].npcs[2] = {script=0x1a3c0, palette=0x1, flag=0x212, vramAddr=0x40, hflip=true, masterNPC=0x03, masterOffset=0x5, masterOffsetAxis=true, x=0x22, y=0x2f, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(34, 16, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 530,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map285_npc2", ...)
		}

		-- maps[285].doors[0] = {pos={x=28, y=12}, mapIndex=123, destFacingDir=0, unknown_3_6=0, dest={x=51, y=30}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {51, 30},
				dir = 0,
			},
		})

		-- maps[285].doors[1] = {pos={x=28, y=31}, mapIndex=123, destFacingDir=0, unknown_3_6=0, dest={x=10, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {10, 49},
				dir = 0,
			},
		})

		-- maps[285].doors[2] = {pos={x=37, y=11}, mapIndex=123, destFacingDir=0, unknown_3_6=0, dest={x=17, y=38}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {17, 38},
				dir = 0,
			},
		})

		-- maps[285].doors[3] = {pos={x=50, y=37}, mapIndex=123, destFacingDir=0, unknown_3_6=0, dest={x=28, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {28, 54},
				dir = 0,
			},
		})

		-- maps[285].bigdoors[0] = {pos={x=16, y=63}, length=0x1f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=156, y=85}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 0, 0),
			size = vec3(32, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {156, 85},
				dir = 2,
			},
		})
	end,
}
