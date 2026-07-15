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

-- there's 768 map flags, 1024 npc flags, total 1792 bits = 224 bytes
local mapFlagIndex = gameState.mapFlagIndex := {
	-- 1 is used for intro tritoch
	intro_locke = 3,
	intro_edgar = 4,

	LeteRiver_FirstBattle = 25,

	Narshe_BanonGuard = 31,
	Narshe_SecretEntrance = 32,
	Narshe_BanonElder = 33,

	FigaroCastle_SabinWandering = 72,
	-- 93 affects Narshe
	MagitekResearchLab_CraneBattle = 107,
	-- 118 affects Narshe, affects dialog incl Lone Wolf
	inWoR = 164,
	WoBFigaroCastleIsEast = 267,
	NarsheGuards1 = 296,
	NarsheGuards2 = 297,
	NarsheGuards3 = 298,
	-- 301 affects Narshe
	NarsheGuards4 = 304,
	somethingAboutSavePoints_307 = 307,

	charSwitchFlags = 416,		-- 16 flags, 416-431 - used in charSwitch() based on which characters are present
	charSwitch_terra = 416,
	charSwitch_locke = 417,
	charSwitch_cyan = 418,
	charSwitch_shadow = 419,
	charSwitch_edgar = 420,
	charSwitch_sabin = 421,
	charSwitch_celes = 422,
	charSwitch_strago = 423,
	charSwitch_relm = 424,
	charSwitch_setzer = 425,
	charSwitch_mog = 426,
	charSwitch_gau = 427,
	charSwitch_gogo = 428,
	charSwitch_umaro = 429,
	charSwitch_char15 = 430,
	charSwitch_char16 = 431,

	partyDir = 432,				-- 4 flags, 432-435
	partyDirUp = 432,
	partyDirRight = 433,
	partyDirDown = 434,
	partyDirLeft = 435,

	anyButtonPressed = 436,
	somethingAboutSavePoints_437 = 437,
	-- 438 = affects Narshe
	partyIsOnASavePoint = 447,
	disableSprintShoes = 449,
	songOverride = 460,

	rareItem = 464,				-- 28 flags, 464-491
	rareItem_pendant = 483,

	localControl = 496,			-- 16 flags, 496-511 = local control flags

	-- 559 affects Narshe
	-- 569 affects Narshe
	-- 570 affects Narshe
	-- 571 affects Narshe
	-- 572 affects Narshe
	-- 573 affects Narshe

	timer = 683,				-- 4 flags, 683-686
	timer1 = 683,
	timer2 = 684,
	timer3 = 685,
	timer4 = 686,

	charInitFlags = 736,		-- 16 flags, 736-751
	charInit_terra = 736,
	charInit_locke = 737,
	charInit_cyan = 738,
	charInit_shadow = 739,
	charInit_edgar = 740,
	charInit_sabin = 741,
	charInit_celes = 742,
	charInit_strago = 743,
	charInit_relm = 744,
	charInit_setzer = 745,
	charInit_mog = 746,
	charInit_gau = 747,
	charInit_gogo = 748,
	charInit_umaro = 749,
	charInit_char15 = 750,
	charInit_char16 = 751,

	charAvailFlags = 752,		-- 14 flags, 752-765
	charAvail_terra = 752,
	charAvail_locke = 753,
	charAvail_cyan = 754,
	charAvail_shadow = 755,
	charAvail_edgar = 756,
	charAvail_sabin = 757,
	charAvail_celes = 758,
	charAvail_strago = 759,
	charAvail_relm = 760,
	charAvail_setzer = 761,
	charAvail_mog = 762,
	charAvail_gau = 763,
	charAvail_gogo = 764,
	charAvail_umaro = 765,

	gotoNarsheAfterMagitekMarch = 766,
	atLeastOneSaveGame = 767,

	-- npc flags 0-1023 are map flags 768-1791
	-- in the NPC structure they are indexed 0-1023
	-- while in event script the "npc flags" are still offset by +768

	-- offset 0x90e <-> npc flags byte ofs 0x2e <-> npc flag #368-376 <-> map flags #1136 looks like it is the previous world map used

	-- everything8215 doesn't have 1127 assigned to a 10th soldier,
	-- but map20_touch9 does clear flags 1118 thru 1127
	-- hmm
	ImperialBase_Soldier1 = 1118,
	ImperialBase_Soldier2 = 1119,
	ImperialBase_Soldier3 = 1120,
	ImperialBase_Soldier4 = 1121,
	ImperialBase_Soldier5 = 1122,
	ImperialBase_Soldier6 = 1123,
	ImperialBase_Soldier7 = 1124,
	ImperialBase_Soldier8 = 1125,
	ImperialBase_Soldier9 = 1126,

	Narshe_ArvisHouse_ArvisBanon = 1538,
	Narshe_ArvisHouseInside_LockedBackDoor = 1542,
	Narshe_ArvisHouseOutside_LockedBackDoor = 1544,
	Narshe_GuardsAtFrontEntrance = 1578,
	WoB_Narshe_LoneWolf = 1599,
	Narshe_Cliffs_LoneWolfMog = 1600,
	Narshe_Cliffs_BlockedBridge = 1601,
	Narshe_GuyOutsideTutorialHouse = 1698,
	Narshe_EldersHouse_ArvisBanonElder = 1614,
	Narshe_ArvisHouse_LockedFrontDoor = 1672,
}

