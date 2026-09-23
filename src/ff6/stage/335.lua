-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 335
return {
	name = "generated maps #335",
	originalName = nil,
	originalIndex = 335,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xf80 >> 8),
	paletteOffset = 0xf80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 218,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[335].npcs[0] = {script=0x218d9, palette=0x2, flag=0x3b3, vramAddr=0x59, hflip=true, masterNPC=0x18, masterOffset=0x0, isSlave=true, x=0x52, y=0x21, speed=0x3, graphics=57, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(82, 30, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 947,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map335_npc0", ...)
		}

		-- maps[335].doors[0] = {pos={x=82, y=43}, mapIndex=294, destFacingDir=2, unknown_3_6=0, dest={x=52, y=4}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(82, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 294,
				pos = {52, 4},
				dir = 2,
			},
		})

		-- maps[335].doors[1] = {pos={x=77, y=31}, mapIndex=354, destFacingDir=0, unknown_3_6=0, dest={x=51, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(77, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 354,
				pos = {51, 44},
				dir = 0,
			},
		})
	end,
}
