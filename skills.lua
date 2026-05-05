do	-- file scope block

local spellStatBlobAddr = blobaddr('data', dataBlobIndexForName.spells)
local spellEsperDanceNameBlobAddr = blobaddr('data', dataBlobIndexForName.spellEsperDanceNames)
local swdtechNameBlobAddr = blobaddr('data', dataBlobIndexForName.swdtechNames)

-- these are in the same binary blob:
local spellNameBlobAddr = spellEsperDanceNameBlobAddr
local spellNameLen = 7
local spellNameCount = 54

local esperAttackNameBlobAddr = spellNameBlobAddr
	+ 7 * 54	-- spells 0-53
	+ 8 * 27	-- esper names
	+ 10 * 175 -- rest of attacks
local esperAttackNameLen = 0xA
local esperAttackNameCount = 27


local numSpells = 0xFF
local spellNames = makeUniqueNameList(numSpells, {
	{offset=spellEsperDanceNameBlobAddr, size=spellNameLen, count=spellNameCount},						-- char spells
	{offset=esperAttackNameBlobAddr, size=esperAttackNameLen, count=esperAttackNameCount, indexOffset=spellNameCount},		-- espers
	{offset=swdtechNameBlobAddr, size=0xC, count=8, indexOffset=86},		-- swdtech.  goes above 'all else'
	{offset=spellEsperDanceNameBlobAddr + 0x26f7b9 - 0x26f567, size=0xA, count=175, indexOffset=spellNameCount+esperAttackNameCount},	-- all else
})

spells = range(0,numSpells-1):mapi(|spellIndex|do
	local spellStatAddr = spellStatBlobAddr + 0xE * spellIndex
	local spell = {
		name = spellNames[1+spellIndex],
		targetting = targettingSection(peek(0 + spellStatAddr)),
		elements = elementSection(peek(1 + spellStatAddr)),

		physical = (peek(2 + spellStatAddr) >> 0) & 1 ~= 0 or nil,
		mortalAttack = (peek(2 + spellStatAddr) >> 1) & 1 ~= 0 or nil,
		targetDead = (peek(2 + spellStatAddr) >> 2) & 1 ~= 0 or nil,
		oppositeToUndead = (peek(2 + spellStatAddr) >> 3) & 1 ~= 0 or nil,
		targetsAll = (peek(2 + spellStatAddr) >> 4) & 1 ~= 0 or nil,
		undefendable = (peek(2 + spellStatAddr) >> 5) & 1 ~= 0 or nil,
		noPenaltyForMultiple = (peek(2 + spellStatAddr) >> 6) & 1 ~= 0 or nil,
		onlyTargetEnemies = (peek(2 + spellStatAddr) >> 7) & 1 ~= 0 or nil,
		useInMenu = (peek(3 + spellStatAddr) >> 0) & 1 ~= 0 or nil,
		cannotReflect = (peek(3 + spellStatAddr) >> 1) & 1 ~= 0 or nil,
		lore = (peek(3 + spellStatAddr) >> 2) & 1 ~= 0 or nil,
				-- {'warp, quick', 3, bitOffset=4, bitSize=1, func=optionalBooleanFunc},
		killsCaster = (peek(3 + spellStatAddr) >> 6) & 1 ~= 0 or nil,
		affectsMP = (peek(3 + spellStatAddr) >> 7) & 1 ~= 0 or nil,
		cures = (peek(4 + spellStatAddr) >> 0) & 1 ~= 0 or nil,
		drains = (peek(4 + spellStatAddr) >> 1) & 1 ~= 0 or nil,
				-- byte 4 bit 2: remove instead of set attributes, will be baked into attributes field name
				-- {'imp, vanish, imp song', 4, bitOffset=3, bitSize=1, func=optionalBooleanFunc},
		evadeByStamina = (peek(4 + spellStatAddr) >> 4) & 1 ~= 0 or nil,
		alwaysHit = (peek(4 + spellStatAddr) >> 5) & 1 ~= 0 or nil,
		hitsIfLevelDivides = (peek(4 + spellStatAddr) >> 6) & 1 ~= 0 or nil,
		oneSixteenthOfMax = (peek(4 + spellStatAddr) >> 7) & 1 ~= 0 or nil,
		cost = peek(5 + spellStatAddr),
		power = peek(6 + spellStatAddr),
		-- 'byte07',
		hitChance = peek(8 + spellStatAddr),
		specialAbility = ifLessThan255(peek(9 + spellStatAddr)),
	}

	-- condition for set/remove attributes
	do
		local fieldName = valueForData(spellStatAddr, 4, 1, 2, 1) == 0
			and 'attributes' or 'attributesRemoved'
		for k,v in pairs(buildAttributes(fieldName, 0xA + spellStatAddr, 4) or {}) do
			spell[k] = v
		end
	end

	-- targetting, baked
	for k,v in pairs(buildRangeFromTargetting(0 + spellStatAddr)) do
		spell[k] = v
	end

	return spell
end)
:setmetatable(nil)

