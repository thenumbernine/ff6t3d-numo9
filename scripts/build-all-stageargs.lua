#!/usr/bin/env luajit
--[[
ok so
- build-world-voxelmap.rua was just the world map ... but no entities
- build-tutorial-house-voxelmap was the tut house merging 104-107 into a single map, and also popping out entities

this script is gonna ...
- pop out args for Stage ctor, including their onLoad which creates entities for everything ... npcs, treasures, doors, bigdoors, touch-triggers.
- make palettes, and print out the paletteBlobNameForIndex

( to do with the hand tuned script of everything)
... but not doing anything for voxelmaps just yet.
--]]
local ffi = require 'ffi'
local path = require 'ext.path'
local table = require 'ext.table'
local range = require 'ext.range'

-- load ROM relative to exec path
print'--[['
local infn = assert(..., "expected ROM filename")
local game = require 'ff6'((assert(path(infn):read())))
print'--]]'

-- then chdir to the script's location
path(arg[0]):getdir():cd()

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
-- [==[
print()
print'-- paletteBlobNameForIndex entries:'
print()

--[[
for palettes ... maps have 16*8*48 = 6144 = 256*24 palettes...
- WoB & WoR
- serpent trench
- WoB airship & WoR airship
--]]
local paletteFileIndex = 41
local dstpath = path'out'
local function copyPals(title)
	for i=1,math.huge do
		local src = dstpath/('palette'..i..'.png')
		if not src:exists() then break end
		local dst = 'prelim/voxelmaps/palette'..paletteFileIndex..'.png'
		src:move(dst)
		print("\t'"..title..' #'..(i-1).."',	-- "..paletteFileIndex)
		paletteFileIndex = paletteFileIndex + 1
	end
end

local makePaletteSets = require 'ff6.graphics'.makePaletteSets
-- map palettes 1-24 ...
makePaletteSets(
	game,
	dstpath,
	game.mapPalettes,
	ffi.sizeof(game.mapPalettes) / ffi.sizeof(game.RGBA5551),
	function(index) return bit.band(0xf, index) == 0 end
)
copyPals'generated maps'

makePaletteSets(
	game,
	dstpath,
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
	dstpath,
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
		dstpath,
		serpentTrenchPalette,
		#serpentTrenchPalette / ffi.sizeof(game.RGBA5551),
		function(index) return bit.band(0xf, index) == 0 end
	)
	copyPals'serpent trench'
end
--]==]

--------------------------  stage args --------------------------
print()
print'-- stageArgs entries:'
print()

