do	-- file scope block

local monsterStatBlobAddr = blobaddr('data', dataBlobIndexForName.monsters)
local monsterItemBlobAddr = blobaddr('data', dataBlobIndexForName.monsterItems)
local monsterAttackBlobAddr = blobaddr('data', dataBlobIndexForName.monsterSpells)
local monsterSketchBlobAddr = blobaddr('data', dataBlobIndexForName.monsterSketches)
local monsterRageBlobAddr = blobaddr('data', dataBlobIndexForName.monsterRages)
local monsterNameBlobAddr = blobaddr('data', dataBlobIndexForName.monsterNames)
local monsterAttackNameBlobAddr = blobaddr('data', dataBlobIndexForName.monsterAttackNames)
local morphSetBlobAddr = blobaddr('data', dataBlobIndexForName.monsterMetamorphSets)

local numMonsterBattleFormations = 0x240
local monsterBattleFormationAddr = blobaddr('data', dataBlobIndexForName.monsterBattleFormations)
assert.eq(blobsize('data', dataBlobIndexForName.monsterBattleFormations), numMonsterBattleFormations * 0xf)

local monsterBattleFormation2Addr = blobaddr('data', dataBlobIndexForName.monsterBattleFormation2s)
local monsterBattleFormationMPGivenAddr = blobaddr('data', dataBlobIndexForName.monsterBattleFormationMPGiven)

local monsterRandomBattleAddr = blobaddr('data', dataBlobIndexForName.monsterRandomBattles)
assert.eq(blobsize('data', dataBlobIndexForName.monsterRandomBattles), 0x100 * 4 * 2)	-- uint16_t[4]


-- monster-sheet-info.lua:

-- maps from 1-based monsterstats.lua index to unique monster index below (first of the same image)
local monsterSheetInfoIndex = {0, 1, 2, 3, 4, 5, 6, 4, 8, 9, 10, 11, 12, 13, 14, 15, 16, 1, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 87, 54, 93, 94, 95, 14, 97, 98, 99, 0, 1, 2, 3, 5, 8, 9, 10, 11, 12, 14, 15, 16, 26, 18, 19, 20, 21, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 57, 67, 56, 57, 59, 60, 61, 62, 63, 66, 65, 66, 68, 69, 70, 32, 72, 73, 75, 99, 77, 78, 79, 171, 81, 82, 83, 175, 24, 89, 54, 93, 94, 95, 90, 97, 98, 58, 0, 16, 74, 3, 9, 10, 14, 5, 2, 23, 8, 11, 21, 1, 88, 18, 25, 26, 40, 41, 27, 70, 47, 19, 49, 28, 20, 35, 29, 63, 34, 66, 70, 71, 72, 78, 79, 77, 32, 93, 39, 67, 31, 90, 42, 6, 46, 94, 234, 41, 43, 45, 50, 77, 82, 90, 83, 175, 19, 20, 68, 247, 25, 249, 250, 251, 67, 65, 69, 84, 256, 256, 66, 259, 260, 260, 262, 263, 264, 265, 266, 267, 267, 269, 269, 271, 271, 273, 273, 275, 276, 276, 278, 279, 250, 32, 0, 283, 249, 285, 286, 287, 288, 289, 13, 291, 4, 82, 294, 295, 296, 297, 298, 10, 300, 301, 301, 64, 8, 55, 90, 15, 308, 309, 83, 37, 84, 250, 314, 315, 283, 317, 317, 319, 320, 321, 322, 13, 276, 325, 326, 327, 328, 33, 330, 34, 39, 20, 2, 1, 38, 35, 37, 36, 340, 340, 14, 38, 38, 38, 38, 38, 38, 38, 38, 38, 294, 294, 294, 9, 247, 234, 266, 359, 301, 247, 22, 22, 22, 22, 0, 0, 0, 62, 0, 330, 0, 1, 2, 0, 0, 1, 265, 262, 0, 279, 0, 0, 384, 385, 264, 387, 388, 389, 390, 391, 392, 393, 394, 395, 396, 397, 398, 399, 0, 401, 402, 403, 404, 405, 406, 407, 408, 409, 410, 411, 412, 412, 414, 0}