applyNamedFields(spells)


local buildChooseListEntries = |skill, ent, job| do
	local entries = table()
	if job then
		for _,subskill in ipairs(skill.subskills) do
			if ent.skillsUnlocked[skill.name..'/'..subskill.name] then
				local canUse = true
				if skill.canUseSubSkill then
					canUse = skill:canUseSubSkill(subskill, ent)
				end
				entries:insert{
					text = subskill.name,
					subskill = subskill,
					canUse = canUse,
				}
			end
		end
	end
	return entries
end

--[[
skill:
	name = skill name,
	type = 'passive' | 'active', <- just says whether it equpis in skillCommand vs otherwise
	job = the name of the job this skill is associated with.  required for subskills.  used to select which job skills table to refer to off of each ent.

	subskills (optional) = table{
		{
			name = subskill name,
			jp = subskill jp,
			etc...
		},
		...
	},

	canUseSubSkill(self, subskill) returns true|false whether the subskill can be used (optional, dependant on subskills),

	onClick = what to do when the client clicks on this skill.
		typically calculates targetting info and passes it to the server

	getAreaGenerator(args) = called externally by client for getting highlightable tiles

	performSkill = what to do when the server performs the skill on a specific tile.
--]]
Skill = class()

Skill.__tostring = |:| '[Skill:'..tostring(self.name)..']'
Skill.__concat = string.concat
Skill.getName = |:, args| self.name

--[[
 clientside callback from battleactionwindow's BattleSkillWindow:handleClick (clicking on the skill)
 default tells the battle to perform the skill with matching name,
 or for subskills to popup a list of learned subskills for the user to choose.

 this in turn calls (client) BattleSkillWindow:doSkill
  which in turn calls (client) BattleClient:clientBattleCurrentUnitCalcSkillRangeTiles
  which in turn calls (server) Battle:currentUnitCalcSkillRangeTiles
  which in turn calls (server) Skill:getEntTargettingInfo
  which in turn calls Skill:getTargetTiles, Skill:getAreaGenerator, Skill:getTargetColor

	which, deferred, calls Skill.performSkill
TODO rename this to 'onClientUse' or something like that?

args:
	client = client object
	ent = acting ent
	battle = the client battle object
	actionWin = the window with the list of skills that is opening this window
	cancel = on-cancel callback
	doSkill(args) = client battle doSkill callback.
		args = {skill = skill, cancel() = on cancel}
		currently forwards to BattleSkillWindow:doSkill
--]]
Skill.onClick = |:, args| do
	local client = args!.client
	local battle = args!.battle
	local ent = args!.ent
	args.skill = self

	if self.subskills then
		local entries = buildChooseListEntries(self, ent, self!.job)
		local chooseWin
		chooseWin = Window{
			client = client,
			lines = table{
				{
					text = self.name..':',
					cantSelect = true,
				}
			}:append(
				entries:mapi(|entry, entryIndex| {
					text = entry.text,
					disabled = || not entry.canUse,
					onSelect = ||do
						local entry = entries[entryIndex]

						-- we can assert this if disabled blocks it
						if not entry.canUse then return end

						local subargs = table(args):setmetatable(nil)
						local cancel = subargs.cancel
						subargs.cancel = |...| do
							chooseWin:close()
							cancel?()
						end
						subargs.subskill = entry.subskill
						subargs:doSkill()
						chooseWin:close()
					end,
				})
			),
			cancel = ||do
				args?.cancel?()
				chooseWin:close()
			end,
		}
	else
		args:doSkill()
	end
end

--[[
args:
	ent
	battle
--]]
Skill.getEntTargettingInfo = |:, args|do
	local rangeTiles = self:getTargetTiles(args)
	local areaGenerator = self:getAreaGenerator(args)
	local color = self:getTargetColor(args)

-- [[ debug validate
assert.type(rangeTiles, 'table')
local numTiles = #rangeTiles
for k,v in pairs(rangeTiles) do
	assert.type(k, 'number')
	assert.le(k, numTiles)
	assert.is(v, vec3, "tile entry is not vec3!")
end
if color ~= nil then
	assert.is(color, vec3)
end
--]]

	return rangeTiles, areaGenerator, color
