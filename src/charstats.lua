--[[
This table is used as ctors for initilaizing stats of entities.
Or should I associate it per job?
Or should I just dice roll all stats?
--]]
local range = require 'ext.range'
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local dataBlobIndexForName = require 'blobs'.dataBlobIndexForName
local applyNamedFields = require 'util'.applyNamedFields
local equipFields = require 'util'.equipFields


local charNames = require 'ff6.charstats'.charNames

-- names of npc/character sprites
-- (matches src/anims.lua names?)
-- 1-based
local spritesForChars = {
	'terra',
	'locke',
	'cyan',
	'shadow',
	'edgar',
	'sabin',
	'celes',
	'strago',
	'relm',
	'setzer',
	'mog',
	'gau',
	'gogo',
	'umaro',
	'soldier',
	'imp',
	'leo',
	'banon',
	'morphed_terra',
	'merchant',
	'ghost',
	'kefka',
	'gestahl',
	'elder',
	'man',
	'dog',
	'celes_in_dress',
	'scholar',
	'draco',
	'arvis',
	'returner',
	'ultros',
	'gau_dressed_up',
	'hooker',
	'figaro_chancellor',
	'clyde',
	'matron',
	'woman',
	'boy',
	'girl',
	'bird',
	'rachel',
	'katarin',
	'opera_impresario',
	'elder_esper',
	'yura',
	'siegfried',
	'cid',
	'maduin',
	'bandit',
	'vargas',
	'monster',
	'narshe_guard',
	'train_conductor',
	'shopkeeper',
	'faerie',
	'wolf',
	'dragon',
	'fish',
	'figaro_guard',
	'darill',
	'chupon',
	'emperor_servant',
	'ramuh',
	'figaro_guard_riding',
	'celes_chains',
	'gau_kung_fu',
	'gau_bandana',
	'king_doma',
	'number_128',
	'magi_warrior_1',
	'skull_statue',
	'ifrit',
	'phantom',
	'shiva',
	'unicorn',
	'bismark',
	'carbunkl',
	'shoat',
	'owzer_1',
	'owzer_2',
	'blackjack',
	'figaro_guard_dead',
	'number_024',
	'treasure_chest',
	'magi_warrior_2',
	'atma',
	'small_statue',
	'flowers',
	'envelope',
	'plant',
	'magicite',
	'book',
	'baby',
	'question_mark',
	'exclamation_point',
	'slave_crown',
	'weight',
	'bird_bandana',
	'eyes',
	'bandana',
	'nothing',
	'flying_bird_1',
	'flying_bird_2',
	'big_sparkle',
	'multi_sparkles',
	'small_sparkle',
	'coin',
	'rat',
	'turtle',
	'small_bird_up',
	'save_point',
	'flame',
	'explosion',
	'tentacle_1',
	'tentacle_2',
	'big_switch',
	'floor_switch',
	'rock',
	'crane_hook_3',
	'elevator',
	'flying_terra_1',
	'flying_terra_2',
	'ending_terra_3',
	'diving_helmet',
	'guardian_1',
	'guardian_2',
	'guardian_3',
	'crane_hook_2',
	'guardian_4',
	'guardian_5',
	'guardian_6',
	'crane_hook_1',
	'magitek_machine',
	'gate_1',
	'gate_2',
	'gate_3',
	'air_force',
	'leo_sword',
	'magitek_train_1',
	'magitek_train_2',
	'magitek_train_3',
	'magitek_train_4',
	'crane_1',
	'crane_2',
	'crane_3',
	'chadarnook_1',
	'chadarnook_2',
	'chadarnook_3',
	'falcon_1',
	'falcon_2',
	'falcon_3',
	'flying_terra_3',
	'tritoch',
	'odin',
	'goddess_1',
	'doom_1',
	'poltergeist_1',
	'goddess_2',
	'goddess_3',
	'doom_2',
	'doom_3',
	'ending_terra_1',
	'ending_terra_2',
	'small_bird_left',
}

-- used in jobs.lua and in items.lua for building char-to-job equipflags
local jobsForChars = table{
	'BlackMage',	-- terra	pal 2
	'Thief',		-- locke	pal 1
	'Samurai',		-- cyan		pal 4
	'Ninja',		-- shadow	pal 4
	'Engineer',		-- edgar	pal 0
	'Monk',			-- sabin	pal 0
	'RuneKnight',	-- celes	pal 0
	'BlueMage',		-- strago	pal 3
	'Artist',		-- relm		pal 3
	'Gambler',		-- setzer	pal 4
	'Geomancer',	-- mog		pal 5
	'Trainer',		-- gau		pal 3
	'Mime',			-- gogo		pal 3
	'Berserker',	-- umaro	pal 5
	'WhiteMage',	-- banon	pal 3
	'HolyKnight',	-- leo		pal 0
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
	'Knight',
}


