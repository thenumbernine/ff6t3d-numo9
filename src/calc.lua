--[[
local Audio = require 'audio'
local AudioBuffer = require 'audio.buffer'
local AudioSource = require 'audio.source'
local threads = require 'threads'

-- TODO move to client
local attackHitSoundBuffer = AudioBuffer('sound/punch.wav')
local attackMissSoundBuffer = AudioBuffer('sound/swoosh.wav')
local attackDeadSoundBuffer = AudioBuffer('sound/wilhelm-scream.wav')
local attackSound = AudioSource()
--]]
local class = require 'ext.class'
local fork = require 'util'.fork
local colors = require 'util'.colors
local spells = require 'spells'
local Text = require 'entity.text'
local vec2 = require 'vec.vec2'

--singleton of damage calculations
local Calc = class()

Calc.runSpellNamed = |:,spellname, defender, attacker|do
	local spell = spells[spellname]
	if not spell then
		print('WARNING: failed to find spell named '..tostring(spellname))
	else
		-- TODO - re-run targeting and the works -- full on new spell here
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

-- TODO targeting - have it run before we get here, and pass us a list of units to operate on
-- user may be nil in the case of using an item in the menu
Calc.useItemOnUnit = |:,target, item, user|do
	assert(target)
	assert(item)

	-- TODO - unify stat with attributes, like it already is with equipment?
	local targetUndead = target:getAttributeField('undead')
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
print('Calc: item setting attrs ', table.unpack(item.attributes))
			target:setAttributes(item.attributes)
		end
		if item.attributesRemoved then
print('Calc: item removing attrs ', table.unpack(item.attributesRemoved))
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


-- TODO move multiple item targets inside, as it is outside atm?
Calc.castSpell = |:,target, caster, spell, inmenu, multiTargetHalfDamgae|do
	assert(target, 'castSpell missing target')
	assert(spell, 'castSpell missing spell')
	assert(caster, 'castSpell missing caster')
print('Calc:castSpell spell='..spell.name..' target='..(target.anim?.name or 'nil'))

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
		return false
	else
		self:dealDamage(target, caster, nil, spell, multiTargetHalfDamgae)
		return true
	end
end

-- weapon == nil means bare hands
Calc.physAttackWithWeapon = |:,defender, attacker, weapon, weaponField|do
	if not self:attackHits(defender, attacker, weapon) then
		self:miss(defender)

		-- physical attack miss plays a sound
		-- but not, say, magic miss, so do sound here only
		--attackSound:setBuffer(attackMissSoundBuffer)
		return
	end

	if weapon and weapon.specialAction == 'wind' and math.random(2) == 2 then
		self:runSpellNamed('Wind Slash', defender, attacker)
		return true
	end

	local hit = self:dealDamage(defender, attacker, weapon, nil, nil, weaponField)

	-- TODO pass this to the client and play the sound there (for multiplayer)
	if hit then
		--attackSound:setBuffer(attackHitSoundBuffer)
	else
		--attackSound:setBuffer(attackMissSoundBuffer)
	end

	if weapon and weapon.casts and weapon.castsOnAttack and math.random(4) == 4 then
		self:runSpellNamed(weapon.casts, defender, attacker)
	end

	-- i think capture cuts out on magic? maybe? but either way
	if (weapon and weapon.specialAction == 'steal item') then
print('Calc: todo - steal item')
	end

	return hit
end

local anyInCommon = |a,b|do
	if not a then return false end
	if not b then return false end
	local c = {}
	for _,v in ipairs(a) do c[v] = true end		-- table.keys(a)
	for _,v in ipairs(b) do
		if c[v] then return true end
	end
	return false
end

Calc.attackHits = |:,defender, attacker, weapon, spell|do
	local attackIsMagic = spell and not spell.physical

	local hitChance
	if attackIsMagic then
		hitChance = spell.hitChance or 0
	else
		hitChance = attacker:stat'hitChance'
	end

