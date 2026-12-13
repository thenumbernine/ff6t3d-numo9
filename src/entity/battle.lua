-- BattleEnt = Entity that has battles, stats, etc
local range = require 'ext.range'
local vec3 = require 'vec.vec3'
local box3 = require 'vec.box3'
local jobs = require 'jobs'
local elements = require 'dbgen'.elements
local Entity = require 'entity'
local dirForIndex = require 'util'.dirForIndex
local fork = require 'util'.fork
local getJobLevelForTotalJP = require 'util'.getJobLevelForTotalJP
local hpOnLevelUp = require 'charstats'.hpOnLevelUp
local mpOnLevelUp = require 'charstats'.mpOnLevelUp
local expForLevelUp = require 'charstats'.expForLevelUp
local Skill = require 'skill'
local Item = require 'item'
local Job = require 'job'
local anims = require 'anims'
local skills = require 'skills'
local attributeClasses = require 'attributes'


local setUnion = |a,b| do
	c = table(a)
	for i=1,#b do
		local v = b[i]
		if not c:find(v) then
			c:insert(v)
		end
	end
	return c
end

local setSubtract = |a,b| do
	local c = table(a)
	for i=1,#b do
		c:removeObject(b[i])
	end
	return c
end

local setIntersect = |a,b| do
	local c = table()
	for i=1,#a do
		local v = a[i]
		if not b:find(v) then c:insert(v) end
	end
	return c
end

local equipFieldIsHands = {
	equipLHand = 1,
	equipRHand = 1,
}
local equipHands = table{'equipLHand', 'equipRHand'}
local equipOtherHands = {
	equipLHand = 'equipRHand',
	equipRHand = 'equipLHand',
}

local BattleEnt = Entity:subclass()
BattleEnt.name = 'BattleEnt'

-- for when I let people name their characters....
BattleEnt.maxNameLen = 16

-- TODO just make this a subclass test
BattleEnt.canBattle = true
BattleEnt.solid = true
BattleEnt.walkSpeed  =  7
BattleEnt.doesZoom = true

-- stats init value (TODO baseline? per job? idk?)
BattleEnt.chargeTime = 0
BattleEnt.level = 0
BattleEnt.exp = 0
BattleEnt.expForLevelUp = 0
BattleEnt.hp = 0
BattleEnt.mp = 0
BattleEnt.hpMax = 50
BattleEnt.mpMax = 0
BattleEnt.speed = 7
BattleEnt.move = 3
BattleEnt.jump = 3
BattleEnt.hitChance = 75
BattleEnt.vigor = 0
BattleEnt.stamina = 0
BattleEnt.physPower = 10
BattleEnt.magicPower = 0
BattleEnt.physDefense = 10
BattleEnt.magicDefense = 0
BattleEnt.physEvade = 5
BattleEnt.magicEvade = 0

--[[ I was trying my own algo based level up stats
-- later i'll sort out leveling up
BattleEnt.speedLevelUpRange = vec2(0, .1)
BattleEnt.physPowerLevelUpRange = vec2(0, 1)
BattleEnt.physDefenseLevelUpRange = vec2(0, 1)
BattleEnt.hitChanceLevelUpRange = vec2(0, 1)
BattleEnt.physEvadeLevelUpRange = vec2(0,1)
--]]

BattleEnt.statFields = table{
	'level',
	'exp',				-- dont use stat, get explicitly and set with addExp
	-- TODO dont need to save this? just use exp gain table?
	'expForLevelUp',
	'hp',				-- dont use stat, get explicitly
	'mp',				-- dont use stat, get explicitly
	'hpMax',
	'mpMax',
	'speed',
	'move',
	'jump',
	'hitChance',	-- empty weapon base value 200
	'vigor',
	'stamina',
	'physPower',	-- empty weapon base value 10
	'magicPower',
	'physDefense',
	'magicDefense',
	'physEvade',
	'magicEvade',
}
BattleEnt.statFieldSet = BattleEnt.statFields:mapi(|field| (true, field)):setmetatable(nil)
BattleEnt.statWindowFields = table(BattleEnt.statFields)

BattleEnt.equipFields = require 'util'.equipFields

BattleEnt.skillFields = table{
	'skillCommand',
	'skillPassive1',	-- Reaction
	'skillPassive2',	-- Support
	'skillPassive3',	-- Movement
}

-- equippable skill fields + job primary skill
BattleEnt.allSkillFields = table{
	'skillPrimary'
}:append(BattleEnt.skillFields)

local equipAndSkillFields = table(BattleEnt.equipFields):append(BattleEnt.allSkillFields)

BattleEnt.genders = table{'male', 'female', 'monster'}

--[=[ TODO hmm monsters ...
BattleEnt.speciesType = table{
	{name='Spider', bodyType='arachnid', size='tiny', weight=.1},
	{name='Snake', bodyType='reptile', size='small', weight=.5},
	{name='Lobster', bodyType='crustacean', size='tiny', weight=1},
	{name='Cat', bodyType='beast', size='small', weight=10},
	{name='Blob', bodyType='gelatinous', size='small', weight=10},
	{name='Imp', bodyType='humaniod', size='medium', weight=50},
	{name='Wolf', bodyType='beast', size='medium', weight=85},
	{name='Goblin', bodyType='humaniod', size='medium', weight=120},
	{name='Dwarf', bodyType='humaniod', size='medium', weight=150},
	{name='Human', bodyType='humaniod', size='medium', weight=150},
	{name='Elf', bodyType='humaniod', size='medium', weight=140},
	{name='Zombie', bodyType='humaniod', size='medium', weight=150},
	{name='Troll', bodyType='humanoid', size='medium', weight=250},
	{name='Gargoyle', bodyType='bird', size='large', weight=10000},
	{name='Golem', bodyType='humanoid', size='large', weight=300},
	{name='Ogre', bodyType='humanoid', size='large', weight=300},
	{name='Bull', bodyType='beast', size='large', weight=1000},
	{name='Lion', bodyType='beast', size='large', weight=550},
	{name='Liger', bodyType='beast', size='giant', weight=1800},
	{name='Giant', bodyType='humanoid', size='giant', weight=1500},
	{name='Dragon', bodyType='reptile', size='super', weight=7500},
	{name='T-rex', bodyType='reptile', size='super', weight=15000},
}

for i=1,#BattleEnt.speciesType do
	local speciesType = BattleEnt.speciesType[i]

	for _,baseField in ipairs(BattleEnt.statFields) do
		local rangeField = baseField..'Range'
		if speciesType[rangeField] then
			local min=1 - (BattleEnt[baseField] or 0)
			if speciesType[rangeField].x < min then speciesType[rangeField].x = min end
		end
	end
	for _,baseField in ipairs(BattleEnt.statFields) do
		local field = baseField..'Range'
		if speciesType[field] then
			if speciesType[field].y < speciesType[field].x then
				speciesType[field].y = speciesType[field].x
			end
		end
	end
	BattleEnt.speciesType[i] = speciesType
	BattleEnt.speciesType[speciesType.name] = speciesType
end

local setFieldsByRange=|obj,fields|do
	for _,field in ipairs(fields) do
		local rangeinfo = obj[field..'Range']
		if rangeinfo then
			local lo, hi = rangeinfo:unpack()
			assert(hi >= lo, "item "..obj.name.." field "..field.." has interval "..tostring(hi)..","..tostring(lo))
			obj[field] = math.random() * (hi - lo) + lo
		end
	end
end
--]=]

