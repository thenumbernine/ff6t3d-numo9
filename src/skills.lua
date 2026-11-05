local range = require 'ext.range'
local applyNamedFields = require 'util'.applyNamedFields
local calc = require 'calc'
local Skill = require 'skill'
-- skills goes after items and spells...
local items = require 'items'
local spells = require 'spells'
-- spells defines dbgen.getSpell, so require after ...
local getSpell = require 'dbgen'.getSpell
local monsterStats = require'monsterstats'.monsterStats


local skills = table()

local skillForSpell = {}
-- I ened to put this somewhere so
require 'util'.skillForSpell = skillForSpell



-- item-centric subskills

-- asserts .item will be provided per-subclass
local ItemSkill = Skill:subclass{
	--name = item.displayName,	-- has to be assigned upon item field assignment...
	-- .getName used in menu battle
	getName = |skillClass, parentSkillInst|
		skillClass.item.displayName..' x'
			..(select(2, parentSkillInst.client.backpack
				:findi(nil, |entry| entry.item == skillClass.item)
			)?.count or 0),
	type = 'command',
	price = 100,

	getTargetTiles = |:| self.item:getTargetTiles(self),
	getAreaGenerator = |:| self.item:getAreaGenerator(self),
	getTargetRange = |:| self.item:getTargetRange(self),
	getTargetArea = |:| self.item:getTargetArea(self),
	performSkill = |:| self.battle:castSpell(self),	-- wait what? castSpell?
}

local canUseItemSkill = |:, skillClass, ent|
	ent.army.client.backpack:findi(nil, |entry|
		entry.item == skillClass.item)

-- spell-centric subskills

-- createSkillForSpellIndexes needs a job name for what job it looks up to see if its spells exist
local createSkillForSpellIndexes = |actionName, spellInfo| Skill:subclass{
	name = actionName,
	type = 'command',
	price = 200,
	subskills = table(spellInfo):mapi(|info| do
		local i, price = table.unpack(info)
		if type(i) == 'string' then
			i = (table.findi(spells, nil, |spell| spell.name == i)
				or error("couldn't find spell "..i)
			) - 1	-- findi is 1-based, skillForSpell is 0-based
		end
		local cl = skillForSpell[i]
		if price then
			cl = cl:subclass()
			cl.price = price
		end
		return cl
	end),
	canUseSubSkill = |:, subskillClass, ent| ent:canUseSpell(subskillClass.spell),
}

local createJumpSkill = |name, numJumps, area, price| do
	area ??= {0,1}
	return Skill:subclass{
		name = name,
		type = 'command',
		price = price,
		getTargetRange = |:| {8,8},
		getTargetArea = |:| area,
		performSkill = |:| do
			-- show jump anim
			-- flag the ent as removed-from-battle (i.e. invincible and invisible)
			self.ent:setAttribute'Jumping'
			self.ent.chargeSkillTime = 5000
			self.ent.chargeSkill = ||do
				-- TODO where is calcRangeTiles?
				local tiles = self.battle:calcRangeTiles(self.tile, area[1], area[2])
				local targetEnts = self.battle:entsOnTile(tiles)
				if #targetEnts > 0 then
					-- TODO as part of the counter revamp, only run counters if we're standing next to them after the skill resolves
					for i=1,numJumps do
						local targetEnt = table.pickRandom(targetEnts)

						local skillInst = self:clone()
						skillInst.tile = targetEnt.standPos:clone()
						self.battle:attackTile(skillInst)
					end
				end

				-- land back where we were standing
				self.ent:removeAttribute'Jumping'
			end
		end,
	}
end

--[[
note that the parent class is first.
this way we can overwrite it with whatever comes next (ie the child class)
--]]

skills:insert(Skill:subclass{
	name = 'Fight',
	type = 'command',
	-- TODO change 'range' for the weapon.
	range = {1,3},
	performSkill = |:| do
		-- TODO lookup weapon-props (need to extract weaponProps bin)
		-- and then the battle-anim associated with which hand is equipped
		self.battle:attackTile(self)
		-- should this call battle:attackTile, or should battle:attackTile call this?
	end,
})

skills:insert(Skill:subclass{	-- always allow defend?
	name = 'Defend',
	type = 'command',
	run1 = ||do end,	-- no subskills
	run2 = ||do end,	-- no tiles
	run3 = ||do end,	-- no pre-post response?
	-- run = set 'Defending' attribute
	performSkill =|:|do
		self.ent.isDefending = true
		self.ent.seq = 'ready'
	end,
})

-- or would this be a Ninja job?
skills:insert(Skill:subclass{
	name = 'X-Fight',
	type = 'command',
	price = 1000,
	getTargetRange = |:| {1,3},
	performSkill = |:| do
		-- hmm ... we want to attack 4x before running any counterattack scripts ...
		-- TODO consolidate counterattacks and run them post-skill
		for i=1,4 do
			local skillInst = self:clone()
			self.battle:attackTile(skillInst)
		end
	end,
})

