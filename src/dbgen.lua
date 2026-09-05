-- mod/ff6/dbgen/common.lua:


-- still used in items.lua
local makeFlagSection = |flags| do
	return |x|do
		local set = {}
		for i=1,#flags do
			if (x >> (i-1)) & 1 ~= 0 then
				set[flags[i]] = true
			end
		end
		return set
	end
end

local elements = table{
	'fire',
	'ice',
	'thunder',
	'poison',
	'wind',
	'pearl',
	'earth',
	'water',
}

local attributes = {
	'Dark',
	'Zombie',
	'Poison',
	nil,			-- magitek for characters.  only ever shows up on (a lot of) enemies' immunities though (???)
	'Clear',
	'Imp',
	'Petrify',
	nil,			-- 'Dead',

	'Condemned',
	nil,			-- near fatal
	'Image',
	'Mute',
	'Berzerk',
	'Confuse',
	'Seizure',
	'Sleep',

	'Float',		-- float from Cherub Down / on all flying enemies
	'Regen',
	'Slow',
	'Haste',
	'Stop',
	'Shell',
	'Safe',
	'Reflect',

	nil,			-- whether gau is raging
	'Frozen',
	'Reraise',		-- life3
	nil,			-- weird morphed terra state
	nil,			-- weird casting state
	nil,			-- sneezed... TODO - remove from attributes
	nil,			-- interceptor is blocking...
	'Float',		-- float from Float the spell / on no enemies but Pirahna.  TODO - merge with other float
}


local targetingSection = |x| do
	local t = table()
	if 1 == 1 & x then t:insert'chooseTarget' end
	if 2 == 2 & x then t:insert'cantChangeParty' end
	if 0 == (x >> 2) & 3 then t:insert'targetUnit' end
	if 1 == (x >> 2) & 3 then t:insert'targetAll' end
	if 2 == (x >> 2) & 3 then t:insert'targetGroup' end
	if 3 == (x >> 2) & 3 then t:insert'targetParty' end
	if 0x10 == 0x10 & x then t:insert'autoConfirm' end
	if 0x20 == 0x20 & x then t:insert'canToggleMultiple' end
	if 0x40 == 0x40 & x then t:insert'startOnEnemy' end
	if 0x80 == 0x80 & x then t:insert'roulette' end
	return t
end


-- mod/ff6/dbgen/database.lua


local buildRangeFromTargetingFlags = |targeting|do
	local rangeinfo = {5,99}
	local area = {0,0}
	if not (targeting.startOnEnemy or targeting.chooseTarget) then
		rangeinfo = {1,99}
	end
	if targeting.targetUnit then	--unit (just about everything)
		if not targeting.canToggleMultiple then
			area = {0,1}
		else
			area = {1,1}
		end
		if targeting.startOnEnemy or targeting.chooseTarget then
			rangeinfo = {3,99}
		end
	elseif targeting.targetAll then	--all (quake, wwind, merton)
		rangeinfo = {0,0}
		area = {10,99}
	elseif targeting.targetGroup then	--group (xzone, vanish, haste2, slow2)
		area = {2,1}
		if targeting.startOnEnemy or targeting.chooseTarget then
			rangeinfo = {4,99}
		end
	elseif targeting.targetParty then	--party (espers, quartr, meteor, ultima)
		area = {3,1}
	end

	local s = table{range=rangeinfo, area=area}
	if targeting.cantChangeParty then
		if targeting.startOnEnemy then
			s.enemiesOnly = true
		else
			s.alliesOnly = true
		end
	end

	return s
end

local buildRangeFromTargeting = |addr| do
	local targeting = {}
	for _,k in ipairs(targetingSection(peek(addr))) do
		targeting[k] = true
	end
	return buildRangeFromTargetingFlags(targeting)
end

-- just used with dbgen

return {
	makeFlagSection = makeFlagSection,
	elements = elements,
	attributes = attributes,
	targetingSection = targetingSection,
	buildRangeFromTargetingFlags = buildRangeFromTargetingFlags,
	buildRangeFromTargeting = buildRangeFromTargeting,
}
