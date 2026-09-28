-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 42
return {
	name = "generated maps #42",
	originalName = nil,
	originalIndex = 42,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
	randomBattleIndex = 58,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		--[[
		maps[42].npcs[0] = {
			script=0x08000,
			palette=0x2,
			flag=0x305,
			vramAddr=0x00,
			masterNPC=0x00,
			masterOffset=0x4,
			x=0x56,
			showRider_or_specialGraphics=true,
			y=0x07,
			speed=0x3,
			graphics=153,
			movement=0x0,
			spritePriority=0x0,
			vehicle_or_speed=0x0,
			direction_or_type=0x0,
			size_or_talkDoesntTurn=true,
			layerPriority=0x0,
			animation=0x0,
		}
		--]]
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(86, 56, -1),
			anim = anims[1+153],			-- some kind of extra sprite
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 773,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map42_npc0", ...)
		}

		-- maps[42].touchTriggers[0] = {pos={x=87, y=12}, script={lo=40813, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(87, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map42_touch0", ...),
		})

		-- maps[42].doors[0] = {pos={x=86, y=29}, mapIndex=41, destFacingDir=2, unknown_3_6=0, dest={x=42, y=6}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(86, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 41,
				pos = {42, 6},
				dir = 2,
			},
		})
	end,
}
