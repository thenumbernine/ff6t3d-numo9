-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 93
return {
	name = "generated maps #93",
	originalName = nil,
	originalIndex = 93,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x80 >> 8),
	paletteOffset = 0x80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[93].npcs[0] = {script=0x08198, palette=0x0, flag=0x006, vramAddr=0x18, hflip=true, masterNPC=0x01, masterOffset=0x4, x=0x04, y=0x0b, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(4, 4, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 6,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map93_npc0", ...)
		}

		-- maps[93].doors[0] = {pos={x=7, y=1}, mapIndex=511, destFacingDir=0, unknown_3_6=0, dest={x=90, y=98}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {90, 98},
				dir = 0,
			},
		})

		-- maps[93].doors[1] = {pos={x=7, y=9}, mapIndex=94, destFacingDir=0, unknown_3_6=0, dest={x=80, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 94,
				pos = {80, 36},
				dir = 0,
			},
		})

		-- maps[93].bigdoors[0] = {pos={x=0, y=15}, length=0x0f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=90, y=100}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 0, 0),
			size = vec3(16, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {90, 100},
				dir = 2,
			},
		})
	end,
}
