-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 27 - RELICS
return {
	name = "generated maps #27",
	originalName = "RELICS",
	originalIndex = 27,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1280 >> 8),
	paletteOffset = 0x1280 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[27].npcs[0] = {script=0x2d277, palette=0x1, flag=0x300, vramAddr=0x77, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x40, y=0x07, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(64, 56, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 768,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map27_npc0", ...)
		}

		-- maps[27].touchTriggers[0] = {pos={x=64, y=14}, script={lo=14578, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(64, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map27_touch0", ...),
		})

		-- maps[27].doors[0] = {pos={x=64, y=14}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=29, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(64, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 20,
				pos = {29, 27},
				dir = 2,
			},
		})
	end,
}
