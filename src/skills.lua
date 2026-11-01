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



-- item-centric subskills

local createSubSkillForItem = |item| Skill:subclass{
	name = item.displayName,
	-- .getName used in menu battle
	getName = |subskill, ent, skill, job|
		subskill.name..' x'
			..(select(2, ent.client.backpack
				:findi(nil, |entry| entry.item == item)
			)?.count or 0)
	,
	price = 100,
	item = item,

	getEntTargetingInfo = |:| do
		item:getEntTargetingInfo(self)
	end,
	getAreaGenerator = |:, args| item:getAreaGenerator(args),
	getTargetRange = |:, args| item:getTargetRange(args),
	getTargetArea = |:, args| item:getTargetArea(args),
	performSkill = |:, args| self.battle:castSpell(table.union({}, args, {item=item})),
}

local canUseSubSkillItem = |:, subskill, ent|
	ent.army.client.backpack:findi(nil, |entry|
		entry.item == subskill.item)

-- spell-centric subskills

local createSubSkillForSpell = |spell| Skill:subclass{
	name = spell.displayName,
	getName = |subskill, ent, skill, job|
		spell.displayName..(spell.cost and ' ('..spell.cost..')' or '')
	,
	price = 100,
	spell = spell,

	getEntTargetingInfo = |:| spell:getEntTargetingInfo(self),
	getAreaGenerator = |:| spell:getAreaGenerator(self),
	getTargetRange = |:| spell:getTargetRange(self),
	getTargetArea = |:| spell:getTargetArea(self),
	performSkill = |:, args| self.battle:castSpell(table.union({}, args, {spell=spell})),
}

-- createSubskillsForSpellIndexes needs a job name for what job it looks up to see if its spells exist
local createSubskillsForSpellIndexes = |actionName, job, spellIndexes| Skill:subclass{
	name = actionName,
	job = job,
	type = 'active',
	price = 200,
	subskills = table.filteri(
			spells,
			|spell, spellIndex|
				not spellIndexes
				or table.findi(spellIndexes, spellIndex)
		):mapi(createSubSkillForSpell)
		:setmetatable(nil),
	canUseSubSkill = |:, subskillClass, ent| ent:canUseSpell(subskillClass.spell),
}

