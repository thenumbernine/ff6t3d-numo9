local range = require 'ext.range'
local applyNamedFields = require 'util'.applyNamedFields
local equipFields = require 'util'.equipFields
local makeFlagSection = require 'dbgen'.makeFlagSection
local makeUniqueNameList = require 'dbgen'.makeUniqueNameList
local buildRangeFromTargetingFlags = require 'dbgen'.buildRangeFromTargetingFlags
local dataBlobIndexForName = require 'blobs'.dataBlobIndexForName
local Item = require 'item'
-- items goes after charstats...
local charBaselineStats = require 'charstats'.charBaselineStats

-- mod/ff6/dbgen/genitemdb.lua:

-- only needed to seek to end for espers...
local numItems = 0xFF
local itemStatSize = 0x1E

local numEspers = 0x1B

local itemStatBlobAddr = blobaddr('data', dataBlobIndexForName.items)
local esperStatBlobAddr = itemStatBlobAddr + numItems * itemStatSize

local spellEsperDanceNameBlobAddr = blobaddr('data', dataBlobIndexForName.spellEsperDanceNames)
local esperNameBlobAddr = spellEsperDanceNameBlobAddr + 7 * 54

local esperNames = makeUniqueNameList(numEspers, {
	{offset=esperNameBlobAddr, size=8, count=numEspers},	-- espers
})

--[[
local itemTypes = table{	-- zero-based
	'Tool',
	'Weapon',
	'Body',
	'Shield',
	'Headgear',
	'Accessory',	-- relics and espers
	'Item',
}

local defenseTypes = table{'Body', 'Shield', 'Headgear', 'Accessory'}

-- the place that the item is equipped...
local equippableTypes = table{'Weapon', 'Body', 'Shield', 'Headgear', 'Accessory'}
--]]

-- what kind of equipment it is (lookup to the equipmentClass table for who can use it / modifiers)
local equipmentClassName = table{

	-- weapons
	'knife',
	'sword',
	'spear',
	'ninjaSword',
	'samuraiSword',
	'rod',
	'brush',
	'throwable',
	'misc',
	'gambler',
	'claw',

	-- shields
	'buckler',
	'shield',

	-- helmets
	'helmet',
	'headband',
	'hood',

	-- armors
	'vest',
	'robe',
	'gown',
	'gear',
	'suit',
	'mail',
	'armor',
}

	-- first 14 chars jobs.
local equipSection = makeFlagSection(
	table(charBaselineStats)
	:sub(1,16)	-- some baselines have no jobs, and those will screw up the flags section, so omit them
	:mapi(|char| char!.job!.name)
)


local esperCharModifier = {
	{onLevelUp=|char| do char.hpMax *= 1.1 end},
	{onLevelUp=|char| do char.hpMax *= 1.3 end},
	{onLevelUp=|char| do char.hpMax *= 1.5 end},
	{onLevelUp=|char| do char.mpMax *= 1.1 end},
	{onLevelUp=|char| do char.mpMax *= 1.3 end},
	{onLevelUp=|char| do char.mpMax *= 1.5 end},
	{onLevelUp=|char| do char.hpMax *= 2 end},
	{onExpGain=|exp| math.floor(exp * 1.3)},			-- TODO - onLevelUp = function(exp) return math.floor(exp * 1.3) end
	{onExpGain=|exp| math.floor(exp * 1.5)},			-- TODO - onLevelUp = function(exp) return math.floor(exp * 1.5) end
	{onLevelUp=|char| do char.physPower += 1 end},
	{onLevelUp=|char| do char.physPower += 2 end},
	{onLevelUp=|char| do char.speed += 1 end},
	{onLevelUp=|char| do char.speed += 2 end},
	{onLevelUp=|char| do char.stamina += 1 end},
	{onLevelUp=|char| do char.stamina += 2 end},
	{onLevelUp=|char| do char.magicPower += 1 end},
	{onLevelUp=|char| do char.magicPower += 2 end},
}

