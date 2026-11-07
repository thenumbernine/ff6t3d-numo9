--[[
ff6/battleAnims[]
everything8215/ff6/src/data/attack_anim_prop.asm:
--]]
--battleAnim is used by spells, items, throw, skills, etc
local class = require 'ext.class'
local range = require 'ext.range'
local join = require 'util'.join
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local dataBlobIndexForName = require 'blobs'.dataBlobIndexForName
local battleAnimEnv = require 'ff6.battleanim-env'
local battleAnimFuncs = require 'ff6.battleanim-script'


local battleAnimGraphicsSets2bppBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimGraphicsSets2bpp)	-- 2[0x20][0xb0]
local battleAnimGraphicsSets3bppBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimGraphicsSets3bpp)	-- 2[0x20][0x180]

local battleAnimFrame16x16TilesBlobSize = blobsize('data', dataBlobIndexForName.battleAnimFrame16x16Tiles)
local battleAnimFrame16x16TileBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimFrame16x16Tiles)	-- 2[0x74cb]

local battleAnimScriptOffsetsBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimScriptOffsets)	-- 2[0x294], 1:1 with battleAnimEffects[]
local battleAnimScriptsBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimScripts)			-- [0x7ff4] offset into by battleAnimScriptOffsets

local numBattleAnimPalettes = 0xf0

		-- 16x16 info in 8x8 partitions
local battleAnimGraphicSetBaseAddrPerBpp = {
	[2] = battleAnimGraphicsSets2bppBlobAddr,
	[3] = battleAnimGraphicsSets3bppBlobAddr,
}


local battleAnimEffectSize = 6
local numBattleAnimEffects = 0x28a
local battleAnimEffectBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimEffects)	-- 6[0x28a]
assert.eq(battleAnimEffectSize * numBattleAnimEffects, blobsize('data', dataBlobIndexForName.battleAnimEffects), 'battleAnimEffectBlobSize')

-- the size is 2, its a uint16, meh im not saving that
local numBattleAnimFrame16x16TileOffsetBlobAddr = 0x1062
local battleAnimFrame16x16TileOffsetBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimFrame16x16TileOffsets)	-- 2[0x1062]
local battleAnimFrame16x16TileOffsetBlobSize = blobsize('data', dataBlobIndexForName.battleAnimFrame16x16TileOffsets)
assert.eq(2 * numBattleAnimFrame16x16TileOffsetBlobAddr, battleAnimFrame16x16TileOffsetBlobSize, 'battleAnimFrame16x16TileOffsetBlobSize')

-- 0-based, doesn't include the palette or wait info, that is in the battleAnims[] and their .effect[]s
local battleAnimEffects = range(0,numBattleAnimEffects-1):mapi(|effectIndex|do
	local effectAddr = battleAnimEffectBlobAddr + battleAnimEffectSize * effectIndex

	local effectFrameIndexBase = peekw(effectAddr + 2)
	assert.le(0, effectFrameIndexBase, 'effectFrameIndexBase')
	assert.lt(effectFrameIndexBase, numBattleAnimFrame16x16TileOffsetBlobAddr, 'effectFrameIndexBase')
	local frame16x16TileOffsetAddr = battleAnimFrame16x16TileOffsetBlobAddr + (effectFrameIndexBase << 1)

	local graphicSetIndex = peek(effectAddr + 1) | ((peek(effectAddr) & 0x40) << 2)
	local numFrames = peek(effectAddr) & 0x3f
	local bpp = (peek(effectAddr) & 0x80) ~= 0 and 2 or 3
	local sheetBlobBaseIndex = bpp == 2
		and sheetBlobIndexForName!['Battle Animations #1']
		or sheetBlobIndexForName!['Battle Animations #3']
	local width = peek(effectAddr + 4)
	local height = peek(effectAddr + 5)

	-- depends on graphicSetIndex and bpp
	local graphicSetAddr = battleAnimGraphicSetBaseAddrPerBpp[bpp] + (graphicSetIndex * 0x40)	-- each 8x8 tile info is 2 bytes, there are 0x20 per graphicSet

	local scriptOffset = peekw(battleAnimScriptOffsetsBlobAddr + (effectIndex<<1))
	-- offset to add to battleAnimScriptsBlobAddr to find ...
	-- ... first two bytes are speed and alignment
	-- ... rest is the effect script.
	local scriptAddr = battleAnimScriptsBlobAddr + scriptOffset
	local speedAndAlignment = peekw(scriptAddr)
	-- low nibble not used:
	local animSpeed = 1 + (0xf & (speedAndAlignment >> 4))
	-- low nibble not used:
	local imageAlignment = 0xf & (speedAndAlignment >> 12)
	scriptAddr += 2

	return {
		numFrames = numFrames,
		bpp = bpp,
		sheetBlobBaseIndex = sheetBlobBaseIndex,	-- derived from bpp
		graphicSetIndex = graphicSetIndex,
		width = width,
		height = height,

		-- derived from the 'effectFrameIndexBase' field
		frame16x16TileOffsetAddr = frame16x16TileOffsetAddr,

		graphicSetAddr = graphicSetAddr,

		animSpeed = animSpeed,
		imageAlignment = imageAlignment,
		scriptAddr = scriptAddr,
	}, effectIndex
end)


