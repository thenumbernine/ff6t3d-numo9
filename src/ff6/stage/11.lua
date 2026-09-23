-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 11
return {
	name = "generated maps #11",
	originalName = nil,
	originalIndex = 11,
	size = {64, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1680 >> 8),
	paletteOffset = 0x1680 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[11].npcs[0] = {script=0x05eb3, palette=0x2, flag=0x0f3, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x08, speed=0x2, graphics=60, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(15, 23, -1),
			anim = anims[1+60],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 243,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map11_npc0", ...)
		}

		-- maps[11].touchTriggers[0] = {pos={x=15, y=8}, script={lo=62770, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map11_touch0", ...),
		})

		-- maps[11].doors[0] = {pos={x=24, y=8}, mapIndex=12, destFacingDir=0, unknown_3_6=0, dest={x=17, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 12,
				pos = {17, 44},
				dir = 0,
			},
		})
	end,
}
