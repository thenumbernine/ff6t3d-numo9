local vec3 = require 'vec.vec3'
local Stage = require 'stage'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local mapAuxInfo = require 'ff6.autogen-stage-aux'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName

local baseSheetIndex = sheetBlobIndexForName['generated map sheet world 0']


local AutogenStage = Stage:subclass()

AutogenStage.initData = |:, args|do
	-- vec3 to be voxelmap-stage-compat
	self.size = args!.size -> (|size| vec3(size![1], size![2], 0))
	self.aux = mapAuxInfo![1+self!.originalIndex]
	self.drawWrap = args.drawWrap
	if #self.aux.zAndLayers == 0 then
		print('!!! WARNING !!! AutogenStage mapIndex='..tostring(self.originalIndex)..' has no layers, nothing will be drawn')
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
	local sx, sy = self.size.x, self.size.y

	local mindx, mindy = 0, 0
	local tx, ty = 0, 0
	if self.drawWrap then
		mindx, mindy = -1, -1
		tx = math.round(vx / sx)
		ty = math.round(vy / sy)
	end

	-- TODO only wrap for some stages ... world, serpent trench, lete river, leaving figaro castle on chocobo, etc

	local cm = aux.colorMath
	local cmblend = cm and (
		(cm.half and 1 or 0)
		| (cm.subtract and 2 or 0)
	)

	-- i still don't get this but I at least have figured out for certain specific main vs sub flags that certain blending should occur ...
	-- but for certain stages (floating island) it is equivalent to drawing layer 3 between layers 1 and 2
	-- i'm sure that'll change with subtract, and a general solution is ultimately needed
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
			local sheetIndex = zAndLayer.sheetOffset + baseSheetIndex
			for dy=mindx,0 do
				for dx=mindy,0 do
					matpush()
					mattrans(
						(tx + dx) * sx,
						(ty + dy + 1) * sy,
						self.zOffset + (i-1) * self.zScale
					)
					matscale(1/16, -1/16, 1/16)

					tilemap(
						tilemapInfo.tilemapOfsX,	-- tileX
						tilemapInfo.tilemapOfsY,	-- tileY
						sx, sy,						-- tilesWide, tilesHigh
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

return AutogenStage
