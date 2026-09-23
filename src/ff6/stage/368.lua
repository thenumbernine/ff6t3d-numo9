-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 368
return {
	name = "generated maps #368",
	originalName = nil,
	originalIndex = 368,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa00 >> 8),
	paletteOffset = 0xa00 & 0xff,
	randomBattleIndex = 156,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[368].npcs[0] = {script=0x2558b, palette=0x2, flag=0x394, vramAddr=0x0b, hflip=true, masterNPC=0x15, masterOffset=0x2, isSlave=true, x=0x05, y=0x09, speed=0x0, graphics=57, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(5, 6, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 916,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map368_npc0", ...)
		}

		-- maps[368].treasures[0] = {pos={x=7, y=6}, flag=182, item="🔪Stunner"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(7, 9, -1),
			treasureFlagIndex = 182,
			items = {items['🔪Stunner']},
		})

		-- maps[368].doors[0] = {pos={x=7, y=13}, mapIndex=360, destFacingDir=2, unknown_3_6=0, dest={x=10, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 360,
				pos = {10, 11},
				dir = 2,
			},
		})
	end,
}
