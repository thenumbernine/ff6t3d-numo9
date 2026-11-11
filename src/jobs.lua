--[[
jobs maps skill-names to skills
but skills need items etc so you can't use jobs at dbgen time
so that info before mapping is here
job chart here: https://docs.google.com/spreadsheets/d/1hTUEQmy6kMqzP8L0FDJWCoTTecgsY6Xls6Gj3p4yDRU/edit?usp=sharing

if I was going to assign palette per job, here's the indexes of each character:
https://docs.google.com/spreadsheets/d/1s5EMcithr0_9ma2xIDIt7gAEaLFA5i6S68DgonDs2a4/edit?usp=sharing

in general colors are:
0 = clear
1 = white
2 = black
3 = eyes
4,5 = hair
6,7 = skin
8,9,10,11 = clothes
--]]
local vec3 = require 'vec.vec3'
local applyNamedFields = require 'util'.applyNamedFields
local skills = require 'skills'
local Job = require 'job'
local Skill = require 'skill'

local jobs = table{

	-- phys

	--[[ Squire?
	{
		name = 'Squire',
		primarySkill = 'Basic Skill',
		subskills = {
			'Accumulate',
			'Dash',
			'Throw Stone',
			'Heal',
		},
		skills = {
			'Counter Tackle',
			'Equip Axe',
			'Monster Skill',
			'Defend',		-- everyone gets it or just Squire?
			'Gained JP Up',
			'Move +1',
		},
	},
	--]]

	{
		name = 'Knight',
		-- TODO breaks
		skills = {
			'True Knight',
--[[
			'Head Break',
			'Armor Break',
			'Shield Break',
			'Weapon Break',
			'Magic Break',
			'Speed Break',
			'Power Break',
			'Mind Break',
			'Weapon Guard',
--]]
--[[
			'Equip Armor',
			'Equip Shield',
			'Equip Sword',
--]]
		},
	},
	{
		name = 'Thief',
		primarySkill = 'Steal',
		skills = {
			'Capture',
			'Raise Steal Rate',
--[[
			'Caution',
			'Gilgame Heart',
			'Catch',
			'Secret Hunt',
			'Move +2',
			'Jump +2',
--]]
		},
	},
	{
		name = 'Monk',
		primarySkill = 'Blitz',
		skills = {
			'Counter',
			'Raise Phys Damage',
--[[
			'HP Restore',
			'Hamedo',
			'Martial Arts', -- wait this lets another class use Monk right? so this should just be 'Blitz' ?
			'Move-HP Up',	-- Tintinabar but in battle
--]]
		},
	},
	{
		name = 'Samurai',
		primarySkill = 'SwdTech',
		skills = {
			'X-Fight',
			'Two Hands',
--[[
			'Equip Katana',
			'Walk on Water',
--]]
		}
	},
	{
		name = 'Berserker',
		skills = {
			'Throw Party',
			'Tackle',
		},
		attributes = {'Berzerk'},
	},
	{
		name = 'Ninja',
		primarySkill = 'Throw',
		skills = {
			'Two Swords',
			'Sniper Sight',
--[[
			'Sunken State',
			'Abandon',
			'Move in Water',
--]]
		},
	},
	{
		name = 'Engineer',
		primarySkill = 'Tools',
		skills = {
			'Raise Vigor',
		},
	},
	{
		name = 'HolyKnight',
		primarySkill = 'Shock',
		skills = {
			'Raise Phys Damage',
			'Raise Magic Damage',
--[[
Holy Knight / White Knight
(A) Stasis Sword     100
(A) Split Punch      400
(A) Crush Punch      500
(A) Lightning Stab   700
(A) Holy Explosion   800
(A) Wish               0

Arc Knight / Divine Knight
(A) Shellbust Stab   200
(A) Blastar Punch    400
(A) Hellcry Punch    500
(A) Icewolf Bite     800

Holy Swordsman / Lune Knight = Holy Knight + Divine Knight

Dark Knight
(A) Night Sword      100
(A) Dark Sword       500

Heaven Knight
(A) Heaven Thunder   100
(A) Asura            200
(A) Diamond Sword    300
(A) Hydragon Pit     400
(A) Space Storage    500
(A) Sky Demon        600

Hell Knight
(A) Heaven Bltback   100
(A) Asura Back       200
(A) Dia Swrd Back    300
(A) Dragn Pit Back   400
(A) Space Str Back   500
(A) Sky Demon Back   600

Temple Knight
(A) Blind             50
(A) Aspel            100
(A) Drain            180
(A) Faith            200
(A) Innocent         200
(A) Zombie           150
(A) Silence           90
(A) Berserk          200
(A) Chicken          500
(A) Confuse          200
(A) Despair          300
(A) Don't Act         50
(A) Sleep            170
(A) Break            300
(A) Shock!           600
--]]
		},
	},

	-- alt

	{
		name = 'Chemist',
		primarySkill = 'Item',
--[[ FFT skills:
		skills = {
			'Auto Potion',(reaction)
			'Throw Item',(support)
			'Maintenance',(support)
			'Equip Change',(support)
			'Move-Find Item',(movement)
		},
--]]
	},
	{
		name = 'BlueMage',
		primarySkill = 'Blue Magic',
		skills = {
			'Spells Cost Half',
		},
	},
	{
		name = 'Artist',
		primarySkill = 'Sketch',
		skills = {
			'Control',
		},
	},
	{
		name = 'Trainer',
		primarySkill = 'Rage',
		skills = {
			'Leap',
			'Raise Vigor',
		},
	},
	{
		name = 'Gambler',
		primarySkill = 'Luck',
		skills = {'GP Rain'},	 -- heh, heh, golden shower ....
	},
	{
		name = 'Dancer',
--		primarySkill = 'Dance',
--[[
Bard skills:
(R) MA Save          450
(R) Face Up          500

Dancer skills:
(R) A Save           550
(R) Brave Up         500

Both skills:
(M) Move +3         1000
(M) Fly             1200
--]]
	},
	{
		name = 'Mime',
		primarySkill = 'Mimic',
	},

	-- magic

	{
		name = 'BlackMage',
		primarySkill = 'Black Magic',
		skills = {
			'Morph',	-- or Esper class and give it to Terra up front anyways?
			'Spells Cost One',
			'Raise Magic Damage',
			'X-Magic',
--[[
			'Counter Magic',
			'Magic AttackUp',
--]]
		},
	},
	{
		name = 'WhiteMage',	-- banon
		primarySkill = 'White Magic',
		skills = {
			'Health',
--[[
			'Regenerator',
			'Magic DefendUp',
--]]
		},
	},
	{
		name = 'TimeMage',
		primarySkill = 'Time Magic',
--[[
		skills = {
			'Critical Quick',
			'MP Switch',
			'Short Charge',
			'Teleport',
			'Float',
		},
--]]
	},
--[[
	Mediator?
	skills = {
		Finger Guard,
		Equip Gun,
		Train,
		Monster Talk,
	}
--]]
	{
		name = 'Oracle',		-- merchant
		primarySkill = 'Grey Magic',
--[[
		skills = {
			'Absorb Used MP',	-- is this Runic?
			'Defense Up',
			'Any Weather',
			'Move-MP Up',		-- Tintinabar but for MP
		},
--]]
	},
	{
		name = 'Summoner',		-- kefka
		primarySkill = 'Summon',
		skills = {
			'Spells Cost Half',
			--[[
			'MP Restore',	-- is this regen for MP?
			'Half of MP',	-- Earrings
			--]]
		},
	},

	{
		name = 'Geomancer',
		primarySkill = 'Geomancy',
--[[
		skills = {
			'Counter Flood',
			'Attack Up',
			'Any Ground',
			'Move on Lava',
		},
--]]
	},
	{
		name = 'Dragoon',
		primarySkill = 'Jump',
		skills = {
			'X-Jump',
--[[
			'Dragon Spirit',
			'Equip Spear',
			'Ignore Height',
--]]
		},
	},
	{
		name = 'Archer',
--[[
		primarySkill = 'Charge',
		(subskills={
			'Charge +1',
			'Charge +2',
			'Charge +3',
			'Charge +4',
			'Charge +5',
			'Charge +7',
			'Charge +10',
			'Charge +20',
		}),
		skills = {
			'Speed Save',
			'Arrow Guard',
			'Equip Crossbow',
			'Concentrate',	-- wait is this use-primary-skill in 2nd class?
			'Jump +1',
		},
--]]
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
		undead = true,
	},
	{
		name = 'Magitek',
		primarySkill = 'Magitek',
	},
--[[
Calculator

(E) CT               250
(E) Level            350
(E) Exp              200
(E) Height           250
(E) Prime Number     300
(E) 5                200
(E) 4                400
(E) 3                600
(R) Distribute       200
(R) Damage Split     300
(S) Gained Exp UP    350
(M) Move-Get Exp     400
(M) Move-Get Jp      360
--]]
}:mapi(|jobDesc| (Job:subclass(jobDesc))):setmetatable(nil)

