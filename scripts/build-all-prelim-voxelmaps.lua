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
local sheetIndexes = {}
for mapIndex=0,game.countof(game.maps)-1 do
	-- now 1) we need to reduce from 512 to 256 tiles, so count them up
	-- and 2) output a voxelmap per FF6 map, and maybe trim them down to traversable region
	local mapInfo = game.getMap(mapIndex)
	local map = mapInfo.map
	local layerSizes = mapInfo.layerSizes
	local layerPos = mapInfo.layerPos
	local layouts = mapInfo.layouts

	local gfxDatas = mapInfo.gfxIndexes:mapi(function(i)
		local gfx = game.getMapTileGraphics(i)
		if not gfx then return end
		return gfx.data
	end)

	local mapWidth, mapHeight = layerSizes[1].x, layerSizes[1].y

	print('map', mapIndex)
	-- hist per layer
	--[[
	local hists = {}
	for layerIndex=1,2 do
		local hist = {}
		for y=0,mapHeight-1 do
			for x=0,mapWidth-1 do
				local layout = layouts[layerIndex]
				local layoutData = layout and layout.data
				if layoutData then
					local posx, posy = 0, 0
					if layerPos[layerIndex]
					-- if we have a position for the layer, but we're using parallax, then the position is going to be relative to the view
					--and mapInfo.parallax == 0
					then
						posx, posy = layerPos[layerIndex]:unpack()
					end

					local layoutptr = ffi.cast('uint8_t*', layoutData)
					local layerSize = layerSizes[layerIndex]
					local srcX = (x - posx) % layerSize.x
					local srcY = (y - posy) % layerSize.y
					local tile16x16Index = layoutptr[((srcX + layerSize.x * srcY) % #layoutData)]
					hist[tile16x16Index] = (hist[tile16x16Index] or 0) + 1
					-- record histogram of tile16x16's per each layer (since they use different sheets)

					-- next time through map this tile16x16Index to our known used ones
				end
			end
		end
		print('', 'layer', layerIndex, 'unique tiles used', #table.keys(hist)) --'hist', require 'ext.tolua'(hist, {indent=false}))
		hists[layerIndex] = hist
	end
	print('', 'total unique keys', #table.keys(hists[1]) + #table.keys(hists[2]))
	print('', 'total overlapping keys', #table(table.unpack(hists)):keys())
	--]]
	--[[
	hmm, each layer has a sepate tilesheetIndex ... and the {tilesheet[layer], gfx1, gfx2, gfx3, gfx4} tuple is what determines the tiles to be drawn ...
	so snes ff6 has 2 x 256x256 sheets ... but mine just has 1 x 256x256 ...
	hmm so should I even bother make a histogram, or nah?
	I'll just output layer1 and go from there
	--]]

	-- remove layer-3's ... right?
	local zAndLayers = table.mapi(mapInfo.zAndLayers, function(v,k,t)
		if v[2] ~= 3 then return v, #t+1 end
	end)
	--:reverse()

	local size = vec3i(mapWidth, mapHeight, #zAndLayers)
	local voxelmap
	local v = vector(Voxel, 3 + size:volume())
	ffi.cast('vec3i*', v.v)[0] = size
	for i=3,3+size:volume()-1 do
		v.v[i].intval = 0xffffffff
	end
	voxelmap = BlobVoxelMap(v:dataToStr())

	local tileImg = Image(16, 16, 1, 'uint8_t')
	local sheetImg = Image(256, 256, 1, 'uint8_t')
	local uniqueTileCount = 0
	local tileSheetIndexForSrcIndex = {}
	local tileSheetIndexForTileStr = {}

	for z=0,tonumber(size.z)-1 do
		local zIndex, layerIndex = table.unpack(zAndLayers[z+1])

		-- map from layer & tilesheet (9 bits) to index in the new tile sheet (8 bits)
		-- 	... or maps to false if it's an empty/black/transparent tile
		local function getVoxelmapSheetTileIndex(tile16x16Index)
			local srcIndex = bit.bor(tile16x16Index, bit.lshift(layerIndex-1, 8))
			local result = tileSheetIndexForSrcIndex[srcIndex]
			if result ~= nil then return result end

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
				-- non-world maps
				game.layer1and2drawtile16x16(
					tileImg,
					0, 0,
					tile16x16Index,
					mapInfo.tilesetDatas[layerIndex],
					bit.lshift(1, zIndex),
					gfxDatas,
					nil, --gfxLayer3Data, 	-- should this be the default gfx-layer3-data, or should it be the layer3-animated data?
					nil --gfxLayer3Ofs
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
				tileSheetIndexForSrcIndex[srcIndex] = false
				return false
			end

			local tileStr = tileImg:bufferToStr()
			result = tileSheetIndexForTileStr[tileStr]
			if result ~= nil then return result end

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
					if tileIndex then
						local vox = voxelmap:getVoxelBlobPtr(x, y, z)
						vox.intval = 0
						vox.spriteIndex = tile44to55(tile16x16Index)		--TODO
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
	sheetImg:save(prelimDir/('sheet'..nextSheetIndex..'.png'))
	nextSheetIndex = nextSheetIndex + 1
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