local items = require 'ff6.items'
items = table.map(items, |item,itemIndex| do
	-- [=[
	item.jobsCanUse = equipSection(item.equipFlags or 0)
	item.equipFlags = nil

	do
		local flags = {
			{'raiseHPByQuarter', field='hpMax',
				op=|:, field, value, baseValue, ent|
					value + math.floor(baseValue/4)
			},
			{'raiseHPByHalf', field='hpMax',
				op=|:, field, value, baseValue, ent|
					value + math.floor(baseValue/2)
			},
			{'raiseHPByEighth', field='hpMax',
				op=|:, field, value, baseValue, ent|
					value + math.floor(baseValue/8)
			},
			{'raiseMPByHalf', field='mpMax',
				op=|:, field, value, baseValue, ent|
					value + math.floor(baseValue/2)
			},
			{'raiseMPByEighth', field='mpMax',
				op=|:, field, value, baseValue, ent|
					value + math.floor(baseValue/8)
			},
			{'raiseVigorByHalf', field='vigor',
				op=|:, field, value, baseValue, ent|
					value + math.floor(baseValue/2)
			},
			{'impItem', field='physPower',
				op=|:, field, value, baseValue, ent| do
					if not ent:hasAttribute'Imp' then
						-- imp item? weapon physPower is 1
						local fieldvalue = self[field]
						if fieldvalue and fieldvalue > 0 then
							return value - fieldvalue + 1		-- subtract out old and replace with '1'
						end
					end
				end
			},
		}
		local found = false
		for _,flag in ipairs(flags) do
			flag.value = item[flag[1]]
			if flag.value ~= 0 then
				found = true
			end
		end
		if found then
			item.calcUnitStat = |...| do
				local self, field, value, baseValue, ent = ...
				for _,flag in ipairs(flags) do
					if flag.value ~= 0 then
						if field == flag.field then
							value = flag.op(...) or value
						end
					end
				end
				return value
			end
		end
	end

	if item.doubleExpGained then
		item.doubleExpGained = nil
		item.onExpGain = |exp| 2*exp
	end

	-- only Tool? what about throwable items?
	if item.type == 'Tool'
	or item.throwable
	then
		for k,v in pairs(buildRangeFromTargetingFlags(item.targeting)) do
			item[k] = v
		end
	end
	--]=]

	--[=[
	local itemStatAddr = itemStatBlobAddr + itemIndex * itemStatSize
	local itemType = itemTypes[1 + (0xF & peek(0 + itemStatAddr))] or 'Unknown'

	local isEquippable = not not equippableTypes:findi(itemType)
	local isDefenseType = defenseTypes:findi(itemType)

	local item = {
		name = itemNames[1 + itemIndex],
		type = itemType,
		throwable = 0x10 == 0x10 & peek(0 + itemStatAddr) or nil,
		useInBattle = 0x20 == 0x20 & peek(0 + itemStatAddr) or nil,
		useInMenu = 0x40 == 0x40 & peek(0 + itemStatAddr) or nil,

		-- will have to convert 'equipFlags' to this ...
		jobsCanUse = equipSection(peekw(1 + itemStatAddr)),

		impItem = 0x40 == 0x40 & peek(2 + itemStatAddr) or nil,
		meritAward = 0x80 == 0x80 & peek(2 + itemStatAddr) or nil,
		spellLearnRate = ifNot0(peek(3 + itemStatAddr)),
		spellLearned = ifNot0(peek(4 + itemStatAddr)),
		reducedRandomBattles = 1 == 1 & peek(5 + itemStatAddr) or nil,
		preventRandomBattles = (1<<1) == (1<<1) & peek(5 + itemStatAddr) or nil,
		sprintWhileWalking = (1<<5) == (1<<5) & peek(5 + itemStatAddr) or nil,

		targeting = targetingSection(peek(0xE + itemStatAddr)),
	}

	if isEquippable then

		item.recoverHPWhileWalking = (peek(5 + itemStatAddr) >> 7) & 1
		item.raisePhysDamage = (peek(9 + itemStatAddr) >> 0) & 1
		item.raiseMagicDamage = (peek(9 + itemStatAddr) >> 1) & 1
		item.raiseMagicDefense = (peek(9 + itemStatAddr) >> 5) & 1
		item.raisePreEmptiveAttackRate = (peek(0xA + itemStatAddr) >> 0) & 1
		item.raiseStealRate = (peek(0xB + itemStatAddr) >> 0) & 1
		item.raiseSketchRate = (peek(0xB + itemStatAddr) >> 2) & 1
		item.raiseControlRate = (peek(0xB + itemStatAddr) >> 3) & 1
		item.alwaysHit = (peek(0xB + itemStatAddr) >> 4) & 1

		do
			local flags = {
				{'raiseHPByQuarter', 9, bitOffset=2, bitSize=1, field='hpMax',
					op=|:, field, value, baseValue, unit|
						value + math.floor(baseValue/4)
					},
				{'raiseHPByHalf', 9, bitOffset=3, bitSize=1, field='hpMax',
					op=|:, field, value, baseValue, unit|
						value + math.floor(baseValue/2)
					},
				{'raiseHPByEighth', 9, bitOffset=4, bitSize=1, field='hpMax',
					op=|:, field, value, baseValue, unit|
						value + math.floor(baseValue/8)
					},
				{'raiseMPByHalf', 9, bitOffset=6, bitSize=1, field='mpMax',
					op=|:, field, value, baseValue, unit|
						value + math.floor(baseValue/2)
					},
				{'raiseMPByEighth', 9, bitOffset=7, bitSize=1, field='mpMax',
					op=|:, field, value, baseValue, unit|
						value + math.floor(baseValue/8)
					},
				{'raiseVigorByHalf', 0xB, bitOffset=7, bitSize=1, field='vigor',
					op=|:, field, value, baseValue, unit|
						value + math.floor(baseValue/2)
					},
				{'impItem', 2, bitOffset=6, bitSize=1, field='physPower',
					op=|:, field, value, baseValue, unit| do
						if not unit:hasAttribute'Imp' then
							-- imp item? weapon physPower is 1
							local fieldvalue = self[field]
							if fieldvalue and fieldvalue > 0 then
								return value - fieldvalue + 1		-- subtract out old and replace with '1'
							end
						end
					end},
			}
			local found = false
			for _,flag in ipairs(flags) do
				flag.value = (peek(flag[2] + itemStatAddr) >> flag.bitOffset) & ((1 << flag.bitSize)-1)
				if flag.value ~= 0 then
					found = true
				end
			end
			if found then
				item.calcUnitStat = |...| do
					local self, field, value, baseValue, unit = ...
					for _,flag in ipairs(flags) do
						if flag.value ~= 0 then
							if field == flag.field then
								value = flag.op(...) or value
							end
						end
					end
					return value
				end
			end
		end

		item.preventBackAttack = (peek(0xA + itemStatAddr) >> 1) & 1
		item.changeFightToJump = (peek(0xA + itemStatAddr) >> 2) & 1
		item.changeMagicToXMagic = (peek(0xA + itemStatAddr) >> 3) & 1
		item.changeSketchToControl = (peek(0xA + itemStatAddr) >> 4) & 1
		item.changeSlotToGPRain = (peek(0xA + itemStatAddr) >> 5) & 1
		item.changeStealToCapture = (peek(0xA + itemStatAddr) >> 6) & 1
		item.jumpContinuously = (peek(0xA + itemStatAddr) >> 7) & 1

		item.spellsCostHalf = (peek(0xB + itemStatAddr) >> 5) & 1
		item.spellsCostOne = (peek(0xB + itemStatAddr) >> 6) & 1

		item.changeFightToXFight = (peek(0xC + itemStatAddr) >> 0) & 1
		item.randomlyCounterAttacks = (peek(0xC + itemStatAddr) >> 1) & 1
		item.randomlyEvadesAttacks = (peek(0xC + itemStatAddr) >> 2) & 1
		item.holdOneWeaponWithTwoHands = (peek(0xC + itemStatAddr) >> 3) & 1
		item.holdTwoWeaponsAtOnce = (peek(0xC + itemStatAddr) >> 4) & 1
		item.canEquipMeritAwardCompat = (peek(0xC + itemStatAddr) >> 5) & 1
		item.protectsPartyMembersNearFatal = (peek(0xC + itemStatAddr) >> 6) & 1
		item.castShellWhenNearFatal = (peek(0xD + itemStatAddr) >> 0) & 1
		item.castSafeWhenNearFatal = (peek(0xD + itemStatAddr) >> 1) & 1
		item.castReflectWhenNearFatal = (peek(0xD + itemStatAddr) >> 2) & 1

		--0xD, bitOffset=3, bitSize=1, func=
		do
			local x = (peek(0xD + itemStatAddr) >> 3) & 1
			if x ~= 0 then
				item.onExpGain = |exp| 2*exp
			end
		end

		item.gainAllGoldPossible = (peek(0xD + itemStatAddr) >> 4) & 1
		item.undead = (peek(0xD + itemStatAddr) >> 7) & 1
	end

	if itemType == 'Weapon' then
		item.elementsDamage = buildTableFromField(0xF + itemStatAddr, 1, elements)
	end

	if isDefenseType then
		item.elementsHalf = buildTableFromField(0xF + itemStatAddr, 1, elements)
	end

	if isEquippable then
		item.vigor = signed8bitFunc(0xF & peek(0x10 + itemStatAddr))
		item.speed = signed8bitFunc(0xF & (peek(0x10 + itemStatAddr) >> 4))
		item.stamina = signed8bitFunc(0xF & peek(0x11 + itemStatAddr))
		item.magicPower = signed8bitFunc(0xF & (peek(0x11 + itemStatAddr) >> 4))
	end

	local notItemType = itemType ~= 'Item'
	if notItemType then
		local cast = peek(0x12 + itemStatAddr)
		if cast ~= 0 then
			-- write to spells[] at bottom of skills.lua
			item.casts = cast & 0x3f
			item.castsOnAttack = 0x40 == 0x40 & cast
			item.castsAsItem = 0x80 == 0x80 & cast
		end
	end

	do
		local flags
		if itemType == 'Weapon' then	-- weapon
			flags = {
				'protectFromMagic',
				'runic',
				nil,
				'healsHP',
				'healsMP',
				'sameDamageFromBackRow',
				'twoHands',
				'swordTech',
			}
		elseif itemType == 'Item' then	-- item
			flags = {
				nil,
				nil,
				nil,
				'restoresHP',		-- TODO - affectsHP + restores
				'restoresMP',		-- TODO - affectsMP + restores
				nil,	-- 'removesStatus', but I'm going to bake that into the attributes/attributesRemoved field name
				'causeDamage',
				'oneSixteenthOfMax',
			}
		end
		if flags then
			for k,v in pairs(buildFlagsFromField(0x13 + itemStatAddr, 1, flags) or {}) do
				item[k] = v
			end
		end
	end

	if itemType == 'Weapon' then
		item.physPower = peek(0x14 + itemStatAddr)
		item.hitChance = peek(0x15 + itemStatAddr)

		--[[
		{'criticalHitChance', 0x15, func=function(x, entry)
			if itemType == 'weapon' then
				return x / 51	-- remaps from 0,255 to 0,5 ... which
			end
		end},
		--]]
		--[[ TODO if the special action is dice then run something specific:
			if weapon and weapon.specialAction == 'dice' then
				local function roll() return (math.random(0,15) % 6) + 1 end
				local rolls = {roll(), roll(), roll()}
				dmg = rolls[1] * rolls[2] * rolls[3]
				if weapon.hitChance == 3 then	-- fixed dice.  TODO - bake this into the db, rather than interpret it here
					dmg = dmg * roll() * attacker:getStat('level') * 2
					if rolls[1] == rolls[2] and rolls[2] == rolls[3] then
						dmg = dmg * roll()
					end
				end
			else
		--]]

	end
	if isDefenseType then
		item.physDefense = peek(0x14 + itemStatAddr)
		item.magicDefense = peek(0x15 + itemStatAddr)
		item.elementsAbsorb = elementSection(peek(0x16 + itemStatAddr))
		item.elementsImmune = elementSection(peek(0x17 + itemStatAddr))
		item.elementsWeak = elementSection(0x18 + itemStatAddr)
	end
	if itemType == 'Item' then
		item.pointsGiven = peek(0x14 + itemStatAddr)

		local removed = peek(0x13 + itemStatAddr) & 0x20 == 0x20
		local fieldName = removed and 'attributesRemoved' or 'attributes'
		for k,v in pairs(buildAttributes(fieldName, 0x15 + itemStatAddr, 4) or {}) do
			item[k] = v
		end
	end

	if isEquippable then
		for k,v in pairs(buildAttributes('attributesImmune', 6 + itemStatAddr, 2, 1, 16) or {}) do
			item[k] = v
		end

		for k,v in pairs(
			buildAttributes(
				'attributes',
				-- lo byte: 0x19	-- not for weapon, but shouldn't be set for them (?)
				-- hi byte: 0x08
				peek(0x19 + itemStatAddr) | (peek(8 + itemStatAddr) << 8),
				9,
				24
			) or {}
		) do
			item[k] = v
		end

		item.physEvade = evadeFunc(0xF & peek(0x1A + itemStatAddr))
		item.magicEvade = evadeFunc(0xF & (peek(0x1A + itemStatAddr) >> 4))
	end

	do
		local x = peek(0x1B + itemStatAddr)
		if itemType == 'Weapon' then
			x = bit.band(bit.rshift(x, 4), 0xF)+1	-- use high nibble for weapons
			local t = ({
				nil,
				'steal item',
				{"'attack up for higher hp', undefendable=true", 'noquotes'},
				'xzone kill',
				'double damage to humans',
				{"nil, drains=true", 'noquotes'},
				{"nil, drains=true, affectsMP=true", 'noquotes'},
				{"nil, usesMPForCritical=true", 'noquotes'},
				nil,
				{"'dice', alwaysHit=true", 'noquotes'},
				{"'attack up for lower hp', undefendable=true", 'noquotes'},
				'wind',
				'recover hp',
				'kill',
				{"nil, usesMPForCritical=true, chanceToBreak=true", 'noquotes'},
				{'error("more mp for mortal blows ... this is used?")', 'noquotes'},		-- not used?
			})[x]
			item.specialAction = t
		elseif itemType == 'Item' then	-- item
			item.specialAction = ({
				nil,
				'summon random esper',
				'superball',
				'remove character from battle',
				'elixir',
				'remove party from battle',
				'lure in Gau',
			})[x+1]
		end
	end

	item.evadeExtraFlag = 4 == 4 & peek(0x1B + itemStatAddr)
	item.price = peekw(0x1C + itemStatAddr)

	local colosseumAddr = colosseumBlobAddr + 4 * itemIndex
	-- monster index
	item.colosseumMonster = peek(0 + colosseumAddr)
	-- item index
	item.colosseumWinItem = peek(2 + colosseumAddr)
	item.colosseumHideName = peek(3 + colosseumAddr) ~= 0
	--]=]

	return item, itemIndex+1
end):append(range(0,numEspers-1):mapi(|esperIndex|do
	local esperStatAddr = esperStatBlobAddr + esperIndex * 11
	local esper = {
		name = esperNames![1 + esperIndex],
		type = 'Accessory',
		jobsCanUse = 'any',
		spells = range(0,4):mapi(|i,_,t|do
			local rate = peek(0 + 5 * i + esperStatAddr)
			local spell = peek(1 + 5 * i + esperStatAddr)
			if spell < 0xFF then
				return {
					rate = rate+1,
					spell = spell,	-- TODO map to spells[]
				}, #t+1
			end
		end),
	}
	local ec = esperCharModifier[1+peek(0xA + esperStatAddr)]
	if ec then
		esper.onLevelUp = ec.onLevelUp
		esper.onExpGain = ec.onExpGain
	end
	return esper
end))
:mapi(|itemDesc| Item:subclass(itemDesc))
	:setmetatable(nil)

applyNamedFields(items)

-- here define Item.__lt so it can local scope reference items without a require circular dependency...
Item.__lt=|a,b|do
	return (items:findi(getmetatable(a)) or 0) < (items:findi(getmetatable(b)) or 0)
end

-- also this for scope's sake ...
-- that means now I have to take special care with require order ...
local getItem = |index|do
	if index == 0xff then return end
	return items![index+1]
end
require 'dbgen'.getItem = getItem

for _,char in ipairs(charBaselineStats) do
	for _,field in ipairs(equipFields) do
		if char[field] then	-- equipEsper is missing
			char[field] = getItem(char[field])
		end
	end
end

return items