-- dragoon job?
-- TODO all the vert and horz jumps...
skills:insert(createJumpSkill('Jump', 1, nil, 300))
skills:insert(createJumpSkill('X-Jump', 4, {2,99}, 1000))

skills:insert(Skill:subclass{
	name = 'Item',
	type = 'command',
	price = 100,
	subskills = table{
		-- FF6 useInBattle and useInMenu:
		{"Tonic",				30},	-- 232 FFT Potion
		{"Dried Meat",			100},	-- 254
		{"Potion",				200},	-- 233 FFT Hi-Potion
		{"X-Potion",			300},	-- 234 FFT X-Potion
		{"Tincture",			300},	-- 235 FFT Ether
		{"Ether",				400},	-- 236 FFT Hi-Ether
		{"X-Ether",				800},	-- 237
		{"Elixir",				900},	-- 238 FFT Elixir
		{"Antidote",			70},	-- 242 FFT Antidote
		{"Eyedrop",				80},	-- 243 FFT Eye Drop
		{"Echo Screen",			120},	-- 251 FFT Echo Grass
		{"Green Cherry",		200},	-- 248 FFT Maiden's Kiss
		{"Soft",				250},	-- 244 FFT Soft
		{"Revivify",			400},	-- 241 FFT Holy Water
		{"Remedy",				700},	-- 245 FFT Remedy
		{"Fenix Down",			90},	-- 240 FFT Phoenix Down
		{"Warp Stone",			500},	-- 253
		-- FF6 useInBattle but not useInMenu
		{"Megalixir",			1000},	-- 239
		{"Magicite",			1000},	-- 249
		{"Super Ball",			500},	-- 250
		{"Smoke Bomb",			500},	-- 252
		--[[ for these, instead of making them an Item usable skill,
		-- make them menu items that consume to teach their respective use-in-battle skill
		{"🪄Fire Rod",			300},	-- 53 FFT has cast-on-attack.  It doesn't let you use-to-cast, it just has % chance to cast on attack ...
		{"🪄Ice Rod",			300},	-- 54
		{"🪄Thunder Rod",		300},	-- 55
		{"🪄Poison Rod",		500},	-- 56 ... consume to learn "Poison" ?
		{"🪄Pearl Rod",			500},	-- 57 ... consume to learn "Pearl" ?
		{"🪄Gravity Rod",		500},	-- 58 ... consume to learn "Quartr" ?
		{"🛡️Flame Shld",		300},	-- 96 ... consume to learn "Fire 2" ?
		{"🛡️Ice Shld",			100},	-- 97 ... consume to learn "Ice 2" ?
		{"🛡️Thunder Shld",		100},	-- 98 ... consume to learn "Bolt 2" ?
		--]]
	}:mapi(|info| do
		local item = items![info[1]]
		local price = info[2]
		return ItemSkill:subclass{
			name = item.displayName,
			item = item,
			type = 'command',
			price = price,
			getTargetRange = |:| {1,99},
			performSkill = |:| do
				self.ent:runAnim'handsup'
				if self.ent.army.client:removeItem(item) then
					self.battle:useItemOnTile(self)
				else
					print("in battle tried to remove an item we didn't have: "..tostring(self?.name))
				end
			end,
		}
	end),
	-- (or should I put this in the subskill class itself? 'canUse'?)
	--canUseSubSkill = canUseItemSkill,	-- grey out missing items (properly depicts what you have unlocked in-battle)
	canSeeSubSkill = canUseItemSkill,		-- hide missing items (... but seeing all possible items gets cluttered)
})

skills:insert(Skill:subclass{
	name = 'Steal',
	type = 'command',
	price = 150,

	getTargetTiles = |:|
		self.battle:calcNeighborTiles(self.ent.standPos)
			:mapi(|tileInfo| tileInfo.pos)
	,

	performSkill = |:| do
		self.ent:runAnim'waitForAttack'
		self.ent:runAnim'hurt'

		for _,targetEnt in ipairs(self.battle:entsAtStandPos(self.tile)) do
			local skillInst = self:clone()
			skillInst.targetEnt = targetEnt
			self.battle:stealFrom(skillInst)
		end
	end,
})

skills:insert(Skill:subclass{
	name = 'Capture',
	type = 'command',
	price = 300,

	getTargetTiles = |:|
		self.battle:calcNeighborTiles(self.ent.standPos)
			:mapi(|tileInfo| tileInfo.pos)
	,

	performSkill = |:| do
		-- TODO fix this up.  don't call unitPerformSkill so we don't end up running reactions twice.  same with x-magic.
		self.battle:unitPerformSkill(setmetatable(self:clone(), skills.Steal))
		self.battle:unitPerformSkill(setmetatable(self:clone(), skills.Fight))
	end,
})


