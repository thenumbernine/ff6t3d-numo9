-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 167 - MT. CRESCENT
return {
	name = "generated maps #167",
	originalName = "MT. CRESCENT",
	originalIndex = 167,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[167].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x15, speed=0x0, graphics=94, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(12, 10, -1),
			anim = anims[1+94],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map167_npc0", ...)
		}
		-- maps[167].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x15, speed=0x0, graphics=94, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(13, 10, -1),
			anim = anims[1+94],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map167_npc1", ...)
		}
		-- maps[167].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x15, speed=0x0, graphics=95, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(12, 10, -1),
			anim = anims[1+95],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map167_npc2", ...)
		}
		-- maps[167].npcs[3] = {script=0x02f80, palette=0x3, flag=0x2f7, vramAddr=0x00, hflip=true, masterNPC=0x0f, masterOffset=0x1, x=0x19, showRider_or_specialGraphics=true, y=0x12, speed=0x2, graphics=124, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(25, 13, -1),
			anim = anims[1+124],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map167_npc3", ...)
		}

		-- maps[167].touchTriggers[0] = {pos={x=12, y=22}, script={lo=49704, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map167_touch0", ...),
		})

		-- maps[167].touchTriggers[1] = {pos={x=13, y=18}, script={lo=50010, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map167_touch1", ...),
		})

		-- maps[167].touchTriggers[2] = {pos={x=5, y=16}, script={lo=50130, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map167_touch2", ...),
		})

		-- maps[167].touchTriggers[3] = {pos={x=10, y=8}, script={lo=50335, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map167_touch3", ...),
		})

		-- maps[167].touchTriggers[4] = {pos={x=25, y=17}, script={lo=50683, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map167_touch4", ...),
		})

		-- maps[167].touchTriggers[5] = {pos={x=25, y=26}, script={lo=49694, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map167_touch5", ...),
		})

		-- maps[167].doors[0] = {pos={x=12, y=26}, mapIndex=511, destFacingDir=2, unknown_3_6=0, dest={x=214, y=148}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {214, 148},
				dir = 2,
			},
		})

		-- maps[167].doors[1] = {pos={x=25, y=26}, mapIndex=168, destFacingDir=2, unknown_3_6=0, dest={x=8, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 168,
				pos = {8, 9},
				dir = 2,
			},
		})
	end,
}
