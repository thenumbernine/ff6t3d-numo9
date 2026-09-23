-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 128
return {
	name = "generated maps #128",
	originalName = nil,
	originalIndex = 128,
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
		-- maps[128].npcs[0] = {script=0x20bd4, palette=0x1, flag=0x3b5, vramAddr=0x54, hflip=true, masterNPC=0x0b, masterOffset=0x0, isSlave=true, x=0x50, y=0x1f, speed=0x2, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(80, 32, -1),
			anim = anims[1+17],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 949,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map128_npc0", ...)
		}
		-- maps[128].npcs[1] = {script=0x20f4c, palette=0x1, flag=0x3bf, vramAddr=0x4c, masterNPC=0x0f, masterOffset=0x0, isSlave=true, x=0x50, y=0x21, speed=0x2, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(80, 30, -1),
			anim = anims[1+17],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 959,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map128_npc1", ...)
		}

		-- maps[128].doors[0] = {pos={x=80, y=37}, mapIndex=127, destFacingDir=2, unknown_3_6=0, dest={x=7, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(80, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 127,
				pos = {7, 10},
				dir = 2,
			},
		})
	end,
}
