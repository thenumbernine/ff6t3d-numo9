local range = require 'ext.range'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local dataBlobIndexForName = require 'blobs'.dataBlobIndexForName
local applyNamedFields = require 'util'.applyNamedFields
local elementSection = require 'dbgen'.elementSection
local makeUniqueNameList = require 'dbgen'.makeUniqueNameList
local buildAttributes = require 'dbgen'.buildAttributes
-- make sure getItem and getSpell are defined
local items = require 'items'
local spells = require 'spells'
-- this goes after items and spells so that they will define this function...
local getItem = require 'dbgen'.getItem
local getSpell = require 'dbgen'.getSpell
local monsterBattleScripts = require 'ff6.monster-battle-script'

--local monsterStatBlobAddr = blobaddr('data', dataBlobIndexForName.monsters)
--local monsterItemBlobAddr = blobaddr('data', dataBlobIndexForName.monsterItems)
--local monsterAttackBlobAddr = blobaddr('data', dataBlobIndexForName.monsterSpells)
--local monsterSketchBlobAddr = blobaddr('data', dataBlobIndexForName.monsterSketches)
--local monsterRageBlobAddr = blobaddr('data', dataBlobIndexForName.monsterRages)
--local monsterNameBlobAddr = blobaddr('data', dataBlobIndexForName.monsterNames)
--local monsterAttackNameBlobAddr = blobaddr('data', dataBlobIndexForName.monsterAttackNames)
--local morphSetBlobAddr = blobaddr('data', dataBlobIndexForName.monsterMetamorphSets)
local monsterSpritesAddr = blobaddr('data', dataBlobIndexForName.monsterSprites)

local numMonsterBattleFormations = 0x240
local monsterBattleFormationAddr = blobaddr('data', dataBlobIndexForName.monsterBattleFormations)
assert.eq(blobsize('data', dataBlobIndexForName.monsterBattleFormations), numMonsterBattleFormations * 0xf)

local monsterBattleFormation2Addr = blobaddr('data', dataBlobIndexForName.monsterBattleFormation2s)
local monsterBattleFormationMPGivenAddr = blobaddr('data', dataBlobIndexForName.monsterBattleFormationMPGiven)

local monsterRandomBattleAddr = blobaddr('data', dataBlobIndexForName.monsterRandomBattles)
assert.eq(blobsize('data', dataBlobIndexForName.monsterRandomBattles), 0x100 * 4 * 2)	-- uint16_t[4]


-- monster-sheet-info.lua:

-- first of 10 monster-sprite sheets:
local monsterSheetIndex = sheetBlobIndexForName!['Monsters #1']

-- first of 21 or so monster-sprite palettes:
local monsterPaletteIndex = paletteBlobIndexForName!['Monsters #1']

