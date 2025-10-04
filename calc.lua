--[[
local class = require 'ext.class'
local math = require 'ext.math'
local table = require 'ext.table'
local Audio = require 'audio'
local AudioBuffer = require 'audio.buffer'
local AudioSource = require 'audio.source'
local spells = require 'mod.ff6.db.spelldb'
local threads = require 'threads'


local function log(...)
--	print(...)	-- lazy disable/enable
end

-- TODO move to client
local attackHitSoundBuffer = AudioBuffer('sound/punch.wav')
local attackMissSoundBuffer = AudioBuffer('sound/swoosh.wav')
local attackDeadSoundBuffer = AudioBuffer('sound/wilhelm-scream.wav')
local attackSound = AudioSource()

--]]

--singleton of damage calculations
Calc = class()

function Calc:runSpellNamed(spellname, defender, attacker)
	local spell = spells[spellname]
	if not spell then
		print('WARNING: failed to find spell named '..tostring(spellname))
	else
		-- TODO - re-run targetting and the works -- full on new spell here
		-- we don't want merton to just hit one guy, do we?
		-- TODO show the spell animation
		
		-- evade if it's a stamina attack
		if not spell.evadeByStamina
		or self:testStaminaHit(defender)
		then
			self:dealDamage(defender, attacker, nil, spell)
		end
	end
end

-- TODO targetting - have it run before we get here, and pass us a list of units to operate on
-- user may be nil in the case of using an item in the menu
function Calc:useItemOnUnit(target, item, user)
	assert(target)
	assert(item)
	
	-- TODO - unify stat with attributes, like it already is with equipment?
	local targetUndead = target.attributes:firstField('undead')
	if targetUndead == nil then
		targetUndead = target:stat'undead'
	end
	
	
	local givesLife = item.givesLife
	local takesLife = item.takesLife
	
	if targetUndead then
		givesLife = not givesLife
		takesLife = not takesLife
	end
	
	-- only heal if we aren't dead already ... or if we're being revived...
	if target.hp > 0
	-- fenix down on a live person? no hp gain.  doom on an undead person ... is supposed to heal life ... gotta work on that?	
	or givesLife	--(target.hp == 0 and givesLife)
	then
		if item.restoresHP then
			local points = item.pointsGiven
			if item.oneSixteenthOfMax then points = math.floor(target:stat'hpMax' * points / 16) end
			if targetUndead then points = -points end
			self:adjustPoints(target, -points, false, givesLife)
		end
		if item.restoresMP then
			local points = item.pointsGiven
			if item.oneSixteenthOfMax then points = math.floor(target:stat'mpMax' * points / 16) end
			self:adjustPoints(target, -points, true, givesLife)
		end
		
		if item.attributes then
			log('item setting attrs ', table.unpack(item.attributes))
			target:setAttributes(item.attributes)
		end
		if item.attributesRemoved then
			log('item removing attrs ', table.unpack(item.attributesRemoved))
			target:removeAttributes(item.attributesRemoved)
		end
	end
	
	if target.hp > 0 and takesLife then
		self:killUnit(target)
	end
	
	-- an item user implies used in battle, and these only work in battle
	if item.castsAsItem and user then	-- item.useInBattle needs to be set too, but it's implied by the cast (and always set)
		self:runSpellNamed(item.casts, target, user)
	end
end


function Calc:castSpellInBattle(targets, caster, spell)
	return self:castSpell(targets, caster, spell, false)
end

function Calc:castSpellInWorld(targets, caster, spell)
	return self:castSpell(targets, caster, spell, true)
end

