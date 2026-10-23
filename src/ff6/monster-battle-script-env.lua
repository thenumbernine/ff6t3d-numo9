---------------------------------------------------------------
-- THE GENERATED SCRIPT'S BINDING LAYER                       --
----------------------------------------------------------------
-- this provides the functions that will go into the setfenv() of the generated 'monster-battle-script'
-- so I can do all the glue code in one place
-- and only add one extra line in the generated code
-- and not need to add namespace to every function call

-- I'm writing state vars to this as well
local env = setmetatable({}, {__index=_G})

setfenv(1, env)
-- now non-locals will be written to 'env'

local range = require 'ext.range'

-- extra trick to this, with 'act' and 'react' needing lots of state vars, and me not wanting to pass all them as a var each time ...
-- i'll do a per-thread lookup for context-objects here as well
-- and then run each act() and react() on a new thread, and prep it in advance
-- and make sure to clean it up when the thread is done
contextPerThread = {}
ctx=||contextPerThread![coroutine.running()]

local gameState = require 'ff6.gamestate'
battleFlagGet = gameState.battleFlagGet
battleFlagSet = gameState.battleFlagSet
battleVarGet = gameState.battleVarGet
battleVarSet = gameState.battleVarSet
battleVarInc = gameState.battleVarInc
battleVarDec = gameState.battleVarDec

local eventEnv = require 'ff6.event-env'
getObj = eventEnv.getObj


-- TODO
targetStatus = |desc| 0
targetIsValid = |target| false

-- 0-5 placeholder for targeting to do a lookup in the battle's monster's .formationPlace
enemyFormationSlot = range(0,5):mapi(|i| ({}, i)):setmetatable(nil)

-- 0-3 placeholder
characterFormationSlot = range(0,3):mapi(|i| ({}, i)):setmetatable(nil)

reallyAddGauToParty=||do
	local client = gameState.client
	local numChars = #client.army.ents:filteri(|e| e)
	if numChars >= 4 then return end	-- can't add

	local gau = client.ents[12]
	gau:moveToStage(client.army.leader.stage)
	gau.hidden = false
	gau.scriptDeleted = false

	--local armyIndex = client.armies:findi(client.army)
	--eventEnv.charSetParty(11, armyIndex)
	-- and this won't work
	-- because we're in-battle
	-- and to get friendlies to work in-battle i had to push/pop the army characters
	-- so I gotta add Gau to the pushed army list
	for i=1,#gameState.formationBattlePushArmy+1 do
		if not gameState.formationBattlePushArmy[i] then
			gameState.formationBattlePushArmy[i] = gau
			break
		end
	end
	-- in case it was first
	client.army.leader = client.army:getLeader()
	-- and this too
	gameState.formationBattlePushChar[12].hidden = false
	gameState.formationBattlePushChar[12].scriptDeleted= false

	GS.mapFlagSet(763, true, true)	-- charAvail_gau

	ctx().battle?:setGauLeapFlags()	-- TODO this should be written as `args.battle:setGauLeapFlags?()`
end

-- these are run by monster #370, which is Gau when he pops in from the Veldt
addGauToParty = ||do
print'addGauToParty'
	if ctx().call ~= 'react' then return end 	-- not called during react() <-> no targeted ents
	-- but this is called on Gau act, even after he says "I'm hungry"
	-- with no other condition
	-- so I think I still have to check here whether he was targeted with Dried Meat
	if not wasTargetedWithItem'Dried Meat' then return end

	reallyAddGauToParty()
	-- but don't end because there are a few more setFlags that should run in the ai script
end
endBattleAfterGauReturnsFromVeldt = ||do
	print'endBattleAfterGauReturnsFromVeldt'
	if ctx().call ~= 'act' then return end 	-- only allow call during act()
	-- assume we are operating on a Battle that has had its checkEndBattle overridden so ...
	reallyAddGauToParty()
	-- this has to end, because in the act(), there is no trailing commands or endBattle()
	endBattle()
end

--[[
args:
	exitEffect
	scrollBG
	battleIndex = next formationIndex to use
	restoreMonsters = idk, restore monsters HP?
--]]
changeBattle=|args|do
	print'changeBattle'
end