-- for the sake of ff6CastSpell and Monster actions I think I'll make a Skill per spells[]
-- except maybe Battle (which is Fight)
-- and Special (which has multiple)
for i,spell in ipairs(spells) do
	if spell.name == 'Battle' then
		-- use Fight
	elseif spell.name == 'Special' then
		-- lots of these per special ability
	elseif spell.name == "??????????" then
		-- empty spell
	else
		-- used for lookup for monster skills
		-- notice ... none of these are saved in the master list of skills[]
		-- so that means you can't unlock & save them (unless they are added to skills[], particularly by subskills)
		skillForSpell[i-1] = Skill:subclass{
			name = spell.displayName,
			getName = |skillClass, parentSkillInst|
				spell.displayName..(spell.cost and ' ('..spell.cost..')' or '')
			,
			type = 'command',
			price = 100,
			spell = spell,

			getTargetTiles = |:| self.spell:getTargetTiles(self),
			getAreaGenerator = |:| self.spell:getAreaGenerator(self),
			getTargetRange = |:| self.spell:getTargetRange(self),
			getTargetArea = |:| self.spell:getTargetArea(self),
			performSkill = |:| self.battle:castSpell(self),
		}
	end
end

-- createSkillForSpellIndexes spell indexes are 0-based

-- TODO Imp should go in BlackMage (not grey magic or wherever)
skills:insert(createSkillForSpellIndexes('Black Magic', {
	{"🔴Fire",		50},		-- 0
	{"🔴Fire 2",	200},		-- 5
	{"🔴Fire 3",	480},		-- 9
	-- Fire 4?
	{"🔴Bolt",		50},		-- 2
	{"🔴Bolt 2",	200},		-- 7
	{"🔴Bolt 3",	480},	-- 11
	-- Bolt 4?
	{"🔴Ice",		50},		-- 1
	{"🔴Ice 2",		200},		-- 6
	{"🔴Ice 3",		480},		-- 10
	-- Ice 4?
	{"🔴Poison",	150},		-- 3
	{"🔵Imp",		500},		-- 35
	{"🔴Doom",		600},		-- 13
	{"🔴Flare",		900},		-- 15
}))

skills:insert(createSkillForSpellIndexes('Dimension Magic', {
	-- "Dimension Magic" in FFT:
	{"🔴Bio",		1000},		-- 8	... FFT, not playable jobs, and there's no JP assoc with this
	{"🔴Meteor",	1500},		-- 19
	{"🔴X-Zone",	2000},		-- 18	... not FFT
	{"🔴Merton",	2000},		-- 23
	{"🔴W Wind",	3000},		-- 22
	{"🔴Quake",		3000},		-- 21
	{"🔴Ultima",	5000},		-- 20	... in FFT this spell is contagious, you learn it by being targeted with it
	-- add some worse stuff?  "Fallen One" "Evil Toot" etc?
}))

skills:insert(createSkillForSpellIndexes('Grey Magic', {
	{"Flash",		200},			-- 126 ... er ... same as "Blind 2"?
	{"🔵Osmose",	200},	-- 41
	{"🔴Drain",		350},	-- 4
	-- Faith up
	-- Faith down
	{"ChokeSmoke",	300},	-- 166 ... Zombie ... ChokeSmoke (can target dead)? Soul Out (cannot target dead)?
	{"🔵Mute",		170},	-- 27
	{"🔵Bserk",		300},	-- 33
	{"🔵Muddle",	400},	-- 30
	{"🔵Dispel",	700},	-- 44
	-- Paralyze, i.e. Dont-Act
	{"🔵Sleep",		350},	-- 29
	{"🔴Break",		580},	-- 12
	{"🔵Vanish",	500},	-- 38	... is there no spell in FFT that does this?
	{"🔵Rasp",		100},	-- 26	.. same?
}))

-- TODO demi,quartr, (west wind?) should go into Time Magic (not black magic)
skills:insert(createSkillForSpellIndexes('Time Magic', {
	{"🔵Haste",		100},	-- 31
	{"🔵Haste2",	550},	-- 39
	{"🔵Slow",		80},	-- 25
	{"🔵Slow 2",	520},	-- 40
	{"🔵Stop",		330},	-- 32
	-- Don't Move
	{"🔵Float",		200},	-- 34
	{"🔵Rflect",	300},	-- 36
	{"🔵Quick",		800},	-- 43
	{"🔴Demi",		250},	-- 16
	{"🔴Quartr",	550},	-- 17
	{"🔴Meteor",	1500},	-- 19
	{"🔵Warp",		600},	-- 42	-- FF6 only... wait is this equivalent with Teleport?
}))

skills:insert(createSkillForSpellIndexes('White Magic', {
	{"⚪Cure",		50},	-- 45
	{"⚪Cure 2",	180},	-- 46
	{"⚪Cure 3",	400},	-- 47
	-- Cure 4?
	{"⚪Life",		180},	-- 48
	{"⚪Life 2",	500},	-- 49
	{"⚪Life 3",	800},	-- 53
	{"⚪Regen",		300},	-- 52
	{"🔵Safe",		70},	-- 28 aka Protect
	-- Safe 2? aka Protect 2? protect-on-all?
	{"🔵Shell",		70},	-- 37
	-- shell 2? shell-on-all?
	-- wall?
	{"⚪Antdot",	280},	-- 50 aka Esuna
	{"⚪Remedy",	400},	-- 51	not in FFT?
	{"🔴Pearl",		600},	-- 14	"Holy"
	--{"🔵Scan",		10},	-- 24	--FF6 only ... really for TRPG, this shouldn't be a skill...
}))

