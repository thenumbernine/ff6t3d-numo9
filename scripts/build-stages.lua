#!/usr/bin/env luajit
--[[
ok so
- build-world-voxelmap.rua was just the world map ... but no entities
- build-tutorial-house-voxelmap was the tut house merging 104-107 into a single map, and also popping out entities

this script is gonna ...
- pop out args for Stage ctor, including their onLoad which creates entities for everything ... npcs, treasures, doors, bigdoors, touch-triggers.
- make palettes, and output the paletteBlobNameForIndex

( to do with the hand tuned script of everything)
... but not doing anything for voxelmaps just yet.
--]]
local ffi = require 'ffi'
local assert = require 'ext.assert'
local tolua = require 'ext.tolua'
local path = require 'ext.path'
local table = require 'ext.table'
local range = require 'ext.range'

-- load ROM relative to exec path
local game
local infn = ...
if infn then
	infn = path(infn)
	assert(infn:exists(), "failed to find "..infn)
	game = require 'ff6'((assert(infn:read())))
end

-- then chdir to the script's location
path(arg[0]):getdir():cd()

assert.eq(not infn, not game)
if not infn then
	infn = path'../../../ff6/ff3usa.sfc'
	assert(infn:exists(), "failed to find default file "..infn)
	game = require 'ff6'((assert(infn:read())))
end

-- output to scripts/stageargs/
-- TODO organize autogen of ff6 stuff, like 'dbgen' in old TacticsLua
local outSrcDir = path'../src/ff6/stage'
outSrcDir:mkdir()

local outPalDir = path'palettes'
outPalDir:mkdir()

--[=[
-- then add numo9s location to the requires...
package.path = package.path..';../../?.lua'
local BlobVoxelMap = require 'numo9.blob.voxelmap'
local Voxel = ffi.typeof'Voxel'
--]=]

--[[
ok so the airship palette will be useful
but all the others ... hmm ...
--]]
--------------------------  palettes --------------------------
--[==[
do
	local f = assert((outSrcDir/'palettes.lua'):open'w')
	f:write'\n'
	f:write'-- paletteBlobNameForIndex entries:\n'
	f:write'\n'

	--[[
	for palettes ... maps have 16*8*48 = 6144 = 256*24 palettes...
	- WoB & WoR
	- serpent trench
	- WoB airship & WoR airship
	--]]
	local paletteFileIndex = 41
	local tmpDir = path'tmp'	-- because makePaletteSets uses fixed filenames and i'm too lazy to rework it right now
	local function copyPals(title)
		for i=1,math.huge do
			local src = tmpDir/('palette'..i..'.png')
			if not src:exists() then break end
			src:move(outPalDir/('palette'..paletteFileIndex..'.png'))
			f:write("\t'"..title..' #'..(i-1).."',	-- "..paletteFileIndex..'\n')
			paletteFileIndex = paletteFileIndex + 1
		end
	end

	local makePaletteSets = require 'ff6.graphics'.makePaletteSets
	-- map palettes 1-24 ...
	makePaletteSets(
		game,
		tmpDir,
		game.mapPalettes,
		ffi.sizeof(game.mapPalettes) / ffi.sizeof(game.RGBA5551),
		function(index) return bit.band(0xf, index) == 0 end
	)
	copyPals'generated maps'

	makePaletteSets(
		game,
		tmpDir,
		game.WoBPalettes,
		(
			ffi.sizeof(game.WoBPalettes)
			+ ffi.sizeof(game.WoRPalettes)
		) / ffi.sizeof(game.RGBA5551),
		function(index) return bit.band(0xf, index) == 0 end
	)
	copyPals'world'

	makePaletteSets(
		game,
		tmpDir,
		game.setzerAirshipPalette,
		(
			ffi.sizeof(game.setzerAirshipPalette)
			+ ffi.sizeof(game.darylAirshipPalette)
		) / ffi.sizeof(game.RGBA5551),
		function(index) return bit.band(0xf, index) == 0 end
	)
	copyPals'airship'

	do
		local serpentTrenchPalette = game.decompress(
			game.SerpentTrenchPalettesCompressed,
			ffi.sizeof(game.SerpentTrenchPalettesCompressed)
		)
		makePaletteSets(
			game,
			tmpDir,
			serpentTrenchPalette,
			#serpentTrenchPalette / ffi.sizeof(game.RGBA5551),
			function(index) return bit.band(0xf, index) == 0 end
		)
		copyPals'serpent trench'
	end

	f:close()
end
--]==]