-- 1-based, table from ff6.characterPaletteIndexes at 0x02ce2b - 0x02ced0
-- matches spritesForChars
-- NOTICE this is only good for battle palettes
local characterPaletteIndexes = require 'ff6.charstats'.characterPaletteIndexes
local charStatsSrc = require 'ff6.charstats'.characterStats

local numChars = 0x2F
local charBaselineStats = range(0,numChars-1):mapi(|charIndex|do
	local sprite = spritesForChars[1+charIndex]

	local ch = table.union(
		{},
		charStatsSrc![1+charIndex],
		{
			-- name is already gen'd in this table, but it isn't necessarily the matching name.
			-- char baseline stats are pulled from script commands, so they can mix and match table entries with characters.
			name = charNames[1+charIndex],
			sprite = sprite,
			move = 4,
			jump = 3,

			-- .job is assigned in jobs.lua
			-- equip fields are converted to items[] at bottom of items.lua
		}
	)

	-- I could combine them, let paletteOffset be the low byte ...
	local palIndex = 7 & characterPaletteIndexes![1+charIndex]
	ch.palette = paletteBlobIndexForName!['Characters #1'] + (palIndex >> 4)
	ch.paletteOffset = palIndex << 4

--[[
	if job then
		job.palette = ch.palette
		job.paletteOffset = ch.paletteOffset
	end
--]]

	return ch
end):setmetatable(nil)

for _,stats in ipairs(charBaselineStats) do
	-- clear the sprite for now since passing it as a ctor arg might mess with anim system
	-- idk what to do with sprites and jobs and characters just yet.  or baselines for that matter.
	stats.sprite = nil
	-- clear skills too.
	-- that gets passed through ctor now via args.skillsUnlocked[] or args.jobInfo[]
	stats.skills = nil
	--[[ also idk about initial equipment so much
	for _,field in ipairs(equipFields) do
		stats[field] = nil
	end
	--]]
	-- also start everyone at level ... 1?
	--stats.level = 1
end

-- TODO maybe blob these out
local hpOnLevelUp = {11, 12, 14, 17, 20, 22, 24, 26, 27, 28, 30, 35, 39, 44, 50, 54, 57, 61, 65, 67, 69, 72, 76, 79, 82, 86, 90, 95, 99, 100, 101, 102, 102, 103, 104, 106, 107, 108, 110, 111, 113, 114, 116, 117, 119, 120, 122, 125, 128, 130, 131, 133, 134, 136, 137, 139, 142, 144, 145, 147, 148, 150, 152, 153, 155, 156, 158, 160, 162, 160, 155, 151, 145, 140, 136, 132, 126, 120, 117, 113, 110, 108, 105, 102, 100, 98, 95, 92, 90, 88, 87, 85, 83, 82, 80, 83, 86, 88}
local mpOnLevelUp = {4, 4, 5, 5, 6, 6, 7, 8, 8, 9, 9, 10, 10, 10, 10, 10, 11, 11, 11, 11, 11, 12, 12, 12, 12, 12, 13, 13, 13, 13, 13, 14, 14, 14, 14, 14, 15, 15, 15, 15, 15, 16, 16, 16, 16, 16, 17, 17, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 5, 6, 6, 7, 7, 7, 8, 8, 8, 8, 8, 7, 7, 7, 6, 6, 6, 6, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 8, 9, 10, 11, 12, 13}
local expForLevelUp = {4, 8, 14, 24, 34, 48, 62, 79, 99, 120, 143, 169, 195, 224, 257, 289, 323, 360, 402, 441, 484, 528, 575, 627, 674, 728, 785, 842, 899, 961, 1025, 1088, 1157, 1224, 1296, 1370, 1443, 1522, 1599, 1680, 1763, 1850, 1936, 2024, 2117, 2208, 2305, 2401, 2500, 2602, 2704, 2808, 2916, 3024, 3137, 3248, 3365, 3481, 3599, 3722, 3843, 3970, 4096, 4224, 4357, 4488, 4625, 4762, 4899, 5041, 5183, 5330, 5477, 5625, 5774, 5929, 6083, 6241, 6400, 6562, 6724, 6888, 7056, 7225, 7397, 7569, 7743, 7921, 8100, 8282, 8464, 8648, 8836, 9025, 9217, 9409, 9603, 11111}

applyNamedFields(charBaselineStats)

return {
	charNames = charNames,
	charBaselineStats = charBaselineStats,
	hpOnLevelUp = hpOnLevelUp,
	mpOnLevelUp = mpOnLevelUp,
	expForLevelUp = expForLevelUp,
	jobsForChars = jobsForChars,
}
