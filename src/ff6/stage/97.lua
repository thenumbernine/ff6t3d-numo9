-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 97
return {
	name = "generated maps #97",
	originalName = nil,
	originalIndex = 97,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb80 >> 8),
	paletteOffset = 0xb80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 61,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[97].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x02e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x28, y=0x12, speed=0x2, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(40, 45, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 46,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map97_npc0", ...)
		}

		-- maps[97].treasures[0] = {pos={x=27, y=14}, flag=37, item="Tent"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(27, 49, -1),
			treasureFlagIndex = 37,
			items = {items['Tent']},
		})

		-- maps[97].treasures[1] = {pos={x=28, y=27}, flag=38, item="🔪Guardian"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(28, 36, -1),
			treasureFlagIndex = 38,
			items = {items['🔪Guardian']},
		})

		-- maps[97].touchTriggers[0] = {pos={x=34, y=24}, script={lo=33328, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map97_touch0", ...),
		})

		-- maps[97].doors[0] = {pos={x=33, y=24}, mapIndex=100, destFacingDir=2, unknown_3_6=0, dest={x=58, y=46}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {58, 46},
				dir = 2,
			},
		})

		-- maps[97].doors[1] = {pos={x=55, y=10}, mapIndex=103, destFacingDir=1, unknown_3_6=0, dest={x=54, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 103,
				pos = {54, 9},
				dir = 1,
			},
		})
	end,
}