local createJumpSkill = |name, job, numJumps, area, price| do
	area ??= {0,1}
	return Skill:subclass{
		name = name,
		job = job,
		type = 'active',
		price = price,
		getTargetRange = |:, args| {8,8},
		getTargetArea = |:, args| area,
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
						self.battle:attackTile(self.ent, {pos = targetEnt.standPos})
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
local skills = {
	Skill:subclass{
		name = 'Fight',
		type = 'active',
		range = {1,3},
		performSkill = |:| do
			-- TODO lookup weapon-props (need to extract weaponProps bin)
			-- and then the battle-anim associated with which hand is equipped
			self.battle:attackTile(self.ent, self.tile)
			-- should this call battle:attackTile, or should battle:attackTile call this?
		end,
	},

	Skill:subclass{	-- always allow defend?
		name = 'Defend',
		type = 'active',
		-- run = set 'Defending' attribute
	},

	Skill:subclass{
		name = 'X-Fight',
		job = jobs!.Samurai,
		type = 'active',
		price = 1000,
		getTargetRange = |:, args| {1,3},
		performSkill = |:| do
			-- hmm ... we want to attack 4x before running any counterattack scripts ...
			-- TODO consolidate counterattacks and run them post-skill
			for i=1,4 do
				self.battle:attackTile(self.ent, self.tile)
			end
		end,
	},

	-- dragoon job?
	createJumpSkill('Jump', jobs!.Knight, 1, nil, 300),
	createJumpSkill('X-Jump', jobs!.Knight, 4, {2,99}, 1000),

	Skill:subclass{
		name = 'Item',
		job = jobs!.Chemist,
		type = 'active',
		price = 100,
		subskills =
			table.filteri(items, |item| item.useInBattle)
			:mapi(|item| do
				local subskillClass = createSubSkillForItem(item)

				subskillClass.getTargetRange = |:| {1,99}
				subskillClass.performSkill = |:| do
					self.ent:runAnim'handsup'

					if self.ent.army.client:removeItem(item) then
						self.battle:useItemOnTile(self.ent, item, self.tile)
					else
						print("in battle tried to remove an item we didn't have: "..tostring(self?.name))
					end
				end

				return subskillClass
			end)
			:setmetatable(nil),
		--canUseSubSkill = canUseSubSkillItem,	-- grey out missing items (properly depicts what you have unlocked in-battle)
		canSeeSubSkill = canUseSubSkillItem,		-- hide missing items (... but seeing all possible items gets cluttered)
	},

	Skill:subclass{
		name='Steal',
		job = jobs!.Thief,
		type = 'active',
		price = 150,

		getTargetTiles = |:, args|
			args.battle:calcNeighborTiles(args.ent.standPos)
				:mapi(|tileInfo| tileInfo.pos)
		,

		performSkill = |:| do
			self.ent:runAnim'waitForAttack'
			self.ent:runAnim'hurt'

			for _,targetEnt in ipairs(self.battle:entsAtStandPos(self.tile)) do
				self.battle:stealFrom(targetEnt, self.ent)
			end
		end,

	},

	Skill:subclass{
		name='Capture',
		job = jobs!.Thief,
		type = 'active',
		price = 300,

		getTargetTiles = |:, args|
			args.battle:calcNeighborTiles(args.ent.standPos)
				:mapi(|tileInfo| tileInfo.pos)
		,

		performSkill = |:, args| do
			-- TODO fix this up.  don't call unitPerformSkill so we don't end up running reactions twice.  same with x-magic.
			self.battle:unitPerformSkill(table(args, {skill='Steal'}))
			self.battle:unitPerformSkill(table(args, {skill='Fight'}))
		end,
	},

	-- NOTICE spell indexes are 1-based
	createSubskillsForSpellIndexes('Black Magic', jobs!.BlackMage, range(1,24)),
	createSubskillsForSpellIndexes('Grey Magic', jobs!.Oracle, {26, 30, 31, 32, 33, 35, 37, 39, 40, 41, 42, 45}),
	createSubskillsForSpellIndexes('Time Magic', jobs!.TimeMage, {27, 28, 34, 36, 43, 44}),
	createSubskillsForSpellIndexes('White Magic', jobs!.WhiteMage, {25, 29, 38, 46, 47, 48, 49, 50, 51, 52, 53, 54}),
	createSubskillsForSpellIndexes('SwdTech', jobs!.Samurai, range(86, 93)),
	createSubskillsForSpellIndexes('Blitz', jobs!.Monk, range(94, 101)),
	createSubskillsForSpellIndexes('Blue Magic', jobs!.BlueMage, range(140, 165)),
	createSubskillsForSpellIndexes('Luck', jobs!.Gambler, {126, 127, 128, 129, 130, 131, 255}),
	createSubskillsForSpellIndexes('Dance', jobs!.Dancer, range(102, 125)),
	createSubskillsForSpellIndexes('Summon', jobs!.Summoner, range(55, 81)),
	createSubskillsForSpellIndexes('Magitek', jobs!.Magitek, {132, 133, 134, 135, 136, 137, 138, 139}),

	Skill:subclass{
		-- er ... need more callbacks: "Morph" goes to "Revert" when you have the attribute set
		name='Morph',
		job = jobs!.BlackMage, -- terra is set to BlackMage so ... but I should assoc this iwth job 'Esper'?
		type = 'active',
		price = 300,
		getName = |:, args|
			args.ent:hasAttribute'Morphed'
			and 'Revert'
			or self.name
		,
		performSkill = |:| do
			self.ent:toggleAttribute'Morphed'
		end,
	},

	Skill:subclass{
		name = 'Throw',
		job = jobs!.Ninja,
		type = 'active',
		price = 300,
		subskills =
			table.filteri(items, |item| item.throwable)
			:mapi(|item| do
				local subskillClass = createSubSkillForItem(item)

				--subskillClass.getTargetRange = |:, args| {args.ent:stat'move', args.ent:stat'jump'},
				--subskillClass.getTargetArea = |:, args| args.subskill.item.area or {0,1},
				subskillClass.performSkill = |:, args| do
					self.ent:runAnim'handsup'
					for _,defender in ipairs(self.battle:entsAtStandPos(self.tile)) do
						calc:physAttackWithWeapon(defender, self.ent, item)
					end
					self.ent.client:removeItem(item)
				end

				return subskillClass
			end)
			:setmetatable(nil),
		--canUseSubSkill = canUseSubSkillItem,	-- grey out missing
		canSeeSubSkill = canUseSubSkillItem,	-- hide missing
	},

	Skill:subclass{
		name = 'Tools',
		job = jobs!.Engineer,
		type = 'active',
		price = 300,
		subskills =
			-- put autocrossbow first
			table{170, 163, 164, 165, 166, 167, 168, 169}
			:mapi(|itemIndex|do
				local item = items[1+itemIndex] -- why did I make this 1-based?
				local subskillClass = createSubSkillForItem(item)

				-- [[ necessary? don't exist?
				subskillClass.getEntTargetingInfo = |:| item:getEntTargetingInfo(self)
				subskillClass.getAreaGenerator = |:| item:getAreaGenerator(self)
				subskillClass.getTargetRange = |:| item:getTargetRange(self)
				subskillClass.getTargetArea = |:| item:getTargetArea(self)
				--]]
				--[[
				getTargetRange = |:| item.range,
				getTargetArea = |:| item.area or {3,2},
				--]]

				subskillClass.performSkill = |:| do
					self.ent:runAnim'attack'

					local targetPos = self.tile
					local areaGenerator = self:getAreaGenerator{
						skill = self,
						client = self.client,
						battle = self.battle,
						ent = self.ent,
					}
					local tiles = areaGenerator(targetPos)

					local targetedEnts = self.battle:entsOnTiles(tiles)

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

					-- run any AI counters
					-- same as attackTile for physical attacks...
					-- and Battle:castSpellNow
					self.battle:handleAIReact{
						-- TODO some tools have spells? maybe?  Bio Blaster and Flash? idk
						attacker = self.ent,
						hitEnts = hitEnts,
						targetedEnts = targetedEnts,
					}
				end

				return subskillClass
			end)
			:setmetatable(nil),
		--canUseSubSkill = canUseSubSkillItem,	-- grey out missing
		canSeeSubSkill = canUseSubSkillItem,	-- hide missing
	},

	Skill:subclass{
		name = 'GP Rain',
		job = jobs!.Gambler,
		type = 'active',
		price = 300,
		getTargetRange = |:, args| {3,3},
		getTargetArea = |:, args| {2,2},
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
	},

	Skill:subclass{
		name = 'Runic',
		job = jobs!.TimeMage,	-- celes is set to time mage, so meh? but i should put Runic somewhere else, like Magitek? MagiKnight?
		type = 'active',
		price = 300,
		-- make sure the horz range here lines up with the horz range in Attributes.Runic
		getTargetArea = |:, args| {2,99},
		performSkill = |:| do
			self.ent:setAttribute'Runic'
		end,
	},

	Skill:subclass{
		name = 'Possess',	-- TODO charm target .. and dont kill the ghost (like that one other monster skill)
		job = jobs!.Ghost,
		type = 'active',
		price = 300,
		rangeExcludesCaster = true,
		getTargetRange = |:, args| {1,99},
		performSkill = |:, args|do
			-- doom on whoever you targeted
			for _,defender in ipairs(self:getTargetedEnts(args)) do
				calc:killUnit(defender)
				-- TODO ai reaction?
			end
			-- remove ghost from everything
			local ent = self.ent
			self.battle:removeEnt(ent)
			ent.army:removeEnt(ent)
			ent:setAttribute'RemovedFromBattle'
		end,
	},

	-- passive skills

	Skill:subclass{
		name = 'Two Swords',
		job = jobs!.Samurai,
		type = 'passive',
		price = 300,
		attributes = {'TwoSwords'},
	},

	Skill:subclass{
		name = 'Spells Cost Half',
		job = jobs!.BlueMage,
		type = 'passive',
		price = 300,
		attributes = {'SpellsCostHalf'},
	},

	Skill:subclass{
		name = 'Spells Cost One',
		job = jobs!.BlackMage,
		type = 'passive',
		price = 300,
		attributes = {'SpellsCostOne'},
	},

	Skill:subclass{
		name = 'Raise Steal Rate',
		job = jobs!.Thief,
		type = 'passive',
		price = 300,
		attributes = {'RaiseStealRate'},
	},

	Skill:subclass{
		name = 'Raise Magic Damage',
		job = jobs!.BlackMage,
		type = 'passive',
		price = 300,
		attributes = {'RaiseMagicDamage'},
	},

	Skill:subclass{
		name = 'Raise Phys Damage',
		job = jobs!.Monk,
		type = 'passive',
		price = 300,
		attributes = {'RaisePhysDamage'},
	},

	Skill:subclass{
		name = 'Sniper Sight',
		job = jobs!.Ninja,
		type = 'passive',
		price = 300,
		attributes = {'SniperSight'},
	},

	Skill:subclass{
		name = 'Raise Vigor',
		job = jobs!.Engineer,
		type = 'passive',
		price = 300,
		attributes = {'RaiseVigor'},
	},

	Skill:subclass{
		name = 'Counter',	-- Black Belt
		job = jobs!.Samurai,
		type = 'passive',
		price = 300,
		attributes = {'Counter'},
	},

	Skill:subclass{
		name = 'Knight Rider',
		type = 'passive',
		price = 300,
		attributes = {'KnightRider'},
	},

	-- TODO condition for when to even allow this ... only on veldt...
	Skill:subclass{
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
	},

	Skill:subclass{
		name='Sketch',
		job = jobs!.Artist,
		type = 'active',
		price = 300,
		range = {3, 99},
		performSkill = |:, args|do
			-- 1) do sketch battle-anim
			-- 2) lookup monster sketch spells
			local target = self:getTargetedEnts(args)[1]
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
	},

	-- ok how is rage gonna work ...
	-- each monster has 2 rages, and gau usu rages automatically
	-- that means no need to pick anything, right?
	-- and on performSkill, Gau should run on autopilot?
	Skill:subclass{
		name = 'Rage',
		job = jobs!.Trainer,
		type = 'active',
		price = 300,
		subskills = range(0,255):mapi(|monsterIndex|do
			local monsterStats = require'monsterstats'.monsterStats
			local monster = monsterStats[1+monsterIndex]	-- 1-based
			return Skill:subclass{
				name = monster.name,
				price = 100,
				--range = {3, 99},
				monster = monster,
				monsterIndex = monsterIndex,	-- 0-based

				performSkill = |:, args| do
					-- TODO run this on autopilot...

					local target = self:getTargetedEnts(args)[1]
					if not target then return end
					local spell = table.pickRandom(monster.rages)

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

		--canUseSubSkill = |:, subskill, ent| gameState.gauLeapFlagGet(subskill.monsterIndex),
		canSeeSubSkill = |:, subskill, ent| gameState.gauLeapFlagGet(subskill.monsterIndex),
	},

-- TODO:
	Skill:subclass{name='Control', job = jobs!.Artist, type='active', price=300},
	Skill:subclass{name='Mimic', job = jobs!.Mime, type='active', price=300},
	Skill:subclass{name='X Magic', job = jobs!.TimeMage, type='active', price=300},
	Skill:subclass{name='Health', job = jobs!.WhiteMage, type='active', price=300},
	Skill:subclass{name='Shock', job = jobs!.HolyKnight, type='active', price=300},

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
}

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
