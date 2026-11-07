--[[
ff6/battleAnims[]
everything8215/ff6/src/data/attack_anim_prop.asm:

🔴Fire		0: check
🔴Ice		1: check
🔴Bolt		2: check
🔴Poison	3: check
🔴Drain		4: TODO
🔴Fire 2	5: ... playing effectNo 0 #194 twice instead of 0 #194 then 1 #195...
🔴Ice 2		6:
🔴Bolt 2	7:
🔴Bio		8:
🔴Fire 3	9:
🔴Ice 3		10:
🔴Bolt 3	11:
🔴Break		12:
🔴Doom		13:
🔴Pearl		14:
🔴Flare		15:
🔴Demi		16:
🔴Quartr	17:
🔴X-Zone	18:
🔴Meteor	19:
🔴Ultima	20:
🔴Quake		21:
🔴W Wind	22:
🔴Merton	23:
🔵Scan		24:
🔵Slow		25:
🔵Rasp		26:
🔵Mute		27:
🔵Safe		28:
🔵Sleep		29:
🔵Muddle	30:
🔵Haste		31:
🔵Stop		32:
🔵Bserk		33:
🔵Float		34:
🔵Imp		35:
🔵Rflect	36:
🔵Shell		37:
🔵Vanish	38:
🔵Haste2	39:
🔵Slow 2	40:
🔵Osmose	41:
🔵Warp		42:
🔵Quick		43:
🔵Dispel	44:
⚪Cure		45:
⚪Cure 2	46:
⚪Cure 3	47:
⚪Life		48:
⚪Life 2	49:
⚪Antdot	50:
⚪Remedy	51:
⚪Regen		52:
⚪Life 3	53:
Bolt Fist	54:
Inferno		55:
Gem Dust	56:
Hope Song	57:
Earth Aura	58:
Demon Eye	59:
Chaos Wing	60:
Sea Song	61:
Cat Rain	62:
Sonic Dive	63:
Tri-Dazer	64:
Atom Edge	65:
True Edge	66:
Sun Flare	67:
Justice		68:
Purifier	69:
Metamorph	70:
Life Guard	71:
Wall		72:
Ruby Power	73:
Fader		74:
Reviver		75:
Earth Wall	76:
Heal Horn	77:
Moon Song	78:
Group Hug	79:
Rebirth		80:
Fire Skean	81:
Water Edge	82:
Bolt Edge	83:
Storm		84:
Dispatch	85:
Retort		86:
Slash		87:
Quadra Slam	88:
Empowerer	89:
Stunner		90:
Quadra Slice91:
Cleave		92:
Pummel		93:
AuraBolt	94:
Suplex		95:
Fire Dance	96:
Mantra		97:
Air Blade	98:
Spiraler	99:
Bum Rush	100
Wind Slash	101
Sun Bath	102
Rage		103
Harvester	104
Sand Storm	105
Antlion		106
Elf Fire	107
Specter		108
Land Slide	109
Sonic Boom	110
El Nino		111
Plasma		112
Snare		113
Cave In		114
Snowball	115
Surge		116
Cokatrice	117
Wombat		118
Kitty		119
Tapir		120
Whump		121
Wild Bear	122
Pois. Frog	123
Ice Rabbit	124
Bio Blast	125
Flash		126
Chocobop	127
H-Bomb		128
7-Flush		129
Megahit		130
Fire Beam	131
Bolt Beam	132
Ice Beam	133
Bio Blast	134
Heal Force	135
Confuser	136
X-fer		137
TekMissile	138
Condemned	139
Roulette	140
CleanSweep	141
Aqua Rake	142
Aero		143
Blow Fish	144
Big Guard	145
Revenge		146
Pearl Wind	147
L.5 Doom	148
L.4 Flare	149
L.3 Muddle	150
Reflect???	151
L? Pearl	152
Step Mine	153
ForceField	154
Dischord	155
Sour Mouth	156
Pep Up		157
Rippler		158
Stone		159
Quasar		160
GrandTrain	161
Exploder	162
Imp Song	163
Clear		164
Virite		165
ChokeSmoke	166
Schiller	167
Lullaby		168
Acid Rain	169
Confusion	170
Megazerk	171
Mute		172
Net			173
Slimer		174
Delta Hit	175
Entwine		176
Blaster		177
Cyclonic	178
Fire Ball	179
Atomic Ray	180
Tek Laser	181
Diffuser	182
WaveCannon	183
Mega Volt	184
Giga Volt	185
Blizzard	186
Absolute 0	187
Magnitude8	188
Raid		189
Flash Rain	190
TekBarrier	191
Fallen One	192
WallChange	193
Escape		194
50 Gs		195
Mind Blast	196
N. Cross	197
Flare Star	198
Love Token	199
Seize		200
R.Polarity	201
Targetting	202
Sneeze		203
S. Cross	204
Launcher	205
Charm		206
Cold Dust	207
Tentacle	208
HyperDrive	209
Train		210
Evil Toot	211
Grav Bomb	212
Engulf		213
Disaster	214
Shrapnel	215
Bomblet		216
Heart Burn	217
Zinger		218
Discard		219
Overcast	220
Missile		221
Goner		222
Meteo		223
Revenger	224
Phantasm	225
Dread		226
Shock Wave	227
Blaze		228
Soul Out	229
Gale Cut	230
Shimsham	231
Lode Stone	232
Scar Beam	233
BabaBreath	234
Lifeshaver	235
Fire Wall	236
Slide		237
Battle		238
Special		239
Riot Blade	240
Mirager		241
Back Blade	242
ShadowFang	243
RoyalShock	244
TigerBreak	245
Spin Edge	246
SabreSoul	247
Star Prism	248
Red Card	249
MoogleRush	250
X-Meteo		251
Takedown	252
Wild Fang	253
Lagomorph	254
255: NONE
256: STEP_FORWARD_MAGITEK
257: TERRA_TRITOCH
258: BLIZZARD_FIST
259: TERRA_TRITOCH_ALT
260: WATER_SPLASH_BG1
261: WATER_SPLASH_SPRITE
262: EVENT_BAHAMUT
263: EVENT_ZONESEEK
264: EVENT_FENRIR
265: EVENT_TERRATO
266: EVENT_SHIVA
267: EVENT_KIRIN
268: EVENT_BISMARK
269: EVENT_CARBUNKL
270: EVENT_PHANTOM
271: TRANSFORM_MAGICITE
272: MOVE_FORWARD_SLOW
273: MOVE_BACK_SLOW
274: FLASH_RED
275: RUNIC_ABSORB
276: UMARO_THROW
277: UMARO_TACKLE
278: POSSESS
279: JUMP_UNARMED
280: JUMP_CMD
281: ATTACK_GFX_281
282: STEP_FORWARD
283: MORPH
284: BLACK_MAGIC
285: WHITE_MAGIC
286: SUMMON
287: LORE
288: REVERT
289: STEAL
290: BUSHIDO
291: BLITZ
292: RUNIC
293: DANCE
294: KEFKA_LEO_SMOKE
295: JUMP_MONSTER_UP
296: GIL_TOSS
297: JUMP_MONSTER_DOWN
298: JUMP_CHAR_MISS
299: JUMP_MONSTER_MISS
300: SKETCH
301: LEAP
302: HEALTH
303: RUN_AWAY
304: JUMP_THICK_KNIFE
305: JUMP_THIN_KNIFE
306: JUMP_SWORD
307: JUMP_KATANA
308: JUMP_ROD
309: JUMP_SPEAR
310: JUMP_HAWK_EYE
311: JUMP_UNUSED
312: THROW_THICK_KNIFE
313: THROW_THIN_KNIFE
314: THROW_SWORD
315: THROW_KATANA
316: THROW_ROD
317: THROW_SPEAR
318: THROW_HAWK_EYE
319: THROW_ARISE
320: THROW_FIRE_SKEAN
321: THROW_WATER_EDGE
322: THROW_BOLT_EDGE
323: THROW_INVIZ_EDGE
324: THROW_SHADOW_EDGE
325: THROW_FULL_MOON
326: THROW_BOOMERANG
327: THROW_UNUSED
328: NOISEBLASTER
329: BIO_BLASTER
330: FLASH_TOOL
331: CHAIN_SAW
332: DEBILITATOR
333: DRILL
334: AIR_ANCHOR
335: AUTOCROSSBOW
336: CHAINSAW_ALT
337: TONIC
338: POTION
339: X_POTION
340: TINCTURE
341: ETHER
342: X_ETHER
343: ELIXIR
344: MEGALIXIR
345: FENIX_DOWN
346: REVIVIFY
347: ANTIDOTE
348: EYEDROP
349: SOFT
350: REMEDY
351: SLEEPING_BAG
352: TENT
353: GREEN_CHERRY
354: MAGICITE
355: SUPER_BALL
356: ECHO_SCREEN
357: SMOKE_BOMB
358: WARP_STONE
359: DRIED_MEAT
360: SMOKE_ENTRY
361: CEILING_EXIT
362: CEILING_ENTRY
363: SIDE_EXIT
364: SIDE_ENTRY
365: WATER_EXIT
366: WATER_ENTRY
367: FLOAT_EXIT
368: FLOAT_ENTRY
369: SAND_EXIT
370: SAND_ENTRY
371: FADE_DOWN_EXIT
372: FADE_DOWN_ENTRY
373: FADE_UP_EXIT
374: FADE_UP_ENTRY
375: MATERIALIZE_EXIT
376: MATERIALIZE_ENTRY
377: HORZ_FADE_EXIT
378: HORZ_FADE_ENTRY
379: DANCE_FAIL
380: THREE_DICE
381: TWO_DICE
382: MOVE_FORWARD_8
383: MOVE_BACK_8
384: GESTAHL_LIGHTNING
385: GESTAHL_BLACK_MAGIC
386: CAPTURE_TO
387: CAPTURE_FROM
388: CHARS_RUN_LEFT
389: CHARS_RUN_RIGHT
390: SMOKE_EXIT
391: BOSS_DEATH
392: MOVE_FORWARD_64
393: MOVE_BACK_64
394: CHARDARNOOK_EXIT
395: CHARDARNOOK_ENTRY
396: SIDE_EXIT_INSTANT
397: SIDE_ENTRY_INSTANT
398: KEFKA_ENTRY
399: KEFKA_HEAD
400: MONSTER_GLOW_LONG
401: MONSTER_GLOW_SHORT
402: RENAME_CARD
403: KEFKA_DEATH
404: CONTROL
405: MONSTER_STEAL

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
	}, effectIndex
end)


