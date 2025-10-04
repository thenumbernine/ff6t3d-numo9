-- jobs maps skill-names to skills
-- but skills need items etc so you can't use jobs at dbgen time
-- so that info before mapping is here

--[[
the original "job names" of FF6: https://finalfantasy.fandom.com/wiki/Final_Fantasy_VI_translations#Jobs
Terra	Sorcery Soldier		Magitek Elite
Locke	Adventurer			Adventurer
Cyan	Samurai				Samurai
Shadow	Assassin			Assassin
Edgar	Machinery			Machinist
Sabin	Monk				Monk
Celes	Rune Knight			Rune Knight
Strago	Blue Sorcerer		Blue Mage
Relm	Pictomancer			Pictomancer
Setzer	Gambler				Gambler
Mog		Moogle				Moogle
Gau		Feral Child			Feral Youth
Gogo	Mimic				Mimic
Umaro	Yeti				Yeti
Banon	Oracle				Oracle
Leo		General				General
Ghost	Ghost				Ghost
Wedge	Imperial Soldier	Soldier
Vicks	Soldier				Soldier
--]]

Job = class()

Job.price = 1500

-- TODO this isn't used ...
function Job:getEquippableSkills()
	local skills = table()
	if self.primarySkill then skills:insert(self.primarySkill) end
	if self.skills then
		skills:append(self.skills)
	end
	return skills
end

function Job:prereqFulfilled(unit)
	if self.prereq then
		if not unit then return false end
		for jobname, level in pairs(self.prereq) do
			local jobInfo = unit.jobInfo[jobname]
			if not jobInfo then return false end
			if getJobLevelForTotalJP(jobInfo.totalJP) < level then return false end
		end
	end
	return true
end

jobs = table{

	-- phys

	{
		name='Knight',
		sprite = 'soldier',
		primarySkill = 'Jump';
		skills = {'X-Jump', 'Knight Rider'};
	},
	{
		name='Thief',
		sprite = 'locke',
		primarySkill = 'Steal',
		skills = {'Capture', 'Raise Steal Rate'},
	},
	{
		name='Monk',
		sprite = 'sabin',
		primarySkill = 'Blitz',
	},
	{
		name='Samurai',
		sprite = 'cyan',
		primarySkill = 'SwdTech',
	},
	{
		name='Berzerker',
		sprite = 'umaro',
		skills = {'X-Fight'};
		attributes = {'Berzerk'},
	},
	{
		name = 'Ninja',
		sprite = 'shadow';
		primarySkill = 'Throw';
		skills = {'Two Swords', 'Sniper Sight'};
	},
	{
		name = 'Engineer';
		sprite = 'edgar';
		primarySkill = 'Tools';
		skills = {};
	},
	{
		name='HolyKnight';
		sprite = 'leo';
		primarySkill = 'Shock';
		skills = {'Raise Phys Damage', 'Raise Magic Damage'};
	},

	-- alt

	{
		name='Chemist',		-- merchant
		sprite = 'merchant',
		primarySkill = 'Item',
	},
	{
		name='BlueMage',
		sprite = 'strago',
		primarySkill = 'Blue Magic',
	},
	{
		name='Artist',
		sprite = 'relm',
		primarySkill = 'Sketch',
		skills = {'Control'},
	},
	{
		name='Trainer';
		sprite = 'gau';
		primarySkill = 'Rage';
		skills = {'Raise Vigor'};
	},
	{
		name='Gambler',
		sprite = 'setzer',
		primarySkill = 'Luck',
		skills = {'GP Rain'},	 -- heh, heh, golden shower ....
	},
	{
		name='Dancer',
		sprite = 'mog',
		primarySkill = 'Dance',
	},
	{
		name='Mime',
		sprite = 'gogo',
		primarySkill = 'Mimic',
	},

	-- magic

	{
		name='BlackMage',
		sprite = 'terra',
		primarySkill = 'Black Magic',
	},
	{
		name='WhiteMage',	-- banon
		sprite = 'banon',
		primarySkill = 'White Magic',
		skills = {'Health'},
	},
	{
		name='TimeMage',
		sprite = 'celes',
		primarySkill = 'Time Magic',
		skills = {'Runic'};
	},
	{
		name='Oracle',		-- merchant
		sprite = 'merchant',
		primarySkill = 'Grey Magic',
	},
	{
		name='Summoner';		-- kefka
		sprite = 'kefka';
		primarySkill = 'Summon';
		skills = {'Spells Cost Half'};
	},

	-- joke

	{
		name='Imp',			-- imp
		sprite = 'imp',
		attributes={'Imp'},
	},
	{
		name='Esper',		-- morphed terra
		sprite = 'morphed_terra',
		primarySkill = 'Morph',
		skills = {'Spells Cost One'};
	},
	{
		name='Ghost',		-- ghost
		sprite = 'ghost',
		primarySkill = 'Possess',
		undead=true,
	},
	{
		name='MagiTech',
		sprite = 'leo',	-- sprite plz?
		primarySkill = 'MagiTech',
	},
}:mapi(|jobDesc| do
	local cl = Job:subclass(jobDesc)
	cl.skills = table(cl.skills):mapi(|skillName| skills![skillName])
	if cl.primarySkill then
		cl.primarySkill = skills![cl.primarySkill]
		if not cl.skills:find(cl.primarySkill) then
			cl.skills:insert(1, cl.primarySkill)
		end
	end
	return cl
end):setmetatable(nil)

for _,job in ipairs(jobs) do
	jobs[job!.name] = job
end
