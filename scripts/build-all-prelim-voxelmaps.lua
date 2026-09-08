#!/usr/bin/env luajit
--[[
this is gonna spit out ...
- prelim voxelmaps of every single stage in ff6
- tile sheets to go with them.

TODO merge this with build-all-stageargs to make one single scripts/build-prelim that generates voxelmaps, sheets, palettes, and stageargs with objs
--]]
local ffi = require 'ffi'
local path = require 'ext.path'
local table = require 'ext.table'
local assert = require 'ext.assert'
local range = require 'ext.range'
local vec2d = require 'vec-ffi.vec2d'
local vec3i = require 'vec-ffi.vec3i'
local vector = require 'stl.vector-lua'
local Image = require 'image'

-- load ROM relative to exec path
local infn = assert(..., "expected ROM filename")
local game = require 'ff6'((assert(path(infn):read())))

-- then chdir to the script's location
path(arg[0]):getdir():cd()

-- then add numo9s location to the requires...
package.path = package.path..';../../?.lua'
local BlobVoxelMap = require 'numo9.blob.voxelmap'
local Voxel = ffi.typeof'Voxel'

-- convert from 4-bit xy ff6 16x16 tilemap index to numo9 5-bit xy 8x8 tilemap index
local function tile44to55(index)
	return bit.bor(
		bit.lshift(bit.band(0x0f, index), 1),
		bit.lshift(bit.band(0xf0, index), 2)
	)
end

local prelimDir = path'prelim-voxelmaps'
prelimDir:mkdir(true)