-- alright now for battle animations and stuff
-- maybe this goes in its own file, idk

local BattleAnimEffect = class()

BattleAnimEffect.init = table.union

BattleAnimEffect.draw = |animeffect, frameIndex|do
	local effect = animeffect.effect

	-- if we frame past the end just return false
	if frameIndex < 0 or frameIndex >= effect.numFrames then return false end

	local paletteOffset = animeffect.paletteOffset
	local paletteBlobIndex = animeffect.paletteBlobIndex
	local pushpal = peek(ramaddr'paletteBlobIndex')
	poke(ramaddr'paletteBlobIndex', paletteBlobIndex)

	-- addrs are relative to 0x110000
	-- but they only exist in blob 0x110141
	-- so all I did was copy blob 0x110141
	-- so re-offset them from 0x110000 to 0x110141
	-- + 0x110000 - 0x110141
	local animFrame16x16TileOffset = peekw(effect.frame16x16TileOffsetAddr + (frameIndex << 1)) - 0x141
	assert.le(0, animFrame16x16TileOffset, 'animFrame16x16TileOffset')
	assert.lt(animFrame16x16TileOffset, battleAnimFrame16x16TilesBlobSize, 'animFrame16x16TileOffset')
	local frame16x16TilesAddr = battleAnimFrame16x16TileBlobAddr + animFrame16x16TileOffset

	local lastTileOrder
	for frameTile16x16Index=0,math.huge-1 do
		local battleAnim16x16Tile = peekw(frame16x16TilesAddr + (frameTile16x16Index << 1))
		local y = 0xf & battleAnim16x16Tile
		local x = 0xf & (battleAnim16x16Tile >> 4)
		local tile16 = 0x3f & (battleAnim16x16Tile >> 8)
		local hflip16 = 0 ~= 0x4000 & battleAnim16x16Tile
		local vflip16 = 0 ~= 0x8000 & battleAnim16x16Tile
		-- is an oob tile16 an end as well?
		if x >= effect.width then break end
		if y >= effect.height then break end
		local tileOrder = x + effect.width * y
		if lastTileOrder and lastTileOrder >= tileOrder then break end
		lastTileOrder = tileOrder

		for yofs=0,1 do
			for xofs=0,1 do
				local graphicSetTile = peekw(
					effect.graphicSetAddr + ((
						-- bit 0 is xofs
						xofs
						-- bits 123 is tile16 bits 012
						| ((tile16 & 7) << 1)
						-- bit 4 is yofs
						| (yofs << 4)
						-- bits 567 is tile16 bits 345
						| (
							-- .tile16 is 6 bits, so truncate 3 lower bits <-> & 0x38
							(tile16 & 0x38) << 2
						)
					) << 1)
				)
				local tile8 = 0x3fff & graphicSetTile
				local hflip8 = 0 ~= 0x4000 & graphicSetTile
				local xformxofs = xofs
				if hflip16 then
					hflip8 = not hflip8
					xformxofs = 1 - xformxofs
				end
				local vflip8 = 0 ~= 0x8000 & graphicSetTile
				local xformyofs = yofs
				if vflip16 then
					vflip8 = not vflip8
					xformyofs = 1 - xformyofs
				end

				local spriteIndex = tile8 & 0x3ff
				local sheetIndex = (tile8 >> 10) + effect.sheetBlobBaseIndex

				-- now finally draw the sprite
				spr(
					spriteIndex | (sheetIndex << 10),
					((x << 1) | xformxofs) << 3,	-- screen x
					((y << 1) | xformyofs) << 3,	-- screen y
					1,						-- width in tiles
					1,						-- height in tiles
					(hflip8 and 1 or 0) ~ (vflip8 and 5 or 0),	-- orientation2d
					1,						-- scale x
					1,						-- scale y
					paletteOffset,			-- palette offset
					nil,					-- transparency index
					nil,					-- sprite bit (TODO?)
					nil						-- sprite mask (TODO?)
				)
			end
		end
	end
	poke(ramaddr'paletteBlobIndex', pushpal)

	return true
