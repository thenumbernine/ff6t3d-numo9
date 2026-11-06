--[[
ff6/battleAnims[]
everything8215/ff6/src/data/attack_anim_prop.asm:

; 0: FIRE		(check)
; 1: BLIZZARD	(check)
; 2: THUNDER	(check)
; 3: POISON		(check)
; 4: DRAIN
; 5: FIRA
; 6: BLIZZARA
; 7: THUNDARA
; 8: BIO
; 9: FIRAGA
; 10: BLIZZAGA
; 11: THUNDAGA
; 12: BREAK
; 13: DOOM
; 14: HOLY
; 15: FLARE
; 16: DEMI
; 17: QUARTR
; 18: DEZONE
; 19: METEOR
; 20: ULTIMA
; 21: QUAKE
; 22: TORNADO
; 23: MELTDOWN
; 24: SCAN
; 25: SLOW
; 26: RASP
; 27: MUTE
; 28: SAFE
; 29: SLEEP
; 30: CONFUSE
; 31: HASTE
; 32: STOP
; 33: BERSERK
; 34: FLOAT
; 35: IMP
; 36: REFLECT
; 37: SHELL
; 38: VANISH
; 39: HASTE2
; 40: SLOW_2
; 41: OSMOSE
; 42: WARP
; 43: QUICK
; 44: DISPEL
; 45: CURE
; 46: CURA
; 47: CURAGA
; 48: RAISE
; 49: ARISE
; 50: POISONA
; 51: REMEDY
; 52: REGEN
; 53: RERAISE
; 54: RAMUH
; 55: IFRIT
; 56: SHIVA
; 57: SIREN
; 58: TERRATO
; 59: SHOAT
; 60: MADUIN
; 61: BISMARK
; 62: STRAY
; 63: PALIDOR
; 64: TRITOCH
; 65: ODIN
; 66: RAIDEN
; 67: BAHAMUT
; 68: ALEXANDR
; 69: CRUSADER
; 70: RAGNAROK
; 71: KIRIN
; 72: ZONESEEK
; 73: CARBUNKL
; 74: PHANTOM
; 75: SRAPHIM
; 76: GOLEM
; 77: UNICORN
; 78: FENRIR
; 79: STARLET
; 80: PHOENIX
; 81: FIRE_SKEAN
; 82: WATER_EDGE
; 83: BOLT_EDGE
; 84: STORM
; 85: DISPATCH
; 86: RETORT
; 87: SLASH
; 88: QUADRA_SLAM
; 89: EMPOWERER
; 90: STUNNER
; 91: QUADRA_SLICE
; 92: CLEAVE
; 93: PUMMEL
; 94: AURABOLT
; 95: SUPLEX
; 96: FIRE_DANCE
; 97: MANTRA
; 98: AIR_BLADE
; 99: SPIRALER
; 100: BUM_RUSH
; 101: WIND_SLASH
; 102: SUN_BATH
; 103: RAGE
; 104: HARVESTER
; 105: SAND_STORM
; 106: ANTLION
; 107: ELF_FIRE
; 108: SPECTER
; 109: LAND_SLIDE
; 110: SONIC_BOOM
; 111: EL_NINO
; 112: PLASMA
; 113: SNARE
; 114: CAVE_IN
; 115: SNOWBALL
; 116: SURGE
; 117: COKATRICE
; 118: WOMBAT
; 119: KITTY
; 120: TAPIR
; 121: WHUMP
; 122: WILD_BEAR
; 123: POIS_FROG
; 124: ICE_RABBIT
; 125: SUPER_BALL
; 126: FLASH_SLOT
; 127: CHOCOBOP
; 128: H_BOMB
; 129: SEVEN_FLUSH
; 130: SHOCK
; 131: FIRE_BEAM
; 132: BOLT_BEAM
; 133: ICE_BEAM
; 134: BIO_BLAST
; 135: HEAL_FORCE
; 136: CONFUSER
; 137: XFER
; 138: TEKMISSILE
; 139: CONDEMNED
; 140: ROULETTE
; 141: CLEANSWEEP
; 142: AQUA_RAKE
; 143: AERO
; 144: BLOW_FISH
; 145: BIG_GUARD
; 146: REVENGE
; 147: WHITE_WIND
; 148: L5_DOOM
; 149: L4_FLARE
; 150: L3_CONFUSE
; 151: REFLECT_LORE
; 152: PEARL_LORE
; 153: STEP_MINE
; 154: FORCEFIELD
; 155: DISCHORD
; 156: SOUR_MOUTH
; 157: PEP_UP
; 158: RIPPLER
; 159: STONE
; 160: QUASAR
; 161: GRANDTRAIN
; 162: EXPLODER
; 163: IMP_SONG
; 164: CLEAR
; 165: VIRITE
; 166: CHOKESMOKE
; 167: SCHILLER
; 168: LULLABY
; 169: ACID_RAIN
; 170: CONFUSION
; 171: MEGAZERK
; 172: ENEMY_MUTE
; 173: NET
; 174: SLIMER
; 175: DELTA_HIT
; 176: ENTWINE
; 177: BLASTER
; 178: CYCLONIC
; 179: FIRE_BALL
; 180: ATOMIC_RAY
; 181: TEK_LASER
; 182: DIFFUSER
; 183: WAVECANNON
; 184: MEGA_VOLT
; 185: GIGA_VOLT
; 186: SNOWSTORM
; 187: ABSOLUTE0
; 188: MAGNITUDE8
; 189: RAID
; 190: FLASH_RAIN
; 191: TEKBARRIER
; 192: FALLEN_ONE
; 193: WALLCHANGE
; 194: ESCAPE
; 195: FIFTY_GS
; 196: MIND_BLAST
; 197: N_CROSS
; 198: FLARE_STAR
; 199: LOVE_TOKEN
; 200: SEIZE
; 201: R_POLARITY
; 202: TARGETTING
; 203: SNEEZE
; 204: S_CROSS
; 205: LAUNCHER
; 206: CHARM
; 207: COLD_DUST
; 208: TENTACLE
; 209: HYPERDRIVE
; 210: TRAIN
; 211: EVIL_TOOT
; 212: GRAV_BOMB
; 213: ENGULF
; 214: DISASTER
; 215: SHRAPNEL
; 216: BOMBLET
; 217: HEART_BURN
; 218: ZINGER
; 219: DISCARD
; 220: OVERCAST
; 221: MISSILE
; 222: GONER
; 223: METEO
; 224: REVENGER
; 225: PHANTASM
; 226: DREAD
; 227: SHOCK_WAVE
; 228: BLAZE
; 229: SOUL_OUT
; 230: GALE_CUT
; 231: SHIMSHAM
; 232: LODE_STONE
; 233: SCAR_BEAM
; 234: BABABREATH
; 235: LIFESHAVER
; 236: FIRE_WALL
; 237: SLIDE
; 238: BATTLE
; 239: SPECIAL
; 240: RIOT_BLADE
; 241: MIRAGER
; 242: BACK_BLADE
; 243: SHADOWFANG
; 244: ROYALSHOCK
; 245: TIGERBREAK
; 246: SPIN_EDGE
; 247: SABRESOUL
; 248: STAR_PRISM
; 249: RED_CARD
; 250: MOOGLERUSH
; 251: X_METEO
; 252: TAKEDOWN
; 253: WILD_FANG
; 254: LAGOMORPH
; 255: NONE
; 256: STEP_FORWARD_MAGITEK
; 257: TERRA_TRITOCH
; 258: BLIZZARD_FIST
; 259: TERRA_TRITOCH_ALT
; 260: WATER_SPLASH_BG1
; 261: WATER_SPLASH_SPRITE
; 262: EVENT_BAHAMUT
; 263: EVENT_ZONESEEK
; 264: EVENT_FENRIR
; 265: EVENT_TERRATO
; 266: EVENT_SHIVA
; 267: EVENT_KIRIN
; 268: EVENT_BISMARK
; 269: EVENT_CARBUNKL
; 270: EVENT_PHANTOM
; 271: TRANSFORM_MAGICITE
; 272: MOVE_FORWARD_SLOW
; 273: MOVE_BACK_SLOW
; 274: FLASH_RED
; 275: RUNIC_ABSORB
; 276: UMARO_THROW
; 277: UMARO_TACKLE
; 278: POSSESS
; 279: JUMP_UNARMED
; 280: JUMP_CMD
; 281: ATTACK_GFX_281
; 282: STEP_FORWARD
; 283: MORPH
; 284: BLACK_MAGIC
; 285: WHITE_MAGIC
; 286: SUMMON
; 287: LORE
; 288: REVERT
; 289: STEAL
; 290: BUSHIDO
; 291: BLITZ
; 292: RUNIC
; 293: DANCE
; 294: KEFKA_LEO_SMOKE
; 295: JUMP_MONSTER_UP
; 296: GIL_TOSS
; 297: JUMP_MONSTER_DOWN
; 298: JUMP_CHAR_MISS
; 299: JUMP_MONSTER_MISS
; 300: SKETCH
; 301: LEAP
; 302: HEALTH
; 303: RUN_AWAY
; 304: JUMP_THICK_KNIFE
; 305: JUMP_THIN_KNIFE
; 306: JUMP_SWORD
; 307: JUMP_KATANA
; 308: JUMP_ROD
; 309: JUMP_SPEAR
; 310: JUMP_HAWK_EYE
; 311: JUMP_UNUSED
; 312: THROW_THICK_KNIFE
; 313: THROW_THIN_KNIFE
; 314: THROW_SWORD
; 315: THROW_KATANA
; 316: THROW_ROD
; 317: THROW_SPEAR
; 318: THROW_HAWK_EYE
; 319: THROW_ARISE
; 320: THROW_FIRE_SKEAN
; 321: THROW_WATER_EDGE
; 322: THROW_BOLT_EDGE
; 323: THROW_INVIZ_EDGE
; 324: THROW_SHADOW_EDGE
; 325: THROW_FULL_MOON
; 326: THROW_BOOMERANG
; 327: THROW_UNUSED
; 328: NOISEBLASTER
; 329: BIO_BLASTER
; 330: FLASH_TOOL
; 331: CHAIN_SAW
; 332: DEBILITATOR
; 333: DRILL
; 334: AIR_ANCHOR
; 335: AUTOCROSSBOW
; 336: CHAINSAW_ALT
; 337: TONIC
; 338: POTION
; 339: X_POTION
; 340: TINCTURE
; 341: ETHER
; 342: X_ETHER
; 343: ELIXIR
; 344: MEGALIXIR
; 345: FENIX_DOWN
; 346: REVIVIFY
; 347: ANTIDOTE
; 348: EYEDROP
; 349: SOFT
; 350: REMEDY
; 351: SLEEPING_BAG
; 352: TENT
; 353: GREEN_CHERRY
; 354: MAGICITE
; 355: SUPER_BALL
; 356: ECHO_SCREEN
; 357: SMOKE_BOMB
; 358: WARP_STONE
; 359: DRIED_MEAT
; 360: SMOKE_ENTRY
; 361: CEILING_EXIT
; 362: CEILING_ENTRY
; 363: SIDE_EXIT
; 364: SIDE_ENTRY
; 365: WATER_EXIT
; 366: WATER_ENTRY
; 367: FLOAT_EXIT
; 368: FLOAT_ENTRY
; 369: SAND_EXIT
; 370: SAND_ENTRY
; 371: FADE_DOWN_EXIT
; 372: FADE_DOWN_ENTRY
; 373: FADE_UP_EXIT
; 374: FADE_UP_ENTRY
; 375: MATERIALIZE_EXIT
; 376: MATERIALIZE_ENTRY
; 377: HORZ_FADE_EXIT
; 378: HORZ_FADE_ENTRY
; 379: DANCE_FAIL
; 380: THREE_DICE
; 381: TWO_DICE
; 382: MOVE_FORWARD_8
; 383: MOVE_BACK_8
; 384: GESTAHL_LIGHTNING
; 385: GESTAHL_BLACK_MAGIC
; 386: CAPTURE_TO
; 387: CAPTURE_FROM
; 388: CHARS_RUN_LEFT
; 389: CHARS_RUN_RIGHT
; 390: SMOKE_EXIT
; 391: BOSS_DEATH
; 392: MOVE_FORWARD_64
; 393: MOVE_BACK_64
; 394: CHARDARNOOK_EXIT
; 395: CHARDARNOOK_ENTRY
; 396: SIDE_EXIT_INSTANT
; 397: SIDE_ENTRY_INSTANT
; 398: KEFKA_ENTRY
; 399: KEFKA_HEAD
; 400: MONSTER_GLOW_LONG
; 401: MONSTER_GLOW_SHORT
; 402: RENAME_CARD
; 403: KEFKA_DEATH
; 404: CONTROL
; 405: MONSTER_STEAL

--]]
--battleAnim is used by spells, items, throw, skills, etc
local class = require 'ext.class'
local range = require 'ext.range'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local dataBlobIndexForName = require 'blobs'.dataBlobIndexForName