BattleEnt.init = |:,args|do
	self.gender = args.gender or BattleEnt.genders:pickRandom()

--[=[
	if self.speciesType then
		for _,baseField in ipairs(self.statFields) do
			local field = baseField..'Range'
			if self[field] or self.speciesType[field] then
				self[field] = (self[baseField] or vec2()) + (self.speciesType[field] or vec2())
			end
		end
	end
	setFieldsByRange(self,self.statFields)
--]=]

	-- this is also done by super but I want it dont first so that setJob -> checkEquip can unequip to your backpack
	if args.client then
		args.client:addEnt(self)
	end
	if args.army then
		args.army:addEnt(self)
	end

	self.chargeActions = table()
	self.attributes = table()
	self:setAttributes(args.attributes)

	for _,field in ipairs(self.statFields) do
--trace('testing field', field)
		if field ~= 'level'
		and field ~= 'exp'
		and field ~= 'expForLevelUp'
		then
			if args[field] then
				self[field] = args[field]
			end
--trace('field is', self[field])
			if not self[field] then
--trace("didn't get a base value for field "..field)
				self[field] = 0
			end
		end
	end

--[[
	ent.jobInfo = {
		[job name] = {	-- table existence means the job is available to be unlocked
			unlocked = true|nil, = means available to this unit, usu after prereqs were fulfilled
			jp = number,
			jpTotal = number
			-- job level is calculated by jp
		},
		...
	}
--]]
	self.jobInfo = args.jobInfo or {}
	--[[ prep all jobs immediately or nah?
	-- I think it is FFT rules to populate a job with 100-200 random jp when it is first usable
	for _,job in ipairs(jobs) do
		--self.jobInfo[job.name] ??= {}
		self:getJobInfo(job.name)
	end
	--]]

--[[
	ent.skillsUnlocked = {
		[skill index] = true|nil,
		...
	}

	I'd use skill name but there are dup names...
--]]
	self.skillsUnlocked = args.skillsUnlocked or {}

	self:prepJobInfos()

	self.job = args.job or jobs.Knight
	assert.is(self.job, Job)
	self:setJob(self.job)	-- calls checkEquip which will want a .client assigned

	for _,field in ipairs(self.skillFields) do
		local skill = args[field]
		self[field] = skill and assert.is(skill, Skill) or nil
	end

	-- what if equipment requires a specific order to equip?
	-- first directly set all, then setEquip them later
	for _,field in ipairs(self.equipFields) do
		local item = args[field]
		if item then
			assert.is(item, Item)
			self[field] = item
		end
	end
	for _,field in ipairs(self.equipFields) do
		local item = self[field]
		if item then
			self[field] = nil
			if not self:canEquip(field, item) then
				print("failed to re-equip item "..item.name.." to "..field.." on init")
				if self.client then
					self.client:addItem(item)
				else
					print('...no .client, tossing item')
				end
			else
				-- hmm ... if this successively disequips something else ... then the client will get money back
				self:setEquip(field, item)
			end
		end
	end