-- .sheet = sheet #
-- .pos = xy in 8x8 tiles
-- .size = wh in 8x8 tiles
local monsterSheetInfo = {
	-- pos and size are in 8x8 tiles in accordance with numo9/extra-scripts/multi-atlas.rua
	-- 0xAAAABBCD <-> AAAA = offset, BB = tileMaskIndex, C = _3bpp, D = tile16
	-- naming convention found in ./monster-sprite-atlas/make-sprites.rua
	[0x4d621f01]={pos={0, 0}, size={16, 16}, sheet=monsterSheetIndex},
	[0x4a421e01]={pos={16, 0}, size={15, 16}, sheet=monsterSheetIndex},
	[0x47ba1d01]={pos={0, 16}, size={15, 16}, sheet=monsterSheetIndex},
	[0x50362001]={pos={15, 16}, size={16, 16}, sheet=monsterSheetIndex},
	[0x55d36d10]={pos={31, 0}, size={1, 1}, sheet=monsterSheetIndex},
	[0x37235700]={pos={31, 1}, size={1, 1}, sheet=monsterSheetIndex},
	[0x2d0f4710]={pos={31, 2}, size={1, 1}, sheet=monsterSheetIndex},
	-- new sheet
	[0x404b1901]={pos={0, 0}, size={16, 16}, sheet=monsterSheetIndex+1},
	[0x2b030c01]={pos={16, 0}, size={8, 13}, sheet=monsterSheetIndex+1},
	[0x560a2101]={pos={24, 0}, size={8, 12}, sheet=monsterSheetIndex+1},
	[0x440a1b01]={pos={24, 12}, size={8, 12}, sheet=monsterSheetIndex+1},
	[0x3a871501]={pos={16, 13}, size={8, 12}, sheet=monsterSheetIndex+1},
	[0x3d771701]={pos={0, 16}, size={12, 12}, sheet=monsterSheetIndex+1},
	[0x42f35c10]={pos={12, 16}, size={4, 8}, sheet=monsterSheetIndex+1},
	[0x1d6a2d00]={pos={24, 24}, size={7, 8}, sheet=monsterSheetIndex+1},
	[0x2a9f4400]={pos={12, 24}, size={4, 8}, sheet=monsterSheetIndex+1},
	[0x30530e01]={pos={16, 25}, size={8, 7}, sheet=monsterSheetIndex+1},
	[0x2c834500]={pos={0, 28}, size={4, 4}, sheet=monsterSheetIndex+1},
	[0x1c9b2a00]={pos={4, 28}, size={4, 4}, sheet=monsterSheetIndex+1},
	[0x2a634300]={pos={8, 28}, size={4, 4}, sheet=monsterSheetIndex+1},
	-- new sheet
	[0x61a12901]={pos={0, 0}, size={16, 12}, sheet=monsterSheetIndex+2},
	[0x63492a01]={pos={16, 0}, size={16, 12}, sheet=monsterSheetIndex+2},
	[0x149f0501]={pos={0, 12}, size={8, 12}, sheet=monsterSheetIndex+2},
	[0x132f0401]={pos={8, 12}, size={12, 12}, sheet=monsterSheetIndex+2},
	[0x397f1401]={pos={20, 12}, size={8, 12}, sheet=monsterSheetIndex+2},
	[0x43321a01]={pos={0, 24}, size={12, 8}, sheet=monsterSheetIndex+2},
	[0x23ba3500]={pos={12, 24}, size={8, 8}, sheet=monsterSheetIndex+2},
	[0x3bab5a00]={pos={20, 24}, size={7, 8}, sheet=monsterSheetIndex+2},
	[0x33c35400]={pos={27, 24}, size={5, 8}, sheet=monsterSheetIndex+2},
	[0x679d7a10]={pos={28, 12}, size={4, 8}, sheet=monsterSheetIndex+2},
	[0x298b4100]={pos={28, 20}, size={4, 4}, sheet=monsterSheetIndex+2},
	-- new sheet
	[0x10230301]={pos={0, 0}, size={8, 12}, sheet=monsterSheetIndex+3},
	[0x462e1c01]={pos={8, 0}, size={10, 11}, sheet=monsterSheetIndex+3},
	[0x215a0901]={pos={18, 0}, size={12, 10}, sheet=monsterSheetIndex+3},
	[0x0a4e0101]={pos={18, 10}, size={10, 10}, sheet=monsterSheetIndex+3},
	[0x59062201]={pos={0, 12}, size={16, 10}, sheet=monsterSheetIndex+3},
	[0x5e712601]={pos={16, 20}, size={15, 10}, sheet=monsterSheetIndex+3},
	[0x22b20a01]={pos={0, 22}, size={8, 10}, sheet=monsterSheetIndex+3},
	[0x699f2c01]={pos={8, 22}, size={5, 10}, sheet=monsterSheetIndex+3},
	[0x19d72300]={pos={28, 10}, size={4, 8}, sheet=monsterSheetIndex+3},
	[0x54966710]={pos={13, 22}, size={3, 6}, sheet=monsterSheetIndex+3},
	[0x546e6600]={pos={30, 0}, size={2, 5}, sheet=monsterSheetIndex+3},
	[0x28db3f00]={pos={13, 28}, size={3, 4}, sheet=monsterSheetIndex+3},
	[0x2de64910]={pos={30, 5}, size={2, 3}, sheet=monsterSheetIndex+3},
	[0x6e1f7f10]={pos={16, 11}, size={2, 3}, sheet=monsterSheetIndex+3},
	[0x54c36800]={pos={16, 14}, size={2, 3}, sheet=monsterSheetIndex+3},
	-- new sheet
	[0x6c0b2f01]={pos={0, 0}, size={16, 10}, sheet=monsterSheetIndex+4},
	[0x38b31301]={pos={16, 0}, size={9, 10}, sheet=monsterSheetIndex+4},
	[0x35331001]={pos={25, 0}, size={7, 10}, sheet=monsterSheetIndex+4},
	[0x6a272d01]={pos={0, 10}, size={14, 10}, sheet=monsterSheetIndex+4},
	[0x60a12801]={pos={14, 10}, size={8, 10}, sheet=monsterSheetIndex+4},
	[0x07d60001]={pos={22, 10}, size={10, 10}, sheet=monsterSheetIndex+4},
	[0x5fa52701]={pos={0, 20}, size={8, 10}, sheet=monsterSheetIndex+4},
	[0x6af72e01]={pos={8, 20}, size={8, 9}, sheet=monsterSheetIndex+4},
	[0x3f171801]={pos={16, 20}, size={8, 9}, sheet=monsterSheetIndex+4},
	[0x25323700]={pos={24, 20}, size={8, 8}, sheet=monsterSheetIndex+4},
	[0x0b861300]={pos={24, 28}, size={4, 4}, sheet=monsterSheetIndex+4},
	[0x2d124800]={pos={28, 28}, size={4, 4}, sheet=monsterSheetIndex+4},
	[0x6beb7e00]={pos={8, 29}, size={3, 3}, sheet=monsterSheetIndex+4},
	[0x55a76c00]={pos={11, 29}, size={4, 3}, sheet=monsterSheetIndex+4},
	[0x0bbe1410]={pos={15, 29}, size={4, 3}, sheet=monsterSheetIndex+4},
	[0x28c03e10]={pos={19, 29}, size={3, 3}, sheet=monsterSheetIndex+4},
	-- new sheet
	[0x20120801]={pos={0, 0}, size={12, 9}, sheet=monsterSheetIndex+5},
	[0x2f0f4e00]={pos={12, 0}, size={8, 8}, sheet=monsterSheetIndex+5},
	[0x34af5610]={pos={20, 0}, size={8, 8}, sheet=monsterSheetIndex+5},
	[0x247a3600]={pos={12, 8}, size={7, 8}, sheet=monsterSheetIndex+5},
	[0x35fb1101]={pos={19, 8}, size={12, 8}, sheet=monsterSheetIndex+5},
	[0x29cb4200]={pos={0, 9}, size={7, 8}, sheet=monsterSheetIndex+5},
	[0x25c60b01]={pos={7, 16}, size={10, 8}, sheet=monsterSheetIndex+5},
	[0x3c6b1601]={pos={17, 16}, size={12, 8}, sheet=monsterSheetIndex+5},
	[0x31235200]={pos={0, 24}, size={8, 8}, sheet=monsterSheetIndex+5},
	[0x325b0f01]={pos={8, 24}, size={12, 8}, sheet=monsterSheetIndex+5},
	[0x0ef30201]={pos={20, 24}, size={11, 8}, sheet=monsterSheetIndex+5},
	[0x2e8f4d00]={pos={0, 17}, size={7, 7}, sheet=monsterSheetIndex+5},
	[0x5a967300]={pos={28, 0}, size={4, 7}, sheet=monsterSheetIndex+5},
	[0x54d76900]={pos={7, 9}, size={4, 7}, sheet=monsterSheetIndex+5},
	-- new sheet
	[0x67eb7b00]={pos={0, 0}, size={6, 8}, sheet=monsterSheetIndex+6},
	[0x124f1d00]={pos={6, 0}, size={8, 8}, sheet=monsterSheetIndex+6},
	[0x5c4a7500]={pos={14, 0}, size={6, 8}, sheet=monsterSheetIndex+6},
	[0x167f1e00]={pos={20, 0}, size={7, 8}, sheet=monsterSheetIndex+6},
	[0x057c0b00]={pos={0, 8}, size={8, 8}, sheet=monsterSheetIndex+6},
	[0x586e7200]={pos={8, 8}, size={6, 8}, sheet=monsterSheetIndex+6},
	[0x57226f00]={pos={14, 8}, size={8, 8}, sheet=monsterSheetIndex+6},
	[0x07320e00]={pos={22, 8}, size={8, 8}, sheet=monsterSheetIndex+6},
	[0x06440c00]={pos={0, 16}, size={7, 8}, sheet=monsterSheetIndex+6},
	[0x03440600]={pos={7, 16}, size={8, 8}, sheet=monsterSheetIndex+6},
	[0x15a70601]={pos={15, 16}, size={11, 8}, sheet=monsterSheetIndex+6},
	[0x17c72100]={pos={0, 24}, size={8, 8}, sheet=monsterSheetIndex+6},
	[0x68f77d00]={pos={8, 24}, size={8, 8}, sheet=monsterSheetIndex+6},
	[0x01480300]={pos={26, 16}, size={6, 8}, sheet=monsterSheetIndex+6},
	[0x00a40200]={pos={16, 24}, size={7, 8}, sheet=monsterSheetIndex+6},
	[0x01dc0400]={pos={23, 24}, size={8, 8}, sheet=monsterSheetIndex+6},
	[0x554f6b00]={pos={27, 0}, size={4, 7}, sheet=monsterSheetIndex+6},
	-- new sheet
	[0x186b0701]={pos={0, 0}, size={12, 8}, sheet=monsterSheetIndex+7},
	[0x02780500]={pos={12, 0}, size={8, 8}, sheet=monsterSheetIndex+7},
	[0x66117700]={pos={20, 0}, size={8, 7}, sheet=monsterSheetIndex+7},
	[0x5d912501]={pos={20, 7}, size={12, 7}, sheet=monsterSheetIndex+7},
	[0x2d4a0d01]={pos={0, 8}, size={9, 7}, sheet=monsterSheetIndex+7},
	[0x37271201]={pos={9, 8}, size={11, 7}, sheet=monsterSheetIndex+7},
	[0x04540800]={pos={20, 14}, size={6, 7}, sheet=monsterSheetIndex+7},
	[0x095f1110]={pos={26, 14}, size={6, 7}, sheet=monsterSheetIndex+7},
	[0x5aea2301]={pos={0, 15}, size={11, 7}, sheet=monsterSheetIndex+7},
	[0x290b4000]={pos={11, 15}, size={6, 7}, sheet=monsterSheetIndex+7},
	[0x1eae3000]={pos={17, 21}, size={8, 7}, sheet=monsterSheetIndex+7},
	[0x1afb2700]={pos={25, 21}, size={7, 7}, sheet=monsterSheetIndex+7},
	[0x1ba32800]={pos={0, 22}, size={7, 7}, sheet=monsterSheetIndex+7},
	[0x0dc51900]={pos={7, 22}, size={8, 7}, sheet=monsterSheetIndex+7},
	[0x540e6500]={pos={28, 0}, size={4, 6}, sheet=monsterSheetIndex+7},
	[0x08fa0f10]={pos={15, 28}, size={4, 4}, sheet=monsterSheetIndex+7},
	[0x2e354b10]={pos={19, 28}, size={4, 4}, sheet=monsterSheetIndex+7},
	[0x2fdf4f00]={pos={23, 28}, size={4, 4}, sheet=monsterSheetIndex+7},
	[0x301f5000]={pos={27, 28}, size={4, 4}, sheet=monsterSheetIndex+7},
	-- new sheet
	[0x34335500]={pos={0, 0}, size={7, 6}, sheet=monsterSheetIndex+8},
	[0x68737c00]={pos={7, 0}, size={7, 6}, sheet=monsterSheetIndex+8},
	[0x52ee6200]={pos={14, 0}, size={8, 6}, sheet=monsterSheetIndex+8},
	[0x45d65f00]={pos={22, 0}, size={5, 6}, sheet=monsterSheetIndex+8},
	[0x45865e00]={pos={27, 0}, size={4, 6}, sheet=monsterSheetIndex+8},
	[0x45225d00]={pos={0, 6}, size={6, 6}, sheet=monsterSheetIndex+8},
	[0x3fd35b00]={pos={6, 6}, size={6, 6}, sheet=monsterSheetIndex+8},
	[0x37e35800]={pos={12, 6}, size={5, 6}, sheet=monsterSheetIndex+8},
	[0x383b5900]={pos={17, 6}, size={6, 6}, sheet=monsterSheetIndex+8},
	[0x00000000]={pos={23, 6}, size={4, 6}, sheet=monsterSheetIndex+8},
	[0x283c3d00]={pos={0, 12}, size={6, 6}, sheet=monsterSheetIndex+8},
	[0x0be21510]={pos={6, 12}, size={6, 6}, sheet=monsterSheetIndex+8},
	[0x27433a00]={pos={12, 12}, size={6, 6}, sheet=monsterSheetIndex+8},
	[0x17532000]={pos={18, 12}, size={6, 6}, sheet=monsterSheetIndex+8},
	[0x11b71c00]={pos={24, 12}, size={8, 6}, sheet=monsterSheetIndex+8},
	[0x0c9d1700]={pos={0, 18}, size={8, 6}, sheet=monsterSheetIndex+8},
	[0x31ef5300]={pos={27, 6}, size={5, 6}, sheet=monsterSheetIndex+8},
	[0x09c21200]={pos={8, 18}, size={6, 6}, sheet=monsterSheetIndex+8},
	[0x06f00d10]={pos={14, 18}, size={6, 6}, sheet=monsterSheetIndex+8},
	[0x1a532500]={pos={20, 18}, size={6, 6}, sheet=monsterSheetIndex+8},
	[0x00540100]={pos={26, 18}, size={4, 6}, sheet=monsterSheetIndex+8},
	[0x04c00900]={pos={0, 24}, size={5, 6}, sheet=monsterSheetIndex+8},
	[0x0e811a10]={pos={5, 24}, size={7, 6}, sheet=monsterSheetIndex+8},
	[0x05140a00]={pos={12, 24}, size={6, 6}, sheet=monsterSheetIndex+8},
	[0x199b2200]={pos={18, 24}, size={4, 5}, sheet=monsterSheetIndex+8},
	[0x53766300]={pos={22, 24}, size={5, 5}, sheet=monsterSheetIndex+8},
	[0x2cc34600]={pos={27, 24}, size={4, 5}, sheet=monsterSheetIndex+8},
	-- new sheet
	[0x1c3b2900]={pos={0, 0}, size={6, 5}, sheet=monsterSheetIndex+9},
	[0x5d517600]={pos={6, 0}, size={5, 5}, sheet=monsterSheetIndex+9},
	[0x66d57800]={pos={11, 0}, size={8, 5}, sheet=monsterSheetIndex+9},
	[0x0d411800]={pos={19, 0}, size={7, 5}, sheet=monsterSheetIndex+9},
	[0x5cd62411]={pos={0, 5}, size={12, 5}, sheet=monsterSheetIndex+9},
	[0x0c391600]={pos={26, 0}, size={6, 5}, sheet=monsterSheetIndex+9},
	[0x5be27400]={pos={12, 5}, size={6, 5}, sheet=monsterSheetIndex+9},
	[0x1cdb2b00]={pos={18, 5}, size={5, 5}, sheet=monsterSheetIndex+9},
	[0x53c66400]={pos={23, 5}, size={5, 5}, sheet=monsterSheetIndex+9},
	[0x27d03c00]={pos={0, 10}, size={6, 5}, sheet=monsterSheetIndex+9},
	[0x1e0a2e00]={pos={6, 10}, size={6, 5}, sheet=monsterSheetIndex+9},
	[0x674d7900]={pos={28, 5}, size={4, 5}, sheet=monsterSheetIndex+9},
	[0x2df54a00]={pos={12, 10}, size={4, 5}, sheet=monsterSheetIndex+9},
	[0x09271000]={pos={16, 10}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x65892b01]={pos={16, 14}, size={14, 4}, sheet=monsterSheetIndex+9},
	[0x2e5f4c00]={pos={20, 10}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x04180700]={pos={24, 10}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x582e7100]={pos={28, 10}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x57f67000]={pos={0, 15}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x27a33b10]={pos={4, 15}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x1f463100]={pos={8, 15}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x1a1b2400]={pos={12, 15}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x1f823200]={pos={16, 18}, size={6, 4}, sheet=monsterSheetIndex+9},
	[0x1e6e2f00]={pos={22, 18}, size={5, 4}, sheet=monsterSheetIndex+9},
	[0x1abb2600]={pos={27, 18}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x528a6100]={pos={0, 19}, size={7, 4}, sheet=monsterSheetIndex+9},
	[0x1d372c10]={pos={7, 19}, size={6, 4}, sheet=monsterSheetIndex+9},
	[0x47826000]={pos={13, 22}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x1fde3300]={pos={17, 22}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x171b1f00]={pos={21, 22}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x23863400]={pos={25, 22}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x55d66e00]={pos={0, 23}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x11771b00]={pos={4, 23}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x27073900]={pos={8, 23}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x30e35100]={pos={12, 26}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x26da3810]={pos={16, 26}, size={4, 4}, sheet=monsterSheetIndex+9},
	[0x551f6a00]={pos={20, 26}, size={4, 4}, sheet=monsterSheetIndex+9},
}

