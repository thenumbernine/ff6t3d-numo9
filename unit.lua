-- Unit = Entity that has battles, stats, etc

local sizes=table{
	'tiny',
	'small',
	'medium',
	'large',
	'giant',
	'super',
}

local elements=string.split(string.trim[[
water
frost
fire
earth
]], '\n')

local modifiers=string.split(string.trim[[
mud
great
humanoid
beast
arachnid
demon
undead
bone
magic
were
sea
]], '\n')

Unit = Entity:subclass()
Unit.name='Unit'

-- TODO just make this a subclass test
Unit.canBattle=true

Unit.chargeTime = 0
Unit.level = 0
Unit.exp = 0
Unit.hpMax = 50
Unit.move = 3.5
Unit.speed = 7
Unit.physPower = 10
Unit.physDefense = 10
Unit.hitChance = 75
Unit.physEvade = 5
Unit.walkSpeed  =  7
Unit.speedLevelUpRange = vec2(0, .1)
Unit.physPowerLevelUpRange = vec2(0, 1)
Unit.physDefenseLevelUpRange = vec2(0, 1)
Unit.hitChanceLevelUpRange = vec2(0, 1)
Unit.physEvadeLevelUpRange = vec2(0,1)
Unit.solid = true
Unit.attackable = true
Unit.statFields = {
	'level',
	'exp',				-- dont use stat, get explicitly and set with addExp
	'expForLevelUp',
	'hp',				-- dont use stat, get explicitly
	'mp',				-- dont use stat, get explicitly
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
	'hpMax',
	'mpMax',
	'speed',
}
Unit.equipFields = {
	'equipLHand',
	'equipRHand',
	'equipHead',
	'equipBody',
	'equipRelic1',
	'equipRelic2',
	'equipEsper',
}

Unit.statWindowFields = table(Unit.statFields)

Unit.skillFields = {
	'skillCommand',
	'skillPassive1',
	'skillPassive2',
	'skillPassive3',
}

Unit.actionTypeForSkillField = {
	skillCommand = 'active',
	skillPassive1 = 'passive',
	skillPassive2 = 'passive',
	skillPassive3 = 'passive',
}