--[[ give initial level ups
	local level = args.level or 0
	self:setLevel(level)
	if args.exp then self:addExp(args.exp) end
--]]
	self.exp = args.exp or 0
	self.level = args.level or 0

	-- args.exp is directly set, args.addExp does the level-ups and hp-gains
	self:addExp(args.addExp or 0)

	-- battle
	self.attributeTicks = 0

	self.hp = self:stat'hpMax'
	self.mp = self:stat'mpMax'
	self.chargeTime = 100

	BattleEnt.super.init(self, args)

	--[[ cheat for now, unlock all skills
	for _,job in ipairs(jobs) do
		self:getJobInfo(job.name).unlocked = true
	--trace('job', job.name, 'has', #job.skills, 'skills')
		for i,skill in ipairs(job.skills) do
	--trace('unlocking', skill!.name)
			self.skillsUnlocked[i] = true
			for _,subskill in ipairs(skill.subskills or {}) do
				self.skillsUnlocked[subskill.index] = true
			end
		end
	end
	--]]

	-- stupid follow hack
	self.followMax = 50
	-- 0-based
	self.followFirst = 0
	self.followLast = 0
	-- 1-based
	self.followBuffer = range(self.followMax):mapi(|i| vec3())

	self.lastCheckBattlePos = vec3(math.huge, math.huge, math.huge)
end

BattleEnt.delete = |:|do
	-- TODO remove from client during removeMe phase?
	local Battle = require 'battle'
	for _,battle in ipairs(Battle.battles) do
		battle:removeEnt(self)
	end

	if self.army then
		self.army:removeEnt(self)
		self.army = nil
	end

	BattleEnt.super.delete(self)
end


--[[
helper for BattleEnt:stat()
fv:
	statField
	value (written if possible)
--]]
BattleEnt.getStatInitValue = |:, fv| do
	fv.foundHandEquip = false
	fv.value = self[fv.statField]
--trace('setting', fv.statField, 'fv', fv.value)
end

--[[
fv:
	statField
	value
	valueType
	accumValue
	accumValueType
if this comes from the equipment accum:
	equipField
	equip
--]]
BattleEnt.getStatAccumNumber = |:, fv| do
	-- special case to make evades %age-based
	if fv.statField == 'physEvade' or fv.statField == 'magicEvade' then
		fv.value = math.clamp(1 - fv.value / 100, 0, 1)
		local accumValue = math.clamp(1 - fv.accumValue / 100, 0, 1)
		fv.value = fv.value * accumValue
		fv.value = math.floor(100 * (1 - fv.value))
	else
		fv.value = (fv.value or 0) + fv.accumValue
	end

	-- track default hand stuff
	if (fv.equipField == 'equipLHand' and fv.equip.type == 'weapon')
	or (fv.equipField == 'equipRHand' and fv.equip.type == 'weapon')
	then
		fv.foundHandEquip = true
	end
end

-- by default stats init at zero and accumulate with +
-- but this allows that to be changed
--[[
fv:
	statField
	value
	valueType
	accumValue
	accumValueType
if this comes from the equipment accum:
	equipField
	equip
--]]
BattleEnt.getStatAccum = |:, fv| do
	fv.accumValueType = type(fv.accumValue)
	if fv.accumValue ~= nil then
		if fv.value == nil then
			fv.value = fv.accumValue
			fv.valueType = fv.accumValueType
		else
			assert.eq(fv.valueType, fv.accumValueType)
			if fv.valueType == 'number' then
				self:getStatAccumNumber(fv)
			elseif fv.valueType == 'boolean' then
				fv.value = fv.value or fv.accumValue
			elseif fv.valueType == 'table' then
				fv.value = setUnion(fv.value or {}, fv.accumValue)
			else
				error('got an unknown stat value type '..tostring(fv.valueType))
			end
		end
	end
end

--[[
fv:
	statField
	value
	valueType
--]]
BattleEnt.getStatPostAccum = |:, fv| do
	-- special case for these fields, which are numbers:
	-- taking this out -- should already be done in ctor
	-- if table.find(self.statFields, statField) then value = value or 0 end

	-- special case: +10 phys power for no weapon
	if not fv.foundHandEquip then
		if fv.statField == 'physPower' then
			fv.value = (fv.value or 0) + 10
		elseif statField == 'hitChance' then
			fv.value = (fv.value or 0) + 200
		end
	end

	if fv.statField == 'move'
	and (self.vehicle or self.eventVehicle) == 'chocobo'
	then
		-- what modifier for chocobo movement?
		fv.value = (fv.value or 0) + 5
	end
end


--[[
returns a client's current stat
it accumulates it with the client's field and all their equipment's fields
	if it's a number then it gets added
	if it's a table then its integer indexes get set-union'd
	if it's a boolean then it gets OR'd
if it's in the 'statFields' list above then it gets cast it as a number
last there's a tiny hack for getting physPower when no weapon is equipped
--]]
BattleEnt.stat = |:, statField| do
--trace('stat', statField)
	local fv = {
		statField = statField,
	}

	self:getStatInitValue(fv)
	fv.valueType = type(fv.value)

	for _,equipField in ipairs(equipAndSkillFields) do
		fv.equipField = equipField
		fv.equip = self[equipField]
		if fv.equip then
			fv.accumValue = fv.equip[fv.statField]
			BattleEnt:getStatAccum(fv)
		end
	end

	-- clear temp state vars
	fv.equipField = nil
	fv.equip = nil
	fv.accumValue = nil
	fv.accumValueType = nil

	-- runs after accum'ing equpiment, but before permuting via attributes
	self:getStatPostAccum(fv)

	--[[
	TODO
	give equipment a default permute function that adds any like member vars
	then allow override, thus removing the separate loop above
	--]]
	-- special case: any 'raise whatever' bitflags on any equipment
	-- should 'baseValue' be the value from all equip before any modifiers?
	-- or should it be the value of the char before equip?
	local baseValue = fv.value
	for _,equipField in ipairs(equipAndSkillFields) do
		local equip = self[equipField]
		local modifiers = equip and equip.calcUnitStat and equip.calcUnitStat[fv.statField]
		if modifiers then
			for _,modifier in ipairs(modifiers) do
				-- option for modifier to return nil and opt out of modification
				fv.value = modifier(equip, fv.statField, fv.value, baseValue, self) or fv.value
			end
		end
	end

	-- apply attribute modifiers
	-- BattleEnt.getAttributeMethodModifier only works with numbers.
	-- value will be set to the unit's stat value by default.
	-- for all BattleEnt.statFields entries we'll already have a number
	-- so if it's a foreign stat (like the flags I'm slowly removing) then it might have a non-number,
	-- but we can ignore this for such fields
	if type(fv.value) == 'number' then
		fv.value = self:getAttributeMethodModifier{method='modifyStat', value=fv.value, field=fv.statField}
	end

--trace('returning', fv.value)
	return fv.value
end


BattleEnt.addExp = |:,exp|do
	assert(exp)

	-- base addExp
	exp = self:getAttributeMethodModifier{method='modifyExpGain', value=exp or 0}
	for _,field in ipairs(self.equipFields) do
		local equip = self[field]
		if equip and equip.onExpGain then exp = equip.onExpGain(exp, self) or exp end
	end
	exp = math.floor(exp)

	-- now do level ups
	self.expForLevelUp -= exp
	while self.expForLevelUp <= 0 do
		self.level += 1
		self.expForLevelUp += expForLevelUp[self.level] or 0
		if not hpOnLevelUp[self.level-1] or not mpOnLevelUp[self.level-1] then break end
		self.hpMax += hpOnLevelUp[self.level-1]
		self.mpMax += mpOnLevelUp[self.level-1]
		for _,field in ipairs(self.equipFields) do
			local f = self[field]
			if f and f.onLevelUp then f.onLevelUp(self) end
		end
	end
	self.exp += exp

	-- idk something I was doing on my own I guess
	-- maybe I'll do more of this with curve fitting to the FF6 #s or something
	-- later
	--[[
	local oldLevel = self.level
	self.level = 10 * math.log(self.exp + 1) / math.log(1.1) + 1
	if math.floor(self.level) > math.floor(oldLevel) then
		for level = math.floor(oldLevel) + 1, math.floor(self.level) do
			for _,field in ipairs(self.equipFields) do
				local rangeinfo = self[field..'LevelUpRange']
				if rangeinfo then
					local lo, hi = rangeinfo:unpack()
					assert.ge(hi, lo, "item "..obj.name.." field "..field.." has bad interval")
					self[field] = math.random() * (hi - lo) + lo
				end
			end
		end
	end
	--]]