-- TODO output this one file per map
for _,mapIndex in ipairs(range(0,game.countof(game.maps)-1)) do
	local mapInfo = game.getMap(mapIndex)
	local layerSizes = mapInfo.layerSizes
	local mapWidth, mapHeight = layerSizes[1].x, layerSizes[1].y


	-- this is the name to be used for stageIndexForName, voxelmapIndexForName, sheetBlobIndexForName, paletteBlobIndexForName, etc
	local nameIndex = mapInfo.map.name.i
	local name = nameIndex >= 0 and nameIndex < #game.mapNames and game.mapNames[nameIndex] or nil
	name = name and tostring(name) or nil
	if name == '' then name = nil end
	local ident = table{tostring(mapIndex), name}:concat' - '

	print()
	print('-- map '..ident)
	print('stageArgs:insert{')
	-- game args:
	print('\tname = "generated maps #'..mapIndex..'",')
	print('\tvoxelmap = "generated maps #'..mapIndex..'",')
	-- TODO based on tiles
	print('\tsheet = sheetBlobIndexForName!["generated maps #'..mapIndex..'"],')
	-- TODO based on palette
	local paletteIndex = bit.lshift(mapInfo.map.palette, 7)	-- map palettes are 16 x 8 x 48 ... each map palette index is 16x8=128 rgba entries
	print('\tpalette = paletteBlobIndexForName!["generated maps #0"] + ('..('0x%x'):format(paletteIndex)..' >> 8),')
	print('\tpaletteOffset = '..('0x%x'):format(paletteIndex)..' & 0xff,')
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
		'enableBattles',
	} do
		if mapInfo.map[field] ~= 0 then
			print('', field..'=true,')
		end
	end
	-- game args:
	print('\tvoxelmapCullSideFlags = 0,')
	print('\tdrawBackground = Stage.drawBackground_black,')
	print('\tonload = |stage|do')
	print('\t\tlocal npcs = {}')	-- keep track of npcs for the generated script's object commands
	print('\t\tstage.npcs = npcs')

	for npcIndexPlus1,n in ipairs(mapInfo.npcs) do
		local npcIndex = npcIndexPlus1 - 1
		local x, y = n.x, mapHeight-1 - n.y
		print('\t\t-- maps['..mapIndex..'].npcs['..npcIndex..'] = '..n)
		print('\t\tnpcs['..npcIndexPlus1..'] = NPC{')
		print('\t\t\tstage = stage,')
		print('\t\t\tstandPos = vec3('..x..', '..y..', 0),')

		print('\t\t\tanim = anims[1+'..n.graphics..'],')
		print("\t\t\tpalette = paletteBlobIndexForName!['Characters #1'] + ("..n.palette.." >> 4),")
		print('\t\t\tpaletteOffset = ('..n.palette..' & 0xf) << 4,')

		print('\t\t\tdirIndex = 3 & (1 - '..n.direction_or_type..'),')

		if n.movement == 0 then	-- none
		elseif n.movement == 1 then -- user
			print('\t\t\tmovementIsUserControlled_TODO = true,')
		elseif n.movement == 2 then	-- script (address?)
			print('\t\t\tmovementIsScriptControlled_TODO = true,')
		elseif n.movement == 3 then	-- random
			print('\t\t\twanderIdle = true,')
		else
			print('\t\t\tmovementIsUnknown_TODO = '..n.movement..',')
		end
		print('\t\t\twalkSpeed = 6 * '..n.speed..',')
		print('\t\t\tonAct = |ent, clientEnt, client|do')
		print('\t\t\t\tmap'..mapIndex..'_npc'..npcIndex..'?()')
		print('\t\t\tend,')
		print('\t\t}')
	end

	for treasureIndexPlus1,t in ipairs(mapInfo.treasures) do
		local treasureIndex = treasureIndexPlus1-1
		local x = t.pos.x
		local y = mapHeight-1 - t.pos.y
		print()
		print('\t\t-- maps['..mapIndex..'].treasures['..treasureIndex..'] = '..t)
		print('\t\tTreasure{')
		print('\t\t\tstage = stage,')
		print('\t\t\tstandPos = vec3('..x..', '..y..', 0),')
		print('\t\t', "gameStateKey = 'treasureFlag"..t.flag.."',")
		if t.type == 0 then
		print('\t\t\tonAct = |ent, clientEnt, client| client:dialog"Empty!",')
		elseif t.type == 1 then
			-- points to game.formations[0]
			--print('\t', "\tmonsterFormationIndex="..t.battleOrItemOrGP..",")
			print('\t\t\tbattle = {')
			local formation = game.formations + t.battleOrItemOrGP
			for k=1,6 do
				if formation:getMonsterActive(k) then
					print("\t\t\t\tmonsters['"..game.monsterNames[formation:getMonsterIndex(k)].."',")
				end
			end
			-- then if you want, game.formation2s[i] holds all the extra info, like music, back, pincer, etc
			print('\t\t\t},')
		elseif t.type == 2 then
			--print("\t\t\titemIndex="..t.battleOrItemOrGP..',')
			print("\t\t\titems = {items['"..game.itemNames[t.battleOrItemOrGP].."']},")
		elseif t.type == 3 then
			print("\t\t\tgold = "..(t.battleOrItemOrGP * 100)..",")
		else
			error("error('TODO t.type=="..tostring(t.type).."',")
		end
		print('\t\t}')
	end

	for touchTriggerIndexPlus1,t in ipairs(mapInfo.touchTriggers) do
		local touchTriggerIndex = touchTriggerIndexPlus1-1
		local x = t.pos.x
		local y = mapHeight-1 - t.pos.y
		print()
		print('\t\t-- maps['..mapIndex..'].touchTriggers['..touchTriggerIndex..'] = '..t)
		print('\t\tTouchTrigger{')
		print('\t\t\tstage = stage,')
		print('\t\t\tpos = vec3('..x..', '..y..', 1),')
		print('\t\t\tsize = vec3(1, 1, 2),')
		print('\t\t\tonPlayerTouch = |triggerEnt, playerEnt| do')
		print('\t\t\t\tmap'..mapIndex..'_touch'..touchTriggerIndex..'?()')
		print('\t\t\tend,')
		print('\t\t}')
	end

	for doorIndexPlus1,d in ipairs(mapInfo.doors) do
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
		print('\t\t-- maps['..mapIndex..'].doors['..doorIndex..'] = '..d)
		print('\t\tEntrance{')
		print('\t\t\tstage = stage,')
		print('\t\t\tstandPos = vec3('..x..', '..y..', 0),')
		print('\t\t\tdestStageIndex = '..d.mapIndex..',')
		print('\t\t\tdestPos = vec3('..destX..', '..destY..', 0),')
		print('\t\t\tturnDirIndex = 3 & (1 - '..d.destFacingDir..'),')	-- TODO this also needs the current direction factored out of it ... or a new arg for Entrance for direclty-setting the direciton (instead of offsetting it)
		-- TODO implement these
		print('\t\t\tzLevel = '..d.zLevel..',')
		print('\t\t\tsetParentMap = '..d.setParentMap..',')
		print('\t\t\tshowDestName = '..d.showDestName..',')
		print('\t\t}')
	end

	for doorIndexPlus1,d in ipairs(mapInfo.bigDoors) do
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
		print('\t\t-- maps['..mapIndex..'].bigdoors['..doorIndex..'] = '..d)
		print('\t\tEntrance{')
		print('\t\t\tstage = stage,')
		print('\t\t\tstandPos = vec3('..x..', '..y..', 0),')
		print('\t\t\tsize = {'..sizeX..', '..sizeY..', 2},')
		print('\t\t\tdestStageIndex = '..d.mapIndex..',')
		print('\t\t\tdestPos = vec3('..destX..', '..destY..', 0),')
		print('\t\t\tturnDirIndex = 3 & (1 - '..d.destFacingDir..'),')
		-- TODO implement these
		print('\t\t\tzLevel = '..d.zLevel..',')
		print('\t\t\tsetParentMap = '..d.setParentMap..',')
		print('\t\t\tshowDestName = '..d.showDestName..',')
		print('\t\t}')
	end
	print()
	-- don't call start onload, call it after the shim layer is set up
	--print('\t\tmap'..mapIndex..'_start?()')
	print('\tend,')
	print'}'
end
