#!/usr/bin/env luajit
--[[
ok so
- build-world-voxelmap.rua was just the world map ... but no entities
- build-tutorial-house-voxelmap was the tut house merging 104-107 into a single map, and also popping out entities
this script is gonna pop out entities for *everything*
( to do with the hand tuned script of everything)
... but not doing anything for voxelmaps just yet.
--]]
local path = require 'ext.path'
local range = require 'ext.range'

-- load ROM relative to exec path
local infn = assert(..., "expected ROM filename")
local game = require 'ff6'((assert(path(infn):read())))

-- then chdir to the script's location
path(arg[0]):getdir():cd()

--[=[
-- then add numo9s location to the requires...
package.path = package.path..';../../?.lua'
local BlobVoxelMap = require 'numo9.blob.voxelmap'
local Voxel = ffi.typeof'Voxel'
--]=]

-- TODO output this one file per map
for _,mapIndex in ipairs(range(0,game.countof(game.maps)-1)) do
	local map = game.getMap(mapIndex)
	local layerSizes = map.layerSizes
	local mapWidth, mapHeight = layerSizes[1].x, layerSizes[1].y

	print()
	print('-- map '..mapIndex)

	for npcIndexPlus1,n in ipairs(map.npcs) do
		local npcIndex = npcIndexPlus1 - 1
		local x, y = n.x, mapHeight-1 - n.y
		print('-- maps['..mapIndex..'].npcs['..npcIndex..'] = '..n)
		print('NPC{')
		print('', 'stage = stage,')
		print('', 'standPos = {'..x..', '..y..', 0},')

		print('', 'anim = anims[1+'..n.graphics..'],')
		print('', "palette = paletteBlobIndexForName!['Characters #1'] + ("..n.palette.." >> 4)")
		print('', 'paletteOffset = ('..n.palette..' & 0xf) << 4,')

		print('', 'dirIndex = 3 & (1 - '..n.direction_or_type..'),')

		if n.movement == 0 then	-- none
		elseif n.movement == 1 then -- user
			print('', 'movementIsUserControlled_TODO = true,')
		elseif n.movement == 2 then	-- script (address?)
			print('', 'movementIsScriptControlled_TODO = true,')
		elseif n.movement == 3 then	-- random
			print('', 'wanderIdle = true,')
		else
			print('', 'movementIsUnknown_TODO = '..n.movement..',')
		end
		print('', 'walkSpeed = 6 * '..n.speed..',')
		print('', 'onAct = |ent, clientEnt, client|do')
		print('', '', 'map'..mapIndex..'_npc'..npcIndex..'()')
		print('', 'end,')
		print'}'
	end

	for treasureIndexPlus1,t in ipairs(map.treasures) do
		local treasureIndex = treasureIndexPlus1-1
		local x = t.pos.x
		local y = mapHeight-1 - t.pos.y
		print()
		print('-- maps['..mapIndex..'].treasures['..treasureIndex..'] = '..t)
		print('Treasure{')
		print('', 'stage = stage,')
		print('', 'standPos = {'..x..', '..y..', 0},')
		print('', "gameStateKey = 'treasureFlag"..t.flag.."',")
		if t.type == 0 then
		print('', 'onAct = |ent, clientEnt, client| client:dialog"Empty!",')
		elseif t.type == 1 then
			-- points to game.formations[0]
			--print("\tmonsterFormationIndex="..t.battleOrItemOrGP..",")
			print('', 'battle = {')
			local formation = game.formations + t.battleOrItemOrGP
			for k=1,6 do
				if formation:getMonsterActive(k) then
					print('', '', "monsters['"..game.monsterNames[formation:getMonsterIndex(k)].."',")
				end
			end
			-- then if you want, game.formation2s[i] holds all the extra info, like music, back, pincer, etc
			print('', '},')
		elseif t.type == 2 then
			--print("\titemIndex="..t.battleOrItemOrGP..',')
			print('', "items = {items['"..game.itemNames[t.battleOrItemOrGP].."']},")
		elseif t.type == 3 then
			print('', "gold = "..(t.battleOrItemOrGP * 100)..",")

		else
			error("error('TODO t.type=="..tostring(t.type).."',")
		end
		print'}'
	end

	for touchTriggerIndexPlus1,t in ipairs(map.touchTriggers) do
		local touchTriggerIndex = touchTriggerIndexPlus1-1
		local x = t.pos.x
		local y = mapHeight-1 - t.pos.y
		print()
		print('-- maps['..mapIndex..'].touchTriggers['..touchTriggerIndex..'] = '..t)
		print('TouchTrigger{')
		print('', 'stage = stage,')
		print('', 'standPos = {'..x..', '..y..', 0},')
		print('', 'onPlayerTouch = |triggerEnt, playerEnt| do')
		print('', '', 'map'..mapIndex..'_touch'..touchTriggerIndex..'()')
		print('', 'end,')
		print('}')
	end

	for doorIndexPlus1,d in ipairs(map.doors) do
		local doorIndex = doorIndexPlus1-1
		local x = d.pos.x
		local y = mapHeight-1 - d.pos.y

		--local destMap = game.getMap(d.mapIndex)
		--local destLayerSizes = destMap and destMap.destLayerSizes
		--local destMapWidth = destLayerSizes and destLayerSizes[1].x
		--local destMapHeight = destLayerSizes and destLayerSizes[1].y
		local destX = d.dest.x
		local destY = -d.dest.y

		print()
		print('-- maps['..mapIndex..'].doors['..doorIndex..'] = '..d)
		print('Entrance{')
		print('', 'stage = stage,')
		print('', 'standPos = {'..x..', '..y..', 0},')
		print('', 'destStageIndex = '..d.mapIndex..',')
		print('', 'destPos = {'..destX..', '..destY..', 0},')
		print('', 'turnDirIndex = 3 & (1 - '..d.destFacingDir..'),')	-- TODO this also needs the current direction factored out of it ... or a new arg for Entrance for direclty-setting the direciton (instead of offsetting it)
		-- TODO implement these
		print('', 'zLevel = '..d.zLevel..',')
		print('', 'setParentMap = '..d.setParentMap..',')
		print('', 'showDestName = '..d.showDestName..',')
		print('}')
	end

	for doorIndexPlus1,d in ipairs(map.bigDoors) do
		local doorIndex = doorIndexPlus1-1
		local x = d.pos.x
		local y = mapHeight-1 - d.pos.y

		--local destMap = game.getMap(d.mapIndex)
		--local destLayerSizes = destMap and destMap.destLayerSizes
		--local destMapWidth = destLayerSizes and destLayerSizes[1].x
		--local destMapHeight = destLayerSizes and destLayerSizes[1].y
		local destX = d.dest.x
		local destY = -d.dest.y

		local sizeX, sizeY = 1, 1
		if d.vertical == 0 then
			sizeX = sizeX + d.length
		else
			sizeY = sizeY + d.length
			y = y + d.length
		end
		print()
		print('-- maps['..mapIndex..'].bigdoors['..doorIndex..'] = '..d)
		print('Entrance{')
		print('', 'stage = stage,')
		print('', 'standPos = {'..x..', '..y..', 0},')
		print('', 'size = {'..sizeX..', '..sizeY..', 2},')
		print('', 'destStageIndex = '..d.mapIndex..',')
		print('', 'destPos = {'..destX..', '..destY..', 0},')
		print('', 'turnDirIndex = 3 & (1 - '..d.destFacingDir..'),')
		-- TODO implement these
		print('', 'zLevel = '..d.zLevel..',')
		print('', 'setParentMap = '..d.setParentMap..',')
		print('', 'showDestName = '..d.showDestName..',')
		print('}')
	end
end
