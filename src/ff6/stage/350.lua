-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 350 - RELICS
return {
	name = "generated maps #350",
	originalName = "RELICS",
	originalIndex = 350,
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
		-- maps[350].npcs[0] = {script=0x1d79d, palette=0x1, flag=0x200, vramAddr=0x1d, hflip=true, masterNPC=0x17, masterOffset=0x6, masterOffsetAxis=true, x=0x2b, y=0x08, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(43, 55, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map350_npc0", ...)
		}

		-- maps[350].touchTriggers[0] = {pos={x=44, y=14}, script={lo=54259, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map350_touch0", ...),
		})

		-- maps[350].doors[0] = {pos={x=44, y=14}, mapIndex=343, destFacingDir=2, unknown_3_6=0, dest={x=40, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 343,
				pos = {40, 32},
				dir = 2,
			},
		})
	end,
}