-- map flag getter
-- this is its own function because some flags double as vars, so I'll need to conditionally read/write their values
local mapFlagSet = gameState.mapFlagSet := |flagIndex, value|do
	-- 164 is 'inWoR'
	-- 416-431 are the 'charSwitch' options
	if flagIndex == mapFlagIndex.partyDirUp then
		gameState.client.army.leader.dirIndex = 1
	elseif flagIndex == mapFlagIndex.partyDirRight then
		gameState.client.army.leader.dirIndex = 0
	elseif flagIndex == mapFlagIndex.partyDirDown then
		gameState.client.army.leader.dirIndex = 3
	elseif flagIndex == mapFlagIndex.partyDirLeft then
		gameState.client.army.leader.dirIndex = 2
	else
		local k = flagIndex>>3
		local mask = 1<<(flagIndex&7)
		gameState.mapFlagBytes[k] ??= 0
		if value then
			gameState.mapFlagBytes[k] |= mask
		else
			gameState.mapFlagBytes[k] &= ~mask
		end
	end
end

local mapFlagGet = gameState.mapFlagGet := |flagIndex|do
	if flagIndex == mapFlagIndex.partyDirUp then
		return gameState.client.army.leader.dirIndex == 1
	elseif flagIndex == mapFlagIndex.partyDirRight then
		return gameState.client.army.leader.dirIndex == 0
	elseif flagIndex == mapFlagIndex.partyDirDown then
		return gameState.client.army.leader.dirIndex == 3
	elseif flagIndex == mapFlagIndex.partyDirLeft then
		return gameState.client.army.leader.dirIndex == 2
	elseif flagIndex == anyButtonPressed then
		return btnp'a' or btnp'b' or btnp'x' or btnp'y'
	else
		return 0 ~= 1 & ((gameState.mapFlagBytes[flagIndex>>3] ?? 0) >> (flagIndex&7))
	end
end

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
	local client = gameState.client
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

	client.stage = gameState.currentStage	-- client always use this stage, regardless of his army/ents

	client.view.destCenter:set(destPos)
	-- move all? current? any?
	-- hmm but don't set the entities positions? I guess? or do?
	local charPoss = characters:mapi(|ch| ch.standPos:clone())
	for i=1,3 do
		-- only move client armies to currentStage upon setMap
		client.armies[i]:moveToStage(gameState.currentStage, destPos)
	end
	-- move view army to stage too?
	client.armies[5]:moveToStage(gameState.currentStage, destPos)
	for i=1,16 do
		-- preserve characater positions?
		--characters[i]:setStandPos(charPoss[i]:unpack())
		-- or reset all to map start pos?
		characters[i]:setStandPos(destPos:unpack())
	end
	-- setup voxel flags, bg, etc
	client:refreshStage(gameState.currentStage)

-- [=[
--[[ only here after we have assigned currentStage should we run the start functions...
how come this is stalling things?
should it get its own thread?
I guess it needs to for the narshe npcs to walk around
--]]

--[=[
	local npcsHidden
	-- seems 'useStartEvent' needs all objs initialized as visible?
	-- does 'async' influence this?  start-events always initializes with objects visible?
	-- how come I think 'async' and 'useStartEvent' are two bits to a 4-state variable?
	if args.useStartEvent
	or args.entrance
	then
		npcsHidden = false
--	elseif args.async then
--		npcsHidden = true
	end

	if npcsHidden ~= nil then
		for i,n in ipairs(gameState.currentStage.npcs) do
			n.hidden = npcsHidden
			n.solid = true
			n.walkSpeed = getWalkSpeedFromFF6(2)
		end
		-- store in npcState as well?
		for _,n in ipairs(npcState) do
			n.hidden = npcsHidden
			n.solid = true
			n.walkSpeed = getWalkSpeedFromFF6(2)
		end
	end
--]=]

	if args.async then	-- always hide party for 'async' 6B
		for _,e in ipairs(client.army.ents) do
			e.hidden = true
			e.solid = false
		end
	elseif args.entrance then	-- always show party when walking through doors
		for _,e in ipairs(client.army.ents) do
			e.hidden = false
			e.solid = true
		end
	end

	if args.useStartEvent then
		local events = require 'ff6.events'
		events['map'..args.mapIndex..'_start']?()
	--[=[ if this isn't set then do I clear all entities? maybe?
	else
		-- I have a funny feeling that async==false coincides with "don't reset object status"
		-- ... or maybe with "init all objects to visible"
		-- but then stage 50, "got her", transition to map 250, no-async, no-event, still needs all npcs to start hidden...
		-- (there's always a chance that the "fade-in" flag is really a npc hidden flag...)
		if args.async then
			--[[ does party have default visible when start-event isn't used?
			-- event=false async=true from tritoch to arvis, hiding team will hide terra, but she needs to be visible
			-- is party always set to visible? on map change?
			-- or just unchanged?
			for _,ent in ipairs(client.army.ents) do
				ent.hidden = hidden
				ent.solid = not hidden
			end
			--]]
		end
	--]=]
	end
end

return gameState
