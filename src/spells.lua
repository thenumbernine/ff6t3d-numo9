local range = require 'ext.range'
local dataBlobIndexForName = require 'blobs'.dataBlobIndexForName
local applyNamedFields = require 'util'.applyNamedFields
local makeUniqueNameList = require 'dbgen'.makeUniqueNameList
local ifLessThan255 = require 'dbgen'.ifLessThan255
local elementSection = require 'dbgen'.elementSection
local targettingSection = require 'dbgen'.targettingSection
local valueForData = require 'dbgen'.valueForData
local buildAttributes = require 'dbgen'.buildAttributes
local buildRangeFromTargetting = require 'dbgen'.buildRangeFromTargetting


local spellStatBlobAddr = blobaddr('data', dataBlobIndexForName.spells)
local spellEsperDanceNameBlobAddr = blobaddr('data', dataBlobIndexForName.spellEsperDanceNames)
local swdtechNameBlobAddr = blobaddr('data', dataBlobIndexForName.swdtechNames)

-- these are in the same binary blob:
local spellNameBlobAddr = spellEsperDanceNameBlobAddr
local spellNameLen = 7
local spellNameCount = 54

local esperAttackNameBlobAddr = spellNameBlobAddr
	+ 7 * 54	-- spells 0-53
	+ 8 * 27	-- esper names
	+ 10 * 175 -- rest of attacks
local esperAttackNameLen = 0xA
local esperAttackNameCount = 27


local numSpells = 0xFF
local spellNames = makeUniqueNameList(numSpells, {
	{offset=spellEsperDanceNameBlobAddr, size=spellNameLen, count=spellNameCount},						-- char spells
	{offset=esperAttackNameBlobAddr, size=esperAttackNameLen, count=esperAttackNameCount, indexOffset=spellNameCount},		-- espers
	{offset=swdtechNameBlobAddr, size=0xC, count=8, indexOffset=86},		-- swdtech.  goes above 'all else'
	{offset=spellEsperDanceNameBlobAddr + 0x26f7b9 - 0x26f567, size=0xA, count=175, indexOffset=spellNameCount+esperAttackNameCount},	-- all else
})

local spells = range(0,numSpells-1):mapi(|spellIndex|do
	local spellStatAddr = spellStatBlobAddr + 0xE * spellIndex
	local spell = {
		name = spellNames[1+spellIndex],
		targetting = targettingSection(peek(0 + spellStatAddr)),
		elements = elementSection(peek(1 + spellStatAddr)),

		physical = (peek(2 + spellStatAddr) >> 0) & 1 ~= 0 or nil,
		mortalAttack = (peek(2 + spellStatAddr) >> 1) & 1 ~= 0 or nil,
		targetDead = (peek(2 + spellStatAddr) >> 2) & 1 ~= 0 or nil,
		oppositeToUndead = (peek(2 + spellStatAddr) >> 3) & 1 ~= 0 or nil,
		targetsAll = (peek(2 + spellStatAddr) >> 4) & 1 ~= 0 or nil,
		undefendable = (peek(2 + spellStatAddr) >> 5) & 1 ~= 0 or nil,
		noPenaltyForMultiple = (peek(2 + spellStatAddr) >> 6) & 1 ~= 0 or nil,
		onlyTargetEnemies = (peek(2 + spellStatAddr) >> 7) & 1 ~= 0 or nil,
		useInMenu = (peek(3 + spellStatAddr) >> 0) & 1 ~= 0 or nil,
		cannotReflect = (peek(3 + spellStatAddr) >> 1) & 1 ~= 0 or nil,
		lore = (peek(3 + spellStatAddr) >> 2) & 1 ~= 0 or nil,
				-- {'warp, quick', 3, bitOffset=4, bitSize=1, func=optionalBooleanFunc},
		killsCaster = (peek(3 + spellStatAddr) >> 6) & 1 ~= 0 or nil,
		affectsMP = (peek(3 + spellStatAddr) >> 7) & 1 ~= 0 or nil,
		cures = (peek(4 + spellStatAddr) >> 0) & 1 ~= 0 or nil,
		drains = (peek(4 + spellStatAddr) >> 1) & 1 ~= 0 or nil,
				-- byte 4 bit 2: remove instead of set attributes, will be baked into attributes field name
				-- {'imp, vanish, imp song', 4, bitOffset=3, bitSize=1, func=optionalBooleanFunc},
		evadeByStamina = (peek(4 + spellStatAddr) >> 4) & 1 ~= 0 or nil,
		alwaysHit = (peek(4 + spellStatAddr) >> 5) & 1 ~= 0 or nil,
		hitsIfLevelDivides = (peek(4 + spellStatAddr) >> 6) & 1 ~= 0 or nil,
		oneSixteenthOfMax = (peek(4 + spellStatAddr) >> 7) & 1 ~= 0 or nil,
		cost = peek(5 + spellStatAddr),
		power = peek(6 + spellStatAddr),
		-- 'byte07',
		hitChance = peek(8 + spellStatAddr),
		specialAbility = ifLessThan255(peek(9 + spellStatAddr)),
	}

	-- condition for set/remove attributes
	do
		local fieldName = valueForData(spellStatAddr, 4, 1, 2, 1) == 0
			and 'attributes' or 'attributesRemoved'
		for k,v in pairs(buildAttributes(fieldName, 0xA + spellStatAddr, 4) or {}) do
			spell[k] = v
		end
	end

	-- targetting, baked
	for k,v in pairs(buildRangeFromTargetting(0 + spellStatAddr)) do
		spell[k] = v
	end

	return spell
end)
:setmetatable(nil)

applyNamedFields(spells)

-- define here for scope's sake
local getSpell = |index| do
	if index == 0xff then return end
	return spells![index+1]
end
require 'dbgen'.getSpell = getSpell

return spells