end

--[[
calculated tiles that the user can select / a function that returns the range of the spell
returns the tiles that the user can target. refers to getTargetRange
returns a table of vec3 {x,y,z}'s

args:
	battle = battle client/server
	ent = ent
	skill = self
	subskill = (optional) subskill
--]]
Skill.getTargetTiles = |:, args| do
trace('Skill.getTargetTiles', args.skill?.name, args.subskill?.name)
	local ent = args!.ent
	local battle = args!.battle

	local range = self:getTargetRange(args)
	local tiles = battle:calcTargettingTiles{
		start = ent.standPos,
		horz = range[1],
		vert = range[2],
	}
	if self.rangeCasterImmune then
		tiles = tiles:filteri(|tile| tile ~= ent.standPos)
	end

assert.type(tiles, 'table')
local numTiles = #tiles
for k,v in pairs(tiles) do
	assert.type(k, 'number')
	assert.le(k, numTiles)
	assert.is(v, vec3, "tile entry is not vec3")
end

	return tiles
end

-- returns {horz, vert} the range of the spell
Skill.getTargetRange = |:, args| table(self.range or {0,0})

--[[
returns {horz, vert} - the area of the spell
--]]
Skill.getAreaInfo = |:, args| self.area or {0,0}

--[[
assumes args.battle is the battleclient or battleserver ... so long as it has :calcTargettingTiles available

args:
	battle = battle client/server
	ent = ent

self:
	areaCasterImmune (optional) = remove the tile that the acting ent is on
	areaEnemiesOnly (optional) = only target tiles that have enemies on them
	areaAlliesOnly (optional) = only target tiles that have allies on them

returns a function that accepts a center {x,y,z} and returns a table of {x,y,z}'s
calls Skill:getAreaInfo
--]]
Skill.getAreaGenerator = |:, args| do
	local battle = args!.battle
	local ent = args!.ent

	return |pos| do
		local areainfo = self:getAreaInfo(args)
		local tiles = battle:calcTargettingTiles{
			start = pos,
			horz = areainfo[1],
			vert = areainfo[2],
		}
		if self.areaCasterImmune then
			tiles = tiles:filteri(|tile| tile ~= ent.standPos)
		end
		if self.areaEnemiesOnly then
			tiles = tiles:filteri(|tile|
				unitsAtTilePos(tile)
				:find(nil, |ent2| ent2.army ~= ent.army)
			)
		end
		if self.areaAlliesOnly then
			tiles = tiles:filteri(|tile|
				unitsAtTilePos(tile)
				:find(nil, |ent2| ent2.army == ent.army)
			)
		end
		return tiles
	end
end

--[[
args:
	battle = battle client/server
	ent = ent

returns {r,g,b} the color of the highlight tiles
--]]
Skill.getTargetColor = |:, args| do
	return vec3(1,0,0)
end

--[[
performSkill(self, args)
	performs the skill
	by default this performs the subskill if provided
	otherwise this calls actOnTile for each of the targetting tiles.
	calls 'prePerformSkill' before running through the tiles.

args:
	ent			-- ent performing the skill
	subskill	-- (optional) the subskill of the skill that the ent is performing
	tile		-- tile position at the center of the area effect
--]]
Skill.performSkill = |:, args| do
	if self.subskills then
		return args.subskill:performSkill(args)
	end

	--[[
	this makes use of:
	Skill.mp
	Skill.chargeSkill
	Skill.chargeSkillTime
	--]]

	args = table(args)
	local skill = ||do
		-- bail if we can't pay for the MP
		if not self:actSubtractMP(args) then return end

		self?:prePerformSkill(args)
		self:actPostCharge(args)
	end
	if self.chargeTime and self.chargeTime > 0 then
		args.ent.chargeSkillTime = self.chargeTime
		args.ent.chargeSkill = skill
	else
		skill()
	end
end

--[[
performs the part of the skill after the charge has expired and the mp has been subtracted (if it was required)
args:
	battle
	ent
--]]
Skill.actPostCharge = |:, args| do
	args.targetTile = args.tile
	local area = self:getAreaGenerator(args)
	local tiles = area(args.tile)
	for _,tile in ipairs(tiles) do
		args.tile = tile
		self:actOnTile(args)
	end
end