Unit.speciesType = table{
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

for i=1,#Unit.speciesType do
	local speciesType = Unit.speciesType[i]

	for _,baseField in ipairs(Unit.statFields) do
		local rangeField = baseField..'Range'
		if speciesType[rangeField] then
			local min=1 - (Unit[baseField] or 0)
			if speciesType[rangeField].x < min then speciesType[rangeField].x = min end
		end
	end
	for _,baseField in ipairs(Unit.statFields) do
		local field = baseField..'Range'
		if speciesType[field] then
			if speciesType[field].y < speciesType[field].x then
				speciesType[field].y = speciesType[field].x
			end
		end
	end
	Unit.speciesType[i] = speciesType
	Unit.speciesType[speciesType.name] = speciesType
end

Unit.init=|:,args|do
	if self.speciesType then
		for _,baseField in ipairs(self.statFields) do
			local field = baseField..'Range'
			if self[field] or self.speciesType[field] then
				self[field] = (self[baseField] or vec2()) + (self.speciesType[field] or vec2())
			end
		end
	end
	
	setFieldsByRange(self,self.statFields)

	if args.army then
		args.army:addEnt(self)
	end
	
	do
		local job = args.job
		if type(job) == 'string' then job = jobs[job] end
		if not job then job = jobs.Imp or jobs.Squire end		-- default. TODO - monster job maybe?
		self.job = job
		self.sprite = args.sprite or job.sprite or 'merchant'
	end
	
	self.jobStats = table()			-- TODO netfield.  also, see mod/ff6/jobs.lua for how this works
	for _,job in ipairs(jobs) do	-- TODO only instanciate jobs that are unlocked?
		local srcInfo = {}
		if args.jobStats then srcInfo = args.jobStats[job.name] or {} end
		self.jobStats[job.name] = {}
		self.jobStats[job.name].level = srcInfo.level or 0
		self.jobStats[job.name].jpThisLevel = srcInfo.jpThisLevel or 0
		self.jobStats[job.name].jpAvailable = srcInfo.jpAvailable or 0
		self.jobStats[job.name].skills = table()
		if srcInfo.skills then
			for _,action in ipairs(job.actions) do
				if action.subactions then
					for _,subaction in ipairs(action.subactions) do
						self.jobStats[job.name].skills[action.name..'/'..subaction.name] = srcInfo.skills[action.name..'/'..subaction.name]
					end
				else
					self.jobStats[job.name].skills[action.name] = srcInfo.skills[action.name]
				end
			end
		end
	end
	
	for _,skillField in ipairs(self.skillFields) do
		local skill = args[skillField]
		if type(skill) == 'string' then
			self[skillField] = assert.index(actions, skill, "failed to find skill")
		elseif type(skill) == 'table' then
			assert(table.find(actions, skill), "failed to find skill "..tostring(skill))
		elseif type(skill) ~= 'nil' then
			error("don't know what to do with field "..skillField.." skill "..tostring(skill))
		end
	end

	self.hp = self:stat'hpMax'
	self.mp = self:stat'mpMax'

	for _,field in ipairs(self.statFields) do
		if field ~= 'level' and field ~= 'exp' and field ~= 'expForLevelUp' then
			if args[field] then
				self[field] = args[field]
			end
			if not self[field] then
				--print("didn't get a base value for field "..field)
				self[field] = 0
			end
		end
	end

	-- equipment looks at attributes, so make sure this is set before setting equipment
	self.attributes = table()
	self:setAttributes(args.attributes)
	
	for _,field in ipairs(self.equipFields) do
		local value = args[field]
		if value then
			if type(value) == 'string' then
				self:setEquip(field, items[value])
			elseif type(value) == 'table' then
				self:setEquip(field, value)
			else
				error("tried to set equipment field "..field.." to type "..type(value).." value "..tostring(value))
			end
		end
	end
	
	self.level = 0
	self.expForLevelUp = 0
	self.exp = 0
	
--[[ give initial level ups
	local level = args.level or 0
	self:setLevel(level)
	if args.exp then self:addExp(args.exp) end
--]]
	self.exp = args.exp or 0
	self.level = args.level or 0
	
	self:addExp(0)

	-- battle
	self.chargeTime = 0
	self.attributeTicks = 0

	self.walking = false
	Unit.super.init(self, args)
end

Unit.delete = |:|do
	if self.army then self.army:removeEnt(self) end
	for _,battle in ipairs(battles) do
		battle:removeEnt(self)
	end
	Unit.super.delete(self)
end

--[[
helper for Unit:getStat()
fv:
	statField
	value (written if possible)
--]]
function Unit:getStatInitValue(fv)
	fv.value = self[fv.statField]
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
function Unit:getStatAccumNumber(fv)
	fv.value = (fv.value or 0) + fv.accumValue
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
function Unit:getStatAccum(fv)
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
				fv.value = Set.union(fv.value or {}, fv.accumValue)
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
function Unit:getStatPostAccum(fv) end

--[[
returns a player's current stat
it accumulates it with the player's field and all their equipment's fields
	if it's a number then it gets added
	if it's a table then its integer indexes get set-union'd
	if it's a boolean then it gets OR'd
if it's in the 'statFields' list above then it gets cast it as a number
last there's a tiny hack for getting physPower when no weapon is equipped
--]]
function Unit:stat(statField)
	local fv = {
		statField = statField,
	}

	self:getStatInitValue(fv)
	fv.valueType = type(fv.value)
	
	for _,equipField in ipairs(self.equipFields) do
		fv.equipField = equipField
		fv.equip = self[equipField]
		if fv.equip then
			fv.accumValue = fv.equip[fv.statField]
			Unit:getStatAccum(fv)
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
	for _,equipField in ipairs(self.equipFields) do
		local equip = self[equipField]
		if equip and equip.calcUnitStat then
			-- option to return 'nil' and opt out of modification
			fv.value = equip:calcUnitStat(fv.statField, fv.value, baseValue, self) or fv.value
		end
	end
	
	-- apply attribute modifiers
	-- Unit.getAttributeMethodModifier only works with numbers.
	-- value will be set to the unit's stat value by default.
	-- for all Unit.statFields entries we'll already have a number
	-- so if it's a foreign stat (like the flags I'm slowly removing) then it might have a non-number, 
	-- but we can ignore this for such fields
	if type(fv.value) == 'number' then
		fv.value = self:getAttributeMethodModifier{method='modifyStat', value=fv.value, field=fv.statField}
	end
	
	return fv.value
end




Unit.addExp = |:,exp|do
	assert(exp)
	
	exp = self:getAttributeMethodModifier{method='modifyExpGain', value=exp or 0}
	for _,field in ipairs(self.equipFields) do
		local equip = self[field]
		if equip and equip.onExpGain then exp = equip.onExpGain(exp, self) or exp end
	end

	exp = math.floor(exp)
