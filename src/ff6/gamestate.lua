local range = require 'ext.range'
local vec3 = require 'vec.vec3'

-- the event script glue layer and battle script glue layer have some overlaps...
-- maybe I should rename this to src/ff6/common or util or env-common something...
-- maybe I shouldn't put all the functions in gameState?
-- or maybe I should give it a metatable for when I do load/save?

-- holds game-state flags
-- and gameState.currentStage
-- and gameState.client
local gameState = {}

-- keys 0 thru 36 for battle flags 0 thru 295
-- ff6.lua's SaveSlot 'battleVars' overlaps this starting at the 4th byte...
local battleFlagBytes = gameState.battleFlagBytes := {}

-- keys 0 thru 63 <-> flags 0 thru 511
local treasureFlagBytes = gameState.treasureFlagBytes := {}

-- keys 0 thru 223 <-> flags 0 thru 1791
-- first 0x60 are map flags, next 0x80 are npc flags
local mapFlagBytes = gameState.mapFlagBytes := {}

-- which of the parties is currently active
gameState.currentPartyIndex = 1

-- ... oof ...
-- my armies dont have empty slots
-- but ff6 does ...
-- gotta store that mapping separately as well...
local partyCharIndexes = gameState.partyCharIndexes := {
	{255, 255, 255, 255},	-- \
	{255, 255, 255, 255},	--  > paries 1-3
	{255, 255, 255, 255},	-- /
	range(0,15),			-- [4] = unassigned
}

--[[
in everything8215's ff6tool, battle-flags are called "local battle switch"
and they seem to be 0-295 = 36 bytes
0-31 are 'local' (reset each battle?)
32-71 are 'global' 0-39
72-87 are 'conditional' 40-55
88 = 'magic only' (fanatics tower)
89 = double morph duration
90 = permanent morph (phunbaba)
91-95 = more 'global' 59-63
96 = defeated in battle ('global' 64 ... so local, global, and conditionl have different base alignment...)
97 = "mmmagic?" scene
...
111 = global 79
112-127 = doom gaze HP
128-135 = cursed shield battle counter
136-191 = 'global' 104-159
192-199 = forcefield per element
200-207 = number of targets
208-215 = number of types of monsters
216-278 = 'local'
288-295 = 'monster flags' (like which of the 6 formation slots are used??)
--]]
local battleFlagGet = gameState.battleFlagGet := |flagIndex|do
	if flagIndex == 64 then return true end	-- set to 'false' when you lose the battle
	return 0 ~= 1 & ((battleFlagBytes[flagIndex>>3] ?? 0) >> (flagIndex&7))
end

local battleFlagSet = gameState.battleFlagSet := |flagIndex,value| do
	local k = flagIndex>>3
	local mask = 1<<(flagIndex&7)
	battleFlagBytes[k] ??= 0
	if value then
		battleFlagBytes[k] |= mask
	else
		battleFlagBytes[k] &= ~mask
	end
end

local battleFlagToggle = gameState.battleFlagToggle := |flagIndex|
	battleFlagSet(flagIndex, not battleFlagGet(flagIndex))

-- in the game i wrote, there was no master ent list per client, just clients -> armies -> ents
-- so I'll store the master list here separately
-- 1-based because lua
-- holds 1-16 BattleEnt objects for your team characters
local characters = gameState.characters := table()

-- tracking NPC state separate of NPCs between-maps, because I'm betting FF6 doesn't clear NPC state on map change...
-- maybe setMap just resets it?
local npcState = gameState.npcState := range(32):mapi(|| {})


-- same with gameState.view? make a temp obj?  cuz i'm lazy? hmm
-- same with gameState.dummyStage
-- defined in src/ff6/scene.lua's init

-- used in src/stages.lua's loadStage args.randomBattleIndex (which is generated-stage-specific)
-- still autogen-centric
local formationBattle = gameState.formationBattle := |formationIndex|do

	-- push hidden and solid
	local charPush = {}
	for i,ch in ipairs(characters) do
		charPush[i] = {
			hidden = ch.hidden,
			solid = ch.solid,
			standPos = ch.standPos:clone(),
		}
		ch.hidden = false
		ch.solid = true
	end
	-- just clear it from npc since we're already saving state outside the entites
	for i,n in ipairs(gameState.currentStage.npcs) do
		n.hidden = true
		n.solid = false
	end

	local Stage = require 'stage'
	local battle, monsterArmy = Stage.battleAgainstFormation(gameState.client, formationIndex)

	-- wait for battle to finish
	local join = require 'util'.join
	join(battle.updateThread)

	--[[ here or in battle.lua?
	if we lost then
		death animation
		reload / new game
	end
	--]]

	-- pop hidden and solid
	for i,ch in ipairs(characters) do
		local pop = charPush[i]
		ch.hidden = pop.hidden
		ch.solid = pop.solid
		ch:setStandPos(pop.standPos:unpack())
	end
	-- restore
	for i,n in ipairs(gameState.currentStage.npcs) do
		n.hidden = npcState[i].hidden
		n.solid = npcState[i].solid
	end