-- should I make this like FFT Samurai where you need the sword to do the skill?
skills:insert(createSkillForSpellIndexes('SwdTech', {
	{"Dispatch",		100},	-- 85 ... Ashura ... wait is 85 also "Joker Doom" ?
	{"Retort",			200},	-- 86 ... Kotetsu
	{"Slash",			300},	-- 87 ... Forged
	{"Quadra Slam",		400},	-- 88 ... Tempest
	{"Empowerer",		500},	-- 89 ... Murasame
	{"Stunner",			600},	-- 90 ... Aura
	{"Quadra Slice",	700},	-- 91 ... Strato
	{"Cleave",			800},	-- 92 ... Sky Render
}))

skills:insert(createSkillForSpellIndexes('Blitz', {
	{"Pummel",			150},	-- 93
	{"AuraBolt",		300},	-- 94
	{"Suplex",			300},	-- 95
	{"Fire Dance",		500},	-- 96
	{"Mantra",			500},	-- 97
	{"Air Blade",		800},	-- 98
	{"Spiraler",		600},	-- 99
	{"Bum Rush",		1200},	-- 100
}))

skills:insert(createSkillForSpellIndexes('Blue Magic', {
	{"Condemned",		100},	-- 139
	{"Roulette",		100},	-- 140
	{"CleanSweep",		100},	-- 141
	{"Aqua Rake",		100},	-- 142
	{"Aero",			100},	-- 143
	{"Blow Fish",		100},	-- 144
	{"Big Guard",		100},	-- 145
	{"Revenge",			100},	-- 146
	{"Pearl Wind",		100},	-- 147
	{"L.5 Doom",		100},	-- 148 -- \
	{"L.4 Flare",		100},	-- 149
	{"L.3 Muddle",		100},	-- 150     calculator?
	{"Reflect???",		100},	-- 151
	{"L? Pearl",		100},	-- 152 -- /
	{"Step Mine",		100},	-- 153
	{"ForceField",		100},	-- 154
	{"Dischord",		100},	-- 155
	{"Sour Mouth",		100},	-- 156
	{"Pep Up",			100},	-- 157
	{"Rippler",			100},	-- 158
	{"Stone",			100},	-- 159
	{"Quasar",			100},	-- 160
	{"GrandTrain",		100},	-- 161
	{"Exploder",		100},	-- 162
}))
skills:insert(createSkillForSpellIndexes('Luck', {
	{"Lagomorph",		50},	-- 254
	{"Chocobop",		100},	-- 127
	{"7-Flush",			200},	-- 129
	{"H-Bomb",			500},	-- 128
	{"Sun Flare",		700},	-- 67 ... Bahamut summon...
	--TODO "Summon" i.e. random summon...
	--TODO Joker Doom ... but that shares an attack # with "Dispatch" ...
}))
skills:insert(createSkillForSpellIndexes('Geomancy', {
	-- wind song
	{"Wind Slash",		100},	-- 101
	{"Sun Bath",		100},	-- 102
	{"Plasma",			100},	-- 112
	{"Cokatrice",		100},	-- 117

	-- forest suite
	{"Rage",			100},	-- 103
	{"Harvester",		100},	-- 104
	{"Elf Fire",		100},	-- 107
	{"Wombat",			100},	-- 118

	-- desert aria
	{"Sand Storm",		100},	-- 105
	{"Antlion",			100},	-- 106
	{"Wind Slash",		100},	-- 101
	{"Kitty",			100},	-- 119

	-- love sonata
	{"Elf Fire",		100},	-- 107
	{"Specter",			100},	-- 108
	{"Snare",			100},	-- 113
	{"Tapir",			100},	-- 120

	-- earth blues
	{"Land Slide",		100},	-- 109
	{"Sonic Boom",		100},	-- 110
	{"Sun Bath",		100},	-- 102
	{"Whump",			100},	-- 121

	-- water rondo
	{"El Nino",			100},	-- 111
	{"Plasma",			100},	-- 112
	{"Specter",			100},	-- 108
	{"Wild Bear",		100},	-- 122

	-- dusk requiem
	{"Cave In",			100},	-- 114
	{"Snare",			100},	-- 113
	{"Elf Fire",		100},	-- 107
	{"Pois. Frog",		100},	-- 123

	-- snowman jazz
	{"Snowball",		100},	-- 115
	{"Surge",			100},	-- 116
	{"Snare",			100},	-- 113
	{"Ice Rabbit",		100},	-- 124
}))