--log(self.name..' got '..exp..' experience')
	self.exp = self.exp + exp
	local oldLevel = self.level
	self.level = 10 * math.log(self.exp + 1) / math.log(1.1) + 1
	if math.floor(self.level) > math.floor(oldLevel) then
		for level = math.floor(oldLevel) + 1, math.floor(self.level) do
			for _,field in ipairs(self.equipFields) do
				local range = self[field..'LevelUpRange']
				if range then
					local lo, hi = range:unpack()
					assert.ge(hi, lo, "item "..obj.name.." field "..field.." has bad interval")
					self[field] = math.random() * (hi - lo) + lo
				end
			end
		end
--log(self.name..' is now at level '..math.floor(self.level))
	end
end

Unit.getExpGiven=|:|do
	return self.level
end

------------------ attributes

--[[
returns a set of all names of all attribute immunities by equipment and actions
--]]
function Unit:getPermAttributesImmune()
	local attrsImmune = Set()
	for _,field in ipairs(Unit.equipFields) do
		local item = self[field]
		if item and item.attributesImmune and #item.attributesImmune > 0 then
			attrsImmune = attrsImmune + Set(item.attributesImmune)
		end
	end
	for _,field in ipairs(Unit.skillFields) do
		local action = self[field]
		if action and action.attributesImmune and #action.attributesImmune > 0 then
			attrsImmune = attrsImmune + Set(action.attributesImmune)
		end
	end
	return attrsImmune
end

--[[
returns a set of all attributes given by equipment and actions
precedence is (a) first collect all given attrs (b) next clear all immunities
--]]
function Unit:getPermAttributes()
	
	local attrsGiven = Set()
	
	-- add attributes:
	
	for _,field in ipairs(Unit.equipFields) do
		local item = self[field]
		if item and item.attributes and #item.attributes > 0 then
			attrsGiven = attrsGiven + Set(item.attributes)
		end
	end
	for _,field in ipairs(Unit.skillFields) do
		local action = self[field]
		if action and action.attributes and #action.attributes > 0 then
			attrsGiven = attrsGiven + Set(action.attributes)
		end
	end
	
	-- remove attributesImmune:
	
	return attrsGiven - self:getPermAttributesImmune()
end

-- get a single attribute
function Unit:hasAttribute(attributeClass)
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
function Unit:hasAttributes(attributeClasses)
	for _,attributeClass in ipairs(attributeClasses) do
		if self:hasAttribute(attributeClass) then return true end
	end
	return false
end


-- remove a single attribute
-- only removes it from the unit itself, so if the item give it (perpetually) then it wont go away
function Unit:removeAttribute(attributeClass)
	if type(attributeClass) == 'string' then
		attributeClass = attributeClasses[attributeClass]
		if not attributeClass then
			print("failed to find attribute class "..tostring(attributeClass))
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

function Unit:removeAttributes(attributes)
	log('Unit:removeAttributes', table.unpack(attributes or {}))
	if not attributes then return end
	for _,attribute in ipairs(attributes) do
		self:removeAttribute(attribute)
	end
end

-- the one and only place an attribute is added
function Unit:setAttribute(attributeClass, ...)
	if type(attributeClass) == 'string' then
		local attributeClassName = attributeClass
		attributeClass = attributeClasses[attributeClassName]
		if not attributeClass then
			error('failed to find attribute class named '..attributeClassName)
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

function Unit:setAttributes(attributes)
	if not attributes then return end
	for _,attribute in ipairs(attributes) do
		self:setAttribute(attribute)
	end
end

function Unit:checkAttributes()
	-- remove any possible new attribute immunities
	self:removeAttributes(self:getPermAttributesImmune())
	
	-- get the new perms
	local permAttrs = self:getPermAttributes()
	
	-- get our current set
	local attrs = Set(self.attributes:mapi(function(attr) return attr.name end))
	
	-- subtract out the current set from the perms
	local newAttrs = permAttrs - attrs
	
	-- create whatever's left
	self:setAttributes(newAttrs)
end

-- common attribute getter...

-- returns the first non-nil value the requested field among all attributes
function Unit:getAttributeField(field)
	return self.attributes:firstField(field)
end

-- gets the first non-nil value of the requested method name among all attributes
function Unit:getAttributeMethodValue(methodName, ...)
	for _,attribute in ipairs(self.attributes) do
		local method = attribute[methodName]
		if method then
			local result = method(attribute, ...)
			if result ~= nil then return result end
		end
	end