end

BattleEnt.getExpGiven=|:|do
	return self.level
end


------------------ attributes


BattleEnt.checkAttributes = |:| do
	self:removeAttributes(self:getPermAttributesImmune())
	local permAttrs = self:getPermAttributes()
	local attrs = self.attributes:mapi(|attr| attr.name)
	local newAttrs = setSubtract(permAttrs, attrs)
	self:setAttributes(newAttrs)
end


--[[
returns a set of all names of all attribute immunities by equipment and skills
--]]
BattleEnt.getPermAttributesImmune = |:| do
	local attrsImmune = table()
	for _,equipField in ipairs(self.equipFields) do
		local item = self[equipField]
		if item and item.attributesImmune then
			for j=1,#item.attributesImmune do
				attrsImmune:insertUnique(item.attributesImmune[j])
			end
		end
	end
	local entSkills = self:getAllSkills()
	for i=1,#entSkills do
		local skill = entSkills[i]
		if skill.attributesImmune then
			for j=1,#skill.attributesImmune do
				attrsImmune:insertUnique(skill.attributesImmune[j])
			end
		end
	end
	return attrsImmune
end

--[[
returns a set of all attributes given by equipment and skills
precedence is (a) first collect all given attrs (b) next clear all immunities
--]]
BattleEnt.getPermAttributes = |:| do
	local attrsGiven = table()
	local attrSources = self.equipFields
		:mapi(|equipField| self[equipField])
		:append(self:getAllSkills())
	for i=1,#attrSources do
		local attrSource = attrSources[i]
		if attrSource and attrSource.attributes and #attrSource.attributes > 0 then
			attrsGiven = setUnion(attrsGiven, attrSource.attributes)
		end
	end
	return setSubtract(attrsGiven, self:getPermAttributesImmune())
end

-- get a single attribute
BattleEnt.hasAttribute = |:, attributeClass| do
	if type(attributeClass) == 'string' then
		local name = attributeClass
		attributeClass = attributeClasses[attributeClass]
		if not attributeClass then
			print("tried to index an unknown attribute "..name)
			return false
		end
	end
	if attributeClass.class then attributeClass = attributeClass.class end
	if not attributeClass then return end	-- silently fail if the attribute doesn't exist at all
	for _,attribute in ipairs(self.attributes) do
		if attribute.class == attributeClass then
			return attribute
		end
	end
	return false
end

-- returns true/false
BattleEnt.hasAttributes = |:, attributeClasses| do
	for _,attributeClass in ipairs(attributeClasses) do
		if self:hasAttribute(attributeClass) then return true end
	end
	return false
end


-- remove a single attribute
-- only removes it from the unit itself, so if the item give it (perpetually) then it wont go away
BattleEnt.removeAttribute = |:, attributeClass| do
	if type(attributeClass) == 'string' then
		local attributeClassName = attributeClass
		attributeClass = attributeClasses[attributeClassName]
		if not attributeClass then
			print("failed to find attribute class "..attributeClassName)
		end
	end
	if type(attributeClass) == 'table' and attributeClass.class then
		attributeClass = attributeClass.class
	end
	if not attributeClass then
		return
	end	-- silently fail if the attribute doesn't exist at all

	if #self.attributes > 0 then

		-- if the attribute to-be-removed isn't part of the permanent set ...
		local permAttrs = self:getPermAttributes()
		if not permAttrs:find(attributeClass.name) then
			-- then remove it
			for i=#self.attributes,1,-1 do
				if self.attributes[i].class == attributeClass then
					self.attributes:remove(i)
				end
			end
		end
	end
end

BattleEnt.removeAttributes = |:, attributes| do
	if not attributes then return end
	for _,attribute in ipairs(attributes) do
		self:removeAttribute(attribute)
	end
end

-- the one and only place an attribute is added
BattleEnt.setAttribute = |:, attributeClass, ...| do
	if type(attributeClass) == 'string' then
		local attributeClassName = attributeClass
		attributeClass = attributeClasses[attributeClassName]
		if not attributeClass then
			return false, '!!! failed to find attribute class named '..attributeClassName
		end
	end

	-- see if it's already set
	local attr = self:hasAttribute(attributeClass)
	if attr then
		-- TODO on-stack method? like resetting the attribute timer?
		return attr
	end

	-- add it if it's not part of our permanent immunities
	if not self:getPermAttributesImmune():find(attributeClass.name) then
		local newAttribute = attributeClass(self, ...)
		for i,attribute in ipairs(self.attributes) do
			if (newAttribute.priority or 0) >= (attribute.priority or 0) then
				self.attributes:insert(i, newAttribute)
				return newAttribute
			end
		end
		self.attributes:insert(newAttribute)
		return newAttribute
	end

	return false, "failed to find attribute "..attributeClass.name
end

BattleEnt.toggleAttribute = |:, attributeClass, ...|do
	if self:hasAttribute(attributeClass) then
		self:removeAttribute(attributeClass)
	else
		self:setAttribute(attributeClass, ...)
	end
end

BattleEnt.setAttributes = |:, attributes| do
	if not attributes then return end
	for _,attribute in ipairs(attributes) do
		self:setAttribute(attribute)
	end
end

BattleEnt.toggleAttributes = |:, attributes| do
	if not attributes then return end
	for _,attribute in ipairs(attributes) do
		self:toggleAttribute(attribute)
	end
end

BattleEnt.checkAttributes = |:| do
	self:removeAttributes(self:getPermAttributesImmune())
	local permAttrs = self:getPermAttributes()
	local attrs = self.attributes:mapi(|attr| attr.name)
	local newAttrs = setSubtract(permAttrs, attrs)
	self:setAttributes(newAttrs)
end

-- common attribute getter...

-- returns the first non-nil value the requested field among all attributes
BattleEnt.getAttributeField = |:, field| do
	for _,attr in ipairs(self.attributes) do
		if attr[field] then return attr[field] end
	end
end

