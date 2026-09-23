-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 8 - WEAPON SHOP
return {
	name = "generated maps #8",
	originalName = "WEAPON SHOP",
	originalIndex = 8,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xd00 >> 8),
	paletteOffset = 0xd00 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[8].npcs[0] = {script=0x11b0e, palette=0x4, flag=0x158, vramAddr=0x0e, masterNPC=0x1b, masterOffset=0x0, masterOffsetAxis=true, x=0x6d, y=0x28, speed=0x2, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(109, 23, -1),
			anim = anims[1+9],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 344,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map8_npc0", ...)
		}

		-- maps[8].doors[0] = {pos={x=109, y=40}, mapIndex=7, destFacingDir=0, unknown_3_6=0, dest={x=50, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(109, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 7,
				pos = {50, 8},
				dir = 0,
			},
		})
	end,
}