-- first of 11 sheets:
local monsterSheetIndex = sheetBlobIndexForName!['Monsters #1']
local monsterPaletteIndex = paletteBlobIndexForName!['Monsters #1']

--local monsterSheetInfo[monsterIndex] =
-- .sheet = sheet #
-- .pos = xy in 8x8 tiles
-- .size = wh in 8x8 tiles
-- TODO reindex by offset
local monsterSheetInfo = {
	[0]={pos={0, 0}, sheet=monsterSheetIndex, size={4, 6}},
	[1]={pos={4, 0}, sheet=monsterSheetIndex, size={4, 6}},
	[2]={pos={8, 0}, sheet=monsterSheetIndex, size={7, 8}},
	[3]={pos={15, 0}, sheet=monsterSheetIndex, size={6, 8}},
	[4]={pos={21, 0}, sheet=monsterSheetIndex, size={8, 8}},
	[5]={pos={0, 6}, sheet=monsterSheetIndex, size={8, 8}},
	[6]={pos={8, 8}, sheet=monsterSheetIndex, size={8, 8}},
	[8]={pos={16, 8}, sheet=monsterSheetIndex, size={4, 4}},
	[9]={pos={20, 8}, sheet=monsterSheetIndex, size={6, 7}},
	[10]={pos={26, 8}, sheet=monsterSheetIndex, size={5, 6}},
	[11]={pos={0, 14}, sheet=monsterSheetIndex, size={6, 6}},
	[12]={pos={16, 15}, sheet=monsterSheetIndex, size={8, 8}},
	[13]={pos={24, 15}, sheet=monsterSheetIndex, size={7, 8}},
	[14]={pos={6, 16}, sheet=monsterSheetIndex, size={6, 6}},
	[15]={pos={0, 22}, sheet=monsterSheetIndex, size={8, 8}},
	[16]={pos={0, 0}, sheet=monsterSheetIndex+1, size={10, 10}},
	[18]={pos={12, 16}, sheet=monsterSheetIndex, size={4, 4}},
	[19]={pos={12, 20}, sheet=monsterSheetIndex, size={4, 4}},
	[20]={pos={16, 23}, sheet=monsterSheetIndex, size={6, 7}},
	[21]={pos={22, 23}, sheet=monsterSheetIndex, size={6, 6}},
	[22]={pos={10, 0}, sheet=monsterSheetIndex+1, size={10, 10}},
	[23]={pos={8, 22}, sheet=monsterSheetIndex, size={4, 4}},
	[24]={pos={16, 12}, sheet=monsterSheetIndex, size={4, 3}},
	[25]={pos={8, 26}, sheet=monsterSheetIndex, size={6, 6}},
	[26]={pos={20, 0}, sheet=monsterSheetIndex+1, size={6, 5}},
	[27]={pos={20, 5}, sheet=monsterSheetIndex+1, size={8, 6}},
	[28]={pos={0, 10}, sheet=monsterSheetIndex+1, size={7, 5}},
	[29]={pos={7, 10}, sheet=monsterSheetIndex+1, size={8, 7}},
	[30]={pos={15, 11}, sheet=monsterSheetIndex+1, size={7, 6}},
	[31]={pos={0, 17}, sheet=monsterSheetIndex+1, size={11, 8}},
	[32]={pos={22, 11}, sheet=monsterSheetIndex+1, size={8, 12}},
	[33]={pos={28, 23}, sheet=monsterSheetIndex, size={4, 4}},
	[34]={pos={11, 17}, sheet=monsterSheetIndex+1, size={8, 6}},
	[35]={pos={11, 23}, sheet=monsterSheetIndex+1, size={8, 8}},
	[36]={pos={0, 0}, sheet=monsterSheetIndex+2, size={12, 12}},
	[37]={pos={12, 0}, sheet=monsterSheetIndex+2, size={8, 12}},
	[38]={pos={19, 23}, sheet=monsterSheetIndex+1, size={11, 8}},
	[39]={pos={20, 0}, sheet=monsterSheetIndex+2, size={7, 8}},
	[40]={pos={28, 27}, sheet=monsterSheetIndex, size={4, 4}},
	[41]={pos={0, 25}, sheet=monsterSheetIndex+1, size={6, 6}},
	[42]={pos={20, 8}, sheet=monsterSheetIndex+2, size={8, 8}},
	[43]={pos={0, 12}, sheet=monsterSheetIndex+2, size={12, 8}},
	[44]={pos={26, 0}, sheet=monsterSheetIndex+1, size={4, 5}},
	[45]={pos={27, 0}, sheet=monsterSheetIndex+2, size={4, 8}},
	[46]={pos={28, 5}, sheet=monsterSheetIndex+1, size={4, 4}},
	[47]={pos={12, 12}, sheet=monsterSheetIndex+2, size={6, 6}},
	[48]={pos={6, 25}, sheet=monsterSheetIndex+1, size={4, 4}},
	[49]={pos={18, 16}, sheet=monsterSheetIndex+2, size={7, 7}},
	[50]={pos={25, 16}, sheet=monsterSheetIndex+2, size={7, 7}},
	[51]={pos={12, 18}, sheet=monsterSheetIndex+2, size={6, 5}},
	[52]={pos={28, 8}, sheet=monsterSheetIndex+2, size={4, 4}},
	[53]={pos={0, 20}, sheet=monsterSheetIndex+2, size={5, 5}},
	[54]={pos={5, 20}, sheet=monsterSheetIndex+2, size={6, 4}},
	[55]={pos={11, 23}, sheet=monsterSheetIndex+2, size={7, 8}},
	[56]={pos={18, 23}, sheet=monsterSheetIndex+2, size={6, 5}},
	[57]={pos={24, 23}, sheet=monsterSheetIndex+2, size={5, 4}},
	[58]={pos={0, 25}, sheet=monsterSheetIndex+2, size={8, 7}},
	[59]={pos={28, 12}, sheet=monsterSheetIndex+2, size={4, 4}},
	[60]={pos={24, 27}, sheet=monsterSheetIndex+2, size={6, 4}},
	[61]={pos={18, 28}, sheet=monsterSheetIndex+2, size={4, 4}},
	[62]={pos={0, 0}, sheet=monsterSheetIndex+3, size={12, 9}},
	[63]={pos={12, 0}, sheet=monsterSheetIndex+3, size={12, 10}},
	[64]={pos={24, 0}, sheet=monsterSheetIndex+3, size={8, 10}},
	[65]={pos={0, 9}, sheet=monsterSheetIndex+3, size={4, 4}},
	[66]={pos={4, 9}, sheet=monsterSheetIndex+3, size={8, 8}},
	[67]={pos={12, 10}, sheet=monsterSheetIndex+3, size={7, 8}},
	[68]={pos={19, 10}, sheet=monsterSheetIndex+3, size={8, 8}},
	[69]={pos={0, 17}, sheet=monsterSheetIndex+3, size={10, 8}},
	[70]={pos={27, 10}, sheet=monsterSheetIndex+3, size={4, 4}},
	[71]={pos={0, 13}, sheet=monsterSheetIndex+3, size={4, 4}},
	[72]={pos={10, 18}, sheet=monsterSheetIndex+3, size={6, 6}},
	[73]={pos={27, 14}, sheet=monsterSheetIndex+3, size={4, 4}},
	[74]={pos={16, 18}, sheet=monsterSheetIndex+3, size={6, 5}},
	[75]={pos={22, 18}, sheet=monsterSheetIndex+3, size={6, 6}},
	[76]={pos={29, 0}, sheet=monsterSheetIndex, size={3, 3}},
	[77]={pos={29, 3}, sheet=monsterSheetIndex, size={3, 4}},
	[78]={pos={16, 23}, sheet=monsterSheetIndex+3, size={6, 7}},
	[79]={pos={28, 18}, sheet=monsterSheetIndex+3, size={4, 4}},
	[80]={pos={22, 24}, sheet=monsterSheetIndex+3, size={7, 8}},
	[81]={pos={10, 24}, sheet=monsterSheetIndex+3, size={4, 4}},
	[82]={pos={0, 0}, sheet=monsterSheetIndex+4, size={4, 8}},
	[83]={pos={4, 0}, sheet=monsterSheetIndex+4, size={8, 13}},
	[84]={pos={0, 25}, sheet=monsterSheetIndex+3, size={4, 4}},
	[85]={pos={4, 25}, sheet=monsterSheetIndex+3, size={4, 5}},
	[86]={pos={29, 7}, sheet=monsterSheetIndex, size={1, 1}},
	[87]={pos={8, 28}, sheet=monsterSheetIndex+3, size={4, 4}},
	[88]={pos={12, 0}, sheet=monsterSheetIndex+4, size={9, 7}},
	[89]={pos={14, 24}, sheet=monsterSheetIndex, size={2, 3}},
	[90]={pos={21, 0}, sheet=monsterSheetIndex+4, size={4, 5}},
	[93]={pos={12, 28}, sheet=monsterSheetIndex+3, size={4, 4}},
	[94]={pos={25, 0}, sheet=monsterSheetIndex+4, size={4, 4}},
	[95]={pos={25, 4}, sheet=monsterSheetIndex+4, size={7, 7}},
	[97]={pos={12, 7}, sheet=monsterSheetIndex+4, size={8, 8}},
	[98]={pos={21, 5}, sheet=monsterSheetIndex+4, size={4, 4}},
	[99]={pos={0, 8}, sheet=monsterSheetIndex+4, size={4, 4}},
	[171]={pos={20, 11}, sheet=monsterSheetIndex+4, size={8, 7}},
	[175]={pos={28, 11}, sheet=monsterSheetIndex+4, size={4, 4}},
	[234]={pos={0, 13}, sheet=monsterSheetIndex+4, size={8, 8}},
	[247]={pos={8, 15}, sheet=monsterSheetIndex+4, size={5, 6}},
	[249]={pos={13, 18}, sheet=monsterSheetIndex+4, size={12, 8}},
	[250]={pos={25, 18}, sheet=monsterSheetIndex+4, size={5, 8}},
	[251]={pos={0, 21}, sheet=monsterSheetIndex+4, size={7, 6}},
	[256]={pos={0, 0}, sheet=monsterSheetIndex+5, size={8, 8}},
	[259]={pos={8, 0}, sheet=monsterSheetIndex+5, size={7, 10}},
	[260]={pos={15, 0}, sheet=monsterSheetIndex+5, size={12, 8}},
	[262]={pos={30, 7}, sheet=monsterSheetIndex, size={1, 1}},
	[263]={pos={15, 8}, sheet=monsterSheetIndex+5, size={11, 7}},
	[264]={pos={7, 21}, sheet=monsterSheetIndex+4, size={5, 6}},
	[265]={pos={12, 26}, sheet=monsterSheetIndex+4, size={6, 6}},
	[266]={pos={0, 10}, sheet=monsterSheetIndex+5, size={9, 10}},
	[267]={pos={9, 15}, sheet=monsterSheetIndex+5, size={8, 12}},
	[269]={pos={17, 15}, sheet=monsterSheetIndex+5, size={8, 12}},
	[271]={pos={25, 15}, sheet=monsterSheetIndex+5, size={7, 8}},
	[273]={pos={0, 0}, sheet=monsterSheetIndex+6, size={12, 8}},
	[275]={pos={12, 0}, sheet=monsterSheetIndex+6, size={12, 12}},
	[276]={pos={0, 20}, sheet=monsterSheetIndex+5, size={8, 9}},
	[278]={pos={18, 26}, sheet=monsterSheetIndex+4, size={6, 6}},
	[279]={pos={0, 12}, sheet=monsterSheetIndex+6, size={16, 16}},
	[283]={pos={27, 0}, sheet=monsterSheetIndex+5, size={4, 8}},
	[285]={pos={16, 12}, sheet=monsterSheetIndex+6, size={12, 8}},
	[286]={pos={24, 0}, sheet=monsterSheetIndex+6, size={8, 12}},
	[287]={pos={24, 26}, sheet=monsterSheetIndex+4, size={6, 6}},
	[288]={pos={26, 8}, sheet=monsterSheetIndex+5, size={4, 6}},
	[289]={pos={25, 23}, sheet=monsterSheetIndex+5, size={5, 6}},
	[291]={pos={16, 20}, sheet=monsterSheetIndex+6, size={10, 11}},
	[294]={pos={0, 27}, sheet=monsterSheetIndex+4, size={4, 4}},
	[295]={pos={0, 0}, sheet=monsterSheetIndex+7, size={15, 16}},
	[296]={pos={15, 0}, sheet=monsterSheetIndex+7, size={15, 16}},
	[297]={pos={0, 16}, sheet=monsterSheetIndex+7, size={16, 16}},
	[298]={pos={16, 16}, sheet=monsterSheetIndex+7, size={16, 16}},
	[300]={pos={4, 27}, sheet=monsterSheetIndex+4, size={7, 4}},
	[301]={pos={0, 0}, sheet=monsterSheetIndex+8, size={8, 6}},
	[308]={pos={9, 10}, sheet=monsterSheetIndex+5, size={5, 5}},
	[309]={pos={8, 27}, sheet=monsterSheetIndex+5, size={5, 5}},
	[314]={pos={28, 12}, sheet=monsterSheetIndex+6, size={4, 6}},
	[315]={pos={14, 27}, sheet=monsterSheetIndex, size={2, 5}},
	[317]={pos={19, 17}, sheet=monsterSheetIndex+1, size={3, 6}},
	[319]={pos={22, 29}, sheet=monsterSheetIndex, size={2, 3}},
	[320]={pos={28, 18}, sheet=monsterSheetIndex+6, size={4, 7}},
	[321]={pos={13, 27}, sheet=monsterSheetIndex+5, size={4, 4}},
	[322]={pos={26, 25}, sheet=monsterSheetIndex+6, size={4, 7}},
	[325]={pos={24, 29}, sheet=monsterSheetIndex, size={4, 3}},
	[326]={pos={31, 7}, sheet=monsterSheetIndex, size={1, 1}},
	[327]={pos={17, 27}, sheet=monsterSheetIndex+5, size={4, 4}},
	[328]={pos={8, 0}, sheet=monsterSheetIndex+8, size={8, 12}},
	[330]={pos={16, 0}, sheet=monsterSheetIndex+8, size={8, 8}},
	[340]={pos={21, 27}, sheet=monsterSheetIndex+5, size={4, 4}},
	[359]={pos={0, 8}, sheet=monsterSheetIndex+6, size={4, 4}},
	[384]={pos={24, 0}, sheet=monsterSheetIndex+8, size={6, 8}},
	[385]={pos={16, 8}, sheet=monsterSheetIndex+8, size={16, 10}},
	[387]={pos={0, 6}, sheet=monsterSheetIndex+8, size={4, 7}},
	[388]={pos={4, 12}, sheet=monsterSheetIndex+8, size={11, 7}},
	[389]={pos={15, 18}, sheet=monsterSheetIndex+8, size={6, 5}},
	[390]={pos={21, 18}, sheet=monsterSheetIndex+8, size={6, 8}},
	[391]={pos={0, 19}, sheet=monsterSheetIndex+8, size={12, 5}},
	[392]={pos={27, 18}, sheet=monsterSheetIndex+8, size={5, 5}},
	[393]={pos={0, 24}, sheet=monsterSheetIndex+8, size={12, 7}},
	[394]={pos={0, 0}, sheet=monsterSheetIndex+9, size={15, 10}},
	[395]={pos={15, 0}, sheet=monsterSheetIndex+9, size={8, 10}},
	[396]={pos={23, 0}, sheet=monsterSheetIndex+9, size={8, 10}},
	[397]={pos={0, 10}, sheet=monsterSheetIndex+9, size={16, 12}},
	[398]={pos={16, 10}, sheet=monsterSheetIndex+9, size={16, 12}},
	[399]={pos={0, 28}, sheet=monsterSheetIndex+6, size={14, 4}},
	[401]={pos={12, 23}, sheet=monsterSheetIndex+8, size={8, 7}},
	[402]={pos={20, 26}, sheet=monsterSheetIndex+8, size={8, 5}},
	[403]={pos={4, 6}, sheet=monsterSheetIndex+8, size={4, 5}},
	[404]={pos={28, 23}, sheet=monsterSheetIndex+8, size={4, 8}},
	[405]={pos={0, 22}, sheet=monsterSheetIndex+9, size={6, 8}},
	[406]={pos={6, 22}, sheet=monsterSheetIndex+9, size={7, 6}},
	[407]={pos={13, 22}, sheet=monsterSheetIndex+9, size={8, 8}},
	[408]={pos={21, 22}, sheet=monsterSheetIndex+9, size={5, 10}},
	[409]={pos={0, 0}, sheet=monsterSheetIndex+10, size={14, 10}},
	[410]={pos={14, 0}, sheet=monsterSheetIndex+10, size={8, 9}},
	[411]={pos={6, 29}, sheet=monsterSheetIndex+1, size={3, 3}},
	[412]={pos={14, 9}, sheet=monsterSheetIndex+10, size={16, 10}},
	[414]={pos={30, 0}, sheet=monsterSheetIndex+1, size={2, 3}},
}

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

	-- merge contents of monster-sheet-info.lua:
	local sheetInfo = monsterSheetInfo![monsterSheetInfoIndex![1+monsterIndex]]
	e.spriteIndex =
		sheetInfo.pos[1]
		| (sheetInfo.pos[2] << 5)
		| (sheetInfo.sheet << 10)
	e.palette = sheetInfo.sheet - monsterSheetIndex + monsterPaletteIndex
	e.spriteWidth = sheetInfo.size[1]
	e.spriteHeight = sheetInfo.size[2]

	return e