-- gets the first non-nil value of the requested method name among all attributes
BattleEnt.getAttributeMethodValue = |:, methodName, ...| do
	for _,attribute in ipairs(self.attributes) do
		local method = attribute[methodName]
		if method then
			local result = method(attribute, ...)
			if result ~= nil then return result end
		end
	end
end

BattleEnt.getAttributeMethodModifierApply = |:, args| do
	-- create a copy of the attributes table so that any subsequent modifications won't mess up this loop
	for _,attribute in ipairs(table(self.attributes)) do
		local method = attribute[methodName]
		if method then
			-- somehow, on the other side of this method call, 'attribute' is turned into a string (an error string at that: 'C Stack Overflow')
			-- ... so how does this happen? especially when we're not calling a C function?
			local newValue = (method(attribute, args))
			if newValue ~= nil then args.value = newValue end	-- can't use "or value" since we want to allow 'false'
			if type(args.value) ~= 'number' then break end
		end
	end

	-- I don't want to always allocate an Attribute just to calculate an equipment or skill modifier, so also check those here too:

	for _,equipField in ipairs(self.equipFields) do
		local equip = self[equipField]
		local method = equip?[methodName]
		if method then
			-- somehow, on the other side of this method call, 'attribute' is turned into a string (an error string at that: 'C Stack Overflow')
			-- ... so how does this happen? especially when we're not calling a C function?
			local newValue = (method(equip, args))
			if newValue ~= nil then args.value = newValue end	-- can't use "or value" since we want to allow 'false'
			if type(args.value) ~= 'number' then break end
		end
	end

	for _,skillField in ipairs(self.skillFields) do
		local skill = self[skillField]
		local method = skill?[methodName]
		if method then
			-- somehow, on the other side of this method call, 'attribute' is turned into a string (an error string at that: 'C Stack Overflow')
			-- ... so how does this happen? especially when we're not calling a C function?
			local newValue = (method(skill, args))
			if newValue ~= nil then args.value = newValue end	-- can't use "or value" since we want to allow 'false'
			if type(args.value) ~= 'number' then break end
		end
	end
end

--[[
runs through all attribute methods of signature function(attribute, attributeHolder, value, baseValue, ...)
if the attribute callback returns nil then the last value is used
if a value is returned then it is passed through to the next attribute callback
if the value returned is not a number then all subsequent attribute callbacks are ignored

args:
	method = name of method to call
	value = initial value
any other args are forwarded through
'baseValue' and 'unit' fields will be overwritten
--]]
inUnitGetAttributeMethodModifier = table()
BattleEnt.getAttributeMethodModifier = |:, args| do
	local methodName = assert.index(args, 'method')
	assert.index(args, 'value')

	assert.type(args.value, 'number', "BattleEnt.getAttributeMethodModifier only works with initial values as numbers.  for method "..methodName)
	assert(not inUnitGetAttributeMethodModifier[methodName], "tried to enter BattleEnt:getAttributeMethodModifier for "..methodName.." when we were already in it")
	inUnitGetAttributeMethodModifier[methodName] = true

	args = table(args, {
		unit = self;
		baseValue = args.value;
	})
	self:getAttributeMethodModifierApply(args)

	inUnitGetAttributeMethodModifier[methodName] = nil

	return args.value
end



------------------ equip



BattleEnt.hasEquip = |:, equipName| do
	for _,equipField in ipairs(self.equipFields) do
		local equip = self[equipField]
		if equip and equip.name == equipName then return true end
	end
	return false
end

BattleEnt.canEquip = |:, field, item| do
--trace('trying to equip', item and item.name, 'type', item and item.type, 'on', field)
	if not self.equipFields:findi(field) then
		error("tried to set equip on bad field"..tostring(field))
	end

	if not item then
--trace('can always equip nothing')
		return true
	end

	if item.femalesOnly and self.gender ~= 'female' then
--trace("can't equip femalesOnly on a non-female")
		return false
	end

	if item.type == 'Shield' then
--trace("trying to equip "..item.type.."...")
		if not equipFieldIsHands[field] then
--trace('..field', field,' is not hands -- failing')
			return false
		end
		local otherhand = equipOtherHands![field]
--trace('other hand', otherhand)
		if self[otherhand]
		and (
			self[otherhand].type == 'Shield'
			or self[otherhand].bothHandsOnly
		) then
--trace("other hand has Shield or bothHandsOnly -- failing")
			return false
		end
	elseif item.type == 'Weapon' then
--trace("trying to equip "..item.type.."...")
		if not equipFieldIsHands[field] then
--trace("...field", field, "is not hands -- failing")
			return false
		end
		local otherhand = assert(equipOtherHands[field])
--trace('other hand', otherhand)
		if self[otherhand] and self[otherhand].bothHandsOnly then
--trace("other hand is bothHandsOnly -- failing")
			return false
		end
		if not self:hasSkill('Two Swords') then
			if self[otherhand]
			and self[otherhand].type == 'Weapon'
			then
--trace("can't equip two swords -- failing")
				return false
			end
		end
	elseif item.type == 'Headgear' then
--trace("trying to equip "..item.type.."...")
		if field ~= 'equipHead' then
--trace("...field", field, "is not equipHead -- failing")
			return false
		end
	elseif item.type == 'Body' then
--trace("trying to equip "..item.type.."...")
		if field ~= 'equipBody' then
--trace("...field", field, "is not equipBody -- failing")
			return false
		end
	elseif item.type == 'Accessory' then
--trace("trying to equip "..item.type.."...")
		if field ~= 'equipEsper'
		and field ~= 'equipRelic1'
		and field ~= 'equipRelic2'
		then
--trace("...field", field, "is not equipEsper, equipRelic1, equipRelic2 -- failing")
			return false
		end
	else
--trace("...failing for unkown item type", item.type)
		return false
	end

--trace('equipper job:', self.job and self.job.name)
	if not self.job then
--trace('... has no job, cannot determine equipment -- failing')
		return false
	end
	if not item.jobsCanUse then
--trace('... item has no jobsCanUse -- failing')
		return false
	end
--trace('jobsCanUse', getfenv(0).require'ext.tolua'(item.jobsCanUse))
	if item.jobsCanUse ~= 'any'
	and not item.jobsCanUse[self.job.name]
	then
