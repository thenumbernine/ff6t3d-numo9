local vec3 = require 'vec.vec3'
local Stage = require 'stage'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local mapAuxInfo = require 'ff6.autogen-stage-aux'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local dataBlobIndexForName = require 'blobs'.dataBlobIndexForName

local baseSheetIndex = sheetBlobIndexForName['generated map sheet world 0']
local tilePropsDataBlobBaseIndex = dataBlobIndexForName!['generated world 0 tile props']


local AutogenStage = Stage:subclass()

AutogenStage.initData = |:, args|do
	-- vec3 to be voxelmap-stage-compat
	self.size = args!.size -> (|size| vec3(size![1], size![2], 0))
	local aux = mapAuxInfo![1+self!.originalIndex]
	self.aux = aux
	self.drawWrap = true -- args.drawWrap
	if #aux.zAndLayers == 0 then
		print('!!! WARNING !!! AutogenStage mapIndex='..tostring(self.originalIndex)..' has no layers, nothing will be drawn')
	end

	--[[ colorMaths used
	colorMath=1,
	colorMath=3,
	colorMath=4,	<- appears as layer 2 on bottom, layer 3 avgd, then layer 1 on top.  used by floating continent and south figaro cave turtle room
	colorMath=5,	<- appears sa layer 1 on bottom, layer 2 above, then layer 3 additive-blend on top
	colorMath=6,
	colorMath=7,
	colorMath=8,
	colorMath=12,
	colorMath=13,
	colorMath=14,
	colorMath=15,
	colorMath=17,
	--]]

	-- i still don't get this but I at least have figured out for certain specific main vs sub flags that certain blending should occur ...
	-- but for certain stages (floating island) it is equivalent to drawing layer 3 between layers 1 and 2
	-- i'm sure that'll change with subtract, and a general solution is ultimately needed
	-- ...
	-- so for colorMath #4 i.e. {cm=0000:0010b, main=0001:0011b, sub=0001:0111b, half=true}
	-- I'm just gonna re-insert layer-3 between layers 1 and 2
		-- color-math #4:
	if aux.colorMath
	and aux.colorMath.main == 19
	and aux.colorMath.sub == 23
	and aux.colorMath.cm == 2
		-- layer-3 priority: 2/0, 1/0, 2/1, 1/1, 3/0
	and aux.zAndLayers
	and #aux.zAndLayers == 5
	and aux.zAndLayers[1].layer == 2
	and aux.zAndLayers[1].z == 0
	and aux.zAndLayers[2].layer == 1
	and aux.zAndLayers[2].z == 0
	and #aux.layerTilemaps == 3
	then
		local layer3 = table.remove(aux.zAndLayers)
		table.insert(aux.zAndLayers, 2, layer3)
	end
end

--[[
all empty for now
accepts floats (vget casts to int)
bbox is int based tho so ...
--]]
AutogenStage.getBlock = |:,x,y,z| do
	z = math.floor(z)
	return z == -1 and 0 or 0xffffffff
end

AutogenStage.rotateVoxelsZ = || error'TODO AutogenStage.rotateVoxelsZ'
AutogenStage.rotateVoxelsX = || error'TODO AutogenStage.rotateVoxelsX'
AutogenStage.rotateVoxelsZ = || error'TODO AutogenStage.rotateVoxelsZ'

AutogenStage.voxeliter = || error'TODO AutogenStage.voxeliter'
AutogenStage.addLightsFor = ||do end

-- expects integers
AutogenStage.canStand=|:, x,y,z| do
	return z == -1
end
AutogenStage.getBlockSurfacePlane = |:, x, y, z| do
	if z < 0 then return 0, 0, 1, -.5 end
end
AutogenStage.getSurfaceZ=|:,x,y,z|do
	if z < 0 then return 0 end