end

function Unit:getAttributeMethodModifierApply(args)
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
function Unit:getAttributeMethodModifier(args)
	local methodName = assert.index(args, 'method')
	assert.index(args, 'value')

	assert.type(args.value, 'number', "Unit.getAttributeMethodModifier only works with initial values as numbers.  for method "..methodName)
	assert(not inUnitGetAttributeMethodModifier[methodName], "tried to enter Unit:getAttributeMethodModifier for "..methodName.." when we were already in it")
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



function Unit:hasEquip(equipName)
	for _,equipField in ipairs(self.equipFields) do
		local equip = self[equipField]
		if equip and equip.name == equipName then return true end
	end
	return false
end

function Unit:canEquip(field, item)
	assert(table.find(self.equipFields, field))
	if not item then return true end

	-- field compat
	if item.type == 'shield' then
		if field == 'equipLHand' then
			if self.equipRHand and self.equipRHand.type == 'shield' then return false end
		elseif field == 'equipRHand' then
			if self.equipLHand and self.equipLHand.type == 'shield' then return false end
		else
			return false
		end
	elseif item.type == 'weapon' then
		if self:stat'holdOneWeaponWithTwoHands' then		-- TODO move to mod/ff6/unit.lua
			if not item.twoHands then return false end
		
			if field == 'equipLHand' then
				if self.equipRHand then return false end
			elseif field == 'equipRHand' then
				if self.equipLHand then return false end
			else
				return false
			end
		elseif not self:hasAttribute('TwoSwords') then
			if field == 'equipLHand' then
				if self.equipRHand and self.equipRHand.type == 'weapon' then return false end
			elseif field == 'equipRHand' then
				if self.equipLHand and self.equipLHand.type == 'weapon' then return false end
			else
				return false
			end
		else
			if field ~= 'equipLHand' and field ~= 'equipRHand' then return false end
		end
	elseif item.type == 'helmet' then
		if field ~= 'equipHead' then return false end
	elseif item.type == 'armor' then
		if field ~= 'equipBody' then return false end
	elseif item.type == 'relic' then
		if field ~= 'equipRelic1' and field ~= 'equipRelic2' then return false end
	elseif item.type == 'esper' then
		if field ~= 'equipEsper' then return false end
	else
		return false
	end
	
	if self:stat'canEquipMeritAwardCompat' and item.meritAward then return true end
	
	if not item.jobsCanUse
	or (item.jobsCanUse ~= 'any' and not table.find(item.jobsCanUse, self.job.name))
	then return false end
	
	return true
end

--[[
this does the raw setting of the field to the item, and adjusts attributes accordingly
this does not move the previous item from the equip field to the inventory -- that has to be done separately
--]]
function Unit:setEquip(field, item)
	assert(table.find(self.equipFields, field), "tried to equip unknown field "..tostring(field))
	
	local lastItem = self[field]
	self[field] = nil
	if lastItem then
		-- remove any attributes that the prior equipment gave ... that no other equipments give ... 
		if lastItem.attributes and #lastItem.attributes > 0 then
			self:removeAttributes(Set(lastItem.attributes) - self:getPermAttributes())
		end
		-- give any attributes that our old immunities prevented that our new ones don't
		if lastItem.attributesImmune and #lastItem.attributesImmune > 0 then
			self:setAttributes(Set.intersect(lastItem.attributesImmune, self:getPermAttributesImmune()))
		end
	end
	
	-- directly set the equipment
	-- don't worry about returning the old equipment to the inventory
	-- whoever called this has to take care of that
	self[field] = item
	log('setting '..field..' to '..((item or {}).name or 'None'))
	
	-- and recalculate / remove compatibility of all other fields
	-- these, if they are incompat, return to backpack
	for i=#self.equipFields,1,-1 do	-- backwards to unequip shields before swords
		local equipField = self.equipFields[i]
		log('checking field '..equipField)
		if self[equipField] then
			local curEquip = self[equipField]
			log('has item '..((curEquip or {}).name or 'None'))
			
			if not self:canEquip(equipField, curEquip) then
				log("can't use "..equipField.." item "..((curEquip or {}).name or 'None').." -- unequipping")
				self:setEquip(equipField, nil)
				self.player:addItem(curEquip)
			end
		end
	end
	
	self:checkAttributes()	-- this adds new ones
end