skills:insert(createSkillForSpellIndexes('Summon', table{
	-- esper name, spell name, jp
	-- spells start at 54, espers start 1
	{"Sraphim",		"Reviver",		1000},	-- #75. cure 18. FFT Moogle: Moogle Charm. cure 12
	{"Shiva",		"Gem Dust",		200},	-- #56. MPwr 52 elem=ice. FFT: Glacial Shards. MDmg 24 elem=ice.
	{"Ramuh",		"Bolt Fist",	200},	-- #54. MPwr 50 elem=bolt. FFT: Judgment Bolt. MDmg 24 elem=bolt.
	{"Ifrit",		"Inferno",		200},	-- #55. MPwr 51 elem=fire. FFT: Infernal Blaze. MDmg 24 elem=fire.
	{"Maduin",		"Chaos Wing",	300},	-- #60. MPwr 55.
											--     FFT Titan: Gaia's Wrath. MDmg 28 elem=earth.
	{"Golem",		"Earth Wall",	550},	-- #76 FFT: Earthen Wall
	{"Carbunkl",	"Ruby Power",	350},	-- #73. Reflect-all. FFT: Ruby Light. Reflect-all.
	{"Bahamut",		"Sun Flare",	1200},	-- #67. MPwr=92. FFT: Megaflare. MDmg 46.
	{"Odin",		"Atom Edge",	2000},	-- #65 Doom-all. FFT: Zantetsuken. MDmg 40.
	{"Raiden",		"True Edge",	2000},	-- #66. Doom-all.
	{"Bismark",		"Sea Song",		850},	-- #61. MPwr 58 elem=water. FFT Leviathan: Tidal Wave. MDmg 38 elem=water.
											--     FFT Salamander: Wyrmfire. MDmg 38 elem=fire.
	{"Siren",		"Hope Song",	1000},	-- #57. Silence-all. FFT Silf: Whisepring Wind.  Silence-all.
	{"Starlet",		"Group Hug",	1000},	-- #79. cure 34.  FFT Fairy: Fey Light.  cure 24.
											--     FFT Lich 600: Descending Darkness, deals damage.
											--     FFT Cyclops 1000: Climactic Fear. MDmg 50.
											--     FFT Zodiac ----: Final Eclipse. MDmg 96.
	{"Terrato",		"Earth Aura",	1000},	-- #58 ... "Earth-elemental attack"
	{"Tritoch",		"Tri-Dazer",	1000},	-- #64. MPwr 110 elem=fire,ice,bolt.
	{"Alexandr",	"Justice",		1200},	-- #68. MPwr 114
	{"Crusader",	"Purifier",		2000},	-- #69. MPwr 190
	{"Ragnarok",	"Metamorph",	1000},	-- #70. monster-to-item

	{"Stray",		"Cat Rain",		800},	-- #62. Confuse-all. same as FFT "Confuse 2" ?
	{"ZoneSeek",	"Wall",			400},	-- #72. Shell-all.  same as FFT White Mage "Shell 2" ?
	{"Shoat",		"Demon Eye",	800},	-- #59. Petrify-all.
	{"Palidor",		"Sonic Dive",	600},	-- #63. Jump-all.
	{"Kirin",		"Life Guard",	700},	-- #71. Regen-all.
	{"Phantom",		"Fader",		1000},	-- #74. Clear-all.
	{"Fenrir",		"Moon Song",	1000},	-- #78. Image-all.
	{"Phoenix",		"Rebirth",		1000},	-- #80. Revive-all.
	{"Unicorn",		"Heal Horn",	1000},	-- #77. remove Dark,Poison,Petrify,Mute,Confuse,Seizure,Sleep,Slow,Stop
}:mapi(|info| {info[2], info[3]})	-- TODO separate skill for summons so we can associate with esper and summon?
))

-- wait are these even learn-able?
skills:insert(createSkillForSpellIndexes('Magitek', {
	{"Fire Beam"},		-- 131
	{"Bolt Beam"},		-- 132
	{"Ice Beam"},		-- 133
	{134}, 				-- "Bio Blast", but 125 is also "Bio Blast" so use the number here.
	{"Heal Force"},		-- 135
	{"Confuser"},		-- 136
	{"X-fer"},			-- 137
	{"TekMissile"},		-- 138
}))

skills:insert(Skill:subclass{
	-- er ... need more callbacks: "Morph" goes to "Revert" when you have the attribute set
	name = 'Morph',
	type = 'command',
	price = 300,
	getName = |skillClass, parentSkillInst|
		parentSkillInst.ent:hasAttribute'Morphed'
		and 'Revert'
		or skillClass.name
	,
	performSkill = |:| do
		self.ent:toggleAttribute'Morphed'
	end,
})

