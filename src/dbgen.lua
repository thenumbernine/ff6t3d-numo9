local ifNot0 = |x| x ~= 0 and x or nil
local ifLessThan255 = |x| x < 255 and x or nil

-- mod/ff6/dbgen/text.lua:

local gameToAsciiChar = {
'A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P',
'Q','R','S','T','U','V','W','X','Y','Z','a','b','c','d','e','f',
'g','h','i','j','k','l','m','n','o','p','q','r','s','t','u','v',
'w','x','y','z','0','1','2','3','4','5','6','7','8','9','!','?',
'/',':','"',"'",'-','.',',','_',';','#','+','(',')','%','~','*',
' ',' ','=','`',nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,
nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,' ',' ',' ',' ',' ',
nil,nil,nil,nil,nil,nil,nil,nil,nil,'{','}',' ',' ',' ',' ',nil};

--[[
' ',' ','=','`', 24, 26,192,  1,  2,  3,  4,  5,  6,  7,  8,179,
180,181,182,183,184,185,186,187,178,177,176,' ',' ',' ',' ',' ',
188,189,190,191,192,193,194,195,196,'{','}',' ',' ',' ',' ',nil};
--]]

local gameToAsciiStr = |s|do
	return (s:gsub('.', |x| do
		x = x:byte()
		if x < 0x80 then return '' end
		x = gameToAsciiChar[x-0x80+1]
		if x == nil then x = '' end
		return x
	end))
end

-- mod/ff6/dbgen/common.lua:

-- TODO are these somewhere else? main.lua? common.lua?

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
	'Freeze',
	'Reraise',		-- life3
	nil,			-- weird morphed terra state
	nil,			-- weird casting state
	nil,			-- sneezed... TODO - remove from attributes
	nil,			-- interceptor is blocking...
	'Float',		-- float from Float the spell / on no enemies but Pirahna.  TODO - merge with other float
}



local elementSection = makeFlagSection(elements)
local attributeSection = makeFlagSection(attributes)

local makeUniqueName = |name, names| do
	local check
	for ch=1,100 do
		check = name
		if ch > 1 then
			check = check .. ' #' .. ch
		end
		local found = false
		for _,n in ipairs(names) do
			if check == n then
				found = true
			end
		end
		if not found then
--			if ch > 1 then error('had to permute name '..name..' to '..check) end
			return check
		end
	end
	error("couldn't find any unique permutations of "..name)
end

-- index is 1-based
local getNameFromRanges = |index, ranges| do
	for _,range in ipairs(ranges) do
		local rangeStartIndex = (range.indexOffset or 0) + 1
		if index >= rangeStartIndex
		and index <= rangeStartIndex + range.count - 1
		then
			local romOffset = range.offset + range.size * (index - rangeStartIndex)
			return gameToAsciiStr(strcpy(romOffset, range.size))
		end
	end
end


local makeUniqueNameList = |num, ranges| do
	local list = {}
	for i=1,num do
		list[i] = makeUniqueName(
			getNameFromRanges(i, ranges),
			list)
	end
	return list
end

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

local valueForData = |addr, byteOffset, byteSize, bitOffset, bitSize| do
	if not byteSize then byteSize = 1 end
	local value = 0
	for j=byteSize,1,-1 do
		value <<= 8
		value |= peek(addr + byteOffset + j-1)
	end
	if bitOffset then value >>= bitOffset end
	if bitSize then value &= (1 << bitSize)-1 end
	return value
end


-- returns f1=true, f2=true, ...
local buildFlagsFromField = |addr, len, flags, flagStart, flagEnd| do
	local s = {}
	local flagIndex = flagStart or 1
	for xpos=0,len-1 do
		local xbyte = peek(addr + xpos)
		for bitpos=1,8 do
			if xbyte & (1 << (bitpos-1)) ~= 0 then
				local flag = flags[flagIndex]
				if flag then
					s[flag] = true
				end
			end
			flagIndex += 1
			if flagEnd and flagIndex > flagEnd then break end
		end
		if flagEnd and flagIndex > flagEnd then break end
	end
	return next(s) and s or nil
end

-- returns {f1, f2, ...}
local buildTableFromField = |addr, len, flags, flagStart, flagEnd| do
	local s = table()
	local flagIndex = flagStart or 1
	for xpos=0,len-1 do
		local xbyte = peek(addr + xpos)
		for bitpos=1,8 do
			if xbyte & (1 << (bitpos-1)) ~= 0 then
				local flag = flags[flagIndex]
				if flag then
					s:insert(flag)
				end
			end
			flagIndex += 1
			if flagEnd and flagIndex > flagEnd then break end
		end
		if flagEnd and flagIndex > flagEnd then break end
	end
	return next(s) and s or nil
end

local buildAttributes = |fieldname, addr, len, flagStart, flagEnd| do
	local t = buildTableFromField(addr, len, attributes, flagStart, flagEnd)

	local s = {}
	if t then
		s[fieldname] = t
	end

	flagStart = flagStart or 1

	-- now add modifiers for death and remove-from-battle
	-- 1-based, death is 8.  0-based, death is 7
	local deathFlagIndex = (flagStart-1)+7
	if valueForData(addr, 0, 1, deathFlagIndex, 1) ~= 0 then	-- has death
		if fieldname == 'attributes' then
			s.takesLife = true
		elseif fieldname == 'attributesRemoved' then
			s.givesLife = true
		elseif fieldname == 'attributesImmune' then
			s.protectionFromDeath = true		-- same as memento ring?  is this memento ring?
		else
			error('unknown attribute field '..tostring(fieldname))
		end
	end

	local removeFlagIndex = (flagStart-1)+29
	local removeFlagByte = math.floor(removeFlagIndex/8)
	local removeFlagBit = removeFlagIndex - 8*removeFlagByte

	-- this wasnt there beofre
	-- but before it was using a value and not addr
	-- so i'm betting it was skipping remove-flags from when the value was less than this many bytes...
	if removeFlagByte < len
	and valueForData(addr, removeFlagByte, 1, removeFlagBit, 1) ~= 0
	then
		if fieldname == 'attributes' then
			s.removesFromBattle = true
		elseif fieldname == 'attributesRemoved' then
			s.returnsToBattle = true		-- Life and Life2 do this, as well as 'givesLife'
		else
			error('unknown attribute field '..tostring(fieldname))
		end
	end

	return next(s) and s or nil
end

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
	ifNot0 = ifNot0,
	ifLessThan255 = ifLessThan255,
	gameToAsciiChar = gameToAsciiChar,
	gameToAsciiStr = gameToAsciiStr,
	makeFlagSection = makeFlagSection,
	elements = elements,
	attributes = attributes,
	elementSection = elementSection,
	attributeSection = attributeSection,
	makeUniqueName = makeUniqueName,
	getNameFromRanges = getNameFromRanges,
	makeUniqueNameList = makeUniqueNameList,
	targetingSection = targetingSection,
	valueForData = valueForData,
	buildFlagsFromField = buildFlagsFromField,
	buildTableFromField = buildTableFromField,
	buildAttributes = buildAttributes,
	buildRangeFromTargetingFlags = buildRangeFromTargetingFlags,
	buildRangeFromTargeting = buildRangeFromTargeting,
}