--[[
if self.mp exists then subtracts self.mp from args.ent.mp
returns false if the skill fails
if there is no self.mp then returns true
if there isn't enough mp in args.ent then returns false
--]]
Skill.actSubtractMP = |:, args| do
	if not self.mp then return true end
	local cost = args.ent:modifySpellCost(self.mp)
	if args.ent.mp < cost then return false end
	args.ent.mp = args.ent.mp - cost
	return true
end

--[[
args matches performSkill except:
	args.targetTile is the originally targetted tile
	args.tile is iterated through the Skill.getTargettingArea centered about the performSkill's args.tile
called by performSkill / calls actOnTarget
--]]
Skill.actOnTile = |:, args| do
	local ents = unitsAtTilePos(args.battle, args.tile)
	for _,ent in ipairs(ents) do
		args.target = ent
		self:actOnTarget(args)
	end
end

--[[
args matches actOnTile except:
	args.target is iterate through the units on args.tile

called by actOnTile
reads hit chance % (100-based) from Skill:getHitChance
upon hit, calls Skill:actHitTarget
--]]
Skill.actOnTarget = |:, args| do
	local hitChance = self:getHitChance(args)
	if math.floor(hitChance) < math.random(100) then
		-- show a miss or something
		return
	end

	-- this was in the fft battle system ... I'm not using it I think
	self?:actHitTarget(args)
end

--[[
args match & called by Skill:actOnTarget
used for gui reporting of the hit%
and by default the true hit% value
--]]
Skill.getHitChance = |:, args| do
	return 100
end

--[[
args match & called by Skill:actOnTarget
used for gui reporting of the damage
and by default the true damage value
--]]
Skill.getDamage = |:, args| do
	return 0
end

--[[
returns a table of all units on all tiles in the target area centered at the specified tile
targetting area is calculated from the skill's getAreaGenerator
this is a helper function called by Skill:performSkill
args:
	battle = current battle server
	ent = ent performing the skill
	subskill = (optional) the subskill
	tile = position of the tile that is being targetted
--]]
Skill.getTargettedUnits = |:, args| do
	local areaGenerator = self:getAreaGenerator(args)
	local tiles = areaGenerator(args.tile)
	local units = unitsAtTilesPos(args.battle, tiles)	-- battlecommon
	return units
end



-- item-centric subskills

local createSubSkillForItem = |item| {
	name = item.name,
	jp = 100,
	item = item,
}

local canUseSubSkillItem = |:, subskill, ent|
	ent.army.player.backpack:find(nil, |entry|
		entry.item == subskill.item)

-- spell-centric subskills

local createSubSkillForSpell = |spell| {
	name = spell.name,
	jp = 100,
	spell = spell,
}

-- createSpellSkill needs a job name for what job it looks up to see if its spells exist
local createSpellSkill = |actionName, jobName, spellIndexes| {
	name = actionName,
	job = jobName,
	type = 'active',
	subskills = table.filteri(
			spells,
			|spell, spellIndex|
				not spellIndexes
				or table.find(spellIndexes, spellIndex)
		):mapi(createSubSkillForSpell)
		:setmetatable(nil),
	canUseSubSkill = |:, subskill, ent| ent:canUseSpell(subskill.spell),
	getTargetRange = |:, args| args.subskill.spell.range,
	getTargetArea = |:, args| args.subskill.spell.area,
	performSkill = |:, args| do
		args.battle:castSpell(
			args.ent,
			args.tile,
			args.subskill.spell
		)
	end,
}

local createJumpSkill = |name, numJumps, area| do
	area ??= {0,1}
	return {
		name = name,
		type = 'active',
		getTargetRange = |:, args| {8,8},
		getTargetArea = |:, args| area,
		performSkill = |:, args| do
			-- show jump anim
			-- flag the ent as removed-from-battle (i.e. invincible and invisible)
			args.ent:setAttribute(attributeClasses.Jumping)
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
				args.ent:removeAttribute(attributeClasses.Jumping)
			end
		end,
	}
end