skills:insert(Skill:subclass{
	name = 'Throw',
	type = 'command',
	price = 300,
--[[ throwable items:
"🔪Dirk"	-- 0
"🔪MithrilKnife"	-- 1
"🔪Guardian"	-- 2
"🔪Air Lancet"	-- 3
"🔪ThiefKnife"	-- 4
"🔪Assassin"	-- 5
"🔪Man Eater"	-- 6
"🔪SwordBreaker"	-- 7
"🔪Graedus"	-- 8
"🗡️MithrilBlade"	-- 10
"🗡️RegalCutlass"	-- 11
"🗡️Rune Edge"	-- 12
"🗡️Flame Sabre"	-- 13
"🗡️Blizzard"	-- 14
"🗡️ThunderBlade"	-- 15
"🗡️Epee"	-- 16
"🗡️Break Blade"	-- 17
"🗡️Drainer"	-- 18
"🗡️Enhancer"	-- 19
"🗡️Crystal"	-- 20
"🗡️Falchion"	-- 21
"🗡️Soul Sabre"	-- 22
"🗡️Ogre Nix"	-- 23
"🗡️Excalibur"	-- 24
"🗡️Scimitar"	-- 25
"🗡️Illumina"	-- 26
"🗡️Ragnarok"	-- 27
"⚔️Mithril Pike"	-- 29
"⚔️Trident"	-- 30
"⚔️Stout Spear"	-- 31
"⚔️Partisan"	-- 32
"⚔️Pearl Lance"	-- 33
"⚔️Gold Lance"	-- 34
"⚔️Aura Lance"	-- 35
"⚔️Imp Halberd"	-- 36
"🔪Imperial"	-- 37
"🔪Kodachi"	-- 38
"🔪Blossom"	-- 39
"🔪Hardened"	-- 40
"🔪Striker"	-- 41
"🔪Stunner"	-- 42
"🔱Ashura"	-- 43
"🔱Kotetsu"	-- 44
"🔱Forged"	-- 45
"🔱Tempest"	-- 46
"🔱Murasame"	-- 47
"🔱Aura"	-- 48
"🔱Strato"	-- 49
"🔱Sky Render"	-- 50
"🪄Heal Rod"	-- 51
"🪄Mithril Rod"	-- 52
"🪄Poison Rod"	-- 56
"🪄Pearl Rod"	-- 57
"🪄Gravity Rod"	-- 58
"🪄Punisher"	-- 59
"🪄Magus Rod"	-- 60
"𖣘Shuriken"	-- 65
"𖣘Ninja Star"	-- 66
"𖣘Tack Star"	-- 67
"♦Full Moon"	-- 69
"♦Boomerang"	-- 71
"♦Rising Sun"	-- 72
"♦Hawk Eye"	-- 73
"♦Sniper"	-- 75
"♦Wing Edge"	-- 76
"🃏Cards"	-- 77
"🃏Darts"	-- 78
"🃏Doom Darts"	-- 79
"🃏Trump"	-- 80
"📏Fire Skean"	-- 171
"📏Water Edge"	-- 172
"📏Bolt Edge"	-- 173
"📏Inviz Edge"	-- 174
"📏Shadow Edge"	-- 175
--]]
	subskills =
		table.filteri(items, |item| item.throwable)
		:mapi(|item| ItemSkill:subclass{
			name = item.displayName,
			item = item,
			type = 'command',
			price = 100,
			--getTargetRange = |:| {self.ent:stat'move', self.ent:stat'jump'},
			--getTargetArea = |:| item.area or {0,1},
			performSkill = |:| do
				self.ent:runAnim'handsup'
				for _,defender in ipairs(self.battle:entsAtStandPos(self.tile)) do
					calc:physAttackWithWeapon(defender, self.ent, item)
				end
				self.ent.client:removeItem(item)
			end,
		}),
	--canUseSubSkill = canUseItemSkill,	-- grey out missing
	canSeeSubSkill = canUseItemSkill,	-- hide missing
})

skills:insert(Skill:subclass{
	name = 'Tools',
	type = 'command',
	price = 300,
	canUseSubSkill = canUseItemSkill,	-- grey out missing
	--canSeeSubSkill = canUseItemSkill,	-- hide missing
	subskills =
		-- put autocrossbow first
		table{170, 163, 164, 165, 166, 167, 168, 169}
		:mapi(|itemIndex| (( assert(items[1+itemIndex]) )) )
		:mapi(|item| ItemSkill:subclass{
			name = item.displayName,
			item = item,
			type = 'command',
			price = 100,

			-- [[ necessary? don't exist?
			getAreaGenerator = |:| item:getAreaGenerator(self),
			getTargetRange = |:| item:getTargetRange(self),
			getTargetArea = |:| item:getTargetArea(self),
			--]]
			--[[
			getTargetRange = |:| item.range,
			getTargetArea = |:| item.area or {3,2},
			--]]

			performSkill = |:| do
				self.ent:runAnim'attack'

				local targetedEnts = self:getTargetedEnts()

				local hitEnts = table(targetedEnts):filteri(|hitEnt|do
					-- FIXME
					local alliesOnly = false
					local enemiesOnly = true
					if alliesOnly and hitEnt.army ~= self.ent.army then return false end
					if enemiesOnly and hitEnt.army == self.ent.army then return false end
					return true
				end)

				-- TODO here, run the tool animation
				-- but it's not in the spell list? hmm, where to find it ...

				for _,defender in ipairs(hitEnts) do
					calc:physAttackWithWeapon(defender, self.ent, item)
				end

				-- TODO HERE filter out calc's missed from hitEnts

				if #hitEnts > 0 then
					self.battle:showGiveJP(self)
				end

				-- run any AI counters
				-- same as attackTile for physical attacks...
				-- and Battle:castSpellNow
				self.battle:handleAIReact{
					skillInst = self,
					skillName = self.name,
					-- TODO some tools have spells? maybe?  Bio Blaster and Flash? idk
					attacker = self.ent,
					hitEnts = hitEnts,
					targetedEnts = targetedEnts,
				}
			end,
		}),
})

