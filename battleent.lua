-- BattleEnt = Entity that has battles, stats, etc

local function setUnion(a,b)
	c = table(a)
	for i=1,#b do
		local v = b[i]
		if not c:find(v) then
			c:insert(v)
		end
	end
	return c
end

local function setSubtract(a,b)
	local c = table(a)
	for i=1,#b do
		c:removeObject(b[i])
	end
	return c
end

local function setIntersect(a,b)
	local c = table()
	for i=1,#a do
		local v = a[i]
		if not b:find(v) then c:insert(v) end
	end
	return c
end

local elements = table{
	"fire",
	"ice",
	"thunder",
	"poison",
	"wind",
	"pearl",
	"earth",
	"water",
}

local equipFieldIsHands = {
	equipLHand = 1,
	equipRHand = 1,
}
local equipHands = table{'equipLHand', 'equipRHand'}
local equipOtherHands = {
	equipLHand = 'equipRHand',
	equipRHand = 'equipLHand',
}

BattleEnt = Entity:subclass()
BattleEnt.name='BattleEnt'

-- TODO just make this a subclass test
BattleEnt.canBattle=true
BattleEnt.solid = true
BattleEnt.attackable = true
BattleEnt.walkSpeed  =  7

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

-- later i'll sort out leveling up
BattleEnt.speedLevelUpRange = vec2(0, .1)
BattleEnt.physPowerLevelUpRange = vec2(0, 1)
BattleEnt.physDefenseLevelUpRange = vec2(0, 1)
BattleEnt.hitChanceLevelUpRange = vec2(0, 1)
BattleEnt.physEvadeLevelUpRange = vec2(0,1)