--[[
note that the parent class is first.
this way we can overwrite it with whatever comes next (ie the child class)
--]]
skills = table{
	{
		name = 'Fight',
		type = 'active',
		range = {1,3},
		performSkill = |:, args| do
			args.battle:attackTile(args.ent, args.tile)
		end,
	},

	{
		name = 'X-Fight',
		type = 'active',
		getTargetRange = |:, args| {1,3},
		performSkill = |:, args| do
			-- hmm ... we want to attack 4x before running any counterattack scripts ...
			-- TODO consolidate counterattacks and run them post-skill
			for i=1,4 do
				args.battle:attackTile(args.ent, args.tile)
			end
		end,
	},
	createJumpSkill('Jump', 1),
	createJumpSkill('X-Jump', 4, {2,99}),
	{
		name = 'Item',
		job = 'Chemist',
		type = 'active',
		subskills =
			table.filteri(items, |item| item.useInBattle)
			:mapi(createSubSkillForItem)
			:setmetatable(nil),
		canUseSubSkill = canUseSubSkillItem,
		getTargetRange = |:, args| {1,99},
		performSkill = |:, args| do
			args.ent:runAnim'handsup'

			-- assert the item is there?
			local item = args.subskill.item

			if args.ent.army.player:removeItem(item) then
				args.battle:useItemOnTile(args.ent, item, args.tile)
			else
				print("in battle tried to remove an item we didn't have: "..tostring(args.subskill?.name))
			end
		end,
	},
	{
		name='Steal',
		type = 'active',

		getTargetTiles = |:, args|
			args.battle:calcNeighborTiles(args.ent.standPos)
				:mapi(|tileInfo| tileInfo.pos)
		,

		performSkill = |:, args| do
			args.ent:runAnim'waitForAttack'
			args.ent:runAnim'hurt'

			for _,targetEnt in ipairs(unitsAtTilePos(args.battle, args.tile)) do
				args.battle:stealFrom(targetEnt, args.ent)
			end
		end,

	},
	{
		name='Capture',
		type = 'active',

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
	createSpellSkill('Black Magic', 'BlackMage', range(1,24)),
	createSpellSkill('Grey Magic', 'Oracle', {26, 30, 31, 32, 33, 35, 37, 39, 40, 41, 42, 45}),
	createSpellSkill('Time Magic', 'Time Mage', {27, 28, 34, 36, 43, 44}),
	createSpellSkill('White Magic', 'WhiteMage', {25, 29, 38, 46, 47, 48, 49, 50, 51, 52, 53, 54}),
	createSpellSkill('SwdTech', 'Samurai', range(87, 93)),-- TODO - missing the last swdtech, "Cleave"
	createSpellSkill('Blitz', 'Monk', range(94, 101)),
	createSpellSkill('Blue Magic', 'BlueMage', range(140, 165)),
	createSpellSkill('Luck', 'Gambler', {126, 127, 128, 129, 130, 131, 255}),
	createSpellSkill('Dance', 'Dancer', range(102, 125)),
	createSpellSkill('Summon', 'Summoner', range(55, 81)),
	createSpellSkill('MagiTech', 'MagiTech', {132, 133, 134, 135, 136, 137, 138, 139}),

	{
		-- er ... need more callbacks: "Morph" goes to "Revert" when you have the attribute set
		name='Morph',
		type='active',
		getName = |:, args|
			args.ent:hasAttribute(attributeClasses.Morph)
			and 'Revert'
			or self.name
		,
		performSkill = |:, args| do
			if args.ent:hasAttribute(attributeClasses.Morph) then
				args.ent:removeAttribute(attributeClasses.Morph)
			else
				args.ent:setAttribute(attributeClasses.Morph)
			end
		end,
	},
	{
		name = 'Throw',
		job = 'Ninja',
		type = 'active',
		subskills =
			table.filteri(items, |item| item.throwable)
			:mapi(createSubSkillForItem)
			:setmetatable(nil),
		canUseSubSkill = canUseSubSkillItem,
		getTargetRange = |:, args| {args.ent:stat'move', args.ent:stat'jump'},
		getTargetArea = |:, args| args.subskill.item.area or {0,1},
		performSkill = |:, args| do
			args.ent:runAnim'handsup'
			for _,defender in ipairs(unitsAtTilePos(args.battle, args.tile)) do
				calc:physAttackWithWeapon(defender, args.ent, args.subskill.item)
			end
		end,
	},

	{
		name = 'Tools',
		job = 'Engineer',
		type = 'active',
		subskills =
			table.filteri(items, |item| item.type == 'Tool')
			:mapi(createSubSkillForItem),
		canUseSubSkill = canUseSubSkillItem,
		getTargetRange = |:, args| args.subskill.item.range,
		getTargetArea = |:, args| args.subskill.item.area or {3,2},
		performSkill = |:, args| do
			args.ent:runAnim'attack'
			for _,defender in ipairs(unitsAtTilePos(args.battle, args.tile)) do
				calc:physAttackWithWeapon(defender, args.ent, args.subskill.item)
			end
		end
	},
	{
		name = 'GP Rain',
		type = 'active',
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
				if args.ent.army.player.gold > 0 then
					gp = math.random(math.floor(args.ent.army.player.gold * .1))
				end
				args.ent.army.player.gold -= gp
				calc:adjustPoints(targetEnt, gp)
			end
		end,
	},
	{
		name = 'Runic',
		type = 'active',
		-- make sure the horz range here lines up with the horz range in Attributes.Runic
		getTargetArea = |:, args| {2,99},
		performSkill = |:, args| do
			args.ent:setAttribute(attributeClasses.Runic)
		end,
	},
	{
		name = 'Possess',	-- TODO charm target .. and dont kill the ghost (like that one other monster skill)
		type = 'active',
	},

	-- passive skills

	{
		name = 'Two Swords',
		type = 'passive',
		attributes = {'TwoSwords'},
	},
	{
		name = 'Spells Cost Half',
		type = 'passive',
		attributes = {'SpellsCostHalf'},
	},
	{
		name = 'Spells Cost One',
		type = 'passive',
		attributes = {'SpellsCostOne'},
	},
	{
		name = 'Raise Steal Rate',
		type = 'passive',
		attributes = {'RaiseStealRate'},
	},
	{
		name = 'Raise Magic Damage',
		type = 'passive',
		attributes = {'RaiseMagicDamage'},
	},
	{
		name = 'Raise Phys Damage',
		type = 'passive',
		attributes = {'RaisePhysDamage'},
	},
	{
		name = 'Sniper Sight',
		type = 'passive',
		attributes = {'SniperSight'},
	},
	{
		name = 'Raise Vigor',
		type = 'passive',
		attributes = {'RaiseVigor'},
	},
	{
		name = 'Counter',	-- Black Belt
		type = 'passive',
		attributes = {'Counter'},
	},
	{
		name = 'Knight Rider',
		type = 'passive',
		attributes = {'KnightRider'},
	},

-- TODO:

	{name='Sketch', type='active',
	},{name='Control', type='active',
	},{name='Rage', type='active',
	},{name='Mimic', type='active',
	},{name='Defend', type='active',
	},{name='X Magic', type='active',
	},{name='Health', type='active',
	},{name='Shock', type='active',
	},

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
}:mapi(|cl| do
	cl = Skill:subclass(cl)
	if cl.subskills then
		applyNamedFields(cl.subskills)
	end
	return cl
end)
	:setmetatable(nil)

applyNamedFields(skills)

-- map from name to skills
for _,job in ipairs(jobs) do
	job.skills = table(job.skills):mapi(|skillName| skills![skillName])
	if job.primarySkill then
		job.primarySkill = skills![job.primarySkill]
		if not job.skills:find(job.primarySkill) then
			job.skills:insert(1, job.primarySkill)
		end
	end
end

for _,item in ipairs(items) do
	if item.casts then item.casts = getSpell(item.casts) end
	if item.spells then
		for _,spell in ipairs(item.spells) do
			spell.spell = getSpell(spell.spell)
		end
	end
end



-- alright now for battle animations and stuff
-- maybe this goes in its own file, idk

local battleAnimSetSize = 0xe
local numBattleAnimSets = 0x1bc
local battleAnimSetBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimSets)	-- 0x1e[0x1bc]
assert.eq(battleAnimSetSize * numBattleAnimSets, blobsize('data', dataBlobIndexForName.battleAnimSets), 'battleAnimSetBlobSize')

