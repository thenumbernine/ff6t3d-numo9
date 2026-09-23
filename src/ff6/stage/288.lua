-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 288 - INN
return {
	name = "generated maps #288",
	originalName = "INN",
	originalIndex = 288,
	size = {64, 64},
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
		-- maps[288].npcs[0] = {script=0x26587, palette=0x1, flag=0x356, vramAddr=0x07, hflip=true, masterNPC=0x05, masterOffset=0x3, isSlave=true, x=0x2e, y=0x30, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(46, 15, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 854,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map288_npc0", ...)
		}
		-- maps[288].npcs[1] = {script=0x26567, palette=0x3, flag=0x39a, vramAddr=0x67, masterNPC=0x05, masterOffset=0x3, isSlave=true, x=0x39, y=0x26, speed=0x3, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(57, 25, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 922,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map288_npc1", ...)
		}

		-- maps[288].doors[0] = {pos={x=44, y=53}, mapIndex=284, destFacingDir=2, unknown_3_6=0, dest={x=13, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 284,
				pos = {13, 23},
				dir = 2,
			},
		})
	end,
}
