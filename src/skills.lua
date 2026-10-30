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

local createSubSkillForItem = |item| {
	-- .name used for skillsUnlocked[] table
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
}

local canUseSubSkillItem = |:, subskill, ent|
	ent.army.client.backpack:findi(nil, |entry|
		entry.item == subskill.item)

-- spell-centric subskills

local createSubSkillForSpell = |spell| {
	name = spell.displayName,
	getName = |subskill, ent, skill, job|
		spell.name..(spell.cost and ' ('..spell.cost..')' or '')
	,
	price = 100,
	spell = spell,
}

-- createSpellSkill needs a job name for what job it looks up to see if its spells exist
local createSpellSkill = |actionName, jobName, spellIndexes| {
	name = actionName,
	job = jobName,
	type = 'active',
	price = 200,
	subskills = table.filteri(
			spells,
			|spell, spellIndex|
				not spellIndexes
				or table.findi(spellIndexes, spellIndex)
		):mapi(createSubSkillForSpell)
		:setmetatable(nil),
	canUseSubSkill = |:, subskill, ent| ent:canUseSpell(subskill.spell),
	getEntTargetingInfo = |:, args| args.subskill.spell:getEntTargetingInfo(args),
	getAreaGenerator = |:, args| args.subskill.spell:getAreaGenerator(args),
	getTargetRange = |:, args| args.subskill.spell:getTargetRange(args),
	getTargetArea = |:, args| args.subskill.spell:getTargetArea(args),
	performSkill = |:, args| args.battle:castSpell(table.union({}, args, {spell=args.subskill.spell})),
}

local createJumpSkill = |name, jobName, numJumps, area, price| do
	area ??= {0,1}
	return {
		name = name,
		job = jobName,
		type = 'active',
		price = price,
		getTargetRange = |:, args| {8,8},
		getTargetArea = |:, args| area,
		performSkill = |:, args| do
			-- show jump anim
			-- flag the ent as removed-from-battle (i.e. invincible and invisible)
			args.ent:setAttribute'Jumping'
			args.ent.chargeSkillTime = 5000
			args.ent.chargeSkill = ||do
				-- TODO where is calcRangeTiles?
				local tiles = args.battle:calcRangeTiles(args.tile, area[1], area[2])
				local targetEnts = args.battle:entsOnTile(tiles)
				if #targetEnts > 0 then
					-- TODO as part of the counter revamp, only run counters if we're standing next to them after the skill resolves
					for i=1,numJumps do
						local targetEnt = table.pickRandom(targetEnts)
						args.battle:attackTile(args.ent, {pos = targetEnt.standPos})
					end
				end

				-- land back where we were standing
				args.ent:removeAttribute'Jumping'
			end
		end,
	}
end