end


local battleAnimSize = 0xe
local numBattleAnims = 0x1bc
assert.eq(battleAnimSize * numBattleAnims, blobsize('data', dataBlobIndexForName.battleAnims), 'battleAnimBlobSize')
local battleAnimBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnims)	-- 0x1e[0x1bc] ... from game.battleAnims at addr $107fb2 (everything8215/ff6/src/data/attack_anim_prop.asm)

local BattleAnim = class()
BattleAnim.init = table.union

--local tprint=|...| print(coroutine.running(), ...)

BattleAnim.run = |:, client, ent|do
--tprint('animeffect begin')
	local ctxs = battleAnimEnv.contextPerThread
	local ths = table()
	for effectNo=0,2 do
		local animeffect = self.effects[effectNo]
--tprint('animeffect', animeffect, 'effectNo', effectNo)
		if animeffect then
			local effectIndex = animeffect.effectIndex
--tprint('effectIndex', effectIndex)
--tprint('effect', animeffect.effect)
--tprint('noScript', animeffect.noScript)
--tprint('paletteBlobIndex', animeffect.paletteBlobIndex)
--tprint('paletteOffset', animeffect.paletteOffset)
			local numThreads = battleAnimEnv.numThreadsForAnim[effectIndex] or 1
--tprint('numThreads', numThreads)
			local battleAnimFunc = battleAnimFuncs[effectIndex]
			if not battleAnimFunc then
--tprint('!!! WARNING !!! missing BattleAnimEffect['..effectIndex..']')
			else
				--[=[
				if animeffect.noScript then
-- alot of them are assigned here, always for noScript flag?
-- all that one does is set anim speed and endScript
-- nope...
-- there's variations in the func even when the high bit is set
--assert.eq(battleAnimFunc, battleAnimFuncs[153])
					battleAnimFunc = ||do
						local env = setmetatable({}, {__index=battleAnimEnv})
						setfenv(1, env)
						for i=0,numFrames-1 do
							showFrame(i)
						end
					end
				end
				--]=]
				for threadIndex=0,numThreads-1 do
--tprint('creaeting thread', threadIndex)
					local th = coroutine.create(||do
--tprint('anim effect#', effectNo, 'BattleAnimEffect', effectIndex, 'thread', threadIndex, 'begin')
						battleAnimFunc()
--tprint('anim effect#', effectNo, 'BattleAnimEffect', effectIndex, 'thread', threadIndex, 'done')
					end)