BattleEnt.statFields = table{
	'level',
	'exp',				-- dont use stat, get explicitly and set with addExp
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

BattleEnt.equipFields = table{
	'equipLHand',
	'equipRHand',
	'equipHead',
	'equipBody',
	'equipRelic1',
	'equipRelic2',
	'equipEsper',
}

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

	self.jobInfo = args.jobInfo or {}
	self.skillsUnlocked = args.skillsUnlocked or {}
	self:prepJobInfos()

	self.job = args.job or jobs.Knight
	assert.is(self.job, Job)
	self:setJob(self.job)

	for _,field in ipairs(self.skillFields) do
		self[field] = skill and assert.is(skill, Skill) or nil
	end

	-- what if equipment requires a specific order to equip?
	-- first set all, then setEquip them later
	for _,field in ipairs(self.equipFields) do
		local itemName = args[field]
		if itemName then
			local item = items[itemName]
			if not item then
				print("can't find item "..tostring(itemName))
			else
				self[field] = item
			end
		end
	end
	for _,field in ipairs(self.equipFields) do
		local item = self[field]
		if item then
			self[field] = nil
			if not self:canEquip(field, item) then
				print("failed to re-equip item "..item.name.." upon init")
			else
				-- hmm ... if this successively disequips something else ... then the player will get money back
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

	self:addExp(0)

	-- battle
	self.attributeTicks = 0

	self:setHP(self:stat'hpMax')
	self.mp = self:stat'mpMax'
	self.chargeTime = 100

	BattleEnt.super.init(self, args)

-- [[ cheat for now
for _,job in ipairs(jobs) do
	self:getJobInfo(job.name).unlocked = true
--trace('job', job.name, 'has', #job.skills, 'skills')
	for _,skill in ipairs(job.skills) do
--trace('unlocking', skill!.name)
		self.skillsUnlocked[skill!.name] = true
	end
end
--]]

	-- stupid follow hack
	self.followBuffer = table()
end

BattleEnt.delete = |:|do
	if self.army then self.army:removeEnt(self) end
	for _,battle in ipairs(battles) do
		battle:removeEnt(self)
	end
	BattleEnt.super.delete(self)
end


--[[
helper for BattleEnt:stat()
fv:
	statField
	value (written if possible)
--]]
function BattleEnt:getStatInitValue(fv)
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
function BattleEnt:getStatAccumNumber(fv)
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
function BattleEnt:getStatAccum(fv)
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
function BattleEnt:getStatPostAccum(fv)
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
end


--[[
returns a player's current stat
it accumulates it with the player's field and all their equipment's fields
	if it's a number then it gets added
	if it's a table then its integer indexes get set-union'd
	if it's a boolean then it gets OR'd
if it's in the 'statFields' list above then it gets cast it as a number
last there's a tiny hack for getting physPower when no weapon is equipped
--]]
function BattleEnt:stat(statField)
--trace('stat', statField)	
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
	for _,equipField in ipairs(self.equipFields) do
		local equip = self[equipField]
		if equip and equip.calcUnitStat then
			-- option to return 'nil' and opt out of modification
			fv.value = equip:calcUnitStat(fv.statField, fv.value, baseValue, self) or fv.value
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

	exp = self:getAttributeMethodModifier{method='modifyExpGain', value=exp or 0}
	for _,field in ipairs(self.equipFields) do
		local equip = self[field]
		if equip and equip.onExpGain then exp = equip.onExpGain(exp, self) or exp end
	end

	exp = math.floor(exp)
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
	end
end

BattleEnt.getExpGiven=|:|do
	return self.level
end


------------------ attributes


function BattleEnt:checkAttributes()
	self:removeAttributes(self:getPermAttributesImmune())
	local permAttrs = self:getPermAttributes()
	local attrs = self.attributes:mapi(function(attr) return attr.name end)
	local newAttrs = setSubtract(permAttrs, attrs)
	self:setAttributes(newAttrs)
end


--[[
returns a set of all names of all attribute immunities by equipment and skills
--]]
function BattleEnt:getPermAttributesImmune()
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
function BattleEnt:getPermAttributes()
	local attrsGiven = table()
	local attrSources = self.equipFields:mapi(function(equipField)
		return self[equipField]
	end):append(self:getAllSkills())
	for i=1,#attrSources do
		local attrSource = attrSources[i]
		if attrSource and attrSource.attributes and #attrSource.attributes > 0 then
			attrsGiven = setUnion(attrsGiven, attrSource.attributes)
		end
	end
	return setSubtract(attrsGiven, self:getPermAttributesImmune())
end

-- get a single attribute
function BattleEnt:hasAttribute(attributeClass)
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
function BattleEnt:hasAttributes(attributeClasses)
	for _,attributeClass in ipairs(attributeClasses) do
		if self:hasAttribute(attributeClass) then return true end
	end
	return false
end


-- remove a single attribute
-- only removes it from the unit itself, so if the item give it (perpetually) then it wont go away
function BattleEnt:removeAttribute(attributeClass)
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

function BattleEnt:removeAttributes(attributes)
	if not attributes then return end
	for _,attribute in ipairs(attributes) do
		self:removeAttribute(attribute)
	end
end

-- the one and only place an attribute is added
function BattleEnt:setAttribute(attributeClass, ...)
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

function BattleEnt:setAttributes(attributes)
	if not attributes then return end
	for _,attribute in ipairs(attributes) do
		self:setAttribute(attribute)
	end
end

function BattleEnt:checkAttributes()
	self:removeAttributes(self:getPermAttributesImmune())
	local permAttrs = self:getPermAttributes()
	local attrs = self.attributes:mapi(function(attr) return attr.name end)
	local newAttrs = setSubtract(permAttrs, attrs)
	self:setAttributes(newAttrs)
end

-- common attribute getter...

-- returns the first non-nil value the requested field among all attributes
function BattleEnt:getAttributeField(field)
	for _,attr in ipairs(self.attributes) do
		if attr[field] then return attr[field] end
	end
end

-- gets the first non-nil value of the requested method name among all attributes
function BattleEnt:getAttributeMethodValue(methodName, ...)
	for _,attribute in ipairs(self.attributes) do
		local method = attribute[methodName]
		if method then
			local result = method(attribute, ...)
			if result ~= nil then return result end
		end
	end
end

function BattleEnt:getAttributeMethodModifierApply(args)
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
function BattleEnt:getAttributeMethodModifier(args)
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



function BattleEnt:hasEquip(equipName)
	for _,equipField in ipairs(self.equipFields) do
		local equip = self[equipField]
		if equip and equip.name == equipName then return true end
	end
	return false
end

function BattleEnt:canEquip(field, item)
--trace('trying to equip', item and item.name, 'type', item and item.type, 'on', field)
	if not self.equipFields:find(field) then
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

	if not item.jobsCanUse
	or (item.jobsCanUse ~= 'any' and not table.find(item.jobsCanUse, self.job.name))
	then return false end

--trace("success!")
	return true
end

-- usually I don't reflect stuff directly from BattleEnt ...
-- I did for the sake of setJob
-- but this could be invoked by setSkill or setEquip
function BattleEnt:checkEquip()
	for _,equipField in ipairs(self.equipFields) do
		local curEquip = self[equipField]
		if curEquip and not self:canEquip(equipField, curEquip) then
			self:setEquip(equipField, nil)
			self.army:addItem(curEquip)
		end
	end
end


--[[
this does the raw setting of the field to the item, and adjusts attributes accordingly
this does not move the previous item from the equip field to the inventory
-- that has to be done separately
--]]
function BattleEnt:setEquip(field, item)
	if not self.equipFields:find(field) then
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

function BattleEnt:getAllSkills()
	local unitSkills = table()
	for _,field in ipairs(self.skillFields) do
		local skill = self[field]
		if skill then unitSkills:insert(skill) end
	end
	if self.job.primarySkill then
		local skill = skills[self.job.primarySkill]
		unitSkills:insert(skill)
	end
	-- duplicates possible?
	return unitSkills:append(table.mapi(self.job.innateSkills or {}, function(skillName) return skills[skillName] end))
end

function BattleEnt:hasSkill(skillName)
	for _,field in ipairs(BattleEnt.skillFields) do
		local skill = self[field]
		if skill and skill.name == skillName then return skill end
	end
end

-- same idea as 'canEquip' (rename to canSetEquip? meh?)
BattleEnt.canSetSkill = |:, field, skill| do
	if skill.type == 'active' then
		return field == 'skillCommand'
	elseif skill.type == 'passive' then
		return field ~= 'skillCommand'
	else
		return true
	end
end

function BattleEnt:setSkill(field, skill)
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
function BattleEnt:addJP(deltaJP, job)
	assert(job)
	assert(job.name)
	local jobInfo = self:getJobInfo(job.name)

	-- used for buying
	jobInfo.jp = jobInfo.jp + deltaJP

	local jobOldLevel = getJobLevelForTotalJP(jobInfo.totalJP)

	-- used for calculating level
	jobInfo.totalJP = jobInfo.totalJP + deltaJP

	local jobNewLevel = getJobLevelForTotalJP(jobInfo.totalJP)

	-- and unlock any jobs that we now learned
	if jobNewLevel > jobOldLevel then
		self:prepJobInfos()
	end
end

--[[
make sure no-prereq jobs are added
make sure prereq-fulfilled jobs are added
TODO make sure teammate-unlocked jobs are added
--]]
function BattleEnt:prepJobInfos()
	for _,job in ipairs(jobs) do
		--if job.canRecruit -- I forget what this was for
		if job:prereqFulfilled(self)
		-- TODO and any other unit has this jobInfo ...
		then
			self:getJobInfo(job.name).unlocked = true
		end
	end
end

function BattleEnt:getJobInfo(jobName)
	local jobInfo = self.jobInfo[jobName]
	if not jobInfo then
		local jp = math.random(100, 199)
		jobInfo = {jp = jp, totalJP = jp}
		self.jobInfo[jobName] = jobInfo
	end
	return jobInfo
end

function BattleEnt:setHP(hp)
	self.hp = hp
	if self.hp == 0 then
		for _,attr in ipairs(self.attributes) do
			if attr.onDeath then attr:onDeath() end
		end
	end
	self:resetSeq()
end

function BattleEnt:resetSeq()
	self.seq = nil
	if self.hp == 0 then
		self.seq = 'dead'
	elseif self:isCritical() then
		self.seq = 'hurt'
	end
end

function BattleEnt:checkReact()
	return math.random(100) <= self:stat'brave'
end

function BattleEnt:isCritical()
	return self.hp <= self:stat'hpMax' / 6
end

-- TODO - unify attributes and equipment, and move this code into both
function BattleEnt:modifySpellCost(cost)
	return self:getAttributeMethodModifier{method='modifySpellCost', value=cost or 0}
end

-- currently only used by skills that are built around spells
function BattleEnt:canUseSpell(spell)
	local cost = self:modifySpellCost(spell.cost)

	if self and self.mp < 0 then return false end

	local res = self:getAttributeMethodValue('canUseSpell', spell)
	if res ~= nil then return res end

	return true
end


BattleEnt.update = |:| do
	BattleEnt.super.update(self)
	if self.dead then return end
	if not self.client then
		if self.battle then
			self:updateEnemyInBattle()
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
	
				if #self.followBuffer == 0 then
					-- just started following?
					-- init path leading up to the guy
					for i=1,10 do
						local f = i / 10
						self.followBuffer:insert(
							self.pos + f * (followme.pos - self.pos)
						)
					end
				else
					if self.followBuffer:last():distL1(followme.pos) > .1 then
						self.followBuffer:insert(followme.pos:clone())
					end
				end

				if #self.followBuffer > 0
				and followme.pos:distL1(self.pos) > 1
				then
					self.seq = 'walk'
					local nextStep = self.followBuffer:remove(1)
					self:lookAt(nextStep:unpack())
					self:setPos(nextStep)
				else
					self.seq = 'stand'
				end
			else	-- leader of our party
				for i=1,#self.followBuffer do
					self.followBuffer[i] = nil
				end
				-- TODO bbox + touch
				local getEnts = entsAtPos(self.standPos:unpack())
				if getEnts then
					for _,ent in ipairs(getEnts) do
						if ent.get then
							self.seq = 'stand'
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

BattleEnt.updateEnemyInBattle = |:|do
	if self.battle.currentEnt ~= self then return end
	if self.battleThread then return end

	self.battleThread = fork(|| do
		coroutine.yield()
		-- TODO use calcMovementTiles, not "walk"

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
			self:endTurn()
		else
			pathsForEnemies:sort(|a,b| #a.path < #b.path)
			local path = pathsForEnemies[1].path
			if not path then
				trace"*** failed to find path *** -- ending turn"
				self:endTurn()
			else
				-- TODO coroutine or something here?
				while #path > 1 do
					self:walk(path:remove(1).dirIndex)
				end
				if #path == 1 then
					local dirIndex = path:remove(1).dirIndex
					self.dirIndex = dirIndex
					self.battle:attackTile(
						self,
						(self.standPos + dirForIndex![dirIndex]):clamp(self.battle.bbox)
					)
					self.acted = true
					self.movesLeft = 0
				end
				if self.acted
				or self.movesLeft == 0
				or #path == 0
				then
					self:endTurn()
				end
			end
		end
		self.battleThread = nil
	end)

end

BattleEnt.checkBattle=|:|do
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
BattleEnt.die = |:|do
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

function BattleEnt:setJob(job)
	assert.is(job, Job, "tried to set job to a non-job")
	self.job = job
	self.anim = anims![job.sprite]

	self:checkEquip()
	self:checkAttributes()
end

BattleEnt.beginBattle = |:,battle|do
	self.battle = battle
	self.seq = 'stand'
	self.chargeTime = 0
	self.hp = self:stat'hpMax'
	self.movesLeft = 0
	-- reset us to whatever we were last standing on
	self:setStandPos(self.standPos:unpack())
end

BattleEnt.endBattle = |:|do
	self.battle = nil
end

--[=[ no longer used
BattleEnt.beginTurn = |:|do
	self.chargeTime = 100
	self.movesLeft = self:stat'move'
	self.turnStartPos = self.standPos:clone()
	self.acted = false
	self.army.currentEnt = self
	local _ = self.army.armyWin?:refresh()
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

function BattleEnt:getDeltaCharge()
	local speedScale = self:getAttributeMethodModifier{method='modifySpeedScale', value=96}
	return math.floor((speedScale * (self:stat'speed' + 20)) / 16)
end

function BattleEnt:countsTowardsLose()
	return self:getAttributeField'countsTowardsLose'
		or self.hp == 0
end
