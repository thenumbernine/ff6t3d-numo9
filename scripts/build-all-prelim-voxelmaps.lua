#!/usr/bin/env luajit
--[[
this is gonna spit out prelim voxelmaps of every single stage in ff6
maybe i'll incorporate flood-fill and passability to restrict tile dimensions...
--]]
local ffi = require 'ffi'
local path = require 'ext.path'
local table = require 'ext.table'
local range = require 'ext.range'

-- load ROM relative to exec path
local infn = assert(..., "expected ROM filename")
local game = require 'ff6'((assert(path(infn):read())))

-- then chdir to the script's location
path(arg[0]):getdir():cd()

for _,mapIndex in ipairs(range(0,game.countof(game.maps)-1)) do
	-- now 1) we need to reduce from 512 to 256 tiles, so count them up
	-- and 2) output a voxelmap per FF6 map, and maybe trim them down to traversable region
	local map = game.getMap(mapIndex)
	local layerSizes = map.layerSizes
	local layerPos = map.layerPos
	local layouts = map.layouts

	local mapWidth, mapHeight = layerSizes[1].x, layerSizes[1].y

	print('map', mapIndex)
	-- hist per layer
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
					--and map.parallax == 0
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
end