skills:insert(Skill:subclass{
	name = 'GP Rain',
	type = 'command',
	price = 300,
	getTargetRange = |:| {3,3},
	getTargetArea = |:| {2,2},
	performSkill = |:| do
		local area = self:getTargetArea()
		-- TODO where is calcRangeTiles?
		local tiles = self.battle:calcRangeTiles(self.tile, area[1], area[2])
		local targetEnts = self.battle:entsOnTile(tiles)
		for _,targetEnt in ipairs(targetEnts) do
			-- TODO prompt user to choose
			local gp = 0
			if self.ent.army.client.gold > 0 then
				gp = math.random(math.floor(self.ent.army.client.gold * .1))
			end
			self.ent.army.client.gold -= gp
			calc:adjustPoints(targetEnt, gp)
		end
	end,
})

skills:insert(Skill:subclass{
	name = 'Runic',
	type = 'command',
	price = 300,
	-- make sure the horz range here lines up with the horz range in Attributes.Runic
	getTargetArea = |:| {2,99},
	performSkill = |:| do
		self.ent:setAttribute'Runic'
	end,
})

skills:insert(Skill:subclass{
	name = 'Possess',	-- TODO charm target .. and dont kill the ghost (like that one other monster skill)
	type = 'command',
	price = 300,
	rangeExcludesCaster = true,
	getTargetRange = |:| {1,99},
	performSkill = |:|do
		-- doom on whoever you targeted
		for _,defender in ipairs(self:getTargetedEnts()) do
			calc:killUnit(defender)
			-- TODO ai reaction?
		end
		-- remove ghost from everything
		local ent = self.ent
		self.battle:removeEnt(ent)
		ent.army:removeEnt(ent)
		ent:setAttribute'RemovedFromBattle'
	end,
})

	-- passive skills

skills:insert(Skill:subclass{
	name = 'Two Swords',
	type = 'support',
	price = 300,
	-- FF6 impl is in calc:
	holdTwoWeaponsAtOnce = true,
--[[ FFT impl:
	modifyDamageDealt = |:, args| do
		if not args.spell then
			local equipHandCount = 0
			local equipHandFields = {'equipLHand', 'equipRHand'}
			for _,equipField in ipairs(equipHandFields) do
				if args.ent[equipField] then equipHandCount = equipHandCount + 1 end
			end
			if equipHandCount == #equipHandFields then
				return math.ceil(args.value * 3 / 4)
			end
		end
	end,
--]]
})

skills:insert(Skill:subclass{
	name = 'Two Hands',
	type = 'support',
	price = 900,
	holdOneWeaponWithTwoHands = true,	-- read by calc
})

skills:insert(Skill:subclass{
	name = 'Spells Cost Half',
	type = 'support',
	price = 300,
	attributes = {'SpellsCostHalf'},
})

skills:insert(Skill:subclass{
	name = 'Spells Cost One',
	type = 'support',
	price = 2000,
	attributes = {'SpellsCostOne'},
})

skills:insert(Skill:subclass{
	name = 'Raise Steal Rate',
	type = 'support',
	price = 300,
	attributes = {'RaiseStealRate'},
})

skills:insert(Skill:subclass{
	name = 'Raise Magic Damage',
	type = 'support',
	price = 300,
	attributes = {'RaiseMagicDamage'},
})

skills:insert(Skill:subclass{
	name = 'Raise Phys Damage',
	type = 'support',
	price = 300,
	attributes = {'RaisePhysDamage'},
})

skills:insert(Skill:subclass{
	name = 'Sniper Sight',
	type = 'support',
	price = 300,
	attributes = {'SniperSight'},
})

skills:insert(Skill:subclass{
	name = 'Raise Vigor',
	type = 'support',
	price = 300,
	attributes = {'RaiseVigor'},
})

skills:insert(Skill:subclass{
	name = 'Counter',	-- Black Belt
	type = 'reaction',
	price = 300,
	attributes = {'Counter'},
})

skills:insert(Skill:subclass{
	name = 'True Knight',
	type = 'support',
	price = 300,
	attributes = {'True Knight'},
})