function Unit:hasSkill(skillName)
	for _,field in ipairs(Unit.skillFields) do
		local skill = self[field]
		if skill and skill.name == skillName then return skill end
	end
end

function Unit:setAction(field, action)
	assert(table.find(Unit.skillFields, field))
	
	local lastAction = self[field]
	self[field] = nil
	if lastAction then
		-- remove any attributes that the prior equipment gave ... that no other equipments give ... 
		if lastAction.attributes and #lastAction.attributes > 0 then
			self:removeAttributes(Set(lastAction.attributes) - self:getPermAttributes())
		end
		-- give any attributes that our old immunities prevented that our new ones don't
		if lastAction.attributesImmune and #lastAction.attributesImmune > 0 then
			self:setAttributes(Set.intersect(lastAction.attributesImmune, self:getPermAttributesImmune()))
		end
	end
	
	self[field] = action
	self:checkAttributes()
end



-- TODO - unify attributes and equipment, and move this code into both
function Unit:modifySpellCost(cost)
	return self:getAttributeMethodModifier{method='modifySpellCost', value=cost or 0}
end

-- currently only used by actions that are built around spells
function Unit:canUseSpell(spell)
	local cost = self:modifySpellCost(spell.cost)		

	if self and self.mp < 0 then return false end

	local res = self:getAttributeMethodValue('canUseSpell', spell)
	if res ~= nil then return res end
	
	return true
end




Unit.update = |:| do
	Unit.super.update(self)
	if self.dead then return end
	if not self.client then
		if self.battle then
			if self.battle.currentEnt == self then
				
				-- TODO use calcMoveTiles, not "walk"

				local pathsForEnemies = table()
				for _,enemy in ipairs(self.battle:enemiesOf(self)) do
					if not enemy.dead
					and enemy.army.affiliation ~= self.army.affiliation
					then
						local path, dist = pathSearchToPoint{
							src = self.pos:clone():floor(),
							dst = enemy.pos:clone():floor(),
							bbox = self.battle.bbox,
							entBlocking = |ent| ent.solid and ent?.army?.affiliation ~= self?.army?.affiliation,
						}
						pathsForEnemies:insert{
							enemy = enemy,
							path = path,
						}
					end
				end
				if #pathsForEnemies == 0 then