--trace('jobsCanUse didnt work for this job -- failing')
		return false
	end

--trace("success!")
	return true
end

-- usually I don't reflect stuff directly from BattleEnt ...
-- I did for the sake of setJob
-- but this could be invoked by setSkill or setEquip
BattleEnt.checkEquip = |:| do
	for _,equipField in ipairs(self.equipFields) do
		local curEquip = self[equipField]
		if curEquip and not self:canEquip(equipField, curEquip) then
			if not self.client then
				print("warning cannot checkEquip ent doesn't have a client to restash the item")
				print(traceback())
				return
			else
				self:setEquip(equipField, nil)
				if self.client then
					self.client:addItem(curEquip)
				end
			end
		end
	end
end


--[[
this does the raw setting of the field to the item, and adjusts attributes accordingly
this does not move the previous item from the equip field to the inventory
-- that has to be done separately
--]]
BattleEnt.setEquip = |:, field, item| do
	if item then assert.is(item, Item) end

	if not self.equipFields:findi(field) then
		error("tried to set equip on bad field"..tostring(field))
	end

	local lastItem = self[field]
	self[field] = nil
	if lastItem then
		if lastItem.attributes and #lastItem.attributes > 0 then
			self:removeAttributes(setSubtract(lastItem.attributes, self:getPermAttributes()))
		end
		if lastItem.attributesImmune and #lastItem.attributesImmune > 0 then
			self:setAttributes(setIntersect(lastItem.attributesImmune, self:getPermAttributes()))
		end
	end

	self[field] = item

	self:checkEquip()
	self:checkAttributes()
end

BattleEnt.getAllSkills = |:| do
	local unitSkills = table()
	for _,field in ipairs(self.skillFields) do
		local skill = self[field]
		if skill then unitSkills:insert(skill) end
	end
	if self.job and self.job.primarySkill then
		local skill = skills[self.job.primarySkill]
		unitSkills:insert(skill)
	end
	-- duplicates possible?
	return unitSkills:append(
		table.mapi(
			self.job and self.job.innateSkills or {},
			|skillName| skills[skillName]
		)
	)
end

BattleEnt.hasSkill = |:, skillName| do
	for _,field in ipairs(BattleEnt.skillFields) do
		local skill = self[field]
		if skill and skill.name == skillName then return skill end
	end
end

-- same idea as 'canEquip' (rename to canSetEquip? meh?)
BattleEnt.canSetSkill = |:, field, skill| do
	if skill.type == 'command' then
		return field == 'skillCommand'
	else --if skill.type == 'passive' then	-- reaction, support, movement
		return field ~= 'skillCommand'
	--else
	--	return true
	end
end

BattleEnt.setSkill = |:, field, skill| do
	if not table.find(BattleEnt.skillFields, field) then
		error("BattleEnt:setSkill got unknown field "..tostring(field))
	end

	local lastSkill = self[field]
	self[field] = nil

	if lastSkill then
		if lastSkill.attributes and #lastSkill.attributes > 0 then
			self:removeAttributes(setSubtract(lastSkill.attributes, self:getPermAttributes()))
		end
		if lastSkill.attributesImmune and #lastSkill.attributesImmune > 0 then
			self:setAttributes(setIntersect(lastSkill.attributesImmune, self:getPermAttributes()))
		end
	end

	self[field] = skill

	self:checkEquip()
	self:checkAttributes()
end

-- TODO spill over 1/4 jp here, or the calling function?
BattleEnt.addJP = |:, deltaJP, targetJob| do
	assert(targetJob)
	assert(targetJob.name)

	for _,job in ipairs(jobs) do
		-- TODO should I always init/populate this? always spillover?
		-- only if available, irregardless of unlocked
		if self.jobInfo[job.name] then
			local jobInfo = self:getJobInfo(job.name)

			local thisJobDeltaJP = math.ceil(deltaJP * (job == targetJob and 1 or .25))

			-- used for buying
			jobInfo.jp += thisJobDeltaJP

			local jobOldLevel = getJobLevelForTotalJP(jobInfo.jpTotal)

			-- used for calculating level
			jobInfo.jpTotal += thisJobDeltaJP

			local jobNewLevel = getJobLevelForTotalJP(jobInfo.jpTotal)

			-- and unlock any jobs that we now learned
			if jobNewLevel > jobOldLevel then
				-- TODO announce level up

				fork(||do
					local Window = require 'window'
					local s = (self.name or '')..' '..(job.name or '')..' is now level '..jobNewLevel..'!'
print(s)
					Window{
						client = self.client,
						lines = {s},
						ok = |:| self:close(),
					}
				end)

				self:prepJobInfos()
			end
		end
	end
end

--[[
make sure no-prereq jobs are added
make sure prereq-fulfilled jobs are added
TODO make sure teammate-unlocked jobs are added
--]]
BattleEnt.prepJobInfos = |:| do
	for _,job in ipairs(jobs) do
		--if job.canRecruit -- I forget what this was for
		if job:prereqFulfilled(self)
		-- TODO and any other unit has this jobInfo ...
		then
			self:getJobInfo(job.name).unlocked = true
		end
	end
end

BattleEnt.getJobInfo = |:, jobName| do
	local jobInfo = self.jobInfo[jobName]
	if not jobInfo then
		local jp = math.random(100, 199)
		jobInfo = {jp = jp, jpTotal = jp}
		self.jobInfo[jobName] = jobInfo
	end
	return jobInfo
end

BattleEnt.resetSeq = |:| do
	self.seq = nil
	if self.hp == 0 then
		self.seq = 'dead'
	elseif self:isCritical() then
		self.seq = 'hurt'
	end
end

BattleEnt.isCritical = |:| do
	return self.hp <= self:stat'hpMax' / 6
end

-- TODO - unify attributes and equipment, and move this code into both
BattleEnt.modifySpellCost = |:, cost| do
	return self:getAttributeMethodModifier{method='modifySpellCost', value=cost or 0}
end

-- currently only used by skills that are built around spells
BattleEnt.canUseSpell = |:, spell| do
	local cost = self:modifySpellCost(spell.cost)

	if self and self.mp < 0 then return false end

	local res = self:getAttributeMethodValue('canUseSpell', spell)
	if res ~= nil then return res end

	return true
end

-- welp don't run touch-resolution concurrently...
local touchResolve = table()

