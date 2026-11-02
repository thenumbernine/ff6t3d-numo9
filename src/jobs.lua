-- jobs maps skill-names to skills
-- but skills need items etc so you can't use jobs at dbgen time
-- so that info before mapping is here

--[[
whatever I've done...
sprite			job
-------------------
... in unlock order in game: (if I had it so meeting a charcter unlocked their respective jobs for other characters...)
when you get Terra:
	BlackMage
	Chemist
when you get Locke:
	Thief
when you get Edgar:
	Engineer
when you get Sabin:
	Monk ... makes the Vargas battle make sense
when you get Banon:
	WhiteMage
when you get Celes:
	RuneKnight (Runic) ... makes the TunnelArm scene make more sense
	TimeMage (time grey spells)
when you get Shadow:
	Ninja
when you get Cyan:
	Samurai
when you get Gau:
	BeastMaster/MonsterTrainer

when you get Setzer:
	Gambler
after Kefka Narshe battle?  or after Magitek factory?
	Summoner
	MorphedTerra/Esper job with Morph ability (for Terra)
after Narshe / get Mog:
	Dancer
	Geomancer
get Strago:
	BlueMage
get Relm / after Mt. Esper?
	Artist
after Thamasa / Leo:
	HolyKnight
WoR Umaro:
	Berserker
WoR Gogo:
	Mime

Merchant		Oracle/Mystic (attribute grey spells)
Soldier			Knight
Soldier			Dragoon
				Calculator
				Archer
Leo				Magitek
Ghost			Ghost
Imp				Imp
... ?

the original "job names" of FF6: https://finalfantasy.fandom.com/wiki/Final_Fantasy_VI_translations#Jobs
Terra	Sorcery Soldier		Magitek Elite
Locke	Adventurer			Adventurer
Cyan	Samurai				Samurai
Shadow	Assassin			Assassin
Edgar	Machinery			Machinist
Sabin	Monk				Monk
Celes	Rune Knight			Rune Knight
Strago	Blue Sorcerer		BlueMage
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

FF5 jobs:
Freelancer		|
Knight			\ wind
Monk			|
Thief			|
White Mage		|
Black Mage		|
Blue Mage		/
Berserker		\ water
Mystic Knight	|
Time Mage		|
Summoner		|
Red Mage		|
Mime			/
Geomancer		\ fire
Beastmaster		|
Ninja			|
Bard			|
Ranger			/
Samurai			\ earth
Dancer			|
Dragoon			|
Chemist			/
Gladiator		\ advanced
Cannoneer		|
Oracle			|
Necromancer		/

FFT Jobs:
Squire:									—
|_ Knight:								Squire (Lv.2)
  |_ Monk:								Knight (Lv.3)
    |_ Geomancer:						Monk (Lv.4)
|_ Archer:								Squire (Lv.2)
  |_ Thief:								Archer (Lv.3)
    |_ Dragoon / Lancer:				Thief (Lv.4)
      |_ Samurai:						Knight (Lv.4), Monk (Lv.5), Dragoon (Lv.2)
      |_ Ninja:							Archer (Lv.4), Thief (Lv.5), Geomancer (Lv.2)
      |_ Dancer (Female):				Geomancer (Lv.5), Dragoon (Lv.5)
Chemist:								—
|_ White Mage / Priest: 	 	 	 	Chemist (Lv.2)
  |_ Mystic / Oracle:					White Mage (Lv.3)
    |_ Orator / Mediator:				Mystic (Lv.3)
      |_ Arithmetician / Calculator:	White mage (Lv.5), Black Mage (Lv.5), Time Mage (Lv.4), Mystic (Lv.4)
|_ Black Mage / Wizard:					Chemist (Lv.2)
  |_ Time Mage:							Black Mage (Lv.3)
    |_ Summoner:						Time Mage (Lv.3)
      |_ Bard (Male):					Summoner (Lv.5), Orator (Lv.5)
        |_ Mime:						Squire (Lv.8), Chemist (Lv.8), Geomancer (Lv.5), Dragoon (Lv.5), Orator (Lv.5), Summoner (Lv.5)
          |_ Dark Knight:				20 kills, Knight (mastered), Black Mage (mastered), Dragoon (Lv.8), Samurai (Lv.8), Ninja (Lv.8), Geomancer (Lv.8)
          |_ Onion Knight:				Squire (Lv.6), Chemist (Lv.6)

--]]
local Job = require 'job'
local applyNamedFields = require 'util'.applyNamedFields