local battleAnimEffectSize = 6
local numBattleAnimEffects = 0x28a
local battleAnimEffectBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimEffects)	-- 6[0x28a]
assert.eq(battleAnimEffectSize * numBattleAnimEffects, blobsize('data', dataBlobIndexForName.battleAnimEffects), 'battleAnimEffectBlobSize')

-- the size is 2, its a uint16, meh im not saving that
local numBattleAnimFrame16x16TileOffsetBlobAddr = 0x1062
local battleAnimFrame16x16TileOffsetBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimFrame16x16TileOffsets)	-- 2[0x1062]
local battleAnimFrame16x16TileOffsetBlobSize = blobsize('data', dataBlobIndexForName.battleAnimFrame16x16TileOffsets)
assert.eq(2 * numBattleAnimFrame16x16TileOffsetBlobAddr, battleAnimFrame16x16TileOffsetBlobSize, 'battleAnimFrame16x16TileOffsetBlobSize')

local battleAnimGraphicsSets2bppBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimGraphicsSets2bpp)	-- 2[0x20][0xb0]
local battleAnimGraphicsSets3bppBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimGraphicsSets3bpp)	-- 2[0x20][0x180]

local battleAnimFrame16x16TilesBlobSize = blobsize('data', dataBlobIndexForName.battleAnimFrame16x16Tiles)
local battleAnimFrame16x16TileBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimFrame16x16Tiles)	-- 2[0x74cb]

local battleAnimScriptOffsetsBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimScriptOffsets)	-- 2[0x294], 1:1 with battleAnimEffects[]
local battleAnimScriptsBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimScripts)			-- [0x7ff4] offset into by battleAnimScriptOffsets

local numBattleAnimPalettes = 0xf0

		-- 16x16 info in 8x8 partitions
local battleAnimGraphicSetBaseAddrPerBpp = {
	[2] = battleAnimGraphicsSets2bppBlobAddr,
	[3] = battleAnimGraphicsSets3bppBlobAddr,
}


-- 0-based, doesn't include the palette or wait info, that is in the battleAnimSets[] and their .effect[]s
local battleAnimEffects = range(0,numBattleAnimEffects-1):mapi(|effectIndex|do
	local effectAddr = battleAnimEffectBlobAddr + battleAnimEffectSize * effectIndex

	local effectFrameIndexBase = peekw(effectAddr + 2)
	assert.le(0, effectFrameIndexBase, 'effectFrameIndexBase')
	assert.lt(effectFrameIndexBase, numBattleAnimFrame16x16TileOffsetBlobAddr, 'effectFrameIndexBase')
	local frame16x16TileOffsetAddr = battleAnimFrame16x16TileOffsetBlobAddr + (effectFrameIndexBase << 1)

	local graphicSetIndex = peek(effectAddr + 1) | ((peek(effectAddr) & 0x40) << 2)
	local numFrames = peek(effectAddr) & 0x3f
	local bpp = (peek(effectAddr) & 0x80) ~= 0 and 2 or 3
	local sheetBlobBaseIndex = bpp == 2
		and sheetBlobIndexForName!['Battle Animations #1']
		or sheetBlobIndexForName!['Battle Animations #3']
	local width = peek(effectAddr + 4)
	local height = peek(effectAddr + 5)

	-- depends on graphicSetIndex and bpp
	local graphicSetAddr = battleAnimGraphicSetBaseAddrPerBpp[bpp] + (graphicSetIndex * 0x40)	-- each 8x8 tile info is 2 bytes, there are 0x20 per graphicSet

	local scriptOffset = peekw(battleAnimScriptOffsetsBlobAddr + (effectIndex<<1))
	-- offset to add to battleAnimScriptsBlobAddr to find ...
	-- ... first two bytes are speed and alignment
	-- ... rest is the effect script.
	local scriptAddr = battleAnimScriptsBlobAddr + scriptOffset
	local speedAndAlignment = peekw(scriptAddr)
	-- low nibble not used:
	local animSpeed = 1 + (0xf & (speedAndAlignment >> 4))
	-- low nibble not used:
	local imageAlignment = 0xf & (speedAndAlignment >> 12)
	scriptAddr += 2

	return {
		numFrames = numFrames,
		bpp = bpp,
		sheetBlobBaseIndex = sheetBlobBaseIndex,	-- derived from bpp
		graphicSetIndex = graphicSetIndex,
		width = width,
		height = height,

		-- derived from the 'effectFrameIndexBase' field
		frame16x16TileOffsetAddr = frame16x16TileOffsetAddr,

		graphicSetAddr = graphicSetAddr,

		animSpeed = animSpeed,
		imageAlignment = imageAlignment,
		scriptAddr = scriptAddr,
	}, effectIndex
end)

BattleAnimEffect = class()

-- 0-based, global scope
battleAnimSets = range(0,numBattleAnimSets-1):mapi(|animIndex|do
	local animAddr = battleAnimSetBlobAddr + battleAnimSetSize * animIndex
	return {
		effects = range(0,2):mapi(|effectNo,_,t| do
			local effectIndex = peekw(animAddr + (effectNo << 1))
			if effectIndex == 0xffff then return end
			local dontRunScript = effectIndex & 0xffff ~= 0
			effectIndex &= 0x7fff

			local palette = peek(animAddr + 6 + effectNo)	-- palette * 8 = color offset into sheets 14-21
			if palette == 0xff then palette = 0 end	-- so TODO idk what to do with this palette
			assert.le(0, palette, 'palette')
			assert.lt(palette, numBattleAnimPalettes, 'palette')
			local paletteIndex = palette << 3
			local paletteOffset = paletteIndex & 0xff
			local paletteBlobIndex = (paletteIndex >> 8)
				+ paletteBlobIndexForName!['Battle Animations #1']

			return setmetatable({
				--number = effectNo,	-- 0-2
				--index = effectIndex,
				effect = battleAnimEffects![effectIndex],	-- animeffect.effect always exists
				dontRunScript = dontRunScript,
				paletteBlobIndex = paletteBlobIndex,	-- palette index in the cart file
				paletteOffset = paletteOffset,			-- palette offset in the palette blob in the cart file
			}, BattleAnimEffect), effectNo
		end),
		sound = peek(animAddr + 9),
		--unknown10 = peek(animAddr + 0xa),
		--unknown11 = peekw(animAddr + 0xb),
		wait = peek(animAddr + 0xd),
	}, animIndex
end):setmetatable(nil)


