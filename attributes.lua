--[[
local class = require 'ext.class'
local table = require 'ext.table'
local assert = require 'ext.assert'
local math = require 'ext.math'	-- infinity, clamp
local gl = require 'gl'
local GLTex2D = require 'gl.tex2d'
local SpriteShader = require 'spriteshader'
local Attribute = require 'base.attribute'
local calc = require 'mod.ff6.calc'
local timer = require 'timer'
local createAll = require 'util'.createAll
local tileDist2D = require 'util'.tileDist2D
local drawText = require 'sprites'.drawText
local drawBillboard = require 'sprites'.drawBillboard
local drawSprite = require 'sprites'.drawSprite
--]]

Attribute = class()

function Attribute.__tostring()
	return '[Attribute:'..tostring(self.name)..']'
end

-- seems simple enough.  I don't see why this isn't the default
Attribute.__concat = string.concat

--[[
now each attribute will be a class object, prepped and ready for instanciation

upon a character getting an attribute
... first make sure they don't have it by looking in table.find(unit:getAttributes(), attribute.name)
mind you it will be case sensitive
... if it's not there then unit:setAttribute(...) will add it like so:
unit.attributes:insert( attribute() )
... if any callback names begin with 'modify', that means returning a non-number value will cause all successive attributes to be ignored from influencing the value
	their args have the following common fields:
		value = the current value being passed to the function
		baseValue = the original value passed to the function
		unit = the unit with the attribute



attribute fields:
unit.lua
	BattleEnt:setAttribute
		init					- ctor, called upon setAttribute
		priority				- determines order of evaluation among other attributes.  higher numbers go first.
	BattleEnt:stat
		modifyStat(self, args)			- modifies each stat that someone requests from the target unit
			args:
				unit = unit whose stat is being received
				value = current value being modified
				baseValue = original value being modified
				field = field name of the stat being modified
	BattleEnt:modifySpellCost
		modifySpellCost(self, args)	- modifies the mp cost of a spell.
			args:
				unit = unit casting the spell
				value = current cost being modified
				baseValue = original cost being modified
sprites.lua
	drawSprite
		drawSprite(fv)			- modify drawSprite variables.  return 'true' to prevent any other attributes from modifying them
		drawBillboard(fv)		- render the billboard.  return true to cancel all other renderings (including the default)
battle.lua
	unitCanUseAction
		canUseAction			- whether the specified action can be used
	Battle.entPerformAction
		performActionPreResponse(self, args)	- called before any unit casts a spell
			args:
				unit = reacting unit who has the attribute
				actingUnit = the unit that performed the action
				(the rest of the args are those passed to the action)
				battle = the battlestate
				tile = tile the action is being performed on
				action = action object being performed
				subaction = (optional) the name of the subaction
			return non-nil to stop all other attributes of the reacting unit from executing
			return 'cancel' to stop all other units from reacting, and to cancel the action as well
			TODO make an 'action stack' and just have cancelling reactions remove the running action from the stack.  that'd simplify reactions too?
		performActionPostResponse(self, args)	- called before any unit casts a spell
			args:
				unit = reacting unit who has the attribute
				actingUnit = the unit that performed the action
				(the rest of the args are those passed to the action)
				battle = the battlestate
				tile = tile the action is being performed on
				action = action object being performed
				subaction = (optional) the name of the subaction
			return non-nil to stop all other attributes of the reacting unit from executing
			return 'cancel' to stop all further post-action reactions
	Battle.states.running.update
		chooseRandomAction		- choose a random action on their turn (zombie, berzerk, confuse)
		modifySpeedScale		- modifies the unit's speed scale
		stopChargeTimer			- set to 'true' or 'false' to enable/disable timer
		battleTick				- callback on battle tick timer
		countsTowardsLose		- set to 'true'/'false' if this unit counts towards the party having/have not lost the battle.  by default this is determined by the unit's hp being equal to zero.
	Battle.stealFrom
		modifyStealRate(self, args)	- modifies the chance a unit has of stealing from another.  the chance value is 0-100, with 100 a success.  return 'true' as a second argument to prevent further modifications
			args:
				unit = unit whose steal rate is being queried
				value = current steal rate
				baseValue = original steal rate
calc.lua
	Calc:attackHits
		modifyHitChanceReceived(self, args)	- returns the new hit rate, or 'true' or 'false' if an attack hits/misses the unit with the ability
			args:
				unit = defender
				value = current hit rate
				baseValue = original hit rate
				attacker = unit attacking the defender
				weapon (optional) = weapon that attacker is attacking with
				spell (optional) = spell that attacker is attacking with
		modifyHitChanceDealt(self, args)
			args:
				unit = attacker
				value = current hit rate
				baseValue = original hit rate
				defender = unit that attaacker is attacking
				weapon (optional) = attacker's weapon
				spell (optional) = attacker's spell
		modifyNonStaminaHitChanceReceived(self, args)	- extra callback for non-stamina-based attacks
			args:
				unit = defender
				value = current hit rate
				baseValue = original hit rate
				attacker = unit attacking the defeneder
				weapon (optional) = attacker's weapon
				spell (optional) = attacker's spell
		modifyNonStaminaHitChanceDealt(self, args)
			args:
				unit = attacker
				value = current hit rate
				baseValue = original hit rate
				defender = unit we're attacking
				weapon (optional) = attacker's weapon
				spell (optional) = attacker's spell
	Calc:dealDamage
		undead					- this attribute does/doesn't make the unit undead
		modifyPhysDamagePreLevelScale(self, args)		- runs for phys attacks right after dmg is first calc'd and before it is scaled by level^2/256
			args:
				unit = attacker
				value = current damage dealt
				baseValue = original damage dealt
				defender = defender
		modifyDamageDealt(self, args)
			- runs when an attacker is attacking someone.
			- return 'true' as a second argument to prevent further modifications
			args:
				unit = attacker
				value = current damage dealt
				baseValue = original damage dealt
				defender = defender
				weapon (optional) = attacker's weapon
				spell (optional) = attacker's spell
				attackElements (optional) = attacker's attack's elements ... this can be derived from grabbing either the weapon or the spell's attack elements, so it may be redundant and may be removed
		modifyDamageReceived(self, args)	- runs when the defender is taking damage.  returns a new damage if it should be modified.  return 'false' to stop the infliction altogether.  return 'nil' or nothing to not modify damage.  return 'true' as a second argument to prevent further modifications.
			args:
				unit = defender
				value = current damage
				baseValue = original damage
				attacker = attacker
				weapon (optional) = attacker's weapon
				spell (optional) = attacker's spell
				attackElements (optional) = attacker's attack's element
	Calc:adjustPointsResponse - run on all units in a defender's battle when the defender gets hit
		adjustPointsResponse(self, unit, args)
			self: the attribute
			unit: the attribute's holder
			args:
				defender = the defender
				dmg = amount to subtract from hp
				affectsMP = set to 'true' to adjust mp instead of hp
				givesLife = set to 'true' to give points rather than take them

	Calc:unitDied
		unitDied(self, unit)	- runs when a unit dies
--]]