-- TODO - maybe move spell mp subtract out of calc, as item subtract is outside as well
-- TODO while we're at it, move multiple item targets inside, as it is outside atm?
function Calc:castSpell(targets, caster, spell, inmenu)
	assert(targets)
	assert(spell)
	assert(caster)
	log('Calc:castSpell spell='..spell.name..' targets', table.unpack(table.mapi(targets, function(v) return v.sprite end)))
	
	local cost = caster:modifySpellCost(spell.cost)
	log('spell cost',cost)	
	if cost > 0 then
		-- i.e. drain mp before the spell goes off
		if caster.mp < cost then
			log("can't afford that spell... what were you thinking?")
			return
		end
		caster.mp = caster.mp - cost
	end
	
	for _,target in ipairs(targets) do
		log('testing target '..target.sprite)
		
		local hit
		if inmenu then
			hit = true
		else
			hit, dontshowmiss = self:attackHits(target, caster, nil, spell)
		end
		
		if not hit then
			if not dontshowmiss then
				self:miss(target)
			end
		else
			self:dealDamage(target, caster, nil, spell, #targets > 1)
		end
	end
end

-- weapon == nil means bare hands
function Calc:physAttackWithWeapon(defender, attacker, weapon, weaponField)
	if not self:attackHits(defender, attacker, weapon) then
		self:miss(defender)
		
		-- physical attack miss plays a sound
		-- but not, say, magic miss, so do sound here only
		attackSound:setBuffer(attackMissSoundBuffer)
		attackSound:play()
		return
	end

	if weapon and weapon.specialAction == 'wind' and math.random(2) == 2 then
		self:runSpellNamed('Wind Slash', defender, attacker)
		return
	end
	
	local hit = self:dealDamage(defender, attacker, weapon, nil, nil, weaponField)
	
	-- TODO pass this to the client and play the sound there (for multiplayer)
	if hit then
		attackSound:setBuffer(attackHitSoundBuffer)
	else
		attackSound:setBuffer(attackMissSoundBuffer)
	end
	attackSound:play()
	
	if weapon and weapon.casts and weapon.castsOnAttack and math.random(4) == 4 then
		self:runSpellNamed(weapon.casts, defender, attacker)
	end
	
	-- i think capture cuts out on magic? maybe? but either way
	if (weapon and weapon.specialAction == 'steal item') then
		log('todo - steal item')
	end
	
	return hit
end

local function anyInCommon(a,b)
	if not a then return false end
	if not b then return false end
	local c = {}
	for _,v in ipairs(a) do c[v] = true end		-- table.keys(a)
	for _,v in ipairs(b) do
		if c[v] then return true end
	end
	return false
end

function Calc:attackHits(defender, attacker, weapon, spell)
	local attackIsMagic = spell and not spell.physical
	
	local hitChance
	if attackIsMagic then
		hitChance = spell.hitChance
	else
		hitChance = attacker:stat'hitChance'
	end

	log('testing for dead...')
	-- can't target dead, unless we say so
	if defender.hp == 0 and not (spell and spell.targetDead) then return false, 'nomiss' end

	log('hits if level divides')
	if spell and spell.hitsIfLevelDivides then
		return defender.level % hitChance == 0
	end

	log('testing attributes')

	hitChance = defender:getAttributeMethodModifier{method='modifyHitChanceReceived', value=hitChance, attacker=attacker, weapon=weapon, spell=spell}
	if hitChance == true or hitChance == false then return hitChance end

	hitChance = attacker:getAttributeMethodModifier{method='modifyHitChanceDealt', value=hitChance, defender=defender, weapon=weapon, spell=spell}
	if hitChance == true or hitChance == false then return hitChance end
	
	log('testing mortal protection-from-death')
	if spell and spell.mortalAttack then
		if defender:stat'protectionFromDeath' then		-- technically this is immune-to-the-'dead'-attribute, but the game uses it as protection from mortal attacks
			return false
		end
	end
	
	log('testing always hit')
	if (weapon and weapon.alwaysHit) or (spell and spell.alwaysHit) then return true end
	
	if not (spell and spell.evadeByStamina) then
		
--[[ TODO backstab means only calc evade (and defense) based on accessories (no others nor base evade)
	... and sidestab means only equipment (no base evade)
		if not attackIsMagic then
			log('testing backstab')
			-- backstab
			local smallestAngleDiff = (attacker.angle - defender.angle) % (math.pi * 2)
			if smallestAngleDiff > math.pi then smallestAngleDiff = math.pi * 2 - smallestAngleDiff end
			if smallestAngleDiff < math.pi * .25 then return true end
		end
--]]

		-- TODO - for beads, nothing, for all else, half
		-- so half by default, then for beads double
		if not defender:stat'randomlyEvadesAttacks' then
			hitChance = math.floor(hitChance / 2)
		end

		hitChance = defender:getAttributeMethodModifier{method='modifyNonStaminaHitChanceReceived', value=hitChance, attacker=attacker, weapon=weapon, spell=spell}
		if hitChance == true or hitChance == false then return hitChance end		
	
		hitChance = attacker:getAttributeMethodModifier{method='modifyNonStaminaHitChanceDealt', value=hitChance, defender=defender, weapon=weapon, spell=spell}
		if hitChance == true or hitChance == false then return hitChance end
		
		log('testing atk max hitchance')
		if hitChance >= 255 then return true end
	end
	
	local evade
	if attackIsMagic then
		evade = defender:stat'magicEvade'
	else
		evade = defender:stat'physEvade'
	end
	
	local frac = math.clamp((255 - evade * 2) + 1, 1, 255)	
	log('testing atk hitChance '..hitChance..' * def evade '..evade..' frac '..frac)
	if hitChance * frac / 255 <= math.random(0,99) then return false end

	if spell and spell.evadeByStamina then
		log('testing evade by stamina')
		if not self:testStaminaHit(defender) then return false end
	end
	
	log('passed')
	return true
end


function Calc:testStaminaHit(defender)
	return defender:stat'stamina' < math.random(0,127)
end


--[[
args:
	defender
	attacker
	weapon				-- optional
	spell				-- optional
						-- if neither weapon nor spell then we're fighting with our hands
	multipleTargets		-- flag for halving damage if we are targetting multiple targets
	weaponField			-- for attacking weapon, where it is equipped.  only used for breaking-on-attack	

TODO
	
weapon.name == 'Hawk Eye' (?? what flag is set?)
50% chance and if target has float: then the multiplier used for backstab gets +4
otherwise just +1

weapon.name == 'Sniper' ??? flags?
... works like 'Hawk Eye' bonus above
--]]
function Calc:dealDamage(defender, attacker, weapon, spell, multipleTargets, weaponField)
	log('dealDamage weapon=',weapon and weapon.name,' spell=',spell and spell.name)

	local attackIsMagic = spell and not spell.physical
	
	-- TODO set this to 'true' when a player uses a weapon in battle as an item, thus casting its spell
	local spellFromUseAsItem = false

	local undefendable = (weapon and weapon.undefendable) or (spell and spell.undefendable)

	local healing = (weapon and weapon.specialAction == 'recover hp') or (spell and spell.cures)
	local affectsMP = (weapon and weapon.affectsMP) or (spell and spell.affectsMP)
	local drains = (weapon and weapon.drains) or (spell and spell.drains)

	local defenderUndead = defender.attributes:firstField('undead')
	if defenderUndead == nil then
		defenderUndead = defender:stat'undead'
	end
	
	if spell
	and spell.oppositeToUndead
	and defenderUndead
	then
		healing = not healing
	end
	
	local attackElements = (weapon and weapon.elementsDamage) or (spell and spell.elements)
	log('attack elements', table.unpack(attackElements or {}))

	local critical = false
	if not spell then
		critical = math.random(32) == 32
	end
	if weapon and weapon.usesMPForCritical then
		local cost = attacker:modifySpellCost(math.random(12,19))
		if attacker.mp >= cost then
			attacker.mp = attacker.mp - cost
			critical = true
		end
	end

	-- damage
	
	-- dice override

	local dmg = 0
	if weapon and weapon.specialAction == 'dice' then
		local function roll() return (math.random(0,15) % 6) + 1 end
		local rolls = {roll(), roll(), roll()}
		dmg = rolls[1] * rolls[2] * rolls[3]
		if weapon.hitChance == 3 then	-- fixed dice.  TODO - bake this into the db, rather than interpret it here
			dmg = dmg * roll() * attacker:stat'level' * 2
			if rolls[1] == rolls[2] and rolls[2] == rolls[3] then
				dmg = dmg * roll()
			end
		end
	else
	
		-- percentage-of-max damage override
	
		log('start',dmg)
		if (weapon and weapon.oneSixteenthOfMax) or (spell and spell.oneSixteenthOfMax) then
			local power
			if spell then power = spell.power end
			if weapon and not power then power = weapon.physPower or weapon.pointsGiven end
			if not power then power = 0 end

			local affectsField
			if not affectsMP then
				affectsField = 'hp'
			else
				affectsField = 'mp'
			end

			log('fraction',power/16)
			log('maximum',defender:stat(affectsField..'Max'))
			dmg = math.floor(defender:stat(affectsField..'Max') * power / 16)
			log('dmg',dmg)
		else
		
			-- magic power vs phys power

			if attackIsMagic then
				dmg = attacker:stat'magicPower'
				log('magic power',dmg)
				if attackerIsMonster then
					dmg = math.floor(dmg * 3 / 2)
					log('monster bonus',dmg)
				end
				dmg = spell.power * 4 + math.floor(attacker.level * dmg * spell.power / 32)
				log('spell power',spell.power)
				log('attacker level',attacker.level)
				log('dmg',dmg)
			else	-- physical
				local physPower = attacker:stat'physPower'
				
				if attackerIsMonster then
					dmg = physPower * 4 + math.random(56, 64)
				else
					dmg = physPower + math.min(attacker:stat'vigor' * 2, 255)
				end
				
				if attacker:stat'holdOneWeaponWithTwoHands' then
					dmg = dmg + math.floor(physPower * 3 / 4)
				end
				
				dmg = math.floor(attacker:stat'level' * attacker:stat'level' * dmg / 256)
				
				if not attackerIsMonster then dmg = math.floor(dmg * 3 / 2) + physPower end
				
				if attacker:stat'changeFightToXFight' then
					dmg = math.floor(dmg / 2)
				end
				if attacker:stat'holdTwoWeaponsAtOnce' then	-- and action is fight, and we're holding two weapons ...
					dmg = math.ceil(dmg * 3 / 4)
				end
				
				if weapon and weapon.specialAction == 'attack up for lower hp' then
					dmg = dmg + attacker:stat'hpMax' - attacker.hp
				end
			end
			
			-- modifiers
			
			if dmg > 0 and not spellFromUseAsItem then
			
				if multipleTargets
				and not (spell and spell.noPenaltyForMultiple)
				then
					dmg = math.floor(dmg / 2)
					log('multiple targets',dmg)
				end

				--[[
				if cmdIsFight
				and attackerInBackRow
				and not attacker:stat'sameDamageFromBackRow'
				then
					dmg = math.floor(dmg / 2)
					log('back row',dmg)
				end
				--]]
				
				if not undefendable then
					local baseDamage = dmg
					dmg = attacker:getAttributeMethodModifier{method='modifyDamageDealt', value=dmg, defender=defender, weapon=weapon, spell=spell, attackElements=attackElements}
					if critical then dmg = dmg + baseDamage end
					log('morphed / critical hit / berzerk',dmg)
				end
				
				dmg = math.floor(dmg * math.random(224, 255) / 256) + 1
				log('randomize',dmg)
				
				-- now for the defender ...
				
				if not undefendable then
					local defense
					if attackIsMagic then
						defense = defender:stat'magicDefense'
					else
						defense = defender:stat'physDefense'
					end
					
					dmg = math.floor(dmg * (255 - defense) / 256) + 1
					log('defense',dmg)
				end
			end
		end	-- where should percentage attacks cut out?
		
		if dmg > 0 then
			-- safe/shell used to go here
			-- everything from here down to where i'm doing attribute damage callbacks is scaling
			-- so order shouldn't matter
			
			if not undefendable and not spellFromUseAsItem then

				if not attackIsMagic and defenderIsDefending then dmg = math.floor(dmg / 2) end
				log('defending phys',dmg)
				if not attackIsMagic and defenderIsInBackRow then dmg = math.floor(dmg / 2) end
				log('back row',dmg)
				if defenderIsMorphed then dmg = math.floor(dmg / 2) end
				log('defender morphed',dmg)
			end
			
			if not healing and not (attackerIsMonster or defenderIsMonster) then dmg = math.floor(dmg / 2) end
			log('character hits character',dmg)
			
			if not attackIsMagic and not undefendable and not spellFromUseAsItem then
				local mult = 0
				
				if weapon and weapon.specialAction == 'double damage to humans' and defender.human then
					mult = mult + 2
				end
				
				-- backstab
				local smallestAngleDiff = (attacker.angle - defender.angle) % (math.pi * 2)
				if smallestAngleDiff > math.pi then smallestAngleDiff = math.pi * 2 - smallestAngleDiff end
				if smallestAngleDiff < math.pi * .25 then mult = 1 end

				dmg = dmg + math.floor(dmg / 2) * mult
				log('backstab',dmg)
			end
			
			-- petrify went here
			
			-- if defender has force field, which picks a random element, and it picked this element .. then damage = 0
			
			if attackElements then
				if anyInCommon(attackElements, defender:stat'elementsAbsorb') then healing = true end
				if anyInCommon(attackElements, defender:stat'elementsImmune') then dmg = 0 end
				if anyInCommon(attackElements, defender:stat'elementsHalf') then dmg = math.floor(dmg / 2) end
				if anyInCommon(attackElements, defender:stat'elementsWeak') then dmg = dmg * 2 end
				log('elemental',dmg)
			end
		end

		if weapon and weapon.specialAction == 'attack up for higher hp' then
			dmg = dmg * attacker:stat'level'
			local frac = (math.floor(attacker.hp / 256) + 1) / (math.floor(attacker:stat'hpMax' / 256) + 1)
			dmg = math.floor(dmg * frac / 64) + 1
		end
	
	end

	-- attributes affecting damage (petrify, freeze)
	-- spellFromUseAsItem should exclude safe/shell in this list (really?) but not other things like petrify

	dmg = defender:getAttributeMethodModifier{method='modifyDamageReceived', value=dmg, attacker=attacker, weapon=weapon, spell=spell, attackElements=attackElements}
	if not dmg then return end	-- if modifyDamageReceived explicitly returned 'false' then no more damage

	log('defender attributes:', table.unpack(table.mapi(defender.attributes, function(v) return v.name end)))
	log('after defender attributes: ',dmg)

	-- setting and removing attributes

	local damageAttributes = (spell and spell.attributes) or (weapon and weapon.attributes)
	log('setting attributes ', table.unpack(damageAttributes or {}))
	if damageAttributes then
		defender:setAttributes(damageAttributes)
	end
	
	local attributesRemoved = (spell and spell.attributesRemoved) or (weapon and weapon.attributesRemoved)
	log('removingn attributes ', table.unpack(attributesRemoved or {}))
	if attributesRemoved then
		defender:removeAttributes(attributesRemoved)
	end

	log('defender attributes:', table.unpack(table.mapi(defender.attributes, function(v) return v.name end)))
	
	-- taking life and killing things
	
	local takesLife = (spell and spell.takesLife)
	local givesLife = (spell and spell.givesLife)	-- TODO - what if a weapon has 'givesLife' ?
	
	if defenderUndead then
		takesLife = not takesLife
		givesLife = not givesLife
	end
	
	-- i wonder what would happen in ff6 if you have an xzone-kill weapon that removes the death attribute?
	-- would it kill or would it revive?
	if weapon and weapon.specialAction == 'xzone kill'
	and math.random(4) == 4
	then
		takesLife = true
	end

	if takesLife
	and self:testStaminaHit(defender)
	then
		self:killUnit(defender)
		return	--no damage
	end
	
	-- in the mirror case, (givesLife and not defenderUndead), we would simply heal for the amount of points
	-- which makes me think maybe doom should just be unblockable damage equal to 100% of max hp?
	-- and undead merely reverses ... damage... overall ... no.
	-- we'd also need a special flag for life-based damages, like potions, regen, doom, (poison?)
	if givesLife and defenderUndead then
		log('undead being healed')
		dmg = defender:stat'hpMax'
	end
	
	-- scimitar dice.  no opposite to undead, right?
	if weapon
	and weapon.specialAction == 'kill' 
	and math.random(4) == 4
	and self:testStaminaHit(defender)
	then
		self:killUnit(defender)
		return
	end
	
	-- finally, damage resolution

	local didHit
	if dmg > 0 then
		log('final:',dmg)

		-- upper bound by max hp/mp
		if drains then
			if not affectsMP then
				dmg = math.min(dmg, attacker:stat'hpMax' - attacker.hp)
			else
				dmg = math.min(dmg, attacker:stat'hpMax' - attacker.hp)
			end
		end


		if healing then dmg = -dmg end
		
		didHit = true
		self:adjustPoints(defender, dmg, affectsMP, givesLife)
		
		if drains then
			self:adjustPoints(attacker, -dmg, affectsMP)	-- attackers cant be dead, so dont worry about the 'givesLife' flag
		end
		
		if spell and spell.killsCaster then
			self:killUnit(attacker)
		end
	end
	
	-- and last, chance to break?
	-- no breaking if it doesn't have an associated equip field (like for Throw)
	if weapon and weapon.chanceToBreak and weaponField then
		if math.random(0, attacker.hp % 10) == 0 then
			log('breaking attack weapon')
			attacker:setEquip(weaponField, nil)
		end
	end
	
	return didHit
end

-- kill + reaper
function Calc:doomUnit(unit)
	-- TODO show the reaper ...
	self:killUnit(unit)
end

function Calc:killUnit(unit)
	unit.hp = 0
	self:unitDied(unit)
end


-- TODO - skip dead here?  and require all who use this to raise/kill who they are first?
-- that way poisons and regens who call this (or whoever else) wont have to explicitly test for dead
function Calc:adjustPoints(defender, dmg, affectsMP, givesLife)
	-- used for counter - flag for whether we took damage this turn
	-- note that, rather than flag attacks 'non-counter-able', i'm flagging all heals as non-counter-able
	-- this means absorbing elements prevents counter


	-- run it through a callback, let people mess with it:
	if defender.battle then
		local adjustPointsArgs = {
			defender = defender;
			dmg = dmg;
			affectsMP = affectsMP;
			givesLife = givesLife;
		}
		
		-- do any battle attribute callbacks onAdjustPoints
		local response
		for _,army in ipairs(defender.battle.armies) do
			for _,reactingUnit in ipairs(army.units) do
				response = reactingUnit:getAttributeMethodValue('adjustPointsResponse', reactingUnit, adjustPointsArgs)
				if response ~= nil then break end
			end
			if response ~= nil then break end
		end

		defender = adjustPointsArgs.defender
		dmg = adjustPointsArgs.dmg
		affectsMP = adjustPointsArgs.affectsMP
		givesLife = adjustPointsArgs.givesLife
	end
	
	-- and voila, continue on with regular
	
	if not givesLife then defender.tookDamage = true end

	if defender.hp == 0 and not givesLife then return end
	local color, heal, text
	if dmg < 0 then 
		heal = true
		text = tostring(-dmg)
	else
		text = tostring(dmg)
	end
	
	local field
	if not affectsMP then
		field = 'hp'
		if heal then
			color = {.5, 1, .5, 1}
		else
			color = {1, 1, 1, 1}
		end
	else
		field = 'mp'
		if heal then
			color = {.5, 1, 1, 1}
		else
			color = {1, .5, 1, 1}
		end
	end
	
	if defender.battle then
		defender.battle:addFloatingText(defender.pos, text, color)
		
		if not heal then

			-- this will get cleared after the coroutine finishes
			-- it'll prevent the unit from showing up dead before then
			local lastSeq = defender.seq
			local lastFrame = defender.frameIndex
			defender.seq = 'pain'
			defender.frameIndex = nil
			threads:add(function()
				-- or shake while you do that too or something?
				if defender.battle then	-- TODO - battle is going away by this point...
					defender.battle:runAnimation(defender, 'pain')
					defender.seq = lastSeq
					defender.frameIndex = lastFrame
				end
			end)
		end
	end
	
	defender[field] = math.clamp(defender[field] - dmg, 0, defender:stat(field..'Max'))
	
	if defender.hp == 0 then
		self:unitDied(defender)
	end
end

function Calc:unitDied(unit)

	attackSound:setBuffer(attackDeadSoundBuffer)
	attackSound:play()

	for _,attribute in ipairs(table(unit.attributes)) do
		if attribute.unitDied then
			if attribute:unitDied(unit) then break end
		end
	end
end

function Calc:miss(who)
	if who.battle then
		who.battle:addFloatingText(who.pos, 'Miss!', {1,1,1,1})
	end
end

calc = Calc()