local voxelmapIndex = 27
local nextSheetIndex = 35
local paletteFileIndex = 41
local sheetIndexes = {}
for mapIndex=0,game.countof(game.maps)-1 do
	-- now 1) we need to reduce from 512 to 256 tiles, so count them up
	-- and 2) output a voxelmap per FF6 map, and maybe trim them down to traversable region
	local mapInfo = game.getMap(mapIndex)
	local map = mapInfo.map
	local layerSizes = mapInfo.layerSizes
	local layerPos = mapInfo.layerPos
	local layouts = mapInfo.layouts

	local gfxDatas = range(4):mapi(function(i)
		local gfx = mapInfo.gfxs[i]
		return gfx and gfx.data
	end)

	local mapWidth, mapHeight = layerSizes[1].x, layerSizes[1].y

	print('map', mapIndex)

	-- remove layer-3's
	local zAndLayers = table.mapi(mapInfo.zAndLayers, function(v,k,t)
		if v[2] ~= 3 then return v, #t+1 end
	end)
	--:reverse()

	local size = vec3i(mapWidth, mapHeight, 1)


	-- [[ output tilemap stuff
	if mapIndex < 2 then
		-- sized 256 x 256 x u8, points into the tileProps array
		local layoutptr = ffi.cast('uint8_t*', (assert.index(assert.index(layouts, 1), 'data')))
		-- sized 256 x u16, game.WorldTileProps, namely battleBG
		local tilePropsPtr = ffi.cast('uint16_t*', (assert.index(mapInfo, 'tilePropsData')))
		-- then tilePropsPtr[tileIndex].battleBg is 3 bits and is mapped to the 2-bits of terrain type as:
		--terrainForBg[bg] = {0, 1, 2, 1, 0, 3, veldt, WoR ocean}
		path('map'..mapIndex..'_layout.u8'):write(ffi.string(layoutptr, 256*256))
		path('map'..mapIndex..'_tileprops.u16'):write(ffi.string(tilePropsPtr, 256*2))
	end
	--]]


	local voxelmap
	local v = vector(Voxel, 3 + size:volume())
	ffi.cast('vec3i*', v.v)[0] = size
	for i=3,3+size:volume()-1 do
		v.v[i].intval = 0	-- init to zero blank solid tile, not to -1 clear tile.
	end
	voxelmap = BlobVoxelMap(v:dataToStr())

	local tileImg = Image(16, 16, 1, 'uint8_t'):clear()
	local sheetImg = Image(256, 256, 1, 'uint8_t'):clear()
	local uniqueTileCount = 1	-- leave the first tile blank
	local tileSheetIndexForSrcIndex = {}
	local tileSheetIndexForTileStr = {}

	for _,zAndLayer in ipairs(zAndLayers) do
		local zIndex, layerIndex = table.unpack(zAndLayer)

		-- map from layer & tilesheet (9 bits) to index in the new tile sheet (8 bits)
		-- 	... or maps to false if it's an empty/black/transparent tile
		local function getVoxelmapSheetTileIndex(tile16x16Index)
			local srcIndex = bit.bor(tile16x16Index, bit.lshift(layerIndex-1, 8))
			local result = tileSheetIndexForSrcIndex[srcIndex]
			if result ~= nil then
				return result
			end

			if mapIndex < 3 then
				if zIndex ~= 0 or layerIndex ~= 1 then
					tileSheetIndexForSrcIndex[srcIndex] = false
					return false
				end
				local worldInfo = game.worldInfos[mapIndex+1]	-- worldInfos is 1-based
				-- world maps
				game.layer1worlddrawtile16x16(
					tileImg,
					0, 0,
					tile16x16Index,
					worldInfo.tilesetdata,
					worldInfo.gfxdata
				)
			else
				-- non-animation:
				local gfxLayer3Data = mapInfo.gfxLayer3 and mapInfo.gfxLayer3.data
				local gfxLayer3Ofs = 0x40
				-- non-world maps
				game.layer1and2drawtile16x16(
					tileImg,
					0, 0,
					tile16x16Index,
					mapInfo.tilesetDatas[layerIndex],
					nil,--bit.lshift(1, zIndex),
					gfxDatas,
					nil,--gfxLayer3Data, 	-- should this be the default gfx-layer3-data, or should it be the layer3-animated data?
					nil--gfxLayer3Ofs
				)
			end

			-- if all the tiles are clear (... or black?)
			-- then flag this as transparent
			local isTileTransparent = true
			for i=0,tileImg.width*tileImg.height-1 do
				local color = mapInfo.palette[1+tileImg.buffer[i]]
				if (color[4] == nil or color[4] >= 128)
				-- [[ exclude black as well?
				and not (color[1] < 10 and color[2] < 10 and color[3] < 10)
				--]]
				then
					isTileTransparent = false
					break
				end
			end
			if isTileTransparent then
				result = false
				tileSheetIndexForSrcIndex[srcIndex] = result
				return result
			end

			-- see if we already have this identical tile but from somewhere else in the tile sheet
			local tileStr = tileImg:bufferToStr()
			result = tileSheetIndexForTileStr[tileStr]
			if result ~= nil then
				tileSheetIndexForSrcIndex[srcIndex] = result
				return result
			end

			-- then allocate a new tile in the dest tilesheet
			-- unless its the world map in which case just use the original coordinates
			sheetImg:pasteInto{
				image = tileImg,
				x = 16 * bit.band(uniqueTileCount, 0xf),
				y = 16 * bit.rshift(uniqueTileCount, 4),
			}
			local result = uniqueTileCount
			uniqueTileCount = uniqueTileCount + 1
			tileSheetIndexForSrcIndex[srcIndex] = result
			tileSheetIndexForTileStr[tileStr] = result
			return result
		end

		local layout = layouts[layerIndex]
		local layoutData = layout and layout.data
		if not layoutData then
			print('!!! WARNING !!! missing layoutData for map '..mapIndex)
		else
			local posx, posy = 0, 0
			if layerPos[layerIndex]
			-- if we have a position for the layer, but we're using parallax, then the position is going to be relative to the view
			--and map.parallax == 0
			then
				posx, posy = layerPos[layerIndex]:unpack()
			end

			local layoutptr = ffi.cast('uint8_t*', layoutData)
			local layerSize = layerSizes[layerIndex]

			for y=0,tonumber(size.y)-1 do	-- from bottom to top of 2D map, per-row (important for north-facing-stairs sake)
				for x=0,tonumber(size.x)-1 do
					local mapX = x
					local mapY = mapHeight-1 - y
					local srcX = (mapX - posx) % layerSize.x
					local srcY = (mapY - posy) % layerSize.y
					tile16x16Index = layoutptr[((srcX + layerSize.x * srcY) % #layoutData)]

					-- now if the tile16x16 is transparent then don't write it
					local tileIndex = getVoxelmapSheetTileIndex(tile16x16Index)
					local vox = voxelmap:getVoxelBlobPtr(x, y, 0)
					if tileIndex then
						vox.intval = 0	-- clear voxel properties
						vox.spriteIndex = tile44to55(tileIndex)
						vox.mesh3DIndex = 0		-- cube
						vox.orientation = 34	-- flip y
					end
				end
			end
		end
		path(prelimDir/('voxelmap'..voxelmapIndex..'.vox')):write(voxelmap:toBinStr())
	end

	if uniqueTileCount > 16*16 then
		print('!!! WARNING !!! generated tilesheet overflow ... needed '..uniqueTileCount..' tiles')
	end

	-- [=[
	sheetImg.palette = mapInfo.palette
	local sheetPath = prelimDir/('sheet'..nextSheetIndex..'.png')
	sheetImg:save(sheetPath)
	nextSheetIndex = nextSheetIndex + 1
	--[==[ don't run this again, its way too slow, instead just code the routein in here, or whtever the ff6.graphics has.
	-- now that it's saved, make a palette out of it
	local palettePath = prelimDir/('palette'..paletteFileIndex..'.png')
	assert(os.execute('../../extra-scripts/savepal.rua '..sheetPath:escape()..' '..palettePath:escape()))
	paletteFileIndex = paletteFileIndex + 1
	--]==]
	--]=]
	--[=[
	-- only save unique sheets
	-- but dif maps have dif used sheets so ... i'd have to reduce sheets across all maps
	-- .... nah bad idea
	local tilesheetIdent = table{map.tileset1, map.tileset2}:append(mapInfo.gfxIndexes):mapi(tostring):concat'_'
	local sheetIndex = sheetIndexes[tilesheetIdent]
	if not sheetIndex then
		sheetIndex = nextSheetIndex
		sheetIndexes[tilesheetIdent] = sheetIndex
		nextSheetIndex = nextSheetIndex + 1

		sheetImg.palette = mapInfo.palette
		sheetImg:save(prelimDir/('sheet'..sheetIndex..'.png'))
		nextSheetIndex = nextSheetIndex + 1
	end
	print('map '..mapIndex..' uses sheet '..sheetIndex)
	--]=]
	--[=[
	-- voxelmaps just get one 256x256
	-- so somehow I gotta cram two into one here...
	--local tilesetIndex = map['tileset'..layerIndex]
	local tilesetIndex = map.tileset1	-- 'tileset'..layerIndex

	-- cache identifier
	local tilesheetIdent = table{tilesetIndex}:append(mapInfo.gfxIndexes):mapi(tostring):concat'_'
	local sheetIndex = sheetIndexes[tilesheetIdent]
	if not sheetIndex then
		sheetIndex = nextSheetIndex
		sheetIndexes[tilesheetIdent] = sheetIndex
		nextSheetIndex = nextSheetIndex + 1

		local size = vec2d(16, 16)
		local img = Image(16 * size.x, 16 * size.y, 1, 'uint8_t'):clear()
		-- what is its format?
		local tile16x16 = 0
		local worldInfo = game.worldInfos[mapIndex+1]	-- worldInfos is 1-based
		for j=0,size.y-1 do
			local y = bit.lshift(j, 4)
			for i=0,size.x-1 do
				local x = bit.lshift(i, 4)

				if worldInfo then
					game.layer1worlddrawtile16x16(
						img, x, y,
						tile16x16,
						worldInfo.tilesetdata,	--game.tilesetDatas[layer],
									--game.mapTilesetCache[tilesetIndex].data,
						worldInfo.gfxdata	--gfxDatas[layer]
					)
				else
					game.layer1and2drawtile16x16(
						img, x, y,
						tile16x16,
						--map.tilesetDatas[layer]
						game.mapTilesetCache[tilesetIndex].data,
						nil,
						gfxDatas,
						nil -- mapInfo.gfxLayer3 and mapInfo.gfxLayer3.data
					)
				end

				tile16x16 = tile16x16 + 1
			end
		end
		img.palette = mapInfo.palette
		img:save(prelimDir/('sheet'..sheetIndex..'.png'))
	end
	print('map '..mapIndex..' uses sheet '..sheetIndex)
	--]=]

	voxelmapIndex = voxelmapIndex + 1
--	break
end
