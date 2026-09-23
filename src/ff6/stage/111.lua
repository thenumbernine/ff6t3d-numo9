-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 111 - INN
return {
	name = "generated maps #111",
	originalName = "INN",
	originalIndex = 111,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x900 >> 8),
	paletteOffset = 0x900 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[111].npcs[0] = {script=0x0f64e, palette=0x1, flag=0x13b, vramAddr=0x4e, masterNPC=0x16, masterOffset=0x7, x=0x2b, y=0x37, speed=0x1, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(43, 8, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 315,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map111_npc0", ...)
		}

		-- maps[111].doors[0] = {pos={x=42, y=48}, mapIndex=109, destFacingDir=0, unknown_3_6=0, dest={x=22, y=33}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 109,
				pos = {22, 33},
				dir = 0,
			},
		})
	end,
}
