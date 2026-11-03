local range = require 'ext.range'
local applyNamedFields = require 'util'.applyNamedFields
local calc = require 'calc'
local Skill = require 'skill'
-- skills goes after jobs and items and spells...
local jobs = require 'jobs'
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
local createSkillForSpellIndexes = |actionName, job, spellIndexes| Skill:subclass{
	name = actionName,
	job = job,
	type = 'active',
	price = 200,
	subskills = table(spellIndexes):mapi(|i| do
		if type(i) == 'string' then
			i = (table.findi(spells, nil, |spell| spell.name == i)
				or error("couldn't find spell "..i)
			) - 1	-- findi is 1-based, skillForSpell is 0-based
		end
		return skillForSpell[i]
	end),
	canUseSubSkill = |:, subskillClass, ent| ent:canUseSpell(subskillClass.spell),
}

local createJumpSkill = |name, job, numJumps, area, price| do
	area ??= {0,1}
	return Skill:subclass{
		name = name,
		job = job,
		type = 'active',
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
	type = 'active',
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
	type = 'active',
	-- run = set 'Defending' attribute
})

skills:insert(Skill:subclass{
	name = 'X-Fight',
	job = jobs!.Samurai,
	type = 'active',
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
skills:insert(createJumpSkill('Jump', jobs!.Knight, 1, nil, 300))
skills:insert(createJumpSkill('X-Jump', jobs!.Knight, 4, {2,99}, 1000))

skills:insert(Skill:subclass{
	name = 'Item',
	job = jobs!.Chemist,
	type = 'active',
	price = 100,
	subskills =
		table.filteri(items, |item| item.useInBattle)
		:mapi(|item| ItemSkill:subclass{
			name = item.displayName,
			item = item,
			getTargetRange = |:| {1,99},
			performSkill = |:| do
				self.ent:runAnim'handsup'

				if self.ent.army.client:removeItem(item) then
					self.battle:useItemOnTile(self)
				else
					print("in battle tried to remove an item we didn't have: "..tostring(self?.name))
				end
			end,
		}),
	-- (or should I put this in the subskill class itself? 'canUse'?)
	--canUseSubSkill = canUseItemSkill,	-- grey out missing items (properly depicts what you have unlocked in-battle)
	canSeeSubSkill = canUseItemSkill,		-- hide missing items (... but seeing all possible items gets cluttered)
})

skills:insert(Skill:subclass{
	name='Steal',
	job = jobs!.Thief,
	type = 'active',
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
	name='Capture',
	job = jobs!.Thief,
	type = 'active',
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
skills:insert(createSkillForSpellIndexes('Black Magic', jobs!.BlackMage, {
	"🔴Fire",		-- 0
	"🔴Fire 2",		-- 5
	"🔴Fire 3",		-- 9
	"🔴Ice",		-- 1
	"🔴Ice 2",		-- 6
	"🔴Ice 3",		-- 10
	"🔴Bolt",		-- 2
	"🔴Bolt 2",		-- 7
	"🔴Bolt 3",		-- 11
	"🔴Poison",		-- 3
	"🔵Imp",		-- 35
	"🔴Doom",		-- 13
	"🔴Flare",		-- 15

	-- "Dimension Magic" in FFT:
	"🔴Bio",		-- 8		... FFT this is not for vanilla jobs
	"🔴X-Zone",		-- 18		... not FFT
	"🔴Merton",		-- 23
	"🔴W Wind",		-- 22
	"🔴Quake",		-- 21
	"🔴Meteor",		-- 19
	"🔴Ultima",		-- 20		... in FFT this spell is contagious, you learn it by being targeted with it
}))

skills:insert(createSkillForSpellIndexes('Grey Magic', jobs!.Oracle, {
	"Flash",		-- 126 ... er ... "Blind"
	"🔵Osmose",		-- 41
	"🔴Drain",		-- 4
	-- Faith up
	-- Faith down
	"ChokeSmoke",	-- 166 ... Zombie ... ChokeSmoke (can target dead)? Soul Out (cannot target dead)?
	"🔵Mute",		-- 27
	"🔵Bserk",		-- 33
	"🔵Muddle",		-- 30
	-- Paralyze?  isn't Stop?
	"🔵Sleep",		-- 29
	"🔴Break",		-- 12
	"🔵Vanish",		-- 38
	"🔵Rasp",		-- 26
}))

-- TODO demi,quartr, (west wind?) should go into Time Magic (not black magic)
skills:insert(createSkillForSpellIndexes('Time Magic', jobs!.TimeMage, {
	"🔵Haste",		-- 31
	"🔵Haste2",		-- 39
	"🔵Slow",		-- 25
	"🔵Slow 2",		-- 40
	"🔵Stop",		-- 32
	-- Don't Move ... versus Paralyze?
	"🔵Float",		-- 34
	"🔵Rflect",		-- 36
	"🔴Demi",		-- 16
	"🔴Quartr",		-- 17
	"🔴Meteor",		-- 19
	"🔵Quick",		-- 43
	"🔵Warp",		-- 42	-- FF6 only...
}))

skills:insert(createSkillForSpellIndexes('White Magic', jobs!.WhiteMage, {
	"⚪Cure",		-- 45
	"⚪Cure 2",		-- 46
	"⚪Cure 3",		-- 47
	"⚪Life",		-- 48
	"⚪Life 2",		-- 49
	"⚪Life 3",		-- 53
	"⚪Regen",		-- 52
	"🔵Safe",		-- 28
	"🔵Shell",		-- 37
	"⚪Antdot",		-- 50
	"⚪Remedy",		-- 51
	"🔴Pearl",		-- 14	"Holy"
	"🔵Dispel",		-- 44
	"🔵Scan",		-- 24	--FF6 only...
}))
skills:insert(createSkillForSpellIndexes('SwdTech', jobs!.Samurai, {
	"Dispatch",			-- 85 ... wait is 85 also "Joker Doom" ?
	"Retort",			-- 86
	"Slash",			-- 87
	"Quadra Slam",		-- 88
	"Empowerer",		-- 89
	"Stunner",			-- 90
	"Quadra Slice",		-- 91
	"Cleave",			-- 92
}))
skills:insert(createSkillForSpellIndexes('Blitz', jobs!.Monk, {
	"Pummel",			-- 93
	"AuraBolt",			-- 94
	"Suplex",			-- 95
	"Fire Dance",		-- 96
	"Mantra",			-- 97
	"Air Blade",		-- 98
	"Spiraler",			-- 99
	"Bum Rush",			-- 100
}))
skills:insert(createSkillForSpellIndexes('Blue Magic', jobs!.BlueMage, {
	"Condemned",		-- 139
	"Roulette",			-- 140
	"CleanSweep",		-- 141
	"Aqua Rake",		-- 142
	"Aero",				-- 143
	"Blow Fish",		-- 144
	"Big Guard",		-- 145
	"Revenge",			-- 146
	"Pearl Wind",		-- 147
	"L.5 Doom",			-- 148 -- \
	"L.4 Flare",		-- 149
	"L.3 Muddle",		-- 150     calculator?
	"Reflect???",		-- 151
	"L? Pearl",			-- 152 -- /
	"Step Mine",		-- 153
	"ForceField",		-- 154
	"Dischord",			-- 155
	"Sour Mouth",		-- 156
	"Pep Up",			-- 157
	"Rippler",			-- 158
	"Stone",			-- 159
	"Quasar",			-- 160
	"GrandTrain",		-- 161
	"Exploder",			-- 162
}))
skills:insert(createSkillForSpellIndexes('Luck', jobs!.Gambler, {
	"Lagomorph",		-- 254
	"7-Flush",			-- 129
	"Chocobop",			-- 127
	"H-Bomb",			-- 128
	"Sun Flare",		-- 67 ... Bahamut summon...
	--TODO "Summon" i.e. random summon...
	--TODO Joker Doom ... but that shares an attack # with "Dispatch" ...
}))
skills:insert(createSkillForSpellIndexes('Geomancy', jobs!.Geomancer, {
	-- wind song
	"Wind Slash",		-- 101
	"Sun Bath",			-- 102
	"Plasma",			-- 112
	"Cokatrice",		-- 117

	-- forest suite
	"Rage",				-- 103
	"Harvester",		-- 104
	"Elf Fire",			-- 107
	"Wombat",			-- 118

	-- desert aria
	"Sand Storm",		-- 105
	"Antlion",			-- 106
	"Wind Slash",		-- 101
	"Kitty",			-- 119

	-- love sonata
	"Elf Fire",			-- 107
	"Specter",			-- 108
	"Snare",			-- 113
	"Tapir",			-- 120

	-- earth blues
	"Land Slide",		-- 109
	"Sonic Boom",		-- 110
	"Sun Bath",			-- 102
	"Whump",			-- 121

	-- water rondo
	"El Nino",			-- 111
	"Plasma",			-- 112
	"Specter",			-- 108
	"Wild Bear",		-- 122

	-- dusk requiem
	"Cave In",			-- 114
	"Snare",			-- 113
	"Elf Fire",			-- 107
	"Pois. Frog",		-- 123

	-- snowman jazz
	"Snowball",			-- 115
	"Surge",			-- 116
	"Snare",			-- 113
	"Ice Rabbit",		-- 124
}))

skills:insert(createSkillForSpellIndexes('Summon', jobs!.Summoner, {
	"Bolt Fist",		-- 54
	"Inferno",			-- 55
	"Gem Dust",			-- 56
	"Hope Song",		-- 57
	"Earth Aura",		-- 58
	"Demon Eye",		-- 59
	"Chaos Wing",		-- 60
	"Sea Song",			-- 61
	"Cat Rain",			-- 62
	"Sonic Dive",		-- 63
	"Tri-Dazer",		-- 64
	"Atom Edge",		-- 65
	"True Edge",		-- 66
	"Sun Flare",		-- 67
	"Justice",			-- 68
	"Purifier",			-- 69
	"Metamorph",		-- 70
	"Life Guard",		-- 71
	"Wall",				-- 72
	"Ruby Power",		-- 73
	"Fader",			-- 74
	"Reviver",			-- 75
	"Earth Wall",		-- 76
	"Heal Horn",		-- 77
	"Moon Song",		-- 78
	"Group Hug",		-- 79
	"Rebirth",			-- 80
}))
skills:insert(createSkillForSpellIndexes('Magitek', jobs!.Magitek, {
	"Fire Beam",		-- 131
	"Bolt Beam",		-- 132
	"Ice Beam",			-- 133
	134, 				-- "Bio Blast", but 125 is also "Bio Blast" so use the number here.
	"Heal Force",		-- 135
	"Confuser",			-- 136
	"X-fer",			-- 137
	"TekMissile",		-- 138
}))

skills:insert(Skill:subclass{
	-- er ... need more callbacks: "Morph" goes to "Revert" when you have the attribute set
	name='Morph',
	job = jobs!.BlackMage, -- terra is set to BlackMage so ... but I should assoc this iwth job 'Esper'?
	type = 'active',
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
	job = jobs!.Ninja,
	type = 'active',
	price = 300,
	subskills =
		table.filteri(items, |item| item.throwable)
		:mapi(|item| ItemSkill:subclass{
			name = item.displayName,
			item = item,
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
	job = jobs!.Engineer,
	type = 'active',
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
	job = jobs!.Gambler,
	type = 'active',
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
	job = jobs!.TimeMage,	-- celes is set to time mage, so meh? but i should put Runic somewhere else, like Magitek? MagiKnight?
	type = 'active',
	price = 300,
	-- make sure the horz range here lines up with the horz range in Attributes.Runic
	getTargetArea = |:| {2,99},
	performSkill = |:| do
		self.ent:setAttribute'Runic'
	end,
})

skills:insert(Skill:subclass{
	name = 'Possess',	-- TODO charm target .. and dont kill the ghost (like that one other monster skill)
	job = jobs!.Ghost,
	type = 'active',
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
	job = jobs!.Samurai,
	type = 'passive',
	price = 300,
	attributes = {'TwoSwords'},
})

skills:insert(Skill:subclass{
	name = 'Spells Cost Half',
	job = jobs!.BlueMage,
	type = 'passive',
	price = 300,
	attributes = {'SpellsCostHalf'},
})

skills:insert(Skill:subclass{
	name = 'Spells Cost One',
	job = jobs!.BlackMage,
	type = 'passive',
	price = 300,
	attributes = {'SpellsCostOne'},
})

skills:insert(Skill:subclass{
	name = 'Raise Steal Rate',
	job = jobs!.Thief,
	type = 'passive',
	price = 300,
	attributes = {'RaiseStealRate'},
})

skills:insert(Skill:subclass{
	name = 'Raise Magic Damage',
	job = jobs!.BlackMage,
	type = 'passive',
	price = 300,
	attributes = {'RaiseMagicDamage'},
})

skills:insert(Skill:subclass{
	name = 'Raise Phys Damage',
	job = jobs!.Monk,
	type = 'passive',
	price = 300,
	attributes = {'RaisePhysDamage'},
})

skills:insert(Skill:subclass{
	name = 'Sniper Sight',
	job = jobs!.Ninja,
	type = 'passive',
	price = 300,
	attributes = {'SniperSight'},
})

skills:insert(Skill:subclass{
	name = 'Raise Vigor',
	job = jobs!.Engineer,
	type = 'passive',
	price = 300,
	attributes = {'RaiseVigor'},
})

skills:insert(Skill:subclass{
	name = 'Counter',	-- Black Belt
	job = jobs!.Samurai,
	type = 'passive',
	price = 300,
	attributes = {'Counter'},
})

skills:insert(Skill:subclass{
	name = 'Knight Rider',
	type = 'passive',
	price = 300,
	attributes = {'KnightRider'},
})

-- TODO condition for when to even allow this ... only on veldt...
skills:insert(Skill:subclass{
	name = 'Leap',
	job = jobs!.Trainer,
	type = 'active',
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
	name='Sketch',
	job = jobs!.Artist,
	type = 'active',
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
	job = jobs!.Trainer,
	type = 'active',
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
skills:insert(Skill:subclass{name='Control', job = jobs!.Artist, type='active', price=300})
skills:insert(Skill:subclass{name='Mimic', job = jobs!.Mime, type='active', price=300})
skills:insert(Skill:subclass{name='X Magic', job = jobs!.TimeMage, type='active', price=300})
skills:insert(Skill:subclass{name='Health', job = jobs!.WhiteMage, type='active', price=300})
skills:insert(Skill:subclass{name='Shock', job = jobs!.HolyKnight, type='active', price=300})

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
