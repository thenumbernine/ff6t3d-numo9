-- battle-env stuff, runs on a separate script cmdset

local env = setmetatable({}, {__index=_G})
setfenv(1, env)

local gameState = require 'ff6.gamestate'
local eventEnv = require 'ff6.event-env'
local monsterBattleScriptEnv = require 'ff6.monster-battle-script-env'
local battleAnimEnv = require 'ff6.battleanim-env'

env.openDialog = ||do end
env.closeDialog = ||do end
env.dialogTop = |str|do
	eventEnv.dialog(str)
end

env.dialogBottom = |str|do
	eventEnv.dialog(str, {bottomOfScreen=true})
end

-- TODO call it with fenv ff6.battleanim-env

env.allCharsAnim = |...|do
	-- what to do with these...
	env.charsAnim = {...}
end

--[[
slot = 0-3
character = charStats entry

does this run immediately or wait until execAnim?
seems like execAnim() is after single charAnim, single monsterAnim, multiple charAnim's ...
--]]
env.charAnim = |slot, character, cb|do
	local client = gameState!.client
	-- TODO ...
	-- how many threads?
	-- what other ctx args?
	-- battle ... TODO I should use the ctx() of whatever monster-script is calling this ...
	local ent = client.army.battle.currentEnt
	if not ent then
		print("charAnim couldn't find ent")
		return
	end
	local target = ent
	local attacker = ent

	-- I can't setfenv battleAnimEnv
	-- I need to set it on the func and all calling funcs
	-- so I erally need to set it on the block of all funcs
	-- ...
	-- but I do need to either move *alll* incl lambdas into the battleAnim block
	-- ... or for lambdas, I need this call *in addition*
	setfenv(cb, battleAnimEnv)

	local BattleAnimEffect = require 'battleanimeffect'
	BattleAnimEffect{
		script = cb,
	}:run(
		false,	-- noScript
		1,		-- pal
		0,		-- layer
		client,
		ent,
		ent
	)
end

env.monsterAnim = |slot, monster, cb|
	env.charAnim(slot, monster, cb)

env.execAnim = ||do end

env.resetAnim = ||do end

env.runBattleAnim = |animIndex, attackerIndex, targetIndex|do
	local attacker = monsterBattleScriptEnv.getTargetIter(attackerIndex)()
		or gameState.client.army.currentEnt
	if not attacker then
		print('runBattleAnim -- attacker is nil')
		return
	end

	local target = monsterBattleScriptEnv.getTargetIter(targetIndex)()
		or attacker

	local battleAnim = require 'battleanims'[animIndex]
	if not battleAnim then return end
	battleAnim:run(
		gameState.client,
		attacker,
		target
		--isHit?
	)
end

-- one of these adds the character to the party mid-battle ...
-- flag 0x80 means remove from battle
env.addCharTarget = |charIndex|do
	local remove = 0 ~= 0x80 & charIndex
	charIndex &= 0x7f
print('addCharTarget', charIndex, remove)
	local client = gameState.client
	local ch = client.ents![1+charIndex]
	local battle = monsterBattleScriptEnv.ctx()!.battle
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
env.showCharMenu = |charIndex|do
end
-- BUT NOTICE TODO - this adds to battle-party, not necessarily map-party (right?)

-- its always at the end, so either gsub it to 'return' or just emit nothing
env.endScript = ||do end

return env
