-- jobs maps action-names to actions
-- but actions need items etc so you can't use jobs at dbgen time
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

jobs = table{

	-- phys
	
	{
		name='Knight',
		sprite = 'soldier',
		primaryAction = 'Jump';
		actions = {'X-Jump', 'Knight Rider'};
	},
	{
		name='Thief',
		sprite = 'locke',
		primaryAction = 'Steal',
		actions = {'Capture', 'Raise Steal Rate'},
	},
	{
		name='Monk',
		sprite = 'sabin',
		primaryAction = 'Blitz',
	},
	{
		name='Samurai',
		sprite = 'cyan',
		primaryAction = 'SwdTech',
	},
	{
		name='Berzerker',
		sprite = 'umaro',
		actions = {'X-Fight'};
		attributes = {'Berzerk'},
	},
	{
		name = 'Ninja',
		sprite = 'shadow';
		primaryAction = 'Throw';
		actions = {'Two Swords', 'Sniper Sight'};
	},
	{
		name = 'Engineer';
		sprite = 'edgar';
		primaryAction = 'Tools';
		actions = {};
	},
	{
		name='HolyKnight';
		sprite = 'leo';
		primaryAction = 'Shock';
		actions = {'Raise Phys Damage', 'Raise Magic Damage'};
	},
	
	-- alt
	
	{
		name='Chemist',		-- merchant
		sprite = 'merchant',
		primaryAction = 'Item',
	},
	{
		name='BlueMage',
		sprite = 'strago',
		primaryAction = 'Blue Magic',
	},
	{
		name='Artist',
		sprite = 'relm',
		primaryAction = 'Sketch',
		actions = {'Control'},
	},
	{
		name='Trainer';
		sprite = 'gau';
		primaryAction = 'Rage';
		actions = {'Raise Vigor'};
	},
	{
		name='Gambler',
		sprite = 'setzer',
		primaryAction = 'Luck',
		actions = {'GP Rain'},	 -- heh, heh, golden shower ....
	},
	{
		name='Dancer',
		sprite = 'mog',
		primaryAction = 'Dance',
	},
	{
		name='Mime',
		sprite = 'gogo',
		primaryAction = 'Mimic',
	},
	
	-- magic

	{
		name='BlackMage',
		sprite = 'terra',
		primaryAction = 'Black Magic',
	},
	{
		name='WhiteMage',	-- bannon
		sprite = 'banon',
		primaryAction = 'White Magic',
		actions = {'Health'},
	},
	{
		name='Time Mage',
		sprite = 'celes',
		primaryAction = 'Time Magic',
		actions = {'Runic'};
	},
	{
		name='Oracle',		-- merchant
		sprite = 'merchant',
		primaryAction = 'Grey Magic',
	},
	{
		name='Summoner';		-- kefka
		sprite = 'kefka';
		primaryAction = 'Summon';
		actions = {'Spells Cost Half'};
	},
	
	-- joke
	
	{
		name='Imp',			-- imp
		sprite = 'imp',
		attributes={'Imp'},
	},
	{
		name='Esper',		-- morphed terra
		sprite = 'morphedTerra',
		primaryAction = 'Morph',
		actions = {'Spells Cost One'};
	},
	{
		name='Ghost',		-- ghost
		sprite = 'ghost',
		primaryAction = 'Possess',
		undead=true,
	},
	{
		name='MagiTech',
		sprite = 'leo',	-- sprite plz?
		primaryAction = 'MagiTech',
	},
}:mapi(|jobDesc| do
	local cl = Job:subclass(jobDesc)
	cl.actions = table(cl.actions):mapi(|actionName| actions![actionName])
	if cl.primaryAction then
		cl.primaryAction = actions![cl.primaryAction]
		if not cl.actions:find(cl.primaryAction) then
			cl.actions:insert(1, cl.primaryAction)
		end
	end
	return cl
end):setmetatable(nil)

for _,job in ipairs(jobs) do
	jobs[job!.name] = job
end