BattleEnt.update = |:| do
	BattleEnt.super.update(self)

	-- if it was already removed then don't update it
	--  esp since its .army is now gone
	if self.removeMe == true then return end

	-- TODO this vs .dead vs hp==0 ...
	if self:countsTowardsLose() then return end

	if self.battle then return end -- then let the battle thread handle us

--[[
without this, during cutscenes, visible non-leader party members will 'follow' and move across the map...
especially sleeping in the inn in mobliz
wait nope, still does it even with this line...

in fact this is a very weird one, mobliz inn...
the two chars walk to their beds...
then it does a set-map, with map position in the middle of 4 beds
... so I guess that is setting the view position?
... and no characters positions?
because if you set the characters there then they move out of place...
--]]
	if require 'ff6.event-env'.eventIsRunning() then return end

	local army = self.army

	if not (
		-- if we're not the selected army ...
		army
		and army.client
		-- add this condition for only current army to follow-the-leader
		-- remove this condition for all clients armies to follow-the-leader ... and to touch-resolve too
		--and army.client.army == army
	) then
		if self.wanderIdle then
			self:doWanderIdle()
		end
	else	-- if we have an army and we're the leader of it
		local leader = army.leader
		if leader ~= self then
			local i = army.ents:findi(self)
			local followme
			if i then
				for j=1,#army.ents do
					i=i-1
					if i == 0 then i = #army.ents end
					followme = army.ents[i]
					if followme then break end
				end
			end
			if followme then	-- should exist, at least be leader
				local distL1 = followme.pos:distL1(self.pos)
				if self.followFirst == self.followLast then
					local dx = followme.pos.x - self.pos.x
					local dy = followme.pos.y - self.pos.y
					local dz = followme.pos.z - self.pos.z
					if distL1 > 1 then
						-- just started following?
						-- init path leading up to the guy
						self.followFirst = 0
						self.followLast = 0
						local n = 10
						for i=0,n-1 do
							local f = i / n
							local g = 1 - f
							local dst = self.followBuffer[1+self.followLast]
							dst.x = g * self.pos.x + f * followme.pos.x
							dst.y = g * self.pos.y + f * followme.pos.y
							dst.z = g * self.pos.z + f * followme.pos.z
							self.followLast += 1
							self.followLast %= self.followMax
						end
					end
				else
					if self.followBuffer[1+self.followLast]:distL1(followme.pos) > .0625 then
						local dst = self.followBuffer[1+self.followLast]
						dst.x = followme.pos.x
						dst.y = followme.pos.y
						dst.z = followme.pos.z
						self.followLast += 1
						self.followLast %= self.followMax
					end
				end

				if (self.followLast - self.followFirst) % self.followMax > 0
				and distL1 > 1
				then
					self.seq = 'walk'
					local dst = self.followBuffer[1+self.followFirst]
					self.followFirst += 1
					self.followFirst %= self.followMax
					self:lookAt(dst)
					self:setPos(dst)
				else
					self:resetSeq()
				end
			end
		else	-- leader of our party
			self.followFirst = 0
			self.followLast = 0
			local stage = self.stage
			-- TODO cleari to clear integers might be faster...
			touchResolve:clear()
			-- TODO sort resolve by distance so you touch the closest tile triggr first
			for _,e in ipairs(stage.ents) do
				if not e.removeMe
				and e.touch
				-- ff6 event-script sets .hidden in objSetVisible()
				-- and objSetVisible(true) implies no-interaction.
				and not (
					e.scriptDeleted	-- don't touch script-deleted
					or e.hidden		-- don't touch hidden
					or (e.army
						and (
							e.army.hidden	-- don't touch hidden armies
							or e.army.disableTouch	-- don't touch with touch-disabled armies
						)
					)
				)
				and self.stageBBox:touches(e.stageBBox)
				then
					local dist = self.pos:distL1(e.pos)
					for i=1,#touchResolve do
						local f = touchResolve[i]
						local fdist = self.pos:distL1(f.pos)
						if dist < fdist then
							touchResolve:insert(i, e)
							goto done
						end
					end
					touchResolve:insert(e)
::done::
				end
			end

			for _,e in ipairs(touchResolve) do
				-- what if one touch  moves us?  then we need to keep rechecking...
				-- (needed or a touch-trigger to change-level will soft-lock)
				e:touch(self)

				-- if we changed stage then stop checking touches
				if self.stage ~= stage then break end

				-- if we changed battle then stop checking touches
				-- FIXME this doesn't help in the battle teleport problem
				if self.battle then break end

				if self.touch then
					self:touch(e)
					if self.stage ~= stage then break end
					if self.battle then break end
				end
			end
		end

		-- this goes slow so
		-- for now I'll only do it with the leader
		if self.army.leader == self
		and not self.battle	-- if ent:touch entered a battle the dont enter another
		then
			self:checkForBattleByProximity()
		end
	end

	self:updateStageBBox()
end

BattleEnt.checkForBattleByProximity=|:, searchRadius|do
	if not self.stage then return end
	if not self.army then return end	-- ok who doesn't have an .army?
	assert(not self.battle)
	searchRadius = searchRadius or 3

	-- only check every time we step on a new tile
	if self.standPos == self.lastCheckBattlePos then return end
	self.lastCheckBattlePos:set(self.standPos:unpack())

	local closeEnts
	for _,e in ipairs(self.stage.ents) do
		if not e.removeMe
		-- test canBattle first because non-canBattle ents like Text won't have standPos
		and e.canBattle
		and not e.dead
		and e.army
		and e.army.affiliation ~= self.army.affiliation
		then
			local dist = self.standPos:distL1(e.standPos)
			if dist <= searchRadius then
				closeEnts = closeEnts or table()
				closeEnts:insert(e)
			end
		end
	end
	if closeEnts and #closeEnts > 0 then
		local Battle = require 'battle'
		local battleBox = box3(
			(self.standPos - Battle.radius):floor(),
			(self.standPos + Battle.radius):floor()
		)
		local armies = table()
		local battlePositions
		while true do
			battlePositions = self.stage:floodFillTiles(self.standPos, battleBox)
			local battleEnts = self.stage:entsAtPositions(battlePositions)
				:filteri(|ent|ent.canBattle and not ent.dead)
			local stretchedBBox
			armies = table()
			for _,ent in ipairs(battleEnts) do
				armies:insertUnique(ent.army)
				if not stretchedBBox then
					stretchedBBox = box3(ent.pos, ent.pos)
				else
					stretchedBBox:stretch(ent.pos)
				end
			end
			if not stretchedBBox then
				-- THIS SHOULD NEVER HIT ... BUT IT DOES
				-- This will only get hit if there are no battleEnts in the battle .... hmmmmmmm
				break
			end
			local size = stretchedBBox:size()
			for _,i in ipairs(vec3.fields) do
				local width = 2 * Battle.radius + 1
				if size[i] < width then
					local diff = width - size[i]
					size[i] = width
					stretchedBBox.min[i] = stretchedBBox.min[i] - math.floor(diff / 2)
					stretchedBBox.max[i] = stretchedBBox.max[i] + math.ceil(diff / 2)
				end
			end
			stretchedBBox.min:floor()
			stretchedBBox.max:floor()
			if not battleBox:contains(stretchedBBox) then
				battleBox:stretch(stretchedBBox)
			else
				break
			end
		end
		Battle{
			stage = self.stage,
			bbox = battleBox,
			armies = armies,
		}
	end