-- [[ battle-env stuff, runs on a separate script cmdset
local battleEventEnv = {}
do
	battleEventEnv.openDialog = ||do end
	battleEventEnv.closeDialog = ||do end
	battleEventEnv.dialogTop = |str|do
		eventEnv.dialog(str)
	end
	battleEventEnv.dialogBottom = |str|do
		eventEnv.dialog(str, {bottomOfScreen=true})
	end

	battleEventEnv.allCharsAnim = |...|do end

	-- slot = 0-3
	-- character = charStats entry
	-- addr = TODO yet *another* script to implement
	battleEventEnv.charAnim = |slot, character, addr|do end
	battleEventEnv.monsterAnim = |slot, monster, addr|do end

	battleEventEnv.attackAnim = |anim, attaacker, targets|do end

	battleEventEnv.resetAnim = ||do end
	battleEventEnv.execAnim = ||do end

	-- one of these adds the character to the party mid-battle ...
	-- flag 0x80 means remove from battle
	battleEventEnv.addCharTarget = |charIndex|do
		local remove = 0 ~= 0x80 & charIndex
		charIndex &= 0x7f
print('addCharTarget', charIndex, remove)
		local client = gameState.client
		local ch = client.ents![1+charIndex]
		local battle = ctx()!.battle
		if remove then
			battle:removeEnt(ch)
			ch.battle = nil
			ch.hidden = true
			ch.army?:removeEnt(ch)
		else
			local army = select(2, battle.armies:findi(nil, |army| army.client == client))
			assert(army, "tried to battleEvent addCharTarget when there's no client army in the battle...")
			local armyIndex = client.armies:findi(army)

			ch.hidden = false
			ch.scriptDeleted = false
			ch.battle = battle
			battle.ents:insert(ch)

			-- pick a stand-pos
			local validEnts = client.army.ents:filteri(|e| e)
			if #validEnts > 0 then
				local avg = validEnts:mapi(|e| e.standPos):sum() / #validEnts
				ch:setStandPos(avg:floor():unpack())
			end

			-- TODO needs its own party in battle
			-- but don't add to clients party because script does that
			-- so we need a temp friendly army...
			-- and we'll need to delete it after battle...
			-- but the ui is driven by client.army, one army at a time per battle...
			-- so I really should be adding to the client army and then restoring client army state at end of battle...
			client.army:addEnt(ch)
		end
	end

	-- flag 0x80 means hide from battle menu
	battleEventEnv.showCharMenu = |charIndex|do
	end
	-- BUT NOTICE TODO - this adds to battle-party, not necessarily map-party (right?)

	battleEventEnv.endScript = ||do
		-- its always at the end, so either gsub it to 'return' or just emit nothing
	end

	require 'ff6.battle-events'(battleEventEnv)
end
--]]

doBattleEvent=|eventIndex|do
print('doBattleEvent', eventIndex)
	local f = battleEventEnv['battleEvent'..eventIndex]
	if not f then
		print('!!! WARNING !!! doBattleEvent failed to find event '..tostring(eventIndex))
		return
	end
	f()
	-- TODO block until all dialogs are closed?
end

-- this is a hard quit of the battle, do not pass go etc
endBattle=||do
	ctx()!.battle!:endBattle()
end

wasHitByElement = |elementFlags|do
	print'TODO wasHitByElement'
end
wasHitWithElement = |something, elementFlags|do
	print'TODO wasHitWithElement'
end

anim = |a,b,c|do
	-- idk
end

-- TODO use this for the next doAttack...
-- notice Whelk, sets target to 'nothing' before 'Mega Volt' and it hits either all or one random party member...
local nextAttackTargets

-- spellIndex?
doAttack = |attackIndex|do
	local battle = ctx()!.battle
	local ent = ctx()!.currentEnt

	-- if a previous .acted / doAttack in this thread has already ran then block and wait until the next turn...
	-- so that two or more attacks in a row means what to do in two successive turns ... right?
	-- nah.  counter uses doAttack as well and we want that to run immediately.
	-- ... maybe it's that if you already acted then skip?
	-- or maybe since there's multiple doAttack's on Seigfried that we just always attack?
	-- same for counterattack.
	-- or maybe counterattacks have to wait for CT to fill?

	if not attackIndex then return end
	if attackIndex >= 254 then return end	-- Lagomorph and empty is nothing...
	local spells = require 'spells'
	local spell = spells[1+attackIndex]
	if not spell then
		print("!!! couldn't find spell "..attackIndex)
		return
	end

	-- if it's not startOnEnemy and it is cantChangeParty then target yourself...
	if spell.targeting.cantChangeParty
	and not spell.targeting.startOnEnemy
	then
		battle:castSpell(ent, ent.standPos, spell)
		ent.acted = true
		return
	end

	-- TODO battle:aiBehavior_moveToAndAttackTargets(getTargetIter(nextAttackTargets))

	local performSkill = |tile, enemy|do
		if attackIndex == 238 then	-- spell.name == 'Battle'
			local skills = require 'skills'
			battle:performSkill{
				ent = ent,
				skill = skills.Fight,
				tile = tile,
			}
		elseif attackIndex == 239 then	-- spell.name == 'Special'
			-- TODO elseif it's 239 <-> "Special" then ...
			--  use the ent's .specialAttack (and .specialAttackName)
			--  ff6.lua has a list of what the modifiers do
			local skills = require 'skills'
			battle:performSkill{
				ent = ent,
				skill = skills.Fight,
				tile = tile,
			}
		else
			if ctx()!.call == 'react' then
