-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 186
return {
	name = "generated maps #186",
	originalName = nil,
	originalIndex = 186,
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
		-- maps[186].npcs[0] = {script=0x17854, palette=0x0, flag=0x200, vramAddr=0x54, masterNPC=0x18, masterOffset=0x3, masterOffsetAxis=true, x=0x75, y=0x1e, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(117, 33, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map186_npc0", ...)
		}

		-- maps[186].treasures[0] = {pos={x=115, y=34}, flag=229, item="💍Hero Ring"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(115, 29, -1),
			treasureFlagIndex = 229,
			items = {items['💍Hero Ring']},
		})

		-- maps[186].doors[0] = {pos={x=119, y=38}, mapIndex=185, destFacingDir=2, unknown_3_6=0, dest={x=7, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(119, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 185,
				pos = {7, 7},
				dir = 2,
			},
		})
	end,
}
