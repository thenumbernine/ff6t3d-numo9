-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 273
return {
	name = "generated maps #273",
	originalName = nil,
	originalIndex = 273,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 106,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[273].npcs[0] = {script=0x279ed, palette=0x5, flag=0x349, vramAddr=0x6d, hflip=true, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x19, y=0x33, speed=0x1, graphics=83, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(25, 12, -1),
			anim = anims[1+83],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 841,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map273_npc0", ...)
		}

		-- maps[273].doors[0] = {pos={x=30, y=61}, mapIndex=271, destFacingDir=2, unknown_3_6=0, dest={x=3, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 271,
				pos = {3, 28},
				dir = 2,
			},
		})

		-- maps[273].doors[1] = {pos={x=25, y=50}, mapIndex=274, destFacingDir=0, unknown_3_6=0, dest={x=10, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 274,
				pos = {10, 25},
				dir = 0,
			},
		})
	end,
}