--[[
note that the parent class is first.
this way we can overwrite it with whatever comes next (ie the child class)
--]]
local skills = {
	{
		name = 'Fight',
		type = 'active',
		range = {1,3},
		performSkill = |:, args| do
			-- TODO lookup weapon-props (need to extract weaponProps bin)
			-- and then the battle-anim associated with which hand is equipped
			args.battle:attackTile(args.ent, args.tile)
			-- should this call battle:attackTile, or should battle:attackTile call this?
		end,
	},

	{name='Defend', type='active'},	-- always allow defend?

	{
		name = 'X-Fight',
		job = 'Samurai',
		type = 'active',
		price = 1000,
		getTargetRange = |:, args| {1,3},
		performSkill = |:, args| do
			-- hmm ... we want to attack 4x before running any counterattack scripts ...
			-- TODO consolidate counterattacks and run them post-skill
			for i=1,4 do
				args.battle:attackTile(args.ent, args.tile)
			end
		end,
	},
	-- dragoon really?
	createJumpSkill('Jump', 'Knight', 1, nil, 300),
	createJumpSkill('X-Jump', 'Knight', 4, {2,99}, 1000),
	{
		name = 'Item',
		job = 'Chemist',
		type = 'active',
		price = 100,
		subskills =
			table.filteri(items, |item| item.useInBattle)
			:mapi(createSubSkillForItem)
			:setmetatable(nil),
		--canUseSubSkill = canUseSubSkillItem,	-- grey out missing items (properly depicts what you have unlocked in-battle)
		canSeeSubSkill = canUseSubSkillItem,		-- hide missing items (... but seeing all possible items gets cluttered)
		getTargetRange = |:, args| {1,99},
		performSkill = |:, args| do
			args.ent:runAnim'handsup'

			-- assert the item is there?
			local item = args.subskill.item

			if args.ent.army.client:removeItem(item) then
				args.battle:useItemOnTile(args.ent, item, args.tile)
			else
				print("in battle tried to remove an item we didn't have: "..tostring(args.subskill?.name))
			end
		end,
	},
	{
		name='Steal',
		job = 'Thief',
		type = 'active',
		price = 150,

		getTargetTiles = |:, args|
			args.battle:calcNeighborTiles(args.ent.standPos)
				:mapi(|tileInfo| tileInfo.pos)
		,

		performSkill = |:, args| do
			args.ent:runAnim'waitForAttack'
			args.ent:runAnim'hurt'

			for _,targetEnt in ipairs(args.battle:entsAtStandPos(args.tile)) do
				args.battle:stealFrom(targetEnt, args.ent)
			end
		end,

	},
	{
		name='Capture',
		job = 'Thief',
		type = 'active',
		price = 300,

		getTargetTiles = |:, args|
			args.battle:calcNeighborTiles(args.ent.standPos)
				:mapi(|tileInfo| tileInfo.pos)
		,

		performSkill = |:, args| do
			-- TODO fix this up.  don't call unitPerformSkill so we don't end up running reactions twice.  same with x-magic.
			args.battle:unitPerformSkill(table(args, {skill='Steal'}))
			args.battle:unitPerformSkill(table(args, {skill='Fight'}))
		end,
	},

	-- NOTICE spell indexes are 1-based
	createSpellSkill('Black Magic', 'BlackMage', range(1,24)),
	createSpellSkill('Grey Magic', 'Oracle', {26, 30, 31, 32, 33, 35, 37, 39, 40, 41, 42, 45}),
	createSpellSkill('Time Magic', 'TimeMage', {27, 28, 34, 36, 43, 44}),
	createSpellSkill('White Magic', 'WhiteMage', {25, 29, 38, 46, 47, 48, 49, 50, 51, 52, 53, 54}),
	createSpellSkill('SwdTech', 'Samurai', range(86, 93)),
	createSpellSkill('Blitz', 'Monk', range(94, 101)),
	createSpellSkill('Blue Magic', 'BlueMage', range(140, 165)),
	createSpellSkill('Luck', 'Gambler', {126, 127, 128, 129, 130, 131, 255}),
	createSpellSkill('Dance', 'Dancer', range(102, 125)),
	createSpellSkill('Summon', 'Summoner', range(55, 81)),
	createSpellSkill('Magitek', 'Magitek', {132, 133, 134, 135, 136, 137, 138, 139}),

	{
		-- er ... need more callbacks: "Morph" goes to "Revert" when you have the attribute set
		name='Morph',
		job = 'BlackMage', -- terra is set to BlackMage so ... but I should assoc this iwth job 'Esper'?
		type = 'active',
		price = 300,
		getName = |:, args|
			args.ent:hasAttribute'Morphed'
			and 'Revert'
			or self.name
		,
		performSkill = |:, args| do
			args.ent:toggleAttribute'Morphed'
		end,
	},
	{
		name = 'Throw',
		job = 'Ninja',
		type = 'active',
		price = 300,
		subskills =
			table.filteri(items, |item| item.throwable)
			:mapi(createSubSkillForItem)
			:setmetatable(nil),
		--canUseSubSkill = canUseSubSkillItem,	-- grey out missing
		canSeeSubSkill = canUseSubSkillItem,	-- hide missing
		getTargetRange = |:, args| {args.ent:stat'move', args.ent:stat'jump'},
		getTargetArea = |:, args| args.subskill.item.area or {0,1},
		performSkill = |:, args| do
			local ent = args!.ent
			local item = args!.subskill!.item
			ent:runAnim'handsup'
			for _,defender in ipairs(args.battle:entsAtStandPos(args.tile)) do
				calc:physAttackWithWeapon(defender, ent, item)
			end
			ent.client:removeItem(item)
		end,
	},

	{
		name = 'Tools',
		job = 'Engineer',
		type = 'active',
		price = 300,
		subskills =
			table.filteri(items, |item| item.type == 'Tool')
			:mapi(createSubSkillForItem)
			:setmetatable(nil),
		--canUseSubSkill = canUseSubSkillItem,	-- grey out missing
		canSeeSubSkill = canUseSubSkillItem,	-- hide missing
		-- necessary? don't exist?
		--getEntTargetingInfo = |:, args| args.subskill.item:getEntTargetingInfo(args),
		--getAreaGenerator = |:, args| args.subskill.item:getAreaGenerator(args),
		getTargetRange = |:, args| args.subskill.item.range,
		getTargetArea = |:, args| args.subskill.item.area or {3,2},
		performSkill = |:, args| do
			local battle = args!.battle
			local attacker = args!.ent
			local item = args!.subskill!.item
			local targeting = item!.targeting
			attacker:runAnim'attack'

			local targetPos = args!.tile
			local areaGenerator = self:getAreaGenerator{
				battle = battle,
				ent = attacker,
				subskill = args.subskill,	-- forwarded to our getTargetRange & getTargetArea
			}
			local tiles = areaGenerator(targetPos)

			local targetedEnts = battle:entsOnTiles(tiles)

			local hitEnts = table(targetedEnts):filteri(|hitEnt|do
				-- FIXME
				local alliesOnly = false
				local enemiesOnly = true
				if alliesOnly and hitEnt.army ~= attacker.army then return false end
				if enemiesOnly and hitEnt.army == attacker.army then return false end
				return true
			end)

			-- TODO here, run the tool animation
			-- but it's not in the spell list? hmm, where to find it ...

			for _,defender in ipairs(hitEnts) do
				calc:physAttackWithWeapon(defender, attacker, item)
			end

			-- TODO HERE filter out calc's missed from hitEnts

			-- run any AI counters
			-- same as attackTile for physical attacks...
			-- and Battle:castSpellNow
			battle:handleAIReact{
				-- TODO some tools have spells? maybe?  Bio Blaster and Flash? idk
				attacker = attacker,
				hitEnts = hitEnts,
				targetedEnts = targetedEnts,
			}
		end
	},
	{
		name = 'GP Rain',
		job = 'Gambler',
		type = 'active',
		price = 300,
		getTargetRange = |:, args| {3,3},
		getTargetArea = |:, args| {2,2},
		performSkill = |:, args| do
			local area = self:getTargetArea()
			-- TODO where is calcRangeTiles?
			local tiles = args.battle:calcRangeTiles(args.tile, area[1], area[2])
			local targetEnts = args.battle:entsOnTile(tiles)
			for _,targetEnt in ipairs(targetEnts) do
				-- TODO prompt user to choose
				local gp = 0
				if args.ent.army.client.gold > 0 then
					gp = math.random(math.floor(args.ent.army.client.gold * .1))
				end
				args.ent.army.client.gold -= gp
				calc:adjustPoints(targetEnt, gp)
			end
		end,
	},
	{
		name = 'Runic',
		job = 'TimeMage',	-- celes is set to time mage, so meh? but i should put Runic somewhere else, like Magitek? MagiKnight?
		type = 'active',
		price = 300,
		-- make sure the horz range here lines up with the horz range in Attributes.Runic
		getTargetArea = |:, args| {2,99},
		performSkill = |:, args| do
			args.ent:setAttribute'Runic'
		end,
	},
	{
		name = 'Possess',	-- TODO charm target .. and dont kill the ghost (like that one other monster skill)
		job = 'Ghost',
		type = 'active',
		price = 300,
		rangeExcludesCaster = true,
		getTargetRange = |:, args| {1,99},
		performSkill = |:, args|do
			local battle = args!.battle
			-- doom on whoever you targeted
			for _,defender in ipairs(self:getTargetedEnts(args)) do
				calc:killUnit(defender)
				-- TODO ai reaction?
			end
			-- remove ghost from everything
			local ent = args.ent
			battle:removeEnt(ent)
			ent.army:removeEnt(ent)
			ent:setAttribute'RemovedFromBattle'
		end,
	},

	-- passive skills

	{
		name = 'Two Swords',
		job = 'Samurai',
		type = 'passive',
		price = 300,
		attributes = {'TwoSwords'},
	},
	{
		name = 'Spells Cost Half',
		job = 'BlueMage',
		type = 'passive',
		price = 300,
		attributes = {'SpellsCostHalf'},
	},
	{
		name = 'Spells Cost One',
		job = 'BlackMage',
		type = 'passive',
		price = 300,
		attributes = {'SpellsCostOne'},
	},
	{
		name = 'Raise Steal Rate',
		job = 'Thief',
		type = 'passive',
		price = 300,
		attributes = {'RaiseStealRate'},
	},
	{
		name = 'Raise Magic Damage',
		job = 'BlackMage',
		type = 'passive',
		price = 300,
		attributes = {'RaiseMagicDamage'},
	},
	{
		name = 'Raise Phys Damage',
		job = 'Monk',
		type = 'passive',
		price = 300,
		attributes = {'RaisePhysDamage'},
	},
	{
		name = 'Sniper Sight',
		job = 'Ninja',
		type = 'passive',
		price = 300,
		attributes = {'SniperSight'},
	},
	{
		name = 'Raise Vigor',
		job = 'Engineer',
		type = 'passive',
		price = 300,
		attributes = {'RaiseVigor'},
	},
	{
		name = 'Counter',	-- Black Belt
		job = 'Samurai',
		type = 'passive',
		price = 300,
		attributes = {'Counter'},
	},
	{
		name = 'Knight Rider',
		type = 'passive',
		price = 300,
		attributes = {'KnightRider'},
	},

	-- TODO condition for when to even allow this ... only on veldt...
	{
		name = 'Leap',
		job = 'Trainer',
		type = 'active',
		price = 300,
		performSkill = |:, args|do
			args.battle?:setGauLeapFlags()	-- TODO this should be written as `args.battle:setGauLeapFlags?()`

			-- also remove Gau from party and set his on-veldt flags
			local ent = args.ent
			battle:removeEnt(ent)
			ent.army:removeEnt(ent)
			ent:setAttribute'RemovedFromBattle'

			local gameState = require 'ff6.gamestate'
			gameState.mapFlagSet(763, false, true)	-- charAvail_gau

			args.battle:endBattle()
		end,
	},

	{
		name='Sketch',
		job = 'Artist',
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
				battle = args.battle,
				ent = args.ent,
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
	{
		name = 'Rage',
		job = 'Trainer',
		type = 'active',
		price = 300,
		subskills = range(0,255):mapi(|monsterIndex|do
			local monsterStats = require'monsterstats'.monsterStats
			local monster = monsterStats[1+monsterIndex]	-- 1-based
			return {
				name = monster.name,
				price = 100,
				--range = {3, 99},
				monster = monster,
				monsterIndex = monsterIndex,	-- 0-based
			}
		end),

		--canUseSubSkill = |:, subskill, ent| gameState.gauLeapFlagGet(subskill.monsterIndex),
		canSeeSubSkill = |:, subskill, ent| gameState.gauLeapFlagGet(subskill.monsterIndex),
		performSkill = |:, args| do
			-- TODO run this on autopilot...

			local target = self:getTargetedEnts(args)[1]
			if not target then return end
			local spell = table.pickRandom(args.subskill.monster.rages)

			gameState.ff6CastSpell{
				battle = args.battle,
				ent = args.ent,
				spell = spell,
				target = target,
				tile = target.standPos:clone(),
				skill = self,
				noDelay = true,
				noCost = true,
			}
		end,
	},

-- TODO:
	{name='Control', job='Artist', type='active', price=300},
	{name='Mimic', job='Mime', type='active', price=300},
	{name='X Magic', job='TimeMage', type='active', price=300},
	{name='Health', job='WhiteMage', type='active', price=300},
	{name='Shock', job='HolyKnight', type='active', price=300},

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
	local i = 1
	while i <= #skills do
		local cl = skills[i]
		cl = Skill:subclass(cl)
		if cl.subskills then
			for _,subskill in ipairs(cl.subskills) do
				-- insert args to convert-to-class at the end of this loop
				table.insert(skills, subskill)
			end
		end

		if cl.job ~= nil then
			cl.job = jobs![cl.job]
		end

		skills[i] = cl
		assert.type(cl.name, 'string')

		-- TODO there's gonna be duplicates here too...
		-- namely that there's duplicate spell names Bio Blast
		-- but also we have Gau's "Rage" vs spell of Mog's "Rage"
		--if skills[cl.name] then error("duplicate skill name "..cl.name) end
		-- so ultimately I shouldn't be saving skills by name...
		skills[cl.name] = cl
		i += 1
	end
end

--applyNamedFields(skills)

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