end

BattleEnt.setJob = |:, job| do
	assert.is(job, Job, "tried to set job to a non-job")
	self.job = job

	--self.anim = anims![job.sprite]
	--self.palette = job.palette or self.palette
	--self.paletteOffset = job.paletteOffset or self.paletteOffset
	-- what should show up per char per job?

	self:checkEquip()
	self:checkAttributes()
end

BattleEnt.beginBattle = |:,battle|do
	self.battle = battle
	self:resetSeq()
	self.chargeTime = 0
	--[[ FFT style? reset HP
	self.hp = self:stat'hpMax'
	--]]
	self.movesLeft = 0
	-- reset us to whatever we were last standing on
	self:setStandPos(self.standPos:unpack())
end

BattleEnt.endBattle = |:|do
	self.battle = nil
	self.chargeAction = nil
	-- reset attributes?
	self:removeAttributes(self.attributes)
	-- reset sequence ...
	self.seq = nil
end

--[=[ no longer used
BattleEnt.beginTurn = |:|do
	self.chargeTime = 100
	self.movesLeft = self:stat'move'
	self.turnStartPos = self.standPos:clone()
	self.acted = false
	self.army.currentEnt = self
	local _ = self.army.battleWin:refresh()
end

BattleEnt.endTurn = |:|do
	assert.index(self, 'battle')
	assert.eq(self.battle.currentEnt, self)
	self.army.currentEnt = nil
	self.chargeTime = 0
	if self.movesLeft == self:stat'move' then
		self.chargeTime += 20
	end
	if not self.acted then
		self.chargeTime += 20
	end
	self.battle:endTurn()
end
--]=]

BattleEnt.getDeltaCharge = |:| do
	local speedScale = self:getAttributeMethodModifier{method='modifySpeedScale', value=96}
	return math.floor((speedScale * (self:stat'speed' + 20)) / 16)
end

BattleEnt.countsTowardsLose = |:| do
	return self:getAttributeField'countsTowardsLose'

		-- telstar battle, soldiers are added hidden...
		-- if you kill it before they are revealed then the battle stalls
		-- unless you exclude hidden ents from lose condition
		or self.hidden

		-- this means it's not counting towards a win ...
		-- hmm how to handle this ...
		or self:hasAttribute'RemovedFromBattle'
		or self.hp == 0
end


-- helper function for onAct of a character in your party
-- static method
BattleEnt.recruitableOnAct = |ent, otherEnt, client| do
	-- if we're in our client's current-army's ents then do nothing, cuz we're following
	-- otherwise, if we're a client, but in a dif army, then let him choose to steal us to the clients current army
	if client.army.ents:findi(ent) then return end

	fork(||do
		local pushWanderIdle = ent.wanderIdle
		ent.wanderIdle = false

		if ent.army.affiliation ~= client.army.affiliation then
			client:dialog("TODO start a battle")
		else
			-- TODO how about progressively adding lines?
			ent:lookAt(otherEnt.pos)
			client:dialog("Hello from "..ent.name)
			local result = client:prompt(
				{'Yes', 'No'},
				"Can I join your party?"
			)
			if result == 'Yes' then
				local Client = require 'client'
				--if #client.army.ents >= Client.maxArmySize then
				if #client.army.ents >= 4 then
					client:dialog"Sorry, your party is full."
				else
					local totalPlayerEnts = client.armies:mapi(|army| #army.ents:filteri(|e|e)):sum()
					if totalPlayerEnts >= Client.maxTeamSize then
						client:dialog("Sorry, "..totalPlayerEnts.." is too many mouths to feed.")
					else
						-- TODO don't just add the whole army
						-- only add one ent
						-- and then add items/gold if it's the last ent of the army
						local oldArmy = ent.army
						client.army:addEnt(ent)
						-- all ents gone?
						if #oldArmy.ents == 0 then
							-- add items too
							client.army:mergeArmy(oldArmy)
						end
					end
				end
			end
		end

		ent.wanderIdle = pushWanderIdle
	end)
end

BattleEnt.getEncounterRate = |:, fv|do
	-- should it stack uniquely? do so as an attribute? idk.
	if self:stat'reducedRandomBattles' then fv.value *= .5 end
	if self:stat'preventRandomBattles' then fv.value *= 0 end
	local vehicle = self.vehicle or self.eventVehicle
	if vehicle == 'airship' then fv.value = 0 end
	if vehicle == 'chocobo' then fv.value *= .5 end
end

BattleEnt.moveToStage = |:,...|do
	BattleEnt.super.moveToStage(self, ...)
	self.followFirst = 0
	self.followLast = 0
end

BattleEnt.getSwings = |self| do
	local swings = table()
	for _,field in ipairs{'equipLHand', 'equipRHand'} do
		local equip = self[field]
		if equip
		-- TODO consensus on case ...
		and equip.type:lower() == 'weapon'
		then
			swings:insert{field=field, weapon=equip}
		end
	end
	if #swings == 0 then	-- bare hands
		swings:insert{field='equipLHand'}		-- empty weapon
	end
	return swings
end

return BattleEnt
