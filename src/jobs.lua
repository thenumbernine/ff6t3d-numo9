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
local skills = require 'skills'
local Job = require 'job'
local applyNamedFields = require 'util'.applyNamedFields
local rgba_4ch_to_5551 = require 'util'.rgba_4ch_to_5551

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
		skills = {
			'Capture',
			'Raise Steal Rate',
		},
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
	job.skills = table(job.skills):mapi(|skillName| skills![skillName])
	if job.primarySkill then
		job.primarySkill = skills![job.primarySkill]
		if not job.skills:findi(job.primarySkill) then
			job.skills:insert(1, job.primarySkill)
		end
	end
end

-- assign jobs here too
local charBaselineStats = require 'charstats'.charBaselineStats
local jobsForChars = require 'charstats'.jobsForChars
for charIndex,ch in ipairs(charBaselineStats) do
	ch.job = jobs![jobsForChars![charIndex]]
end

return jobs
