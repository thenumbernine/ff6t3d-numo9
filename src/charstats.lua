--[[
This table is used as ctors for initilaizing stats of entities.
Or should I associate it per job?
Or should I just dice roll all stats?
--]]
local range = require 'ext.range'
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local dataBlobIndexForName = require 'blobs'.dataBlobIndexForName
local gameToAsciiStr = require 'dbgen'.gameToAsciiStr
local makeUniqueNameList = require 'dbgen'.makeUniqueNameList
local applyNamedFields = require 'util'.applyNamedFields
local equipFields = require 'util'.equipFields
local jobs = require 'jobs'


local charNameBlobAddr = blobaddr('data', dataBlobIndexForName.characterNames)
local charStatBlobAddr = blobaddr('data', dataBlobIndexForName.characterStats)
local skillNameBlobAddr = blobaddr('data', dataBlobIndexForName.skillMenuNames)

local numSkillNames = 0x1E
local skillNameLen = 7

local numChars = 0x2F
local charNames = makeUniqueNameList(numChars, {
	{offset=charNameBlobAddr, size=6, count=numChars},
})


-- have to line this up with the chars
-- this has gotta be in there somewhere...
local charsForBaselines = {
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
	'banon',
	'leo',
	'ghost',
	'ghost',
	'mog',
	'mog',
	'mog',
	'mog',
	'mog',
	'mog',
	'mog',
	'mog',
	'mog',
	'mog',
	'mog',
	'',			-- ??????
	'maduin',
	'',			-- ??????
	'soldier',	-- wedge
	'soldier',	-- vicks
	'',
	'',
	'',
	'',
	'',
	'',
	'',
	'kefka',
	'kefka',
	'kefka',
	'kefka',
	'kefka',
	'kefka',
}

-- order of animation characters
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
	'blonde',
	'boy',
	'girl',
	'bird',
	'brunette',
	'woman',
	'opera_impressario',
	'elder_esper',
	'madiun',
	'segifreid',
}


-- 1-based, table from ff6.characterPaletteIndexes at 0x02ce2b - 0x02ced0
-- matches spritesForChars
local characterPaletteIndexes = {
0x02, 0x01, 0x04, 0x04, 0x00, 0x00, 0x00, 0x03, 0x03, 0x04, 0x05, 0x03, 0x03, 0x05, 0x01, 0x00,
0x00, 0x03, 0x06, 0x01, 0x00, 0x03, 0x03, 0x00, 0x00, 0x00, 0xd5, 0xa0, 0x16, 0xd5, 0x40, 0x2d,
0xd5, 0xe0, 0x43, 0xd5, 0x80, 0x5a, 0xd5, 0x20, 0x71, 0xd5, 0xc0, 0x87, 0xd5, 0x60, 0x9e, -- 0xd5,
--0x00, 0xb5, 0xd5, 0xa0, 0xcb, 0xd5, 0x40, 0xe2, 0xd5, 0xe0, 0xf8, 0xd5, 0x80, 0x0f, 0xd6, 0x20,
--0x26, 0xd6, 0xc0, 0x3c, 0xd6, 0x60, 0x53, 0xd6, 0x00, 0x6a, 0xd6, 0x60, 0x7f, 0xd6, 0xc0, 0x94,
--0xd6, 0x20, 0xaa, 0xd6, 0x80, 0xbf, 0xd6, 0xe0, 0xd4, 0xd6, 0x40, 0xea, 0xd6, 0xc0, 0x3c, 0xd6,
--0x00, 0x00, 0x80, 0x00, 0x00, 0x01, 0x80, 0x01, 0x00, 0x02, 0x80, 0x02, 0x00, 0x03, 0x80, 0x03,
--0x00, 0x04, 0x80, 0x04, 0x00, 0x05, 0x80, 0x05, 0x00, 0xf8, 0x00, 0x00, 0x00, 0x08, 0x02, 0x00,
--0xfc, 0x08, 0x00, 0x00, 0x0c, 0x08, 0x02, 0x00, 0x00, 0xf8, 0x00, 0x40, 0x00, 0x08, 0x02, 0x40,
--0x04, 0x08, 0x00, 0x40, 0xf4, 0x08, 0x02, 0x40, 0x00, 0x00, 0x02, 0x80, 0x00, 0x10, 0x00, 0x80,
--0xfc, 0x08, 0x00, 0x80, 0x0c,
}

local charBaselineStats = range(0,numChars-1):mapi(|charIndex|do
	local charStatAddr = charStatBlobAddr + charIndex * 0x16
	local sprite = spritesForChars[1+charIndex]

	local job
	for _,findjob in ipairs(jobs) do
		if findjob.sprite == sprite then
			job = findjob
			break
		end
	end
--else trace('failed to find job for charBaselineStats #'..charIndex)

	local ch = {
		name = charNames[1+charIndex],
		sprite = sprite,
		move = 4,
		jump = 3,
		job = job,
		hpMax = peek(0 + charStatAddr),
		mpMax = peek(1 + charStatAddr),

		-- TODO this at all? use skills? what
		skills = range(0,3):mapi(|i,_,t| do
			local x = peek(2 + i + charStatAddr)
			if x >= 0 and x < numSkillNames then
				return gameToAsciiStr(
					strcpy(
						skillNameBlobAddr + skillNameLen * x,
						skillNameLen
					)
				), #t+1
			end
		end),
		vigor = peek(6 + charStatAddr),

		speed = peek(7 + charStatAddr),
		stamina = peek(8 + charStatAddr),
		magicPower = peek(9 + charStatAddr),
		physPower = peek(0xa + charStatAddr),
		physDefense = peek(0xb + charStatAddr),
		magicDefense = peek(0xc + charStatAddr),
		physEvade = peek(0xd + charStatAddr),
		magicEvade = peek(0xe + charStatAddr),

		-- items:
		-- converted to items[] at bottom of items.lua
		equipLHand = peek(0xf + charStatAddr),
		equipRHand = peek(0x10 + charStatAddr),
		equipHead = peek(0x11 + charStatAddr),
		equipBody = peek(0x12 + charStatAddr),
		equipRelic1 = peek(0x13 + charStatAddr),
		equipRelic2 = peek(0x14 + charStatAddr),

		level = peek(0x15 + charStatAddr),
	}

	-- I could combine them, let paletteOffset be the low byte ...
	local palIndex = 7 & characterPaletteIndexes![1+charIndex]
	ch.palette = paletteBlobIndexForName!['Characters #1'] + (palIndex >> 4)
	ch.paletteOffset = palIndex << 4

	if job then
		job.palette = ch.palette
		job.paletteOffset = ch.paletteOffset
	end

	return ch
end):setmetatable(nil)

for _,stats in ipairs(charBaselineStats) do
	-- clear the sprite for now since passing it as a ctor arg might mess with anim system
	-- idk what to do with sprites and jobs and characters just yet.  or baselines for that matter.
	stats.sprite = nil
	-- clear skills too.
	-- that gets passed through ctor now via args.skillsUnlocked[] or args.jobInfo[]
	stats.skills = nil
	-- also idk about initial equipment so much
	for _,field in ipairs(equipFields) do
		stats[field] = nil
	end
	-- also start everyone at level ... 1?
	stats.level = 1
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
}