local huepts = {
	vec3(1,0,0),
	vec3(1,1,0),
	vec3(0,1,0),
	vec3(0,1,1),
	vec3(0,0,1),
	vec3(1,0,1)
}

local function hsv2rgb(hsv)
	local h = (hsv.x % 1) * #huepts
	local ih = math.floor(h)
	local fh = h - ih
	local hueL = huepts[1 + ih]
	local hueR = huepts[1 + ((ih+1) % #huepts)]
	local hcrgb = hueL * (1 - fh) + hueR * fh

	local s = math.clamp(hsv.y, 0, 1)   -- s interpolates the value from grey
	local hscrgb = (1 - s) + hcrgb * s

	local v = math.clamp(hsv.z, 0, 1)   -- v interpolates the value from black
	return hscrgb * v
end


local characterPaletteIndexes = require 'ff6.charstats'.characterPaletteIndexes
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
for i,job in ipairs(jobs) do
	-- instead of a palette + offset ... how about storing a hash of palette indexes to colors, and overwrite when you change jobs
	local randomColor = || vec3():map(||math.random())
	job.colors = table()

	--[[
	job.colors[3] = hsv2rgb(vec3(	-- eyes
		math.random(),	-- hue
		1,				-- sat
		.1				-- val
	))
	job.colors[4] = hsv2rgb(vec3(	-- hair
		math.random() * 10/255 + 10/255,		-- hue is 10-20
		math.random() * 155/255 + 100/255,		-- sat is 100-255
		math.random() * 180/255 + 20/255		-- val is 20-200
	))
	job.colors[5] = job.colors[4] * .5
	--]]

--	job.colors[6] = randomColor():unit())			-- skin
--	job.colors[7] = job.colors[6] * .5)

	-- clothes
	job.colors[8] = hsv2rgb(vec3(
		i/#jobs,				-- hue
		((i+.5)/#jobs*4)%1,		-- sat
		1						-- val
	))
	job.colors[9] = job.colors[8] * .5
--	job.colors[10] = randomColor()
	job.colors[10] = job.colors[8] *.75
	job.colors[11] = job.colors[10] * .5

	local rgba_4ch_to_5551 = require 'util'.rgba_4ch_to_5551
	job.colors = job.colors
		:map(|c| c:map(|x| math.floor(255 * x)))
		:map(|c| rgba_4ch_to_5551(c.x, c.y, c.z, 255))

--	local palIndex = 7 & characterPaletteIndexes![i]
--	job.palette = paletteBlobIndexForName!['Characters #1'] + (palIndex >> 4)
--	job.paletteOffset = palIndex << 4
end

applyNamedFields(jobs)

-- map from name to skills
for _,job in ipairs(jobs) do
	job.skills = table(job.skills):mapi(|skill| do
		if type(skill) == 'string' then
			skill = skills![skill]
		end
		assert(Skill:isa(skill))
		return skill
	end)

	if job.primarySkill then
		if type(job.primarySkill) == 'string' then
			job.primarySkill = skills![job.primarySkill]
		end
		assert(Skill:isa(job.primarySkill))
		if not job.skills:findi(job.primarySkill) then
			job.skills:insert(1, job.primarySkill)
		end
	end

	-- skills + subskills:
	job.allSkills = table()
	local addAllSkills
	addAllSkills = |skills|do
		for _,skill in ipairs(skills) do
			assert.is(skill, Skill)
			job.allSkills:insert(skill)
			if skill.subskills then
				addAllSkills(skill.subskills)
			end
		end
	end
	addAllSkills(job.skills)
end

-- assign jobs here too
local charBaselineStats = require 'charstats'.charBaselineStats
local jobsForChars = require 'charstats'.jobsForChars
for charIndex,ch in ipairs(charBaselineStats) do
	ch.job = jobs![jobsForChars![charIndex]]
end

return jobs
