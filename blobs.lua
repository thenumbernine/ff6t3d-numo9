-- used by the game and by scripts/getblobs.rua
blobNames = {
	[0] = 'monsters',
	'monsterItems',
	'monsterSpells',
	'monsterSketches',
	'monsterRages',
	'monsterNames',
	'monsterAttackNames',
	'monsterMetamorphSets',

	'items',			-- 8
	'colosseumInfo',
	'itemNames',
	'spellEsperDanceNames',

	'spells',			-- 12

	'characterNames',	-- 13
	'characterStats',
	'skillMenuNames',
	'swdtechNames',

	'battleAnimSets',	-- 17
	'battleAnimEffects',
	'battleAnimFrame16x16TileOffsets',
	'battleAnimGraphicsSets2bpp',
	'battleAnimGraphicsSets3bpp',
	'battleAnimFrame16x16Tiles',
	'battleAnimScriptOffsets',
	'battleAnimScripts',	-- 24

	'worldTilePropLayout',	-- 25

	'monsterBattleFormations',		-- 26
	'monsterBattleFormation2s',
	'monsterBattleFormationMPGiven',
	'monsterRandomBattles',			-- 29
}
blobIndex = table.map(blobNames, |name,i| (i,name)):setmetatable(nil)

--[==[ TODO maybe
-- I'm already sort of doing this with stageArgs in main.lua
sheetNames = {}
paletteNames = {}
voxelmapNames = {}
tilemapNames = {}
meshNames = {}
--]==]
