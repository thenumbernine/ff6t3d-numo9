-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 278
return {
	name = "generated maps #278",
	originalName = nil,
	originalIndex = 278,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	allowWarp = true,
	randomBattleIndex = 171,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[278].npcs[0] = {script=0x181c6, palette=0x3, flag=0x24b, vramAddr=0x46, hflip=true, masterNPC=0x01, masterOffset=0x4, masterOffsetAxis=true, x=0x08, y=0x05, speed=0x0, graphics=12, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(8, 10, -1),
			anim = anims[1+12],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 587,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map278_npc0", ...)
		}

		-- maps[278].doors[0] = {pos={x=8, y=13}, mapIndex=280, destFacingDir=2, unknown_3_6=0, dest={x=5, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 280,
				pos = {5, 44},
				dir = 2,
			},
		})
	end,
}
