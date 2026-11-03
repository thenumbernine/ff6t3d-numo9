--[[
jobs maps skill-names to skills
but skills need items etc so you can't use jobs at dbgen time
so that info before mapping is here
job chart here: https://docs.google.com/spreadsheets/d/1hTUEQmy6kMqzP8L0FDJWCoTTecgsY6Xls6Gj3p4yDRU/edit?usp=sharing
--]]
local Job = require 'job'
local applyNamedFields = require 'util'.applyNamedFields

local jobs = table{

	-- phys

	{
		name = 'Knight',
		-- TODO breaks
		--primarySkill = 'Jump',
		--skills = {'X-Jump', 'Knight Rider'},	-- or TODO I could do Knight = weapon/armor breaks like FFT, and dragoon be jumping
	},
	{
		name = 'Thief',
		primarySkill = 'Steal',
		skills = {'Capture', 'Raise Steal Rate'},
	},
	{
		name = 'Monk',
		primarySkill = 'Blitz',
	},
	{
		name = 'Samurai',
		primarySkill = 'SwdTech',
	},
	{
		name = 'Berserker',
		skills = {'X-Fight'},
		attributes = {'Berzerk'},
	},
	{
		name = 'Ninja',
		primarySkill = 'Throw',
		skills = {'Two Swords', 'Sniper Sight'},
	},
	{
		name = 'Engineer',
		primarySkill = 'Tools',
		skills = {},
	},
	{
		name = 'HolyKnight',
		primarySkill = 'Shock',
		skills = {'Raise Phys Damage', 'Raise Magic Damage'},
	},

	-- alt

	{
		name = 'Chemist',
		primarySkill = 'Item',
	},
	{
		name = 'BlueMage',
		primarySkill = 'Blue Magic',
	},
	{
		name = 'Artist',
		primarySkill = 'Sketch',
		skills = {'Control'},
	},
	{
		name = 'Trainer',
		primarySkill = 'Rage',
		skills = {'Leap', 'Raise Vigor'},
	},
	{
		name = 'Gambler',
		primarySkill = 'Luck',
		skills = {'GP Rain'},	 -- heh, heh, golden shower ....
	},
	{
		name = 'Dancer',
--		primarySkill = 'Dance',
	},
	{
		name = 'Mime',
		primarySkill = 'Mimic',
	},

	-- magic

	{
		name = 'BlackMage',
		primarySkill = 'Black Magic',
	},
	{
		name = 'WhiteMage',	-- banon
		primarySkill = 'White Magic',
		skills = {'Health'},
	},
	{
		name = 'TimeMage',
		primarySkill = 'Time Magic',
		skills = {'Runic'},	-- "Time Magic"
	},
	{
		name = 'Oracle',		-- merchant
		primarySkill = 'Grey Magic',
	},
	{
		name = 'Summoner',		-- kefka
		primarySkill = 'Summon',
		skills = {'Spells Cost Half'},
	},

	{
		name = 'Geomancer',
		primarySkill = 'Geomancy',
	},
	{
		name = 'Dragoon',
		primarySkill = 'Jump',
	},
	{
		name = 'Archer',
--		primarySkill = '...',
	},
	{
		name = 'RuneKnight',
		primarySkill = 'Runic',
	},

	-- me just splitting off the OP black mage spells into a new job
	-- FFT has these under "Dimension Magic",and that's used by a dude whose job is "Regulator" so....
	{
		name = 'Regulator',
		primarySkill = 'Dimension Magic',
	},

	-- joke

	{
		name = 'Imp',			-- imp
		attributes = {'Imp'},
		--primarySkill = "🔵Imp",
	},
	{
		name = 'Esper',		-- morphed terra
		primarySkill = 'Morph',
		skills = {'Spells Cost One'},
	},
	{
		name = 'Ghost',		-- ghost
		primarySkill = 'Possess',
		undead=true,
	},
	{
		name = 'Magitek',
		primarySkill = 'Magitek',
	},
}:mapi(|jobDesc| (Job:subclass(jobDesc))):setmetatable(nil)

local characterPaletteIndexes = require 'ff6.charstats'.characterPaletteIndexes
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
for i,job in ipairs(jobs) do
	local palIndex = 7 & characterPaletteIndexes![i]
	job.palette = paletteBlobIndexForName!['Characters #1'] + (palIndex >> 4)
	job.paletteOffset = palIndex << 4
end

applyNamedFields(jobs)

return jobs