attributeClasses = table{
	{
		name='Dark';
		-- TODO modify palette
		modifyNonStaminaHitChanceReceived = function(self, args)
			-- technically: 1st 1/4, 2nd 3/4
			return math.floor(args.value * 3 / 8)
		end;
	},
	{
		name='Zombie';
		-- TODO modify palette
		canUseAction = function(self, action)
			if action ~= 'Fight' then return false end
		end;
		countsTowardsLose = true;
		chooseRandomAction = true;
		modifyNonStaminaHitChanceReceived = function(self, args)
			-- technically if any of Zombie, Confuse, Dark, Life3, and Slow
			-- (after Dark has already once halved the hitChance
			-- then subtract off a quarter from the hitchance's current value
			return args.value - math.floor(args.value / 4)
		end;
		undead = true;
		modifyDamageDealt = function(self, args)
			if math.random(16) == 16 then
				args.defender:setAttribute('Poison')
			end
			if math.random(16) == 16 then
				args.defender:setAttribute('Dark')
			end
		end;
	},
	{
		name='Poison';
		-- TODO modify palette
		init = function(self, unit)
			self.counter = 0
		end;
		stepInWorld = function(unit)
			calc:adjustPoints(unit, math.min(unit:stat'hpMax' / 32, unit.hp - 1) )
		end;
		battleTick = function(self, unit)
			if math.random(8) == 8 then
				local dmg = math.min(255, math.floor(unit:stat'hpMax' * unit:stat'stamina' / 1024) + 2)
				dmg = math.floor(dmg * math.random(224, 255) / 256)
				if not unitIsMonster then dmg = math.floor(dmg / 2) end
				calc:adjustPoints(unit, 2^self.counter * dmg )
				self.counter = math.min(self.counter + 1, 3)
			end
		end;
		modifyNonStaminaHitChanceReceived = function(self, args)
			return args.value + math.floor(args.value / 4)
		end;
	},
	{
		name='Clear';
		-- TODO modify palette
		modifyHitChanceReceived = function(self, args)
			if args.weapon or (args.spell and args.spell.physical) then return false end
			if args.spell and not args.spell.physical then return true end
		end;
		modifyDamageReceived = function(self, args)
			args.unit:removeAttribute(self)
		end;
	},
	{
		name='Imp';
		drawSprite = function(self, fv)
			fv.animName = 'Imp'
		end;
		canUseAction = function(self, action)
			if action ~= 'Fight'
			and action ~= 'Magic'
			and action ~= 'Item'
			then return false
			end
		end;
		canUseSpell = function(self, spell) return spell.name == 'Imp' end;
		modifyStat = function(self, args)
			-- TODO - same with physDefense?
			if args.field == 'physPower' then
				for _,eqiupField in ipairs(unit.equipFields) do
					local equip = args.unit[equipField]
					if equip and equip.name == 'Imp Halbred' then return end
				end
				return 1
			end
		end;

	},
	{
		name='Petrify';
		priority = 3;
		init = function(self, unit)
			self.seq = unit.seq
		end;
		drawSprite = function(self, fv)
			fv.seqName = self.seq
			return true		-- override all others
		end;
		stopChargeTimer = true;
		battleTick = function(self, unit)
			return true
		end;
		modifyNonStaminaHitChanceReceived = function(self, args)
			return true
		end;
		countsTowardsLose = true;
		-- originally occurs just before element influence
		-- atm its below, which causes it to miss out on double-to-weak-elements
		modifyDamageReceived = function(self, args)
			if args.value > 0 then return 1 end
		end;
	},
	{
		name = 'Condemned';
		init = function(self, unit)
			self.counter = 15
			-- math.max(79 - math.random(inflicter.level, 2 * inflicter.level - 1), 20)
		end;
		drawBillboard = function(self, fv)
			-- TODO draw countdown
		end;
		battleTick = function(self, unit)
			self.counter = self.counter - 1
			if self.counter <= 0 then
				unit:removeAttribute(self)
				calc:doomUnit(unit)
			end
		end;
	},
	{
		name='Image';
		drawBillboard = function(self, fv)
			-- TODO draw copies
		end;
		modifyNonStaminaHitChanceReceived = function(self, args)
			-- TODO - let hitchance-255 attacks hit.
			-- this is tested just below this callback ... but i don't want to add yet another
			if args.value < 255 then
				if args.weapon or (args.spell and args.spell.physical) then
					if math.random(4) == 4 then
						args.unit:removeAttribute(self)
					end
					return false
				end
			end
		end;
	},
	{
		name='Mute';
		drawBillboard = function(self, fv)
			-- TODO draw mute bubble
		end;
		canUseAction = function(self, action) if action == 'Magic' then return false end end;
	},
	{
		name='Berzerk';
		-- TODO shift palette
		modifyStat = function(self, args)
			if args.field == 'physPower' then return math.floor(args.value * 1.5) end
		end;
		canUseAction = function(self, action) if action ~= 'Fight' then return false end end;
		chooseRandomAction = true;
		modifyDamageDealt = function(self, args)
			if not args.spell or args.spell.physical then
				return args.value + math.floor(args.baseValue / 2)
			end
		end;
	},
	{
		name='Confuse';
		drawSprite = function(self, fv)
			local t = time()
			fv.dirIndex = math.floor(t % 4)
			if math.floor(t * 2) % 2 == 1 then
				fv.seqName = 'stand'
			else
				fv.seqName = 'handsup'
			end
		end;
		chooseRandomAction = true;
		modifyNonStaminaHitChanceReceived = function(self, args)
			return args.value - math.floor(args.value / 4)
		end;
		modifyDamageReceived = function(self, args)
			-- TODO this method was being called as if it were an error callback...
			args.unit:removeAttribute(self)
		end;
	},
	{
		name='Seizure';
		stepInWorld = function(unit)
			calc:adjustPoints(unit, math.min(unit:stat'hpMax' / 32, unit.hp - 1) )
		end;
		battleTick = function(self, unit)
			if math.random(4) == 4 then
				local dmg = math.min(255, math.floor(unit:stat'hpMax' * unit:stat'stamina' / 1024) + 2)
				dmg = math.floor(dmg * math.random(224, 255) / 256)
				if not unitIsMonster then dmg = math.floor(dmg / 2) end
				calc:adjustPoints(unit, dmg)
			end
		end;
		modifyNonStaminaHitChanceReceived = function(self, args)
			return args.value + math.floor(args.value / 4)
		end;
	},
	{
		name='Sleep';
		-- draw some zzzs
		init = function(self, unit)
			self.counter = 18
		end;
		drawBillboard = function(self, fv)
			drawText{
				pos = {fv.pos[1], fv.pos[2], fv.pos[3]};
				offset = {0, 1.6, 0};
				view = fv.view;
				text = 'zzz';
			}
		end;
		stopChargeTimer = true;
		battleTick = function(self, unit)
			self.counter = self.counter - 1
			if self.counter <= 0 then unit:removeAttribute(self) end
		end;
		modifyNonStaminaHitChanceReceived = function(self, args)
			return true
		end;
		modifyDamageReceived = function(self, args)
			args.unit:removeAttribute(self)
		end;
	},
	{
		name='Regen';
		battleTick = function(self, unit)
			if math.random(4) == 4 then
				local gain = math.min(math.floor(unit:stat'hpMax' * unit:stat'stamina' / 1024) + 2, 255)
				gain = math.floor(gain * math.random(224,255) / 256)
				calc:adjustPoints(unit, -gain)
			end
		end;
	},
	{
		name='Slow';
		hiliteColor={1,1,1};
		modifySpeedScale = function(self, args)
			return args.value / 2
		end;
		modifyNonStaminaHitChanceReceived = function(self, args)
			return args.value - math.floor(args.value / 4)
		end;
	},
	{
		name='Haste';
		hiliteColor={1,0,0};
		priority = 1;
		modifySpeedScale = function(self, args)
			return args.value + 30
		end;
		modifyNonStaminaHitChanceReceived = function(self, args)
			return args.value + math.floor(args.value / 4)
		end;
	},
	{
		name='Stop';
		hiliteColor={1,.5,.5};
		priority = 2;
		init = function(self, unit)
			self.counter = 18
		end;
		stopChargeTimer = true;
		battleTick = function(self, unit)
			self.counter = self.counter - 1
			if self.counter <= 0 then unit:removeAttribute(self) end
			return true	-- opt out early from resolving other attributes
		end;
		modifyNonStaminaHitChanceReceived = function(self, args)
			return true
		end;
	},
	{
		name = 'Safe';
		hiliteColor = {0,1,0};
		modifyDamageReceived = function(self, args)
			if args.weapon or (args.spell and args.spell.physical)
			and args.value > 0
			then
				return math.floor(args.value * 170 / 256) + 1
			end
		end;
	},
	{
		name = 'Shell';
		hiliteColor = {1,1,0};
		modifyDamageReceived = function(self, args)
			if not (args.weapon or (args.spell and args.spell.physical))
			and args.value > 0
			then
				return math.floor(args.value * 170 / 256) + 1
			end
		end;
	},
	{
		name='Reflect';
		hiliteColor={0,0,1};
		init = function(self, unit)
			self.counter = 26
		end;
		battleTick = function(self, unit)
			self.counter = self.counter - 1
			if self.counter <= 0 then unit:removeAttribute(self) end
		end;
	},
	{
		name='Freeze';
		-- TODO shift palette
		init = function(self, unit)
			self.counter = 34
		end;
		stopChargeTimer = true;
		battleTick = function(self, unit)
			self.counter = self.counter - 1
			if self.counter <= 0 then unit:removeAttribute(self) end
		end;
		modifyNonStaminaHitChanceReceived = function(self, args)
			return true
		end;
		modifyDamageReceived = function(self, args)
			if args.attackElements then
				if table.find(args.attackElements, 'fire') then
					args.unit:removeAttribute(self)
				end
			end
		end;
	},
	{
		name='Reraise';	--life3
		modifyNonStaminaHitChanceReceived = function(self, args)
			return args.value - math.floor(args.value / 4)
		end;
		unitDied = function(self, unit)
			unit.hp = math.floor(unit:stat'hpMax' / 16)
			unit:removeAttribute(self)
		end;
	},
	{
		name='Float';
		-- draw last ... so we can draw our z-offset'd sprite and opt out early.  but honestly,
		--  something might opt out early. what i need is a draw offset modifier ...
		-- likewise for image, we don't want two copies of the sprite ... we want two copies of whatever was rendered
		--	so to do that correctly, we'd have a sprite looping mechanism or separate function that could be called ...
		-- self-modifying code? =)
		priority = 10;	-- affects billboard offset before all
		-- draw() draw sprite with z+1 and a drop shadow end
		modifyHitChanceReceived = function(self, args)
			-- TODO - calc this before modifyHitChanceReceived() or modifyDamageReceived(), give them both (and this) access...
			local attackElements = (args.weapon and args.weapon.elementsDamage) or (args.spell and args.spell.elements)
			if attackElements and table.find(attackElements, 'earth') then
				return false
			end
		end;
	},
	{
		name='Charm';
		modifyDamageReceived = function(self, args)
			args.unit:removeAttribute(self)
		end;
	},


	-- action-specific attributes:

		-- active

	{
		name = 'Morph';
		drawSprite = function(self, fv)
			fv.animName = 'morphedTerra'	-- TODO use a shader instead
		end;
		modifyStat = function(self, args)
			if args.field == 'physPower'
			or args.field == 'magicPower'
			or args.field == 'physDefense'
			or args.field == 'magicDefense'
			then
				return math.floor(args.value * 1.5)
			end
		end;
	},
	{
		name = 'Jumping';
		drawBillboard = function(self, fv) return true end;
		modifyHitChanceReceived = function(self, args)
			return false
		end;
		modifyDamageDealt = function(self, args)
			return args.value + math.floor(args.value / 2)
		end;
		modifyDamageReceived = function(self, args)
			return false
		end;
	},
	{
		name = 'Runic';
		performActionPreResponse = function(self, args)
			local response
			local remove
			-- if the Runic'er is using a new action ...
			-- then let the new action go through, but remove the old Runic state
			if args.unit == args.actingUnit then
				remove = true
			else
				-- if the Runic'er intercepts a different unit's spell action ...
				-- then give it the MP's worth...
				-- remove the Runic state
				-- and cancel the spell
				if args.spell
				-- if l1 horz dist from the unit with runic to the spell's target tile
				-- ...is less than the runic horz range (2) plus the spell horz range (spell.range[1])
				-- ...(and the minus one is so spell.range[1]==1 corresponds to +0)
				and tileDist2D(args.unit.pos, args.tile) <= 2 + args.spell.range[1] - 1
				then
					calc:adjustPoints(args.unit, -args.spell.cost, true)
					response = 'cancel'
					remove = true
				end
			end
			if remove then
				args.unit:removeAttribute(self)
			end
			return response
		end;
	},

		-- passive actions

	{
		name = 'TwoSwords';
		modifyDamageDealt = function(self, args)
			if not args.spell then
				local equipHandCount = 0
				local equipHandFields = {'equipLHand', 'equipRHand'}
				for _,equipField in ipairs(equipHandFields) do
					if args.unit[equipField] then equipHandCount = equipHandCount + 1 end
				end
				if equipHandCount == #equipHandFields then
					return math.ceil(args.value * 3 / 4)
				end
			end
		end;
	},
	{
		name = 'SpellsCostHalf';
		modifySpellCost = function(self, args)
			return args.value - math.floor(args.value / 2);
		end;
	},
	{
		name = 'SpellsCostOne';
		modifySpellCost = function(self, args)
			if args.value > 1 then return 1 end
		end;
	},
	{
		name = 'RaiseStealRate';
		modifyStealRate = function(self, args)
			return args.value * 2
		end;
	},
	{
		name = 'RaiseMagicDamage';
		modifyDamageDealt = function(self, args)
			if args.spell and not args.spell.physical then
				return args.value + math.floor(args.baseValue / 4)
			end
		end;
	},
	{
		name = 'RaisePhysDamage';
		modifyDamageDealt = function(self, attacker, damage, baseDamage, defender)
			if not args.spell or args.spell.physical then
				return args.value + math.floor(args.baseValue / 4)
			end
		end;
	},
	{
		name = 'SniperSight';
		modifyNonStaminaHitChanceDealt = function(self, args)
			if not args.spell or args.spell.physical then return true end
		end;
	},
	{
		name = 'RaiseVigor';
		modifyStat = function(self, args)
			if args.field == 'vigor' then
				return math.floor(args.value * 1.5)
			end
		end;
	},
	{
		name = 'Counter';
		actOnHit = function(self, args)
			-- if we got dealt physical damage ...
			-- and we're standing next to the attacker ...
			if args.actingUnit.tookDamage
			and tileDist2D(args.unit.pos, args.actingUnit.pos) <= 1
			and (not args.spell or args.spell.physical)
			then
				args.battle:attackTile(args.unit, {pos=args.actingUnit.pos})
			end
		end;
	},
	{
		name = 'KnightRider';
		adjustPointsResponse = function(self, unit, args)
			-- if the action targets an ally that has low life
			-- then switch places with the target ...
			-- this means pulling the area from the action ... but that means recalculating the area too, right?
			-- I guess it is recalculated multiple times anyways, between client preview and server's action execution

			if args.defender.army == unit.army	-- TODO alliances between armies?
			and args.defender ~= unit
			and args.defender:stat'hp' < args.defender:stat'hpMax' / 8
			and tileDist2D(args.defender.pos, unit.pos) <= 1
			then
				-- split damage between sources, based on args.unit's brave
				local percent = math.clamp(unit.physPower / 255, 0, 1)
				local baseDmg = args.dmg
				args.dmg = math.floor(baseDmg * percent)
				local split = baseDmg - args.dmg
				calc:adjustPoints(
					unit,
					split,
					args.affectsMP,
					args.givesLife)
			end
		end;
	},

--[[
	23	charm bangle
			what is our random battle rate?		half
	24	moogle charm
			what is our random battle rate?		none
	25	sprint shoes
			what is our walking speed?			double
	26	tintinabar
			after a step is taken?
				heal character by stamina / 4
	27	atlas armlet
			what to do when you deal physical damage?	increase by 5/4
	28	earrings
			what to do when you deal magic damage?		increase by 5/4
		minerva - ups mag def?
		gale hairpin -	 raises pre-emptive attack rate
		fake mustache -  changes 'sketch' to 'control'
		beret -          raises sucess rate of 'sketch'
		coronet -        raises sucess rate of 'control'
		black belt -     randomally counterattacks
		beads -          randomally evades an enemy's attacks
		merit award -    allows heavy armor to be equipped
		true knight -    protects party members who are low on HP
		barrier ring -   casts 'shell' when HP is low
		mithril glove -  casts 'safe' when HP is low
		exp. egg -       doubles experience gained
		cat hood -       picks up all possible GP
		relic ring -     makes body cold
		protection from mortal blows
		runic
		same damage from back row
		swdtech
		randomally steals
		transforms at level up, grows as HP increases
		randomally dispatches an enemy
		double damage to humans
		absorbs damage as HP
		absorbs damage as MP
		uses MP for mortal blow
		whatever a hawk eye does ???
		dice - what dice do
		gains power as HP decreases
		randomally casts 'wind slash'
		heals person
		randomally dices up an enemy
		uses MP for mortal blow, may break
		uses MP for mortal blow
--]]
}:mapi(|desc| Attribute:subclass(desc))
	:setmetatable(nil)

for i,field in ipairs(BattleEnt.equipFields) do
	local attribute = Attribute:subclass{
		name = 'Disable '..field:sub(6),
		field = field:sub(6),
		duration = 12,
	}
	table.insert(attributeClasses, attribute)
end

for i=1,#elements do
	local element = elements[i]
	local attribute = Attribute:subclass{
		name = 'Half'..element,
		elementsHalf = {element},
		duration = 12,
	}
	table.insert(attributeClasses, attribute)
end

for _,attributeClass in ipairs(attributeClasses) do
	attributeClasses[attributeClass.name] = attributeClass
end