-- alright now for battle animations and stuff
-- maybe this goes in its own file, idk

local BattleAnimEffect = class()

BattleAnimEffect.init = table.union

BattleAnimEffect.draw = |animeffect, frameIndex|do
	local effect = animeffect.effect

	-- if we frame past the end just return false
	if frameIndex < 0 or frameIndex >= effect.numFrames then return end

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
end


local battleAnimSize = 0xe
local numBattleAnims = 0x1bc
assert.eq(battleAnimSize * numBattleAnims, blobsize('data', dataBlobIndexForName.battleAnims), 'battleAnimBlobSize')
local battleAnimBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnims)	-- 0x1e[0x1bc] ... from game.battleAnims at addr $107fb2 (everything8215/ff6/src/data/attack_anim_prop.asm)

local BattleAnim = class()
BattleAnim.init = table.union

local tprint=|...| print(coroutine.running(), ...)

--[[
how does this work.
if all 3 effects dont have noScript set then they all run togheter, right?
but if any does then ... it waits until the previous ones are done?
--]]
BattleAnim.run = |:, client, ent|do
--tprint('animeffect begin')
	for noScriptIndex=0,1 do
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
--tprint('numThreads', numThreads)
				local numThreads
				if animeffect.noScript then
					numThreads = 1
				else
					numThreads = battleAnimEnv.numThreadsForAnim[effectIndex] or 1
				end

				local battleAnimFunc = battleAnimFuncs[effectIndex]
				if animeffect.noScript then
					-- sometimes there will still be a script that has the iniital setSpeedAndAlign
					local initBattleAnimFunc = battleAnimFunc
					battleAnimFunc = ||do
						local env = setmetatable({}, {__index=battleAnimEnv})
						setfenv(1, env)
						if initBattleAnimFunc then
							initBattleAnimFunc()
						else
							setSpeedAndAlign(0, 0)
						end
						for i=0,ctx().animeffect.effect.numFrames-1 do
							showFrame(i)
						end
					end
				end

				if not battleAnimFunc then