end
AutogenStage.buildCanStands=|:|do
	local canStands = table()
	for j=0,self.size.y-1 do
		for i=0,self.size.x-1 do
			canStands:insert(vec3(i,j,-1))
		end
	end
	trace('got', #canStands, 'canStands')
	assert.gt(#canStands, 0, "TODO nowhere to stand, it'll crash")
	return canStands
end

-- [[ relatively flat
AutogenStage.zOffset = -.3	-- any higher and it hides the debug tiles ... lowered to -.3 for falling-off-airship fight-with-airforce battle
AutogenStage.zScale = 1/16
--]]
--[[ some depth effect
-- ... any smaller than 1/4 and the billboard npc sprites poke through the ceiling.
-- ... any larger and the parallel becomes obnoxious
-- nah it hides some npcs sometimes, like in cave to sealed gate
AutogenStage.zOffset = -1/4
AutogenStage.zScale = 1/4
--]]
AutogenStage.draw = |:, client|do
	local aux = self.aux
	if #aux.zAndLayers == 0 then return end
	poke(ramaddr'cullFace', 0)

	local t = time()

	--[[ use fixed palette per map
	poke(ramaddr'paletteBlobIndex', self.palette)
	-- bits 10-12 of tilemapIndexOffset
	-- will map to bits 5-7 of paletteOffset
	local tilemapIndexOffset = self.paletteOffset << 5
	--]]
	-- [[ use the map-dynamic palette
	poke(ramaddr'paletteBlobIndex', paletteBlobIndexForName.map_dynamic)
	--]]

	-- [[ for layer 3? or for animated layers, which layer 3 is very often?
	-- bake this into build/stages eventually
	local paletteAnimBlobIndex, paletteAnimOffset = paletteBlobIndexForName.map_dynamic, 0
	if aux.paletteAnimation then
		local paletteAnimIndex = (aux.paletteAnimation or 0) << 7
		paletteAnimBlobIndex = paletteBlobIndexForName!['generated maps #0'] + (paletteAnimIndex >> 8)
		paletteAnimOffset = paletteAnimIndex & 0xff
	end
	--]]

	local view = client.view
	local vx, vy = view.center.x, view.center.y
	local sizex, sizey = self.size.x, self.size.y

	local mindx, mindy = 0, 0
	local tbasex, tbasey = 0, 0
	if self.drawWrap then
		mindx, mindy = -1, -1
		tbasex = math.round(vx / sizex)
		tbasey = math.round(vy / sizey)
	end

	-- TODO only wrap for some stages ... world, serpent trench, lete river, leaving figaro castle on chocobo, etc

	local cm = aux.colorMath
	local cmblend = cm and (
		(cm.half and 1 or 0)
		| (cm.subtract and 2 or 0)
	)

	for i,zAndLayer in ipairs(aux.zAndLayers) do
		local layer = zAndLayer.layer
		local tilemapInfo = aux.layerTilemaps[layer]
		if tilemapInfo then
			local tilemapIndexOffset = 0
			if layer == 3 then
				poke(ramaddr'HD2DFlags', 1)
				poke(ramaddr'paletteBlobIndex', paletteAnimBlobIndex)
				tilemapIndexOffset = paletteAnimOffset
			end

			if layer == 3 then --0 ~= cm.layer & (1 << (layer-1)) then
				blend(cmblend)
			else
				blend(-1)
				poke(ramaddr'HD2DFlags', HD2DFlags)
			end

			local tx, ty = tbasex, tbasey
			if layer > 1 then
				local scroll = aux.scroll
				local layerscroll = scroll and scroll[layer-1]
				if layerscroll then
					local vel, parallax = layerscroll.vel, layerscroll.parallax
					local scrollx = vel[1] * t + (parallax[1] / 16 - 1) * client.view.center.x
					local scrolly = vel[2] * t + (parallax[2] / 16 - 1) * client.view.center.y
					tx += (((scrollx / sizex) + .5) % 1) - .5
					ty += (((scrolly / sizey) + .5) % 1) - .5
				end
			end

			local sheetIndex = zAndLayer.sheetOffset + baseSheetIndex
			for dy=mindx,0 do
				for dx=mindy,0 do
					matpush()
					mattrans(
						(tx + dx) * sizex,
						(ty + dy + 1) * sizey,
						self.zOffset + (i-1) * self.zScale
					)
					matscale(1/16, -1/16, 1/16)

					tilemap(
						tilemapInfo.tilemapOfsX,	-- tileX
						tilemapInfo.tilemapOfsY,	-- tileY
						sizex, sizey,						-- tilesWide, tilesHigh
						0, 0,						-- screenX, screenY
						tilemapIndexOffset,			-- tilemapIndexOffset
						true,						-- draw16x16Sprites
						sheetIndex,					-- sheetIndex
						tilemapInfo.tilemap			-- tilemapIndex
					)

					matpop()
				end
			end
			if layer == 3 then
				poke(ramaddr'paletteBlobIndex', paletteBlobIndexForName.map_dynamic)
			end
		end
	end

	blend(-1)
	poke(ramaddr'HD2DFlags', HD2DFlags)
	poke(ramaddr'cullFace', useCullFace)
	poke(ramaddr'paletteBlobIndex', 0)
end

AutogenStage.onClientExitBorder = |:,ent|do
	-- only remap world map edges?
	if self.originalIndex < 3 then
		local x,y,z = ent.pos:unpack()
		x %= self.size.x
		y %= self.size.y
		ent:setPosv(x,y,z)
		if ent.army then
			for _,e in ipairs(ent.army.ents) do
				if e then
					e.followFirst = 0
					e.followLast = 0
				end
			end
		end
	end
end

-- expects integers
-- returns for the world x,y
AutogenStage.getTileProps = |:, layer, x, y|do
	if x < 0 or x >= self.size.x
	or y < 0 or y >= self.size.y
	then return end

	local aux = self!.aux
	if not aux.tilePropsDataRelIndex then return end	-- serpent trench doesn't have
	local tilePropsDataBlobIndex = aux.tilePropsDataRelIndex + tilePropsDataBlobBaseIndex
--assert.eq(bloblen('data', tilePropsDataBlobIndex), 512)
	local layerInfo = aux.layerTilemaps[layer]
	if not layerInfo then return end

	local tx = x  + layerInfo.tilemapOfsX
	-- TODO ever need to wrap?
	local ty = self.size.y - 1 - y + layerInfo.tilemapOfsY
	local tile55 = tget(layerInfo.tilemap, tx, ty)
	local tileIndex = ((tile55 >> 1) & 0xf) | ((tile55 >> 2) & 0xf0)
	local tilePropsBlobAddr = blobaddr('data', tilePropsDataBlobIndex)
	return peekw(tilePropsBlobAddr + (tileIndex << 1))
end

-- expects integers
AutogenStage.canWanderOnto = |:, e, x, y, z|do
	if x < 0 or x >= self.size.x
	or y < 0 or y >= self.size.y
	then return false end

	if not self.originalIndex then
		if not self:canStand(x, y, z) then return false end
	else
		if self.originalIndex > 3 then	 -- world maps have dif flags
			-- instead of canStand (used for battle placement)
			-- use the npc wander flag of the tilemap
			-- ... which layer is the npc on?

			local tileProps = self:getTileProps(1, x, y)
			if tileProps then
				if tileProps == 0xfff7 then return false end	-- impassible
				if tileProps ~= 7 then	-- thru-tile
					local passableNPC = 0 ~= 0x8000 & tileProps
--print('passable at', x, y, ('0x%04x'):format(tileProps), passableNPC)
					if not passableNPC then return false end
				end
			end
		end
	end

	-- and no solid ents at the position to block you
	return not self:hasBlockingEntAtStandPos(e, x, y, z)
end

return AutogenStage