-- TODO what about spell targetting...
-- especially Escape / targets-self spells ...
				-- if it's a counter-attack then run immediatly
				battle:castSpellNow{
					caster = ent,
					spell = spell,
					tile = tile,			-- TODO only if in range
					--target = attacker,	-- TODO only if in range
				}
			else
				-- if it's an action then run after charge-time
				battle:castSpell(ent, tile, spell)
			end
		end
		ent.acted = true
	end

	-- if it's our turn then move-and-run
	-- otherwise just do a counterattack?
	-- only counterattack if our charge timer is full/done?
	if ctx()!.call == 'act' then
		battle:aiBehavior_moveAndRun(ent, performSkill)
	else
		-- counterattack?
		local attacker = ctx().attacker	-- optional for react() only
		-- will attacker always be there?
		if attacker then
			performSkill(attacker.standPos, attacker)
		end
	end
end

pickAttack=|...| do
print('pickAttack', ...)
	local ent = ctx()!.currentEnt
	-- maybe courtesy of Lobo's multiple pickAttack's
	-- maybe this only runs if we haven't acted?
	if ent.acted then return end
	doAttack(table{...}:pickRandom())
end

-- run one of the cmds?  menu-cmds?
cmd=|...|do
print('cmd', ...)
end

useItem=|...|do
print('useItem', ...)
	local itemName = table{...}:pickRandom()
	local items = require 'items'
	local item = items[itemName]
	if not item then
		print("!!! couldn't find item", itemName)
		return
	end

	-- below copied from doAttack.
	-- TODO really cut out the difference and make it a general function
	local battle = ctx()!.battle
	local ent = ctx()!.currentEnt

	local performSkill = |tile, enemy|do
		battle:userItemOnTile(ent, item, tile)
		ent.acted = true
	end

	-- and TODO allow this to target self/friendlies for items
	if ctx()!.call == 'act' then
		battle:aiBehavior_moveAndRun(ent, performSkill)
	else
		-- counterattack?
		local attacker = ctx().attacker	-- optional for react() only
		-- will attacker always be there?
		if attacker then
			performSkill(attacker.standPos, attacker)
		end
	end
end

local randomTarget=||do
	local battle = ctx()!.battle
	local ent = ctx()!.currentEnt

	local options = table()
	for _,army in ipairs(battle.armies) do
		if not ent.army:isFriends(army) then
			for _,oent in ipairs(army.ents) do
				if oent then options:insert(oent) end
			end
		end
	end
	return options:pickRandom()
end

randomTargetsLevelGt=|level| ((randomTarget()?.level or 0) > level)

setTargets=|...|do
	nextAttackTargets = table.pack(...)
end

setStatus=|e, statusFlags| eventEnv.setEntEffectFlagsInt(e, statusFlags)

-- never called by counterattack
passTurn=|...|do
	local battle = ctx()!.battle
	local ent = ctx()!.currentEnt
	-- wait until not act is clear...
	while ent.acted do
		coroutine.yield()
	end
	-- do nothing this turn.
	ent.acted = true
end

wasTargeted=|| not not ctx()!.targetedEnts:findi(ctx()!.currentEnt)

wasTargetedWithAction=|skillName|
	wasTargeted() and skillName == ctx().skillName
	-- and attacking-skill's name matches ...
	-- notice "action" is ff6 menu name...

