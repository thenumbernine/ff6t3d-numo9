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