local Lights = require 'numo9.lights'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop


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


BattleAnimEffect.billboardXOfs = 0
BattleAnimEffect.run = |:, client, x, y, z|do
	local effect = self.effect

	local view = client.view

--trace('getBattleAnimSize', effect.width, effect.height, effect.numFrames, self.battleAnim.wait)
	for frameIndex=0,effect.numFrames-1 do
--trace('...drawing frame', frameIndex, 'at time', time())
		for wait=1,effect.animSpeed do
			local pushHD2DFlags = peek(ramaddr'HD2DFlags')
			poke(ramaddr'HD2DFlags', 0)
			matpush()
			mattrans(x,y,z)
			matscale(view.spriteZoomScale, view.spriteZoomScale, view.spriteZoomScale)
			matrot(math.rad(view.angle + 90), 0, 0, 1)
			matrot(-math.rad(view.tiltUpAngle), 1, 0, 0)
			-- right-align with sprite
			-- TODO what about sprite flip?
			-- TODO figure out alignment with flip and with our weird billboard coordinate system
			mattrans(-2 - self.billboardXOfs, -effect.height, .1)

-- fire sprite: offset 26 back...

			matscale(1/16, 1/16, 1/16)
			local result = self:draw(frameIndex)
--trace('drawBattleAnim', effectNo, frameIndex, 'result', result)
			matpop()
			poke(ramaddr'HD2DFlags', pushHD2DFlags)

			-- also add a light or something?
			-- but only if it's not daytime?
			if not client.useSunlight then
				Lights.makePointLight(x, y, z - 3)
			end

			yield()
		end
	end