print('!!! WARNING !!! missing BattleAnimEffect['..effectIndex..']')
				else
					-- [=[
					if (noScriptIndex == 1) == animeffect.noScript then
					--]=]
						for threadIndex=0,numThreads-1 do
--tprint('creaeting thread', threadIndex)
							local th = coroutine.create(battleAnimFunc)
--tprint('inserting')
							ths:insert(th)
--tprint('creating ctx')
							battleAnimEnv.contextPerThread[th] = {
								-- BattleAnimEffect extrinsic
								client = client,
								numThreads = numThreads,
								frameIndexOffset = 0,	-- anim_loop offsets this, then showFrame() adds this to the index
								animeffect = animeffect,
								effectNo = effectNo,
								billboardXOfs = 0,	-- set by move()
								billboardYOfs = 0,
								-- BattleAnimEffect intrinsic
								colorMath = 0,

								ent = ent,
								target = ent,
								attacker = nil,	-- TODO

								threadIndex = threadIndex,
								attackerIndex = 0,
								targetIndex = 0,
								battleTypeIndex = 0,	--0==normal, 1==backOrSide34, 2==pincerOrSide12
								swdtechHitIndex = 0,
							}
							-- call setSpeedAndAlign...
							coroutine.resume(th)
--tprint('adding to client.drawThreads')
							client.drawThreads.threads:insert(th)
							--]]
						end
					end
				end
			end
		end
		if #ths > 0 then
			-- this should block and wait until the thread is done ...
		--tprint('joining')
			join(ths:unpack())
		--tprint('clearing ctxs')
			for _,th in ipairs(ths) do
				battleAnimEnv.contextPerThread[th] = nil
			end
		end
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
				noScript = noScript,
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