end

-- where 2 = normal and 3 = sprint shoes and 5 = obj-script-only
local getWalkSpeedFromFF6 = gameState.getWalkSpeedFromFF6 := |walkSpeed| 15 / 16 * (1 << walkSpeed)

-- game dirs: 0=up, 1=right, 2=down, 3=left
-- my dirs: 0=right, 1=up, 2=left, 3=down
gameState.getDirFromFF6 = |ff6dir| 3 & (1 - ff6dir)


gameState.objScriptThreads = table()	-- keys = 0-63 to correspond with object indexes

gameState.setMap = |args|do
print('setMap mapIndex='..tostring(args.mapIndex)..' useStartEvent='..tostring(args.useStartEvent)..' async='..tostring(args.async))
-- [[ if we're changing maps then kill all our obj scripts ... ? or not?
-- hmm but will setMap be called mid-obj-thread?
	local threads = require 'util'.threads
	for _,th in ipairs(gameState.objScriptThreads:values()) do
		threads:remove(th)
	end
	gameState.objScriptThreads = table()
--]]

	--{mapIndex=23, dir=2, pos={0x12, 0x19}, noFadeIn=true}
	local loadStage = require 'stages'.loadStage
	local stageIndexForName = require 'stages'.stageIndexForName
	gameState.currentStage = loadStage(stageIndexForName!["generated maps #"..math.floor(args!.mapIndex)])
	gameState.currentStage.onClientExitBorder = ||do end -- instead, there should be touch-triggers everywhere ...

	-- and move all previously createObj'd objs into it ...
	-- or just move the clients army into it?
	-- note there is a separate move-party-to-map command...
	local destPos = vec3(
		args.pos[1],
		gameState.currentStage.size.y-1-args.pos[2],
		0)
	gameState.view.army:moveToStage(gameState.currentStage, destPos)	-- necessary or nah?
	gameState.view:setStandPos(destPos:unpack())

	gameState.client.stage = gameState.currentStage	-- client always use this stage, regardless of his army/ents

	gameState.client.view.destCenter:set(destPos)
	-- move all? current? any?
	-- hmm but don't set the entities positions? I guess? or do?
	local charPoss = characters:mapi(|ch| ch.standPos:clone())
	for i=1,3 do
		-- only move client armies to currentStage upon setMap
		gameState.client.armies[i]:moveToStage(gameState.currentStage, destPos)
	end
	-- move view army to stage too?
	gameState.client.armies[5]:moveToStage(gameState.currentStage, destPos)
	for i=1,16 do
		-- preserve characater positions?
		--characters[i]:setStandPos(charPoss[i]:unpack())
		-- or reset all to map start pos?
		characters[i]:setStandPos(destPos:unpack())
	end
	-- setup voxel flags, bg, etc
	gameState.client:refreshStage(gameState.currentStage)

-- [=[
--[[ only here after we have assigned currentStage should we run the start functions...
how come this is stalling things?
should it get its own thread?
I guess it needs to for the narshe npcs to walk around
--]]
	if args.useStartEvent then
		for i,n in ipairs(gameState.currentStage.npcs) do
			n.hidden = false
			n.solid = true
			n.walkSpeed = getWalkSpeedFromFF6(2)
		end
		-- store in npcState as well?
		for _,n in ipairs(npcState) do
			n.hidden = false
			n.solid = true
			n.walkSpeed = getWalkSpeedFromFF6(2)
		end
		local events = require 'ff6.events'
		events['map'..args.mapIndex..'_start']?()
	-- if this isn't set then do I clear all entities? maybe?
	else
		-- I have a funny feeling that async==false coincides with "don't reset object status"
		-- ... or maybe with "init all objects to visible"
		local hidden = args?.async
		for i,n in ipairs(gameState.currentStage.npcs) do
			n.hidden = hidden
			n.solid = not hidden
			n.walkSpeed = getWalkSpeedFromFF6(2)
		end
		for _,n in ipairs(npcState) do
			n.hidden = hidden
			n.solid = not hidden
			n.walkSpeed = getWalkSpeedFromFF6(2)
		end
		-- does party have default visible when start-event isn't used?
		for _,ent in ipairs(client?.army?.ents or {}) do
			ent.hidden = false
			ent.solid = true
		end
	end
--]=]
end

return gameState