end


local battleAnimSize = 0xe
local numBattleAnims = 0x1bc
assert.eq(battleAnimSize * numBattleAnims, blobsize('data', dataBlobIndexForName.battleAnims), 'battleAnimBlobSize')
local battleAnimBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnims)	-- 0x1e[0x1bc] ... from game.battleAnims at addr $107fb2 (everything8215/ff6/src/data/attack_anim_prop.asm)

local BattleAnim = class()

BattleAnim.run = |:, ...|do
	for effectNo=0,2 do
		local animeffect = self.effects[effectNo]
		if animeffect then
			animeffect:run(...)
		end
	end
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
	local effects = range(0,2):mapi(|effectNo,_,t| do
		local effectIndex = peekw(animAddr + (effectNo << 1))
		if effectIndex == 0xffff then return end
		local dontRunScript = effectIndex & 0xffff ~= 0
		effectIndex &= 0x7fff

		local palette = peek(animAddr + 6 + effectNo)	-- palette * 8 = color offset into sheets 14-21
		if palette == 0xff then palette = 0 end	-- so TODO idk what to do with this palette
		assert.le(0, palette, 'palette')
		assert.lt(palette, numBattleAnimPalettes, 'palette')
		local paletteIndex = palette << 3
		local paletteOffset = paletteIndex & 0xff
		local paletteBlobIndex = (paletteIndex >> 8)
			+ paletteBlobIndexForName!['Battle Animations #1']

		return setmetatable({
			--number = effectNo,	-- 0-2
			--index = effectIndex,
			effect = battleAnimEffects![effectIndex],	-- animeffect.effect always exists
			dontRunScript = dontRunScript,
			paletteBlobIndex = paletteBlobIndex,	-- palette index in the cart file
			paletteOffset = paletteOffset,			-- palette offset in the palette blob in the cart file
		}, BattleAnimEffect), effectNo
	end)

	local battleAnim = setmetatable({
		effects = effects,
		sound = peek(animAddr + 9),
		--unknown10 = peek(animAddr + 0xa),
		--unknown11 = peekw(animAddr + 0xb),
		wait = peek(animAddr + 0xd),
	}, BattleAnim)

	for _,effect in pairs(effects) do
		effect.battleAnim = battleAnim
	end

	return battleAnim, animIndex
end):setmetatable(nil)

-- try to bake in some spell anim scripts
battleAnims[0].effects[0].billboardXOfs = -26/16	-- Fire:
battleAnims[2].effects[0].billboardXOfs = -64/16	-- Bolt:

return battleAnims