trace'no paths found - ending turn'
					self:endTurn()
					return
				end
				pathsForEnemies:sort(|a,b| #a.path < #b.path)
				local path = pathsForEnemies[1].path
				if path then
					-- TODO coroutine or something here?
					while #path > 1 do
						self:walk(path:remove(1).dirIndex)
					end
					if #path == 1 then
						self:attackDir(path:remove(1).dirIndex)
					end
					if self.acted or self.movesLeft == 0 or #path == 0 then
						self:endTurn()
					end
				else
trace"*** failed to find path ***"
					self:endTurn()
				end
			end
		else
			if self.wanderIdle
			and time() > (self.nextMoveTime or 0)
			then
				self:walk(math.random(0,3))
				self.nextMoveTime = time() + 1 + math.random()
			end
		end
	else
		if not self.battle then
			local leader = self.army.leader
			if leader ~= self then
				local i = self.army.ents:find(self)
				assert.gt(i, 1)
				local followme = assert(self.army.ents[i-1])
				--[[ pathfinding is slow
				local followBox = box3(self.pos)
				followBox:stretch(followme.pos)
				followBox.min = followBox.min - 5
				followBox.max = followBox.max + 5

				local path, dist = pathSearchToPoint{
					src = self.pos,
					dst = followme.pos,
					bbox = followBox,
					entBlocking = |ent| ent.solid and ent?.army?.affiliation ~= self?.army?.affiliation,
				}
				if #path > 1 then
					self:walk(path:remove(1).dirIndex)
				end
				--]]
				-- [[ just follow a history buffer or something

				local dir = dirForIndex[followme.dirIndex]
				--self:setPos(followme.pos - dir)
				self.lastpos:set(self.pos)
				self.pos.x = followme.pos.x - dir.x
				self.pos.y = followme.pos.y - dir.y
				self.pos.z = followme.pos.z
				self.dirIndex = followme.dirIndex
				--]]
			else	-- only for leader
				-- TODO bbox + touch
				local getEnts = entsAtPos(self.standPos:unpack())
				if getEnts then
					for _,ent in ipairs(getEnts) do
						if ent.get then
							ent:get(self)
						end
					end
				end
			end
		end
		-- this goes slow so
		-- for now I'll only do it with the leader
		if self.army.leader == self then
			self:checkBattle()
		end
	end
end
Unit.checkBattle=|:|do
	if self.battle then return end
	local searchRadius = 3
	local ipos = self.standPos:clone()

	-- only check every time we step on a new tile
	if ipos == self.lastCheckBattlePos then return end
	self.lastCheckBattlePos = ipos


	-- TODO don't use floodFillTiles to determine movement
	--  use the entity's movement-tiles
	-- but I don't cache those ... hmm ...
	local tiles = stage:floodFillTiles(
		ipos,
		box3(
			ipos - searchRadius,
			ipos + searchRadius
		)
	)

--[[ debug show tiles ...
self.showTiles = tiles
--]]

	local closeEnts = entsAtPositions(tiles)
	closeEnts = closeEnts:filter(|ent|
		ent.canBattle
			and not ent.dead
			and ent.army.affiliation ~= self.army.affiliation
	)
	if #closeEnts > 0 then
		local battleBox = box3(
			(ipos - Battle.radius):floor(),
			(ipos + Battle.radius):floor()
		)
		local armies = table()
		local battlePositions
		while true do
			battlePositions = stage:floodFillTiles(ipos, battleBox)
			local battleEnts = entsAtPositions(battlePositions):filter(|ent|ent.canBattle and not ent.dead)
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
		Battle{armies=armies, bbox=battleBox}
	end
end
Unit.die = |:|do
	self:setDead(true)
	self.seq = 'dead'
	local lastToDie = true
	for _,ent in ipairs(self.army.ents) do
		if ent ~= self and not ent.dead then
			lastToDie = false
			break
		end
	end
	local t = Treasure{
		standPos = self.standPos,
	}
	if lastToDie then
		t.gold = self.army.gold
		self.army.gold = 0
	end
	for _,equip in ipairs(self.equipFields) do
		local item = self[equip]
		if item then
			self.army:removeItem(item)
			t:addItem(item)
		end
	end
	if lastToDie then
		for i=#self.army.items,1,-1 do
			local item = self.army.items[i]
			self.army:removeItem(item)
			t:addItem(item)
		end
	end
end

Unit.beginBattle = |:,battle|do
	self.battle = battle
	self.chargeTime = 0
	self.hp = self:stat'hpMax'
	self.movesLeft = 0
	self.pos = self.pos:floor() + vec3(.5, .5, 0)
end

Unit.endBattle = |:|do
	self.battle = nil
end

Unit.beginTurn = |:|do
	self.chargeTime = 100
	self.walking = false
	self.movesLeft = self:stat'move'
	self.turnStartPos = self.standPos:clone()
	self.acted = false
	self.army.currentEnt = self
end

Unit.endTurn = |:|do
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

-- TODO use Actions
Unit.attackDir = |:,dirIndex|do
	self.dirIndex = dirIndex
	local attackPos = self.standPos + dirForIndex![dirIndex]
	attackPos:clamp(self.battle.bbox)
	return self:attackPos(attackPos)
end

-- 'pos' is a standPos i.e. pos of tile beneath target in integer coords
Unit.attackPos=|:,pos|do
	self.acted = true
	if self.movesLeft ~= self:stat'move' then self.movesLeft = 0 end
	assert.eq(self!.battle.currentEnt, self)
	for _,other in ipairs(entsAtStandPos(pos:unpack())) do
		if other.attackable then
			self:attackTarget(other)
		end
	end
end

Unit.attackTarget=|:,target|do
	local hitChance = math.clamp(self:stat'hitChance' - target:stat'physEvade', 5, 100)
--log(self.name..' attacks '..target.name..' with a '..hitChance..'% chance to hit')
	if math.random(100) > hitChance then
		TextObj{
			text = 'Miss',
			pos = target.pos,
		}
		return
	end
	local physDefense = target:stat'physDefense' - .5 * self:stat'physPower'
	physDefense = 1 - math.clamp(physDefense, 0, 95) / 100
	local dmg = math.ceil(self:stat'physPower' * physDefense)
	target:takeDamage(dmg, self)
end

Unit.takeDamage=|:,dmg,inflicter|do
	self.hp = math.max(self.hp - dmg, 0)
--log(self.name..' receives '..dmg..' dmg and is at '..self.hp..' hp')
	TextObj{
		text = tostring(dmg),
		pos = self.pos,
	}
	if self.hp == 0 then
		inflicter:addExp(self:getExpGiven())
		self:die()
	end
end
