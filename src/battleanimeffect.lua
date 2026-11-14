local class = require 'ext.class'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local battleAnimEnv = require 'ff6.battleanim-env'

local battleAnimPalBaseIndex = paletteBlobIndexForName!['Battle Animations #1']
local battleAnimEffectSheetBaseIndex = sheetBlobIndexForName!.BattleAnimEffect0


local BattleAnimFrame = class()

BattleAnimFrame.draw = |:, paletteOffset, paletteBlobIndex|do
	local pushpal = peek(ramaddr'paletteBlobIndex')
	poke(ramaddr'paletteBlobIndex', paletteBlobIndex)

	spr(
		self.spriteIndex,	-- spriteIndex
		self.scx,			-- screen x
		self.scy,			-- screen y
		self.sx,			-- width in tiles
		self.sy,			-- height in tiles
		self.orient2D,		-- orientation 2D
		1,					-- scale x
		1,					-- scale y
		paletteOffset		-- palette offset
	)

	poke(ramaddr'paletteBlobIndex', pushpal)
end


local orientation2DForFlip = {
	[0] = 0,
	[1] = 1,
	[2] = 5,
	[3] = 4,
}

local BattleAnimEffect = class()

BattleAnimEffect.numThreads = 1

BattleAnimEffect.init = |:, args|do
	self.index = args.index
	self.width = args.width or 0
	self.height = args.height or 0
	self.numFrames = args.numFrames		-- only necessary for noScript
	self.frames = args.frames			-- only necessary for noScript
	self.numThreads = args.numThreads
	self.script = args!.script

	if self.frames then
		for _,frame in pairs(self.frames) do
			setmetatable(frame, BattleAnimFrame)
			frame.spriteIndex = frame.shx
				| (frame.shy << 5)
				| ((frame.atlasOfs + battleAnimEffectSheetBaseIndex) << 10)
			frame.orient2D = orientation2DForFlip[frame.flip]
			frame.flip = nil
		end
	end
end

BattleAnimEffect.draw = |:, frameIndex, ...|do
	if not self.frames then return end
	local frameInfo = self.frames[frameIndex]
	if not frameInfo then return end
	frameInfo:draw(...)
end


-- doesn't block, just returns threads.
BattleAnimEffect.run = |:,
	noScript, palette, layer,
	client, ent, target, isHit
|do
	local cb = self!.script
	if noScript then
		-- sometimes there will still be a script that has the iniital setSpeedAndAlign
		local initBattleAnimFunc = cb
		cb = ||do
			local env = setmetatable({}, {__index=battleAnimEnv})
			setfenv(1, env)
			if initBattleAnimFunc then
				initBattleAnimFunc()
			end
			for i=0,self.numFrames-1 do
				showFrame(i)
			end
		end
	end

	if not cb then
print('!!! WARNING !!! missing BattleAnimEffect['..tostring(self.index)..']')
		return
	end

assert.le(0, palette, 'palette')
	local paletteIndex = palette << 3
	local paletteOffset = paletteIndex & 0xff
	local paletteBlobIndex = (paletteIndex >> 8) + battleAnimPalBaseIndex

	local ths = table()
	local numThreads = noScript and 1 or self.numThreads
	for threadIndex=0,numThreads-1 do
--print('creaeting thread', threadIndex)
		local th = coroutine.create(cb)
--print('inserting')
		ths:insert(th)
--print('creating ctx')
		battleAnimEnv.contextPerThread[th] = {
			-- BattleAnimEffect extrinsic
			client = client,
			numThreads = numThreads,
			frameIndexOffset = 0,	-- anim_loop offsets this, then showFrame() adds this to the index
			effect = self,
			paletteOffset = paletteOffset,
			paletteBlobIndex = paletteBlobIndex,
			layer = layer,
			pos2DX = 0,	-- set by move()
			pos2DY = 0,
			pos3DX = target.pos.x,
			pos3DY = target.pos.y,
			pos3DZ = target.pos.z,
			-- vector ... 2D or 3D?
			from3DX = 0,
			from3DY = 0,
			from3DZ = 0,
			to3DX = 0,
			to3DY = 0,
			to3DZ = 0,
			moveDist = 0,
			-- BattleAnimEffect intrinsic
			colorMath = 0,

			-- TODO get rid of one of these...
			target = target,
			attacker = ent,
			-- oh wait is this the animated sprite itself?
			ent = ent,
			isHit = isHit,

			threadIndex = threadIndex,
			attackerIndex = 0,
			targetIndex = 0,
			battleTypeIndex = 0,	--0==normal, 1==backOrSide34, 2==pincerOrSide12
			swdtechHitIndex = 0,
			-- sometimes setSpeedAndAlign doesn't come first...
			imageAlignment = 0,
			animSpeed = 0,
		}
		-- call setSpeedAndAlign...
		local success, msg = coroutine.resume(th)
		if not success then
			print('BattleAnimEffect.run index='..tostring(self.index)..' failed: '..tostring(msg))
			print(traceback(th))
			return
		end
--print('adding to client.drawThreads')
		client.drawThreads.threads:insert(th)
		--]]
	end
	return ths
end

return BattleAnimEffect
