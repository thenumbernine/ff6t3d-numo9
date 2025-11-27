local monsterStatBlobAddr = blobaddr('data', blobIndex.monsters)
local monsterItemBlobAddr = blobaddr('data', blobIndex.monsterItems)
local monsterAttackBlobAddr = blobaddr('data', blobIndex.monsterSpells)
local monsterSketchBlobAddr = blobaddr('data', blobIndex.monsterSketches)
local monsterRageBlobAddr = blobaddr('data', blobIndex.monsterRages)
local monsterNameBlobAddr = blobaddr('data', blobIndex.monsterNames)
local monsterAttackNameBlobAddr = blobaddr('data', blobIndex.monsterAttackNames)
local morphSetBlobAddr = blobaddr('data', blobIndex.monsterMetamorphSets)

-- mod/ff6/dbgen/genenemydb.lua:

local numMonsters = 0x180
local monsterNames = makeUniqueNameList(numMonsters, {
	{offset=monsterNameBlobAddr, size=0xA, count=numMonsters},
})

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
		elementsHalf = elementSection(peek(0x16 + monsterStatAddr)),
		elementsAbsorb = elementSection(peek(0x17 + monsterStatAddr)),
		elementsWeak = elementSection(peek(0x18 + monsterStatAddr)),
		elementsImmune = elementSection(peek(0x19 + monsterStatAddr)),
		specialAttack = peek(0x1F + monsterStatAddr),
		specialAttackName = monsterAttackNames[1+monsterIndex],
		attackImage = peek(0x1A + monsterStatAddr),

		-- items:
		rareSteal = getItem(peek(0 + monsterItemAddr)),
		commonSteal = getItem(peek(1 + monsterItemAddr)),
		rareReceive = getItem(peek(2 + monsterItemAddr)),
		commonReceive = getItem(peek(3 + monsterItemAddr)),

		-- spells:
		attacks = range(0,3):mapi(|j,_,t|
			(getSpell(peek(j + monsterAttackAddr)), #t+1)
		),
		sketches = range(0,1):mapi(|j,_,t|
			(getSpell(peek(j + monsterSketchAddr)), #t+1)
		),
		rages = monsterIndex < 0x100 and range(0,1):mapi(|j,_,t|
			(getSpell(peek(j + monsterRageAddr)), #t+1)
		),
	}
	for k,v in pairs(buildAttributes('attributesImmune', 0x1B + monsterStatAddr, 1, 1, 8) or {}) do
		e[k] = v
	end
	for k,v in pairs(buildAttributes('attributes', 0x1B + monsterStatAddr, 4) or {}) do
		e[k] = v
	end

	local morphChance = 7 & (peek(0x11 + monsterStatAddr) >> 5)
	if morphChance < 7 then
		e.morphResist = mapMorphResist[morphChance+1]
		local morphSet = 0x1F & peek(0x12 + monsterStatAddr)
		if morphSet >= 0 and morphSet < morphSetCount then
			local morphSetAddr = morphSetBlobAddr + morphSet * morphSetSize

			-- items it could turn into
			e.morphSet = range(0,morphSetSize-1):mapi(|j,_,t|
				(getItem(peek(morphSetAddr+j)), #t+1)
			)
		end
	end

	return e
end):setmetatable(nil)

applyNamedFields(monsterStats)
