-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 88
return {
	name = "generated maps #88",
	originalName = nil,
	originalIndex = 88,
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
		-- maps[88].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x22, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(11, 29, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map88_npc0", ...)
		}

		-- maps[88].touchTriggers[0] = {pos={x=11, y=34}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map88_touch0", ...),
		})

		-- maps[88].doors[0] = {pos={x=11, y=37}, mapIndex=83, destFacingDir=2, unknown_3_6=0, dest={x=40, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 83,
				pos = {40, 14},
				dir = 2,
			},
		})
	end,
}