--tprint('inserting')
					ths:insert(th)
--tprint('creating ctx')
					ctxs[th] = {
						-- BattleAnimEffect extrinsic
						client = client,
						ent = ent,
						numThreads = numThreads,
						frameIndexOffset = 0,	-- anim_loop offsets this, then showFrame() adds this to the index
						animeffect = animeffect,
						billboardXOfs = 0,	-- set by move()
						-- BattleAnimEffect intrinsic
						currentEnt = nil,
						threadIndex = threadIndex,
						attackerIndex = 0,
						targetIndex = 0,
						battleTypeIndex = 0,	--0==normal, 1==backOrSide34, 2==pincerOrSide12
						swdtechHitIndex = 0,
					}
--tprint('adding to client.drawThreads')
					client.drawThreads.threads:insert(th)
					--]]
				end
			end
		end
	end
	-- this should block and wait until the thread is done ...
--tprint('joining')
	join(ths:unpack())
--tprint('clearing ctxs')
	for _,th in ipairs(ths) do
		ctxs[th] = nil
	end
--tprint('animeffect done')
end

--[[
0-based, global scope
wait ... if battleAnims is 0..443 ... but spells is 0..255 ...
why are there 188 extra animations?
(everything8215/src/btlgfx/attack_anim_script.asm has up to 0x289 == 649
and ff6lib has up to battleAnimScript[649]
but 'scripts' and 'sets' are different, right?
there's 444 sets (everything8215 has 406, rest are proly empty) which are sets of 3 sprite animation sequences
there's 660 scripts (everything8215 has 650, rest are proly empty)
what indexes into what?
I would think 'script' references 'set', but I don't see it, so maybe the action has to reference both?

0x107fb2 battleAnims[406]
.uint16_t effect[3]
	- effect points into 0x14d000 battleAnimEffects[650]
		has animation frames
	- effect points into 0x11ead8 battleAnimScriptOffsets[660]
		- offsets into 0x100000 battleAnimScriptData[]
			- has the script of what to play for this effect
--]]
local battleAnims = range(0,numBattleAnims-1):mapi(|animIndex|do
	local animAddr = battleAnimBlobAddr + battleAnimSize * animIndex
	local battleAnim = BattleAnim{
		sound = peek(animAddr + 9),
		--initScript = peek(animAddr + 0xa),
		--extraScriptOfs = peekw(animAddr + 0xb),
		wait = peek(animAddr + 0xd),
		effects = range(0,2):mapi(|effectNo| do
			local effectIndex = peekw(animAddr + (effectNo << 1))
			if effectIndex == 0xffff then return end
			local noScript = 0 ~= effectIndex & 0x8000
			-- wait if we dont run script then how do we play it back?
			effectIndex &= 0x7fff

			local palette = peek(animAddr + 6 + effectNo)	-- palette * 8 = color offset into sheets 14-21
			if palette == 0xff then palette = 0 end	-- so TODO idk what to do with this palette
assert.le(0, palette, 'palette')
assert.lt(palette, numBattleAnimPalettes, 'palette')
			local paletteIndex = palette << 3
			local paletteOffset = paletteIndex & 0xff
			local paletteBlobIndex = (paletteIndex >> 8)
				+ paletteBlobIndexForName!['Battle Animations #1']

			return BattleAnimEffect{
				effectNo = effectNo,		-- 0-2
				effectIndex = effectIndex,	-- 0-404 or so
				noScript = true,
				effect = battleAnimEffects![effectIndex],	-- animeffect.effect always exists
				paletteBlobIndex = paletteBlobIndex,	-- palette index in the cart file
				paletteOffset = paletteOffset,			-- palette offset in the palette blob in the cart file
			}, effectNo
		end),
	}

	-- reference parent
	for _,effect in pairs(battleAnim.effects) do
		effect.battleAnim = battleAnim
	end

	return battleAnim, animIndex
end):setmetatable(nil)

return battleAnims
