-- the event script glue layer and battle script glue layer have some overlaps...

-- holds game-state flags
local gameState = {}

local battleFlagToggle=|i|do
	gameState['battleFlags'..i] ~~= true
end
local battleFlagGet=|i|do
	if i == 64 then return true end	-- set to 'false' when you lose the battle
	return not not gameState['battleFlags'..i]
end
local battleFlagSet=|i,v|do
	gameState['battleFlags'..i] = not not v
end

-- in the game i wrote, there was no master ent list per client, just clients -> armies -> ents
-- so I'll store the master list here separately
-- 1-based because lua
-- holds 1-16 BattleEnt objects for your team characters
local characters = table()

return {
	gameState = gameState,
	battleFlagGet = battleFlagGet,
	battleFlagSet = battleFlagSet,
	battleFlagToggle = battleFlagToggle,
	characters = characters,
}