--[[
... are 0-based spell-indexes
only used in ff6 script with:
	- 93 == Pummel
	- 16, 17 == Demi, Quartr
	- 14, 15 == Pearl, Flare
	- 208 = Tentacle
--]]
wasTargetedWithSpell=|...|do
	if not wasTargeted() then return end
	--if ctx().skillName ~= 'Spell' then return end	-- "Magic"? "X-Magic"?
	local spell = ctx().spell
	if not spell then return end
	local spells = require 'spells'
	return table{...}
		:mapi(|i| spells![1+i])
		:findi(spell)
end

wasTargetedWithItem=|itemName|
	wasTargeted()
	and ctx().skillName == 'Item'
	and itemName == ctx().item?.name

-- Ipooh only, which is Vargas' bear, as makeTargetable(48)
-- does this bring them back into the battle?
makeTargetable=|...|do end

-- formation 373 , kefka vs gestahl does this on 54, which is target 'self' ... hmm
makeUntargetable=|...|do end

-- dead? or counts-towards-loss?
-- cuz if it's a zombie it's not inactive but counts towards loss?
isDead=|ent|do
	-- idk that isDead/isAlive ever operates on string-placeholders...
	-- if so then maybe use getTargetIter ?
	assert.type(ent, 'table')
	for i=0,5 do
		if ent == enemyFormationSlot[i] then
			local army = ctx()!.currentEnt.army
			for _,oent in ipairs(army.ents) do
				if oent and oent.formationPlace == i then
					ent = oent
					goto done
				end
			end
print('!!! supposed to iter enemyFormationSlot['..i.."] but couldn't find it")
			return true -- not found .. is dead?
		end
	end
	for i=0,3 do
		if ent == characterFormationSlot[i] then
			for _,army in ipairs(battle.armies) do
				if army.affiliation == 'good' then
					if army.ents[1+j] then
						ent = army.ents[1+j]
						goto done
					end
				end
			end
			return true	-- not found is dead?
		end
	end
::done::
	local BattleEnt = require 'entity.battle'
	assert.is(ent, BattleEnt)
	--return ent.dead
	-- setVis(false) => RemovedFromBattle => 'true'
	return ent:countsTowardsLose()
end

-- TODO what about edge states like zombie, petrify, etc?
isAlive=|...| not isDead(...)

numPartyAlive=||do
	local numAlive = 0
	local battle = ctx()!.battle
	for _,army in ipairs(battle.armies) do
		if army.affiliation == 'good' then
			for _,ent in ipairs(army.ents) do
				if ent and not ent:countsTowardsLose() then
					numAlive += 1
				end
			end
		end
	end
	return numAlive
end

numEnemiesAlive=|| do
	local numAlive = 0
	local battle = ctx()!.battle
	for _,army in ipairs(battle.armies) do
		for _,ent in ipairs(army.ents) do
			if ent and not ent:countsTowardsLose() then
				numAlive += 1
			end
		end
	end
	return numAlive
end

battlePlaceAvailable = |i|do
end

onlyOneTypeOfEnemyAlive = ||do
end

playSound=||do end

-- ???
battleIndex = {}

-- do they all use the same number codes?
local getTargetIter=|...|do
	local args = table.pack(...)
	local battle = ctx()!.battle
	local ent = ctx()!.currentEnt
	local army = ent.army

	-- yield arg if you can
	local yieldArg=|arg|do
		local BattleEnt = require 'entity.battle'
		if BattleEnt:isa(arg) then
			coroutine.yield(arg)	-- namely 'self'
			return
		end
		if type(arg) == 'number' then
			-- TODO only if they are in the battle... hmmm....
			coroutine.yield(gameState.client.ents[1+arg])
			return
		end
		if arg == 'nothing' then
			-- noting ... ?
			-- however ...
			-- Whelk: setTargets'nothing' doAttack'Mega Volt'
			-- that will attack either one random character or all characters...
			return
		end
		if arg == 'attacker'
		or arg == 'targeting target' -- ??? same as attacker?
		then
			-- only assigned for counter-attacks ... hmmm
			if ctx().attacker then
				coroutine.yield(ctx().attacker)
			end
			return
		end

		-- check for enemyFormationSlot
		for j=0,5 do
			if arg == enemyFormationSlot[j] then
				local targetEnt = select(2, army.ents:findi(nil, |e| e.formationPlace == j))
				if targetEnt then
					coroutine.yield(targetEnt)
				else
