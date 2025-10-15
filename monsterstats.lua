--[[
data blobs:
0 = 0xF0000, 0x3000	= monsters: 0x20[0x180]
1 = 0xF3000, 0x600	= monster items: 4[0x180]
2 = 0xF3D00, 0x600	= monster spells: 4[0x180]
3 = 0xF4300, 0x300	= monster sketches: 2[0x180]
4 = 0xF4600, 0x200	= monster rages: 2[0x100]
5 = 0xFC050, 0xF00	= monster names 0xA[0x180]
6 = 0xFD0D0, 0xF00	= monster attack names 0xA[0x180]
7 = 0x047f40, 4*0x1A = monster metamorph sets 4[0x1A]
--]]
local monsterStatBlobAddr = blobaddr('data', 0)
local monsterItemBlobAddr = blobaddr('data', 1)
local monsterAttackBlobAddr = blobaddr('data', 2)
local monsterSketchBlobAddr = blobaddr('data', 3)
local monsterRageBlobAddr = blobaddr('data', 4)
local monsterNameBlobAddr = blobaddr('data', 5)
local monsterAttackNameBlobAddr = blobaddr('data', 6)
local morphSetBlobAddr = blobaddr('data', 7)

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

local elements = {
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
	nil,			-- magitech for characters.  only ever shows up on (a lot of) enemies' immunities though (???)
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


local numMonsters = 0x180
local monsterNames = makeUniqueNameList(
	numMonsters, 
	{
		{
			offset = monsterNameBlobAddr,
			size = 0xA,
			count = numMonsters,
		},
	}
)

local monsterAttackNames = makeUniqueNameList(
	numMonsters, 
	{
		{
			offset = monsterAttackNameBlobAddr,
			size = 0xA,
			count = numMonsters,
		},
	}
)
-- mod/ff6/dbgen/database.lua

-- returns {f1, f2, ...}
-- NOTICE - requires raw=true, which is incompatible with bit offsets / sizes
local buildTableFromField = |x, flags, flagStart, flagEnd| do
	assert.type(x, 'string')
	local s = table()
	s:insert('{')
	local found

	local flagIndex = flagStart or 1
	for xpos=1,#x do
		local xbyte = x:sub(xpos,xpos):byte()
		for bitpos=1,8 do
			if bit.band(xbyte, bit.lshift(1, bitpos-1)) ~= 0 then
				local flag = flags[flagIndex]
				if flag then
					if found then s:insert(', ') end
					s:insert(('%q'):format(flag))
					found = true
				end
			end
			flagIndex = flagIndex + 1
			if flagEnd and flagIndex > flagEnd then break end
		end
		if flagEnd and flagIndex > flagEnd then break end
	end
	s:insert('}')
	if found then return s:concat(), 'noquotes' end
end

local buildAttributes = |x, flagStart, flagEnd| do
--[===[ TODO STILL
	local t = buildTableFromField(x, attributes, flagStart, flagEnd)

	local s = table()
	if t then
		s:insert(fieldname..'='..t)
	end
	
	flagStart = flagStart or 1
	
	-- now add modifiers for death and remove-from-battle
	-- 1-based, death is 8.  0-based, death is 7
	local deathFlagIndex = (flagStart-1)+7
	if valueForData(x, 0, 1, deathFlagIndex, 1) ~= 0 then	-- has death
		if fieldname == 'attributes' then
			s:insert('takesLife=true')
		elseif fieldname == 'attributesRemoved' then
			s:insert('givesLife=true')
		elseif fieldname == 'attributesImmune' then
			s:insert('protectionFromDeath=true')		-- same as memento ring?  is this memento ring?
		else
			error('unknown attribute field '..tostring(fieldname))
		end
	end
	
	local removeFlagIndex = (flagStart-1)+29
	local removeFlagByte = math.floor(removeFlagIndex/8)
	local removeFlagBit = removeFlagIndex - 8*removeFlagByte
	if valueForData(x, removeFlagByte, 1, removeFlagBit, 1) ~= 0 then
		if fieldname == 'attributes' then
			s:insert('removesFromBattle=true')
		elseif fieldname == 'attributesRemoved' then
			s:insert('returnsToBattle=true')		-- Life and Life2 do this, as well as 'givesLife'
		else
			error('unknown attribute field '..tostring(fieldname))
		end
	end
	
	if #s > 0 then
		return s:concat(', '), 'noquotes'
	end
--]===]
end



-- mod/ff6/dbgen/genenemydb.lua:

local morphSetSize = 4
local morphSetCount = 0x1A

local mapMorphResist = table{255, 192, 128, 64, 32, 16, 8}:mapi(|x| x/255)

monsterStats = range(0,numMonsters-1):mapi(|monsterIndex| do
	local monsterStatAddr = monsterStatBlobAddr + monsterIndex * 0x20
	local monsterItemAddr = monsterItemBlobAddr + monsterIndex * 4
	local monsterAttackAddr = monsterAttackBlobAddr + monsterIndex * 4
	local monsterSketchAddr = monsterSketchBlobAddr + monsterIndex * 2
	local monsterRageAddr = monsterRageBlobAddr + monsterIndex * 2
	local e = {
		name = monsterNames[1+monsterIndex],
		speed = peek(0 + monsterStatAddr),
		physPower = peek(1 + monsterStatAddr),
		hitChance = peek(2 + monsterStatAddr),
		physEvade = peek(3 + monsterStatAddr),
		magicEvade = peek(4 + monsterStatAddr),
		physDefense= peek(5 + monsterStatAddr),
		magicDefense = peek(6 + monsterStatAddr),
		magicPower = peek(7 + monsterStatAddr),
		hpMax = peekw(8 + monsterStatAddr),
		mpMax = peekw(0xA + monsterStatAddr),
		expGiven = peekw(0xC + monsterStatAddr),
		gold = peekw(0xE + monsterStatAddr),
		level = peek(0x10 + monsterStatAddr),
		livesByMp = 1 == 1 & peek(0x12 + monsterStatAddr) or nil,
		noName = 4 == 4 & peek(0x12 + monsterStatAddr) or nil,
		human = 0x10 == 0x10 & peek(0x12 + monsterStatAddr) or nil,
		critHitIfImp = 0x40 == 0x40 & peek(0x12 + monsterStatAddr) or nil,
		undead = 0x80 == 0x80 & peek(0x12 + monsterStatAddr) or nil,
		hardToRun = 1 == 1 & peek(0x13 + monsterStatAddr) or nil,
		attackFirst = 2 == 2 & peek(0x13 + monsterStatAddr) or nil,
		cannotSuplex = 4 == 4 & peek(0x13 + monsterStatAddr) or nil,
		cannotEscape = 8 == 8 & peek(0x13 + monsterStatAddr) or nil,
		cannotScan = 0x10 == 0x10 & peek(0x13 + monsterStatAddr) or nil,
		cannotSketch = 0x20 == 0x20 & peek(0x13 + monsterStatAddr) or nil,
		specialEvent = 0x40 == 0x40 & peek(0x13 + monsterStatAddr) or nil,
		cannotControl = 0x80 == 0x80 & peek(0x13 + monsterStatAddr) or nil,
		attributesImmune = buildAttributes(peek(0x14 + monsterStatAddr), 1, 8),
		elementsHalf = elementSection(peek(0x16 + monsterStatAddr)),
		elementsAbsorb = elementSection(peek(0x17 + monsterStatAddr)),
		elementsWeak = elementSection(peek(0x18 + monsterStatAddr)),
		elementsImmune = elementSection(peek(0x19 + monsterStatAddr)),
		attributes = buildAttributes(peekl(0x1B + monsterStatAddr)),
		specialAttack = peek(0x1F + monsterStatAddr),
		specialAttackName = monsterAttackNames[1+monsterIndex], 
		
		-- items table:
		attackImage = ifLessThan255(peek(0x1A + monsterStatAddr)),
		rareSteal = ifLessThan255(peek(0 + monsterItemAddr)),
		commonSteal = ifLessThan255(peek(1 + monsterItemAddr)),
		rareReceive = ifLessThan255(peek(2 + monsterItemAddr)),
		commonReceive = ifLessThan255(peek(3 + monsterItemAddr)),
		
		-- spells table:
		attacks = range(0,3):mapi(|j| 
			ifLessThan255(peek(j + monsterAttackAddr))
		),
		sketches = range(0,1):mapi(|j| 
			ifLessThan255(peek(j + monsterSketchAddr))
		),
		rages = monsterIndex < 0x100 and range(0,1):mapi(|j| 
			ifLessThan255(peek(j + monsterRageAddr))
		),
	}

	local morphChance = 7 & (peek(0x11 + monsterStatAddr) >> 5)
	if morphChance < 7 then
		e.morphResist = mapMorphResist[morphChance+1]
		local morphSet = 0x1F & peek(0x12 + monsterStatAddr)
		if morphSet >= 0 and morphSet < morphSetCount then
			local morphSetAddr = morphSetBlobAddr + morphSet * morphSetSize
			-- 0-based indexes of items it could turn into
			e.morphSet = range(0,morphSetSize-1):mapi(|j| peek(morphSetAddr+j))
		end
	end
	
	return e
end)

applyNamedFields(monsterStats)