print('Calc: testing for dead...')
	-- can't target dead, unless we say so
	if defender.hp == 0 and not spell?.targetDead then return false, 'nomiss' end

print('Calc: hits if level divides')
	if spell?.hitsIfLevelDivides then
		return defender.level % hitChance == 0
	end

print('Calc: testing attributes')

	hitChance = defender:getAttributeMethodModifier{method='modifyHitChanceReceived', value=hitChance, attacker=attacker, weapon=weapon, spell=spell}
	if hitChance == true or hitChance == false then return hitChance end

	hitChance = attacker:getAttributeMethodModifier{method='modifyHitChanceDealt', value=hitChance, defender=defender, weapon=weapon, spell=spell}
	if hitChance == true or hitChance == false then return hitChance end

print('Calc: testing mortal protection-from-death')
	if spell?.mortalAttack then
		if defender:stat'protectionFromDeath' then		-- technically this is immune-to-the-'dead'-attribute, but the game uses it as protection from mortal attacks
			return false
		end
	end

print('Calc: testing always hit')
	if weapon?.alwaysHit or spell?.alwaysHit then return true end

	if not spell?.evadeByStamina then

--[[ TODO backstab means only calc evade (and defense) based on accessories (no others nor base evade)
	... and sidestab means only equipment (no base evade)
		if not attackIsMagic then
print('Calc: testing backstab')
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

print('Calc: testing atk max hitchance')
		if hitChance >= 255 then return true end
	end

	local evade
	if attackIsMagic then
		evade = defender:stat'magicEvade'
	else
		evade = defender:stat'physEvade'
	end

	local frac = math.clamp((255 - evade * 2) + 1, 1, 255)
print('Calc: testing atk hitChance '..hitChance..' * def evade '..evade..' frac '..frac)
	if hitChance * frac / 255 <= math.random(0,99) then return false end

	if spell?.evadeByStamina then
print('Calc: testing evade by stamina')
		if not self:testStaminaHit(defender) then return false end
	end

print('Calc: passed')
	return true
end


Calc.testStaminaHit = |:,defender|do
	return defender:stat'stamina' < math.random(0,127)
end


--[[
args:
	defender
	attacker
	weapon					-- optional
	spell					-- optional
							-- if neither weapon nor spell then we're fighting with our hands
	multiTargetHalfDamage	-- flag for halving damage if we are targeting multiple targets
	weaponField				-- for attacking weapon, where it is equipped.  only used for breaking-on-attack

TODO

weapon.name == 'Hawk Eye' (?? what flag is set?)
50% chance and if target has float: then the multiplier used for backstab gets +4
otherwise just +1

weapon.name == 'Sniper' ??? flags?
... works like 'Hawk Eye' bonus above
--]]
Calc.dealDamage = |:,defender, attacker, weapon, spell, multiTargetHalfDamage, weaponField|do
print('Calc: dealDamage weapon=',weapon and weapon.name,' spell=',spell and spell.name)

	local attackIsMagic = spell and not spell.physical

	-- TODO set this to 'true' when a client uses a weapon in battle as an item, thus casting its spell
	local spellFromUseAsItem = false

	-- "back row" for phys attack is gonna mean the phys attack is >1 tile away
	-- (but negate for throw/projectile ofc)
	-- (but I wonder if that correlates with the 'weapon.undefendable' flag?)
	local defenderIsInBackRow = vec2.distL1(defender.standPos, attacker.standPos) > 1

	local undefendable = (weapon and weapon.undefendable) or (spell and spell.undefendable)

	local healing = (weapon and weapon.specialAction == 'recover hp') or (spell and spell.cures)
	local affectsMP = (weapon and weapon.affectsMP) or (spell and spell.affectsMP)
	local drains = (weapon and weapon.drains) or (spell and spell.drains)

	local defenderUndead = defender:getAttributeField('undead')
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
print('Calc: attack elements', table.unpack(attackElements or {}))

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
		local roll = || 1 + (math.random(0,15) % 6)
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

print('Calc: start',dmg)
		if (weapon and weapon.oneSixteenthOfMax) or (spell and spell.oneSixteenthOfMax) then
			local power
			if spell then power = spell and spell.power or 0 end
			if weapon and not power then power = weapon.physPower or weapon.pointsGiven end
			if not power then power = 0 end

			local affectsField
			if not affectsMP then
				affectsField = 'hp'
			else
				affectsField = 'mp'
			end

print('Calc: fraction',power/16)
print('Calc: maximum',defender:stat(affectsField..'Max'))
			dmg = math.floor(defender:stat(affectsField..'Max') * power / 16)
print('Calc: dmg',dmg)
		else

			-- magic power vs phys power

			if attackIsMagic then
				dmg = attacker:stat'magicPower'
print('Calc: magic power',dmg)
				if attackerIsMonster then
					dmg = math.floor(dmg * 3 / 2)
print('Calc: monster bonus',dmg)
				end
				local spellPower = spell and spell.power or 0
				dmg = spellPower * 4 + math.floor(attacker.level * dmg * spellPower / 32)
print('Calc: spell power',spellPower)
print('Calc: attacker level',attacker.level)
print('Calc: dmg',dmg)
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

				if multiTargetHalfDamage
				and not (spell and spell.noPenaltyForMultiple)
				then
					dmg = math.floor(dmg / 2)
print('Calc: multiple targets', dmg)
				end

				--[[
				if cmdIsFight
				and attackerInBackRow
				and not attacker:stat'sameDamageFromBackRow'
				then
					dmg = math.floor(dmg / 2)
print('Calc: back row',dmg)
				end
				--]]

				if not undefendable then
					local baseDamage = dmg
					dmg = attacker:getAttributeMethodModifier{method='modifyDamageDealt', value=dmg, defender=defender, weapon=weapon, spell=spell, attackElements=attackElements}
					if critical then dmg = dmg + baseDamage end
print('Calc: morphed / critical hit / berzerk',dmg)
				end

				dmg = math.floor(dmg * math.random(224, 255) / 256) + 1
print('Calc: randomize',dmg)

				-- now for the defender ...

				if not undefendable then
					local defense
					if attackIsMagic then
						defense = defender:stat'magicDefense'
					else
						defense = defender:stat'physDefense'
					end

					dmg = math.floor(dmg * (255 - defense) / 256) + 1
print('Calc: defense',dmg)
				end
			end
		end	-- where should percentage attacks cut out?

		if dmg > 0 then
			-- safe/shell used to go here
			-- everything from here down to where i'm doing attribute damage callbacks is scaling
			-- so order shouldn't matter

			if not undefendable and not spellFromUseAsItem then

				if not attackIsMagic and defender.isDefending then dmg = math.floor(dmg / 2) end
print('Calc: defending phys',dmg)
				if not attackIsMagic and defenderIsInBackRow then dmg = math.floor(dmg / 2) end
print('Calc: back row',dmg)
				if defenderIsMorphed then dmg = math.floor(dmg / 2) end
print('Calc: defender morphed',dmg)
			end

			if not healing and not (attackerIsMonster or defenderIsMonster) then dmg = math.floor(dmg / 2) end
print('Calc: character hits character', dmg)

			if not attackIsMagic
			and not undefendable
			and not spellFromUseAsItem
			then
				local mult = 0

				if weapon and weapon.specialAction == 'double damage to humans' and defender.human then
					mult += 2
				end

				-- backstab
				local smallestDirIndexDiff = (attacker.dirIndex - defender.dirIndex) & 3
				if smallestDirIndexDiff == 0 then mult = 1 end

				dmg = dmg + math.floor(dmg / 2) * mult
print('Calc: backstab',dmg)
			end

			-- petrify went here

			-- if defender has force field, which picks a random element, and it picked this element .. then damage = 0

			if attackElements then
				if anyInCommon(attackElements, defender:stat'elementsAbsorb') then healing = true end
				if anyInCommon(attackElements, defender:stat'elementsImmune') then dmg = 0 end
				if anyInCommon(attackElements, defender:stat'elementsHalf') then dmg = math.floor(dmg / 2) end
				if anyInCommon(attackElements, defender:stat'elementsWeak') then dmg = dmg * 2 end
print('Calc: elemental',dmg)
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

print('Calc: defender attributes:', table.unpack(table.mapi(defender.attributes, |v| v.name)))
print('Calc: after defender attributes: ',dmg)

	-- setting and removing attributes

	local damageAttributes = (spell and spell.attributes) or (weapon and weapon.attributes)
print('Calc: setting attributes ', table.unpack(damageAttributes or {}))
	if damageAttributes then
		defender:setAttributes(damageAttributes)
	end

	if spell and spell.removesFromBattle then
		defender:setAttribute'RemovedFromBattle'
	end

	local attributesRemoved = (spell and spell.attributesRemoved) or (weapon and weapon.attributesRemoved)
print('Calc: removing attributes ', table.unpack(attributesRemoved or {}))
	if attributesRemoved then
		defender:removeAttributes(attributesRemoved)
	end

print('Calc: defender attributes:', table.unpack(table.mapi(defender.attributes, |v| v.name)))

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
print('Calc: undead being healed')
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
print('Calc: final:',dmg)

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
print('Calc: breaking attack weapon')
			attacker:setEquip(weaponField, nil)
		end
	end

	return didHit
end

-- kill + reaper
Calc.doomUnit = |:,ent|do
	-- TODO show the reaper ...
	self:killUnit(ent)
end

Calc.killUnit = |:,ent|do
	ent.hp = 0
	self:entDied(ent)
end


-- TODO - skip dead here?  and require all who use this to raise/kill who they are first?
-- that way poisons and regens who call this (or whoever else) wont have to explicitly test for dead
Calc.adjustPoints = |:,defender, dmg, affectsMP, givesLife|do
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
		for _,army in ipairs(defender.battle.armies) do
			for _,reactingEnt in ipairs(army.ents) do
				if reactingEnt then
					local response = reactingEnt:getAttributeMethodValue('adjustPointsResponse', reactingEnt, adjustPointsArgs)
					if response ~= nil then goto gotresponse end
				end
			end
		end
::gotresponse::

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
			color = colors.restoresHP
		else
			color = colors.damageHP
		end
	else
		field = 'mp'
		if heal then
			color = colors.restoresMP
		else
			color = colors.damageMP
		end
	end

	if defender.battle then
		Text{
			stage = defender.battle.stage,
			text = text,
			pos = defender.pos,
			color = color,
		}

		if not heal then

			-- this will get cleared after the coroutine finishes
			-- it'll prevent the ent from showing up dead before then
			local lastSeq = defender.seq
			local lastFrame = defender.frameIndex
			defender.seq = 'pain'
			defender.frameIndex = nil
			fork(||do
				-- or shake while you do that too or something?
				if defender.battle then	-- TODO - battle is going away by this point...
					defender:runAnim'pain'
					defender.seq = lastSeq
					defender.frameIndex = lastFrame
				end
			end)
		end
	end

	defender[field] = math.clamp(defender[field] - dmg, 0, defender:stat(field..'Max'))

	if defender.hp == 0 then
		self:entDied(defender)
	end
end

Calc.entDied = |:,ent|do
	ent:setDead(true)

	--attackSound:setBuffer(attackDeadSoundBuffer)

	for _,attribute in ipairs(table(ent.attributes)) do
		if attribute.entDied then
			if attribute:entDied(ent) then break end
		end
	end
end

Calc.miss = |:,who|do
	if who.battle then
		Text{
			stage = who.battle.stage,
			text = 'Miss!',
			pos = who.pos,
			color = colors.white,
		}
	end
end

local calc = Calc()

return calc
