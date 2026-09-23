-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 44
return {
	name = "generated maps #44",
	originalName = nil,
	originalIndex = 44,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	allowWarp = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[44].npcs[0] = {script=0x2396c, palette=0x5, flag=0x38d, vramAddr=0x6c, masterNPC=0x19, masterOffset=0x1, isSlave=true, x=0x79, y=0x2e, speed=0x2, graphics=10, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(121, 17, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 909,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map44_npc0", ...)
		}

		-- maps[44].treasures[0] = {pos={x=98, y=53}, flag=13, item="💍Ribbon"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(98, 10, -1),
			treasureFlagIndex = 13,
			items = {items['💍Ribbon']},
		})

		-- maps[44].treasures[1] = {pos={x=121, y=45}, flag=207, item="💍Moogle Charm"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(121, 18, -1),
			treasureFlagIndex = 207,
			items = {items['💍Moogle Charm']},
		})

		-- maps[44].doors[0] = {pos={x=121, y=61}, mapIndex=37, destFacingDir=2, unknown_3_6=0, dest={x=14, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(121, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 37,
				pos = {14, 8},
				dir = 2,
			},
		})

		-- maps[44].doors[1] = {pos={x=106, y=55}, mapIndex=38, destFacingDir=2, unknown_3_6=0, dest={x=49, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(106, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 38,
				pos = {49, 22},
				dir = 2,
			},
		})
	end,
}