end):setmetatable(nil)

applyNamedFields(monsterStats)

-- no longer needed outside the scope of this file:
monsterSheetInfoIndex = nil
monsterSheetInfo = nil


-- accepts randomBattleIndex, 0-0xff
-- returns list of monsterStats
getMonsterRandomBattle = |randomBattleIndex|do
	-- odds of each are 5:5:5:1
	local groupIndex = math.floor(math.random(0,15) / 5)
	local formationEntry = peekw(monsterRandomBattleAddr + (randomBattleIndex << 3) + (groupIndex << 1))
	local formationIndex = 0x7fff & formationEntry
	local chooseFromNextFour = 0 ~= 0x8000 & formationEntry
	-- TODO don't use names, use indexes
	local stats = table()
	if formationIndex >= numMonsterBattleFormations then
print'formationIndex is OOB'
	else
		-- TODO what if OOB?
		local addr = monsterBattleFormationAddr + 0xf * formationIndex
		-- now pick monster info out of the formation_t ...
		for k=0,5 do
			local active = 0 ~= peek(addr + 1) & (1 << k)
			if active then
				local monsterIndex = peek(addr + 2 + k)
					| (((peek(addr + 0xe) >> k) & 1) << 8)
				local s = monsterStats[1+monsterIndex]
				stats:insert(s)
			end
		end
	end
	return stats
end

end	-- file scope block