-- mod/ff6/dbgen/genenemydb.lua:

local numMonsters = 0x180

local morphSetSize = 4
local morphSetCount = 0x1A

local mapMorphResist = table{255, 192, 128, 64, 32, 16, 8}:mapi(|x| x/255)

--local monsterStats = range(0,numMonsters-1):mapi(|monsterIndex| do
local monsterStats = table.mapi(require 'ff6.monsters', |e, monsterIndexPlus1| do
	local monsterIndex = monsterIndexPlus1 - 1

--[=[
	local monsterStatAddr = monsterStatBlobAddr + monsterIndex * 0x20
	local monsterItemAddr = monsterItemBlobAddr + monsterIndex * 4
	local monsterAttackAddr = monsterAttackBlobAddr + monsterIndex * 4
	local monsterSketchAddr = monsterSketchBlobAddr + monsterIndex * 2
	local monsterRageAddr = monsterRageBlobAddr + monsterIndex * 2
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
	-- TODO convert attributes/attributesImmune to any extra fields?
--]=]
-- [=[
	for _,k in ipairs{'rareSteal', 'commonSteal', 'rareReceive', 'commonReceive'} do
		e[k] = e[k] and items![e[k]]
	end
	for _,k in ipairs{'attacks', 'sketches', 'rages'} do
		if e[k] then
			for i=1,#e[k] do
				e[k][i] = spells![e[k][i]]
			end
		end
	end
--]=]



	-- merge contents of monster-sheet-info.lua:
	--local monsterSprite = monsterSprites[1+monsterIndex]
	local monsterSpriteAddr = monsterSpritesAddr + 5 * monsterIndex
	local offset_and_3bpp = peekw(0 + monsterSpriteAddr)
	local monsterSpriteOffset = 0x7fff & offset_and_3bpp
	local _3bpp = (0x8000 & offset_and_3bpp) >> 15
	local palHi_and_tile16 = peek(2 + monsterSpriteAddr)
	local palHi = 0x7f & palHi_and_tile16
	local tile16 = (0x80 & palHi_and_tile16) >> 7
	local palLo = peek(3 + monsterSpriteAddr)
	local tileMaskIndex = peek(4 + monsterSpriteAddr)			-- peek is unsigned, right?
	-- paletteIndex is the per-8-colors index, so ... <<= it by 3 ...
	local paletteIndex = (palLo | (palHi << 8)) << 3
	e.palette = (paletteIndex >> 8) + monsterPaletteIndex
	e.paletteOffset = paletteIndex & 0xff
	-- naming convention found in ./monster-sprite-atlas/make-sprites.rua
	local monsterSheetKey =
		(monsterSpriteOffset << 16)
		| (tileMaskIndex << 8)
		| (_3bpp << 4)
		| tile16
	local sheetInfo = monsterSheetInfo![monsterSheetKey]
	e.spriteIndex =
		sheetInfo.pos[1]
		| (sheetInfo.pos[2] << 5)
		| (sheetInfo.sheet << 10)
	e.spriteWidth = sheetInfo.size[1]
	e.spriteHeight = sheetInfo.size[2]

	e.battleAIAct = monsterBattleScripts[monsterIndex]?.act
	e.battleAIReact = monsterBattleScripts[monsterIndex]?.react

	return e
end):setmetatable(nil)

applyNamedFields(monsterStats)


local getFormationMonsters=|formationIndex|do
	-- args passed to Stage.placeMonstersAndFightClient
	local makeBattleArgs = {}
	if formationIndex >= numMonsterBattleFormations then
		print'formationIndex is OOB'
	else
		-- TODO what if OOB?
		local addr = monsterBattleFormationAddr + 0xf * formationIndex
		-- now pick monster info out of the formation_t ...
		makeBattleArgs.monsters = table()
		-- should I give exp upon monster death or all at once at the end?
		makeBattleArgs.expGiven = 0
		for k=0,5 do
			local active = 0 ~= peek(addr + 1) & (1 << k)
			if active then
				local monsterIndex = peek(addr + 2 + k)
					| (((peek(addr + 0xe) >> k) & 1) << 8)
				local s = table.union({}, monsterStats[1+monsterIndex])
				s.formationPlace = k
				makeBattleArgs.monsters:insert(s)
				makeBattleArgs.expGiven += s.expGiven or 0
			end
		end
		if formationIndex < 0x200 then
			-- "MP"? "JP"?
			makeBattleArgs.jpGiven = peek(monsterBattleFormationMPGivenAddr + formationIndex)
		end
		-- TODO Formation2 .normal .back .pincer .side battle type ...
		-- TODO Formation2.event ?
	end
	return makeBattleArgs
end

-- TODO where to put this ...
local getMonsterRandomBattleArgs = |randomBattleIndex|do
	-- odds of each are 5:5:5:1
	local groupIndex = math.floor(math.random(0,15) / 5)
	local formationEntry = peekw(monsterRandomBattleAddr + (randomBattleIndex << 3) + (groupIndex << 1))
	local formationIndex = 0x7fff & formationEntry
	local chooseFromNextFour = 0 ~= 0x8000 & formationEntry
	-- TODO don't use names, use indexes
	return formationIndex,  chooseFromNextFour
end


-- here's all the monsters in each event battle options
-- key = event #,
-- value = 2 dif 0-based formation indexes
-- TODO TODO TODO put this and everything into a dbgen folder
local eventBattleOptions = {
	[0] = {0, 0},
	{2, 2},
	{1, 1},
	{41, 41},
	{84, 84},
	{17, 17},
	{4, 4},
	{38, 39},
	{35, 37},
	{40, 40},
	{43, 43},
	{64, 64},
	{58, 62},
	{63, 60},
	{59, 59},
	{27, 27},
	{25, 25},
	{34, 34},
	{79, 79},
	{47, 82},
	{86, 86},
	{83, 67},
	{91, 92},
	{89, 88},
	{87, 87},
	{112, 113},
	{408, 408},
	{418, 418},
	{404, 403},
	{115, 116},
	{157, 157},
	{158, 159},
	{61, 61},
	{122, 123},
	{476, 476},
	{270, 270},
	{313, 316},
	{170, 170},
	{379, 380},
	{416, 416},
	{417, 417},
	{111, 117},
	{62, 46},
	{412, 412},
	{410, 410},
	{411, 411},
	{409, 409},
	{65, 66},
	{496, 496},
	{497, 497},
	{498, 498},
	{499, 499},
	{500, 500},
	{501, 501},
	{502, 502},
	{503, 503},
	{504, 504},
	{505, 505},
	{506, 506},
	{507, 507},
	{508, 508},
	{509, 509},
	{510, 510},
	{511, 511},
	{432, 432},
	{434, 434},
	{435, 435},
	{436, 436},
	{437, 437},
	{438, 438},
	{439, 439},
	{440, 440},
	{441, 441},
	{442, 442},
	{443, 443},
	{445, 445},
	{446, 446},
	{447, 447},
	{448, 448},
	{449, 449},
	{450, 450},
	{451, 451},
	{452, 452},
	{453, 453},
	{454, 454},
	{455, 455},
	{456, 456},
	{457, 457},
	{458, 458},
	{459, 459},
	{460, 460},
	{461, 461},
	{462, 462},
	{463, 463},
	{464, 464},
	{465, 465},
	{466, 466},
	{392, 392},
	{468, 468},
	{469, 469},
	{470, 470},
	{471, 471},
	{472, 472},
	{473, 473},
	{474, 474},
	{389, 389},
	{390, 390},
	{477, 477},
	{478, 478},
	{479, 479},
	{480, 480},
	{481, 481},
	{482, 482},
	{483, 483},
	{484, 484},
	{485, 485},
	{433, 433},
	{444, 444},
	{391, 391},
	{487, 487},
	{488, 488},
	{384, 384},
	{385, 385},
	{386, 386},
	{388, 388},
	{387, 387},
	{175, 176},
	{393, 393},
	{420, 420},
	{421, 421},
	{422, 422},
	{423, 423},
	{366, 366},
	{367, 367},
	{368, 368},
	{369, 369},
	{370, 370},
	{371, 371},
	{372, 372},
	{481, 481},
	{446, 446},
	{419, 419},
	{419, 419},
	{419, 419},
	{406, 407},
	{354, 354},
	{288, 288},
	{289, 289},
	{290, 290},
	{524, 524},
	{211, 211},
	{287, 287},
	{235, 235},
	{515, 515},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
	{0, 0},
}

return {
	monsterStats = monsterStats,
	getMonsterRandomBattleArgs = getMonsterRandomBattleArgs,
	eventBattleOptions = eventBattleOptions,
	getFormationMonsters = getFormationMonsters,
}