BattleAnimEffect.draw = |animeffect, frameIndex|do
	local effect = animeffect.effect

	-- if we frame past the end just return false
	if frameIndex < 0 or frameIndex >= effect.numFrames then return false end

	local paletteOffset = animeffect.paletteOffset
	local paletteBlobIndex = animeffect.paletteBlobIndex
	local pushpal = peek(ramaddr'paletteBlobIndex')
	poke(ramaddr'paletteBlobIndex', paletteBlobIndex)

	-- addrs are relative to 0x110000
	-- but they only exist in blob 0x110141
	-- so all I did was copy blob 0x110141
	-- so re-offset them from 0x110000 to 0x110141
	-- + 0x110000 - 0x110141
	local animFrame16x16TileOffset = peekw(effect.frame16x16TileOffsetAddr + (frameIndex << 1)) - 0x141
	assert.le(0, animFrame16x16TileOffset, 'animFrame16x16TileOffset')
	assert.lt(animFrame16x16TileOffset, battleAnimFrame16x16TilesBlobSize, 'animFrame16x16TileOffset')
	local frame16x16TilesAddr = battleAnimFrame16x16TileBlobAddr + animFrame16x16TileOffset

	local lastTileOrder
	for frameTile16x16Index=0,math.huge-1 do
		local battleAnim16x16Tile = peekw(frame16x16TilesAddr + (frameTile16x16Index << 1))
		local y = 0xf & battleAnim16x16Tile
		local x = 0xf & (battleAnim16x16Tile >> 4)
		local tile16 = 0x3f & (battleAnim16x16Tile >> 8)
		local hflip16 = 0 ~= 0x4000 & battleAnim16x16Tile
		local vflip16 = 0 ~= 0x8000 & battleAnim16x16Tile
		-- is an oob tile16 an end as well?
		if x >= effect.width then break end
		if y >= effect.height then break end
		local tileOrder = x + effect.width * y
		if lastTileOrder and lastTileOrder >= tileOrder then break end
		lastTileOrder = tileOrder

		for yofs=0,1 do
			for xofs=0,1 do
				local graphicSetTile = peekw(
					effect.graphicSetAddr + ((
						-- bit 0 is xofs
						xofs
						-- bits 123 is tile16 bits 012
						| ((tile16 & 7) << 1)
						-- bit 4 is yofs
						| (yofs << 4)
						-- bits 567 is tile16 bits 345
						| (
							-- .tile16 is 6 bits, so truncate 3 lower bits <-> & 0x38
							(tile16 & 0x38) << 2
						)
					) << 1)
				)
				local tile8 = 0x3fff & graphicSetTile
				local hflip8 = 0 ~= 0x4000 & graphicSetTile
				local xformxofs = xofs
				if hflip16 then
					hflip8 = not hflip8
					xformxofs = 1 - xformxofs
				end
				local vflip8 = 0 ~= 0x8000 & graphicSetTile
				local xformyofs = yofs
				if vflip16 then
					vflip8 = not vflip8
					xformyofs = 1 - xformyofs
				end

				local spriteIndex = tile8 & 0x3ff
				local sheetIndex = (tile8 >> 10) + effect.sheetBlobBaseIndex

				-- now finally draw the sprite
				spr(
					spriteIndex | (sheetIndex << 10),
					((x << 1) | xformxofs) << 3,	-- screen x
					((y << 1) | xformyofs) << 3,	-- screen y
					1,						-- width in tiles
					1,						-- height in tiles
					(hflip8 and 1 or 0) ~ (vflip8 and 5 or 0),	-- orientation2d
					1,						-- scale x
					1,						-- scale y
					paletteOffset,			-- palette offset
					nil,					-- transparency index
					nil,					-- sprite bit (TODO?)
					nil						-- sprite mask (TODO?)
				)
			end
		end
	end
	poke(ramaddr'paletteBlobIndex', pushpal)

	return true
end

end	-- file scope block