local jobs = table{

	-- phys

	{
		name = 'Knight',
		--sprite = 'soldier',
		primarySkill = 'Jump',
		skills = {'X-Jump', 'Knight Rider'},	-- or TODO I could do Knight = weapon/armor breaks like FFT, and dragoon be jumping
	},
	{
		name = 'Thief',
		--sprite = 'locke',
		primarySkill = 'Steal',
		skills = {'Capture', 'Raise Steal Rate'},
	},
	{
		name = 'Monk',
		--sprite = 'sabin',
		primarySkill = 'Blitz',
	},
	{
		name = 'Samurai',
		--sprite = 'cyan',
		primarySkill = 'SwdTech',
	},
	{
		name = 'Berserker',
		--sprite = 'umaro',
		skills = {'X-Fight'},
		attributes = {'Berzerk'},
	},
	{
		name = 'Ninja',
		--sprite = 'shadow',
		primarySkill = 'Throw',
		skills = {'Two Swords', 'Sniper Sight'},
	},
	{
		name = 'Engineer',
		--sprite = 'edgar',
		primarySkill = 'Tools',
		skills = {},
	},
	{
		name = 'HolyKnight',
		--sprite = 'leo',
		primarySkill = 'Shock',
		skills = {'Raise Phys Damage', 'Raise Magic Damage'},
	},

	-- alt

	{
		name = 'Chemist',
		--sprite = 'merchant',
		primarySkill = 'Item',
	},
	{
		name = 'BlueMage',
		--sprite = 'strago',
		primarySkill = 'Blue Magic',
	},
	{
		name = 'Artist',
		--sprite = 'relm',
		primarySkill = 'Sketch',
		skills = {'Control'},
	},
	{
		name = 'Trainer',
		--sprite = 'gau',
		primarySkill = 'Rage',
		skills = {'Leap', 'Raise Vigor'},
	},
	{
		name = 'Gambler',
		--sprite = 'setzer',
		primarySkill = 'Luck',
		skills = {'GP Rain'},	 -- heh, heh, golden shower ....
	},
	{
		name = 'Dancer',
		--sprite = 'mog',
--		primarySkill = 'Dance',
	},
	{
		name = 'Mime',
		--sprite = 'gogo',
		primarySkill = 'Mimic',
	},

	-- magic

	{
		name = 'BlackMage',
		--sprite = 'terra',
		primarySkill = 'Black Magic',
	},
	{
		name = 'WhiteMage',	-- banon
		--sprite = 'banon',
		primarySkill = 'White Magic',
		skills = {'Health'},
	},
	{
		name = 'TimeMage',
		--sprite = 'celes',
		primarySkill = 'Time Magic',
		skills = {'Runic'},	-- "Time Magic"
	},
	{
		name = 'Oracle',		-- merchant
		--sprite = 'merchant',
		primarySkill = 'Grey Magic',
	},
	{
		name = 'Summoner',		-- kefka
		--sprite = 'kefka',
		primarySkill = 'Summon',
		skills = {'Spells Cost Half'},
	},

	{
		name = 'Geomancer',
		--sprite = 'mog',
		primarySkill = 'Geomancy',
	},
	{
		name = 'Dragoon',
		--sprite = 'soldier',
		primarySkill = 'Jump',
	},
	{
		name = 'Archer',
		--sprite = '...',
--		primarySkill = '...',
	},
	{
		name = 'RuneKnight',
		--sprite = 'celes',
		primarySkill = 'Runic',
	},

	-- joke

	{
		name = 'Imp',			-- imp
		--sprite = 'imp',
		attributes = {'Imp'},
	},
	{
		name = 'Esper',		-- morphed terra
		--sprite = 'morphed_terra',
		primarySkill = 'Morph',
		skills = {'Spells Cost One'},
	},
	{
		name = 'Ghost',		-- ghost
		--sprite = 'ghost',
		primarySkill = 'Possess',
		undead=true,
	},
	{
		name = 'Magitek',
		--sprite = 'leo',	-- sprite plz?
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
