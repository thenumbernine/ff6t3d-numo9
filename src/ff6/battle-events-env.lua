-- battle-env stuff, runs on a separate script cmdset

local env = setmetatable({}, {__index=_G})
setfenv(1, env)

local gameState = require 'ff6.gamestate'
local eventEnv = require 'ff6.event-env'
local monsterBattleScriptEnv = require 'ff6.monster-battle-script-env'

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
	env.charsAnim = {...}
end

-- slot = 0-3
-- character = charStats entry
-- TODO call it with fenv ff6.battleanim-env
env.charAnim = |slot, character, addr|do end
env.execAnim = ||do end

-- TODO call it with fenv ff6.battleanim-env
env.monsterAnim = |slot, monster, addr|do end

env.resetAnim = ||do end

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