-- TODO condition for when to even allow this ... only on veldt...
skills:insert(Skill:subclass{
	name = 'Leap',
	type = 'command',
	price = 300,
	performSkill = |:|do
		self.battle?:setGauLeapFlags()	-- TODO this should be written as `self.battle:setGauLeapFlags?()`

		-- also remove Gau from party and set his on-veldt flags
		local ent = self.ent
		battle:removeEnt(ent)
		ent.army:removeEnt(ent)
		ent:setAttribute'RemovedFromBattle'

		local gameState = require 'ff6.gamestate'
		gameState.mapFlagSet(763, false, true)	-- charAvail_gau

		self.battle:endBattle()
	end,
})

skills:insert(Skill:subclass{
	name = 'Sketch',
	type = 'command',
	price = 300,
	range = {3, 99},
	performSkill = |:|do
		-- 1) do sketch battle-anim
		-- 2) lookup monster sketch spells
		local target = self:getTargetedEnts()[1]
		if not target then return end
		-- 3) do one of them on the monster
		-- 4) make sure the ai react's skillName is "Sketch" and not "Magic"
		if not target.sketches then return end
		local spell = table.pickRandom(target.sketches)

		-- run fight vs special vs spell ...
		local gameState = require 'ff6.gamestate'
		gameState.ff6CastSpell{
			battle = self.battle,
			ent = self.ent,
			spell = spell,
			tile = target.standPos:clone(),
			target = target,
			skill = self,
			noDelay = true,
			noCost = true,
		}
	end,
})

-- ok how is rage gonna work ...
-- each monster has 2 rages, and gau usu rages automatically
-- that means no need to pick anything, right?
-- and on performSkill, Gau should run on autopilot?
skills:insert(Skill:subclass{
	name = 'Rage',
	type = 'command',
	price = 300,
	subskills = range(0,255)
	:mapi(|monsterIndex|do
		local monster = monsterStats[1+monsterIndex]	-- 1-based
		return Skill:subclass{
			name = monster.name,
			price = 100,
			--range = {3, 99},
			monster = monster,
			monsterIndex = monsterIndex,	-- 0-based, save for gau leap flags

			performSkill = |:| do
				-- TODO run this on autopilot...

				local target = self:getTargetedEnts()[1]
				if not target then return end
				local spell = table.pickRandom(self.monster.rages)

				gameState.ff6CastSpell{
					battle = self.battle,
					ent = self.ent,
					spell = spell,
					target = target,
					tile = target.standPos:clone(),
					skill = self,
					noDelay = true,
					noCost = true,
				}
			end,
		}
	end),

	--canUseSubSkill = |:, skillClass, ent| gameState.gauLeapFlagGet(skillClass.monsterIndex),
	canSeeSubSkill = |:, skillClass, ent| gameState.gauLeapFlagGet(skillClass.monsterIndex),
})

-- TODO:
skills:insert(Skill:subclass{
	name = 'Control',
	type = 'command',
	price = 300,
})
skills:insert(Skill:subclass{
	name = 'Mimic',
	type = 'command',
	price = 300,
})
skills:insert(Skill:subclass{
	name = 'X-Magic',
	type = 'command',
	price = 300,
})
skills:insert(Skill:subclass{
	name = 'Health',
	type = 'command',
	price = 300,
})
skills:insert(Skill:subclass{
	name = 'Shock',
	type = 'command',
	price = 300,
})

--[[
artifact skills turned fft...

true knight : magic knight	(protect party members low on hp)

evade-up / beads / abandon : ninja or monk
x-magic : magicknight or black mage ... or summoner
control : painter   (versus sketch ... one time charm vs perma charm)
merit award / equip-anything : mime
equip-shield, sword, etc : ... soldier
exp egg : squire / calculator / idk
cat hood / double gp : gambler
relic ring / makes body cold : ghost

barrier ring / shell-on-low : magic user of some sort
mithril glove / safe-on-low : tank of some sort
(czarina ring is safe and shell on low hp)

blizzard orb	\_ modifiers to berzerker's skill : berzerker
rage ring		/

--]]

setmetatable(skills, nil)

do
	-- this is gonna make a new skill obj, so... replace-all
	-- replace here so all .subskills[] entries are replaced as well
	local newSkills = {}
	local fixSkill
	fixSkill = |cl|do
		-- re-add so .index is right
		table.insert(newSkills, cl)
		cl.index = #newSkills

		if cl.subskills then
			for j=1,#cl.subskills do
				-- re-add and re-assign to the subskills[] table has the new reference
				cl.subskills[j] = fixSkill(cl.subskills[j])
			end
		end

		return cl
	end
	for i,skill in ipairs(skills) do
		fixSkill(skill)
	end
	skills = newSkills
end

applyNamedFields(skills)

for _,item in ipairs(items) do
	if item.casts then
		item.casts = spells![item.casts]	-- by-name
	end
	if item.spells then
		for _,spell in ipairs(item.spells) do
			-- replace name ref with spell obj
			assert.type(spell.spell, 'string')
			spell.spell = spells![spell.spell]
		end
	end
end

return skills