print('!!! supposed to iter enemyFormationSlot['..j.."] but couldn't find it")
				end
				-- just do one
				return
			end
		end

		-- check for characterFormationSlot
		for j=0,3 do
			if arg == characterFormationSlot[j] then
				-- TODO select client army ent where the party index matches ... until then ...
				for _,army in ipairs(battle.armies) do
					if army.affiliation == 'good' then
						local targetEnt = army.ents[1+j]
						if targetEnt then
							coroutine.yield(targetEnt)
						end
						-- just do one
						return
					end
				end
print('!!! supposed to iter characterFormationSlot['..j.."] but couldn't find it")
				return
			end
		end

		-- if it's a remaining descriptor string
		local oents = table()
		for _,oarmy in ipairs(battle.armies) do
			if (
				-- enemy flag
				oarmy.affiliation ~= 'good' and (
					arg == 'all other enemies'
					or arg == 'all enemies'
					or arg == 'random other enemy'
					or arg == 'random enemy'
					or arg == 'all dead enemmies'
					or arg == 'random dead enemy'
					or arg == 'all enemies with reflect'
					or arg == 'random enemy with reflect'
				)
			) or (
				-- ally flag
				oarmy.affiliation == 'good' and (
					arg == 'all dead characters'
					or arg == 'random dead character'
					or arg == 'all characters with reflect'
					or arg == 'random character with reflect'
					or arg == 'all characters'
					or arg == 'random character'
				)
			) or (
				arg == 'all targets'
			)
			then
				for _,oent in ipairs(oarmy.ents) do
					-- dead flag
					if oent and (
						arg == 'all dead characters'
						or arg == 'random dead character'
						or arg == 'all dead enemies'
						or arg == 'random dead enemy'
					) == isDead(oent)
					then
						-- non-self flag:
						if (
							arg == 'all other enemies'
							or arg == 'random other enemy'
						) and oent == ent then
							-- skip
						else
							oents:insert(oent)
						end
					end
				end
			end
		end
		-- random flag
		if arg == 'random other enemy'
		or arg == 'random enemy'
		or arg == 'random dead character'
		or arg == 'random dead enemy'
		or arg == 'random character with reflect'
		or arg == 'random enemy with reflect'
		or arg == 'random character'
		then
			if #oents > 0 then
				coroutine.yield(oents:pickRandom())
			end
		else
			for _,oent in ipairs(oents) do
				coroutine.yield(oent)
			end
		end
	end

	return coroutine.wrap(||do
		for i=1,args.n do
			yieldArg(args[i])
		end
	end)
end

dialog=|text|do
	-- [[
	local battle = ctx()!.battle
	battle:tellAllClients(text, true)
	--]]
	--[[ freezing?
	eventEnv.dialog(text)
	--]]
end

--[[
args
.target = target
.visible = false for hide cmds, = true for show cmds
.anim = anim
.allowTargeting = true for hide-and-allow-targeting, false for the hide-and-disable-targeting cmd
.restoreHP = show-and-set-HP-to-max
.dontEndBattle = hide-but-dont-end-battle
--]]
setVis=|args|do
	local visible = args!.visible
	-- there's no case of setVis{visible=true, allowTargeting=...
	-- only of setVisible{visible=false, allowTargeting=...
	-- so I'll assume the default allowTargeting is true unless specified
	-- but then why ever have setVis{visible=false, allowTargeting=true} ?
	local allowTargeting = args.allowTargeting ?? true
print('setVis target=', args.targets, visible, allowTargeting)
	for targetEnt in getTargetIter(table.unpack(args!.targets)) do
print('setVis', visible, 'on', targetEnt)
		-- remove all from battle?
		-- instant win?
		-- TODO allowTargeting?
		-- what's an example of allowTargeting=true?
		-- Flan, for doing its 1..2..3..4 progression...
		-- SrBehemoth when it dies
		-- Chadarnook
		-- Larry (Moe Curly)
		-- often paired with a setVis true & restoreHP
		targetEnt.hidden = not visible
		if allowTargeting == false then
			targetEnt:setAttribute'RemovedFromBattle'
		else
			targetEnt:removeAttribute'RemovedFromBattle'
		end
print('setVis target attrs:', table.unpack(table.mapi(targetEnt.attributes, |v| v.name)))
	end
end

monsterTimer=|ent|
	time() - ent.monsterTimer

resetMonsterTimer=|ent|do
	local BattleEnt = require 'entity.battle'
	assert.is(ent, BattleEnt)
	ent.monsterTimer = time()
end

battleTimer=||
	time() - ctx()!.battle.battleTimer

resetBattleTimer=||do
	ctx()!.battle.battleTimer = time()
end

return env
