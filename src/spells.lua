--[[
this was before trasnspile-caching to save on load time 
now I can use lua generated tables
--]]
local spells = require 'ff6.spells'
-- and idk why but I made it 1-based here so ...
spells = table.map(spells, |spell,i| do
	-- insert default range based on targeting while we're here
	for k,v in pairs(require 'dbgen'.buildRangeFromTargetingFlags(spell.targeting)) do
		spell[k] = v
	end
	return spell,i+1
end):setmetatable(nil)

local applyNamedFields = require 'util'.applyNamedFields
applyNamedFields(spells)

-- define here for scope's sake
local getSpell = |index| do
	if index == 0xff then return end
	return spells![index+1]
end
require 'dbgen'.getSpell = getSpell

return spells