--------------------------  stage args --------------------------

-- [[ all
for _,mapIndex in ipairs(range(0,game.countof(game.maps)-1)) do
--]]
--[[ needed so far
for _,mapIndex in ipairs{
	-- This list is in-order as stages appear.
	-- If you add to this then you will also have to add to src/ff6/stages.lua and src/ff6/events.lua, and then copy over any specific events into src/ff6/event/###.lua
	23,		-- narshe north cliff, "Long Ago"
	20,		-- narshe, "1000 years"
	244,	-- vector, "but there are some who..."
	18,		-- intro cliff looking at narshe
	5,		-- game-over map
	19,		-- intro narshe
	39,		-- intro north narshe
	41,		-- intro narshe mines & west narshe cave to south exit
	42, 	-- intro tritoch
	30,		-- arvis house
	50,		-- narshe west caves from arvis house
	51,		-- narshe caves defend-terra battle
	250,	-- top of vector / terra's memory
	104,	-- tutorial house entrance hall
	105,	-- tutorial house left room
	106,	-- tutorial house middle room
	107,	-- tutorial house right room
	0,		-- world map
	-- above this line is so far --
	14,		-- chocobo stable outside
	15,		-- chocobo stable inside
	-- figaro castle etc
	55,		-- figaro castle outside
	57,		-- figaro castle left tower: king's bed
	58,		-- figaro castle throneroom
	59,		-- figaro castle indoors: entrance hall; left room with beds; left downstairs; right downstairs; right tower with bed; entrance to throneroom; left shop; right shop; stairs to throneroom roof
	60,		-- figaro castle library
	61,		-- figaro castle engine room
	56,		-- figaro castle sand

	-- mt whatever
	71,		-- cave to south figaro
	--[=[

	-- south figaro
	(you can't access these until you return with banon...)
	48,		-- narshe west caves from south
	49,		-- narshe west caves moogle defense
	52,		-- narshe west caves moogles
	--]=]
} do
--]]
	local f = assert((outSrcDir/(mapIndex..'.lua')):open'w')

	f:write[[
-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')
]]

	-- TODO here include the script-gen for this level


	local mapInfo = game.getMap(mapIndex)
	local layerSizes = mapInfo.layerSizes
	local mapWidth, mapHeight = layerSizes[1].x, layerSizes[1].y


	-- this is the name to be used for stageIndexForName, voxelmapIndexForName, sheetBlobIndexForName, paletteBlobIndexForName, etc
	local nameIndex = mapInfo.map.name.i
	local name = nameIndex >= 0 and nameIndex < #game.mapNames and game.mapNames[nameIndex] or nil
	name = name and tostring(name) or nil
	if name == '' then name = nil end
	local ident = table{tostring(mapIndex), name}:concat' - '

	f:write'\n'
	f:write('-- map ', ident, '\n')
	f:write('return {\n')
	-- game args:
	f:write('\t', 'name = "generated maps #'..mapIndex..'",\n')
	f:write('\t', 'originalName = '..tolua(name)..',\n')
	f:write('\t', 'originalIndex = '..mapIndex..',\n')
	f:write('\t', 'voxelmap = "generated maps #'..mapIndex..'",\n')
	-- TODO based on tiles
	f:write('\t', 'sheet = sheetBlobIndexForName!["generated maps #'..mapIndex..'"],\n')
	-- TODO based on palette
	if mapIndex == 0 then
		f:write('\t', 'palette = paletteBlobIndexForName!["generated world"],\n')
		f:write('\t', 'paletteOffset = 0,\n')
	elseif mapIndex == 1 then
		f:write('\t', 'palette = paletteBlobIndexForName!["generated world"],\n')
		f:write('\t', 'paletteOffset = 0x80,\n')
	elseif mapIndex == 2 then
		f:write('\t', 'palette = paletteBlobIndexForName!["generated serpent trench"],\n')
		f:write('\t', 'paletteOffset = 0,\n')
	else
		local paletteIndex = bit.lshift(mapInfo.map.palette, 7)	-- map palettes are 16 x 8 x 48 ... each map palette index is 16x8=128 rgba entries
		f:write('\t', 'palette = paletteBlobIndexForName!["generated maps #0"] + ('..('0x%x'):format(paletteIndex)..' >> 8),\n')
		f:write('\t', 'paletteOffset = '..('0x%x'):format(paletteIndex)..' & 0xff,\n')
	end
	--[[
exit border will turn into parent map
	exitBorderDestStageIndex = "Narshe",
	exitBorderDestPos = vec3(33, 7, 1),
these are all outside vs inside flags:
	voxelmapCullSideFlags = 0xff,	-- indoors
	useSunlight = false,	-- applies to client
	drawBackground = drawBackground_black,
	--]]
	-- args of original game
		--[[
		{name='palette', type='uint8_t'},						-- 0x19
		{name='paletteAnimation', type='uint8_t'},				-- 0x1a
		{name='attacks', type='uint8_t:7'},						-- 5.0-6
		{name='windowMask', type='uint8_t:2'},					-- 6.0-1: 0=default, 1=imperial camp, 2=ebot's rock, 3=kefka's tower spotlight
		{name='unknown_6_2', type='uint8_t:6'},					-- 6.2-7
		{name='unknown_b', type='uint16_t:2'},					-- 0xb.0-1
		{name='unknown_d_30', type='uint32_t:2'},				-- 0xd.30-31
		{name='mapOverlayProperties', type='uint8_t'},			-- 0x11
		{name='parallax', type='uint8_t'},						-- 0x16
		{name='unknown_18_0', type='uint8_t:4'},				-- 0x18.0-3
		{name='music', type='uint8_t'},							-- 0x1c
		{name='unknown_1d', type='uint8_t'},					-- 0x1d
		{name='colorMath', type='uint8_t'},						-- 0x20
		{name='unknown_3', type='uint8_t'},						-- 3
		{name='battleBG', type='uint8_t:7'},					-- 2.0-6
		--]]
	for _,field in ipairs{
		'allowXZone',
		'allowWarp',
		'wavyLayer3',
		'wavyLayer2',
		'wavyLayer1',
		'enableSpotlights',
		'unknown_1_6',
		'showTimer',
	} do
		if 0 ~= mapInfo.map[field] then
			f:write('\t', field..' = true,\n')
		end
	end
	if mapInfo.map.enableBattles ~= 0 then
		-- lookup into map's 4 formation options
		f:write('\t', 'randomBattleIndex = '..game.mapRandomBattleOptions[mapIndex]..',\n')
	elseif mapIndex == 0 or mapIndex == 1 then
		f:write('\t', 'worldRandomBattles = true,\n')
	end
	-- game args:
	f:write('\t', 'voxelmapCullSideFlags = 0,\n')
	f:write('\t', 'drawBackground = Stage.drawBackground_black,\n')
	f:write('\t', 'onload = |stage|do\n')
	f:write('\t\t', 'local npcs = {}\n')	-- keep track of npcs for the generated script's object commands
	f:write('\t\t', 'stage.npcs = npcs\n')

	for npcIndexPlus1,n in ipairs(mapInfo.npcs) do
		local npcIndex = npcIndexPlus1 - 1
		local x, y = n.x, mapHeight-1 - n.y
		f:write('\t\t-- maps['..mapIndex..'].npcs['..npcIndex..'] = '..n, '\n')
		f:write('\t\t', 'npcs['..npcIndexPlus1..'] = Entity{\n')
		f:write('\t\t\t', 'stage = stage,\n')
		f:write('\t\t\t', 'standPos = vec3('..x..', '..y..', 0),\n')

		f:write('\t\t\t', 'anim = anims[1+'..n.graphics..'],\n')
		f:write('\t\t\t', "palette = paletteBlobIndexForName!['Characters #1'] + ("..n.palette.." >> 4),\n")
		f:write('\t\t\t', 'paletteOffset = ('..n.palette..' & 0xf) << 4,\n')

		-- NPC visibility flag index:
		f:write('\t\t\t', 'npcFlag = '..n.flag..',\n')

		f:write('\t\t\t', 'dirIndex = getDirFromFF6('..n.direction_or_type..'),\n')

		if n.movement == 0 then	-- none
		elseif n.movement == 1 then -- user
			f:write('\t\t\t', 'movementIsUserControlled_TODO = true,\n')
		elseif n.movement == 2 then	-- script (address?)
			f:write('\t\t\t', 'movementIsScriptControlled_TODO = true,\n')
		elseif n.movement == 3 then	-- random
			f:write('\t\t\t', 'wanderIdle = true,\n')
		else
			f:write('\t\t\t', 'movementIsUnknown_TODO = '..n.movement..',\n')
		end
		f:write('\t\t\t', 'walkSpeed = getWalkSpeedFromFF6('..n.speed..'),\n')
		f:write('\t\t\t', 'onAct = |...| npcAct("map'..mapIndex..'_npc'..npcIndex..'", ...)\n')
		f:write('\t\t}\n')
	end

	for treasureIndexPlus1,t in ipairs(mapInfo.treasures) do
		local treasureIndex = treasureIndexPlus1-1
		local x = t.pos.x
		local y = mapHeight-1 - t.pos.y
		f:write('\n')
		f:write('\t\t', '-- maps['..mapIndex..'].treasures['..treasureIndex..'] = '..t, '\n')
		f:write('\t\t', 'Treasure{\n')
		f:write('\t\t\t', 'stage = stage,\n')
		f:write('\t\t\t', 'standPos = vec3('..x..', '..y..', 0),\n')
		f:write('\t\t\t', "treasureFlagIndex = "..t.flag..",\n")
		if t.type == 0 then
			f:write('\t\t\t', 'treasureEmpty = true,\n')
		elseif t.type == 1 then
			-- TODO onAct, 'runScript(|| battle{eventBattleOptionsIndex='..t.battleOrItemOrGP..'}'	-- and background too?
			-- points to game.monsterEventBattles[t.battleOrItemOrGP]
			-- or just hardcode it for now:
			f:write('\t\t\t', "eventBattleOptionsIndex = "..t.battleOrItemOrGP..",\n")
			-- then if you want, ff6.formation2s[i] holds all the extra info, like music, back, pincer, etc
		elseif t.type == 2 then
			--f:write('\t\t\t', "itemIndex="..t.battleOrItemOrGP..',\n')
			f:write('\t\t\t', "items = {items['"..game.itemNames[t.battleOrItemOrGP].."']},\n")
		elseif t.type == 4 then
			f:write('\t\t\t', "gold = "..(t.battleOrItemOrGP * 100)..",\n")
		else
			error("error('TODO t.type=="..tostring(t.type).."',")
		end
		f:write('\t\t}\n')
	end

	for touchTriggerIndexPlus1,t in ipairs(mapInfo.touchTriggers) do
		local touchTriggerIndex = touchTriggerIndexPlus1-1
		local x = t.pos.x
		local y = mapHeight-1 - t.pos.y
		f:write('\n')
		f:write('\t\t', '-- maps['..mapIndex..'].touchTriggers['..touchTriggerIndex..'] = '..t, '\n')
		f:write('\t\t', 'TouchTrigger{\n')
		f:write('\t\t\t', 'stage = stage,\n')
		f:write('\t\t\t', 'pos = vec3('..x..', '..y..', 1),\n')
		f:write('\t\t\t', 'size = vec3(1, 1, 1),\n')
		f:write('\t\t\t', 'onPlayerTouch = |...| mapTouch("map'..mapIndex..'_touch'..touchTriggerIndex..'", ...),\n')
		f:write('\t\t}\n')
	end

	for doorIndexPlus1,d in ipairs(mapInfo.doors) do
		local doorIndex = doorIndexPlus1-1
		local x = d.pos.x
		local y = mapHeight-1 - d.pos.y

		f:write('\n')
		f:write('\t\t-- maps['..mapIndex..'].doors['..doorIndex..'] = '..d, '\n')
		f:write('\t\t', 'TouchTrigger{\n')
		f:write('\t\t\t', 'stage = stage,\n')
		f:write('\t\t\t', 'pos = vec3('..x..', '..y..', 1),\n')
		f:write('\t\t\t', 'size = vec3(1, 1, 1),\n')
		f:write('\t\t\t', 'onPlayerTouch = entranceSetMap{\n')
		f:write('\t\t\t\t', 'mapIndex = '..d.mapIndex..',\n')
		f:write('\t\t\t\t', 'pos = {'..d.dest.x..', '..d.dest.y..'},\n')
		f:write('\t\t\t\t', 'dir = '..d.destFacingDir..',\n')
		-- TODO implement these
		if d.zLevel ~= 0 then
			f:write('\t\t\t\t', 'zUpper = true,\n')
		end
		if d.setParentMap ~= 0 then
			f:write('\t\t\t\t', 'setParentMap = true,\n')
		end
		if d.showDestName ~= 0 then
			f:write('\t\t\t\t', 'showDestName = true,\n')
		end
		f:write('\t\t\t},\n')
		f:write('\t\t}\n')
	end

	for doorIndexPlus1,d in ipairs(mapInfo.bigDoors) do
		local doorIndex = doorIndexPlus1-1
		local x = d.pos.x
		local y = mapHeight-1 - d.pos.y

		local sizeX, sizeY = 1, 1
		if d.vertical == 0 then
			sizeX = sizeX + d.length
		else
			sizeY = sizeY + d.length
			y = y + d.length
		end
		f:write('\n')
		f:write('\t\t-- maps['..mapIndex..'].bigdoors['..doorIndex..'] = '..d, '\n')
		f:write('\t\t', 'TouchTrigger{\n')
		f:write('\t\t\t', 'stage = stage,\n')
		f:write('\t\t\t', 'pos = vec3('..x..', '..y..', 1),\n')
		f:write('\t\t\t', 'size = vec3('..sizeX..', '..sizeY..', 1),\n')
		f:write('\t\t\t', 'onPlayerTouch = entranceSetMap{\n')
		f:write('\t\t\t\t', 'mapIndex = '..d.mapIndex..',\n')
		f:write('\t\t\t\t', 'pos = {'..d.dest.x..', '..d.dest.y..'},\n')
		f:write('\t\t\t\t', 'dir = '..d.destFacingDir..',\n')
		-- TODO implement these
		if d.zLevel ~= 0 then
			f:write('\t\t\t\t', 'zUpper = true,\n')
		end
		if d.setParentMap ~= 0 then
			f:write('\t\t\t\t', 'setParentMap = true,\n')
		end
		if d.showDestName ~= 0 then
			f:write('\t\t\t\t', 'showDestName = true,\n')
		end
		f:write('\t\t\t},\n')
		f:write('\t\t}\n')
	end
	f:write[[
	end,
}
]]

	f:close()
end

print'done'
