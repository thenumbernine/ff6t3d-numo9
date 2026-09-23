-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 163 - ARMOR SHOP
return {
	name = "generated maps #163",
	originalName = "ARMOR SHOP",
	originalIndex = 163,
	size = {64, 64},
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
		-- maps[163].npcs[0] = {script=0x267cf, palette=0x1, flag=0x353, vramAddr=0x4f, hflip=true, masterNPC=0x07, masterOffset=0x3, isSlave=true, x=0x32, y=0x0d, speed=0x0, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(50, 50, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map163_npc0", ...)
		}

		-- maps[163].treasures[0] = {pos={x=51, y=12}, flag=61, item="Elixir"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(51, 51, -1),
			treasureFlagIndex = 61,
			items = {items['Elixir']},
		})

		-- maps[163].touchTriggers[0] = {pos={x=50, y=17}, script={lo=20634, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map163_touch0", ...),
		})

		-- maps[163].doors[0] = {pos={x=43, y=22}, mapIndex=165, destFacingDir=3, unknown_3_6=0, dest={x=16, y=41}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 165,
				pos = {16, 41},
				dir = 3,
			},
		})
	end,
}
