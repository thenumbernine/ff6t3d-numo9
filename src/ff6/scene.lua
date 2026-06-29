local range = require 'ext.range'
local vec3 = require 'vec.vec3'
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local dirForIndex = require 'util'.dirForIndex
local fork = require 'util'.fork
local sleep = require 'util'.sleep
local join = require 'util'.join
local threads = require 'util'.threads
local Player = require 'player'
local Entity = require 'entity'
local anims = require 'anims'
local loadStage = require 'stages'.loadStage
local stageIndexForName = require 'stages'.stageIndexForName
local BattleEnt = require 'battleent'
local Army = require 'army'
local Window = require 'window'
local charBaselineStats = require 'charstats'.charBaselineStats
local charNames = require 'charstats'.charNames	-- 1-based
local jobs = require 'jobs'


--[[
when integrating with save(), what to save ...
- current 16 character stats
- current map
- gameState's mapFlags
- view position? or nah?
- currentPartyIndex
- partyCharIndexes ... and maybe a mapping between them and the underlying entity system? or to the client.armies[i].ents[j] ?
- and then the underlying save-player-armies system
--]]

local client		-- welp the game was only ever one player at a time so ...
local currentStage

-- ok I'll stuff the generated functions here I guess

----------------------------------------------------------------
-- THE GENERATED SCRIPT'S BINDING LAYER                       --
----------------------------------------------------------------
-- here's where functions that the generated code calls to intermediate with my F.C."ROM"s stuff.

local gameState = require 'ff6.gamestate'.gameState
local battleFlagGet = require 'ff6.gamestate'.battleFlagGet
local characters = require 'ff6.gamestate'.characters

-- tracking NPC state separate of NPCs between-maps, because I'm betting FF6 doesn't clear NPC state on map change...
-- maybe setMap just resets it?
local npcState = range(32):mapi(|| {})

-- I think my current system keeps all ents in an army on the same stage so
-- so this is 1:1 with inactive characters while
charArmies = table()	-- global for console

-- same with view? make a temp obj?  cuz i'm lazy? hmm
local view

-- and here's where we hide characters while they are not being used
local dummyStage

local mapFlagIndex = {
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
local mapFlagSet = |flagIndex, value|do
	-- 164 is 'inWoR'
	-- 416-431 are the 'charSwitch' options
	if flagIndex == mapFlagIndex.partyDirUp then
		client.army.leader.dirIndex = 1
	elseif flagIndex == mapFlagIndex.partyDirRight then
		client.army.leader.dirIndex = 0
	elseif flagIndex == mapFlagIndex.partyDirDown then
		client.army.leader.dirIndex = 3
	elseif flagIndex == mapFlagIndex.partyDirLeft then
		client.army.leader.dirIndex = 2
	else
		gameState['mapFlags'..flagIndex] = value
	end
end

local mapFlagGet = |flagIndex|do
	if flagIndex == mapFlagIndex.partyDirUp then
		return client.army.leader.dirIndex == 1
	elseif flagIndex == mapFlagIndex.partyDirRight then
		return client.army.leader.dirIndex == 0
	elseif flagIndex == mapFlagIndex.partyDirDown then
		return client.army.leader.dirIndex == 3
	elseif flagIndex == mapFlagIndex.partyDirLeft then
		return client.army.leader.dirIndex == 2
	elseif flagIndex == anyButtonPressed then
		return btnp'a' or btnp'b' or btnp'x' or btnp'y'
	else
		return gameState['mapFlags'..flagIndex]
	end
end

-- call a callback associated with a character-index
--  based on whether that character's flag is set (flags 416-431)
-- this must be first-come first-serve because $0a0857 they do multiple charSwitch cmds for each chacter...
local charSwitch = |opts|do
	for _,opt in ipairs(opts) do
		local charIndex, cb = table.unpack(opt)
		assert.ge(charIndex, 0)
		assert.lt(charIndex, 16)	-- or do party indexes work?
		if mapFlagGet(mapFlagIndex.charSwitchFlags+charIndex) then
			return cb()
		end
	end
end

-- ... oof ...
-- my armies dont have empty slots
-- but ff6 does ...
-- gotta store that mapping separately as well...
partyCharIndexes = {
	[0] = range(16):mapi(function() return 0 end),
	{255, 255, 255, 255},
	{255, 255, 255, 255},
	{255, 255, 255, 255},
}
currentPartyIndex = 1

-- charIndex, partyIndex, slotIndex all 0-based
-- if slotIndex is nil then first slot is assigned
-- errors if the party is full
local party_moveCharTo = |charIndex, partyIndex, slotIndex|do
	if charIndex == 255 then return end
	local char = characters![1+charIndex]
	local charArmy = charArmies![1+charIndex]
	-- remove from all
	for i,p in pairs(partyCharIndexes) do
		for j=1,#p do
			if p[j] == charIndex then
				p[j] = 255
			end
		end
	end
	-- move the char ent to its individual army
	charArmy:addEnt(char)
	charArmy:moveToStage(dummyStage, char.standPos)
	-- add to party
	local p = partyCharIndexes![partyIndex]
	for _,j in ipairs(
		slotIndex
		and range(slotIndex+1, slotIndex+1)
		or range(1, #p)
	) do
		if p[j] == 255 then
			p[j] = charIndex
			-- set ent to party-army
			if partyIndex > 0 then
				-- TODO ... what positions?  char prev pos? party leader pos?
				char:moveToStage(currentStage, char.standPos)
				local partyArmy = client.armies![partyIndex]
				partyArmy:addEnt(char)
				partyArmy.leader = partyArmy.ents[1]
			end
			return
		end
	end
	error("failed to move char "..charIndex.." to party "..partyIndex)
end

--[[
objects:
0-15 = characters
	0-13 = game characters
	14 = vicks
	15 = wedge
16-47 = stage npcs
48 = view
49-52 = current party
--]]
local getObj = |objIndex| do
	if objIndex < 16 then
		local ch = characters[1+objIndex]
		if not ch then error("failed to find character "..objIndex) end
		return ch
	end
	if objIndex < 48 then
--print('getting NPCs', objIndex-16)
--print('currentStage has', #currentStage.npcs)
		local charIndex = 1 + objIndex - 16
		local ch = currentStage.npcs[charIndex]
		if not ch then error("failed to find obj "..objIndex.." == character "..charIndex) end
		return ch
	end
	if objIndex == 48 then
		-- hmm how to handle view-as-object stuff...
		if not view then error("how did you lose the view?") end
		return view
	end
	if objIndex < 53 then
--print('getting party')
--print('currentPartyIndex', currentPartyIndex)
--print('parties')
--print(getfenv(0).require'ext.tolua'(partyCharIndexes))
		local partyCharIndex = 1 + objIndex - 49
		local charIndex = partyCharIndexes[currentPartyIndex][partyCharIndex]
		if charIndex == 255 then
print("!!! getting empty party slot! obj "..objIndex.." partyCharIndex "..partyCharIndex.." charIndex "..charIndex)
			return
		end
		local ch = characters[1+charIndex]
		if ch == nil then error("failed to find obj "..objIndex.." partyCharIndex "..partyCharIndex.." charIndex "..charIndex) end
		return ch
	end
	error("got unknown objIndex "..tostring(objIndex))
end

local charResetStats = |charIndex, statsIndex|do
	local char = characters![1+charIndex]
	local stats = charBaselineStats![1+statsIndex]
	for k,v in pairs(stats) do
		-- TODO setters? for jobs?
		char[k] = v
	end

	-- is this the same as "initializing" the character?
	-- should I set mapFlagIndex.charInitFlags ?
	mapFlagSet(mapFlagIndex.charInitFlags+charIndex, true)
end

-- 1,2,3 = controllable parties
-- 0 = not in a party
-- ... wait does this do the same as partySetChars,
--  or is it separate?
local charSetParty = |charIndex, partyIndex|do
print('charSetParty', charIndex, partyIndex)
	party_moveCharTo(charIndex, partyIndex)
end

local giveGP = |gp|do
	-- is it "give gp" or is it "set gp" ?
	client.player.gold += gp
end

--local userControl
--local screenLocked
local refreshClientControl = ||do
	local value = not screenLocked
		--and userControl
	client.canTurnCamera = value
	client.canControlLeader = value
	client.view.manual = not value
end
local setUserControl = |value|do
	-- "true" means "can control" right?
	-- idk that this is what I think it is ...
	userControl = value
	--refreshClientControl()
end
local setScreenLocked = |value|do
-- "false" means "can control" right? no.
	-- "false" means "follows party" ... ?
	screenLocked = value
	--refreshClientControl()
end

local charEntGetIndex=|e|(
	 (characters:findi(e)
		or error("couldn't find army ent in characters...")
	)-1
)

local setCharSwitchFlags=|cond|do
	for i=0,15 do
		mapFlagSet(mapFlagIndex.charSwitchFlags+i, 0)
	end
	if cond == 0xde then
	--0xde = all characters in the current active party.
		for _,charIndex in ipairs(partyCharIndexes[currentPartyIndex]) do
			if charIndex ~= 255 then
				mapFlagSet(charIndex, true)
			end
		end
	elseif cond == 0xdf then
	--0xdf = all characters that are currently active objects.
		-- "current active objects"
		-- does that mean objects that have objScripts running and are characters?
		-- or does it mean objects that are characters that had 'createObject' called?
		error("not used and idk?")
	elseif cond == 0xe0 then
	--0xe0 = all initialied characters (name, properties, etc)
		for i=0,15 do
			mapFlagSet(mapFlagIndex.charSwitchFlags+i,
				mapFlagGet(mapFlagIndex.charInitFlags+i)
			)
		end
	elseif cond == 0xe1 then
	--0xe1 = all characters available in the party select screen
		for i=0,15 do
			mapFlagSet(mapFlagIndex.charSwitchFlags+i,
				mapFlagGet(mapFlagIndex.charAvailFlags+i)
			)
		end
	elseif cond == 0xe2 then
	--0xe2 = the topmost character in the party (/ leader)
		for _,charIndex in ipairs(partyCharIndexes[currentPartyIndex]) do
			if charIndex ~= 255 then
				mapFlagSet(charIndex, true)
				break
			end
		end
	elseif cond == 0xe3 then
	--0xe3 = all characters in all parties
		for i=1,3 do
			for _,charIndex in ipairs(partyCharIndexes[i]) do
				if charIndex ~= 255 then
					mapFlagSet(charIndex, true)
					break
				end
			end
		end
	elseif cond == 0xe4 then
	--0xe4 = "sets a switch for the current active party index"
	-- looks like 416-431 are referenced after
	-- and 708-719 are referenced after
	-- party #1-3 flag #0-3
		error("idk and not yet?")
	else
		error("setCharSwitchFlags unknown cond "..cond)
	end
end

--[[
this is different from charSetParty ...
what does it even do?

looks like charSetParty is called once and is permanent SRAM modification
while partySetChars is temporary for cutscenes
(and then after the script is done, restore the party)

but sometimes this is called with preceding/interspersed 255's,
meaning it looks like it is used for rearranging the party?
--]]
local partySetChars = |...|do
	partyCharacterIndexes = {...}
print('partySetChars', ...)
	--[[ first remove all in currentPartyIndex
	for i=1,4 do
		party_moveCharTo(partyCharIndexes[currentPartyIndex][i], 0)
	end
	-- then add the ones in the args to currentPartyIndex
	for i=1,4 do
		local charIndex = select(i, ...) or 255
		party_moveCharTo(charIndex, currentPartyIndex, i-1)
	end
	--]]
end

-- everything8215's docs say this should "give user control"
-- but this is called lots in the intro script while there isnt yet given control...
-- maybe it means "set the user-controlled party" ?
local partySetActive = |partyIndex|do
trace('partySetActive('..partyIndex..')')
	assert.ge(partyIndex, 1)
	assert.le(partyIndex, 3)
	-- what does partySetActive(0) mean?
	currentPartyIndex = partyIndex
	client.army = client.armies[currentPartyIndex]
end

--[[
since ff6 is assigning props to objs before 'creating' them,
 this function just moves them from the void stage to the active stage

but this is called before the stage is loaded
whereas in my game, stages need to be loaded before you put ents in them

so this function is just gonna flag objs as 'created' or not, idk what to do with that info
--]]
local createObj = |objIndex|do
	--local ent = getObj(objIndex)
	--ent.army:moveToStage(currentStage)
end

local objSetSprite = |objIndex, spriteIndex| do
	local obj = getObj(objIndex)
	if not obj then return end
	obj.anim = anims![1+spriteIndex]
end

local objAction = |objIndex, actionIndex, hflip| do
	local obj = getObj(objIndex)
	if not obj then return end
	obj.hflip = hflip
	--obj:runAction(actionIndex)
end

local objDisableAnimation = |objIndex|do
end

local objEnableAnimation = |objIndex|do
end

local objSetName = |objIndex, nameIndex|do
	local obj = getObj(objIndex)
	if not obj then return end
	obj.name = charNames![1+nameIndex]
end


-- map19_touch4 is a great example that obj setters for empty objects just do nothing
--  who knows maybe they set the state without the object present, and that means I'll have to start tracking the object state here even if there's no object...
local objSetVisible = |objIndex, visible|do
--print'objSetVisible'
--print('currentPartyIndex', currentPartyIndex)
--print('objIndex', objIndex, 'obj', getObj(objIndex))
	-- TODO lhs ?. that just skips the statement on fail
	--getObj(objIndex).hidden = not visible
	local hidden = not visible
	local obj = getObj(objIndex)
	if obj then
		obj.hidden = hidden
	end
	-- save npc state inter-maps as well
	if objIndex >= 16 and objIndex < 48 then
		npcState[objIndex-16+1].hidden = hidden
	end
end

local objSetSolid = |objIndex, solid|do
--print'objSetSolid'
--print('currentPartyIndex', currentPartyIndex)
--print('objIndex', objIndex, 'obj', getObj(objIndex))
	local obj = getObj(objIndex)
	if obj then
		obj.solid = solid
	end
	-- save npc state inter-maps as well
	if objIndex >= 16 and objIndex < 48 then
		npcState[objIndex-16+1].solid = solid
	end
end

local objSetPal = |objIndex, palIndex|do
--print'objSetPal'
--print('currentPartyIndex', currentPartyIndex)
--print('objIndex', objIndex, 'obj', getObj(objIndex))
	local obj = getObj(objIndex)
	if not obj then return end
	obj.palette = paletteBlobIndexForName!['Characters #1'] + (palIndex >> 4)
	obj.paletteOffset = (palIndex & 0xf) << 4
end

-- TODO convert the object-commands to objIndex for consistency

local objSetSpeed = |objIndex, walkSpeed|do
--print'objSetSpeed'
--print('currentPartyIndex', currentPartyIndex)
--print('objIndex', objIndex, 'obj', getObj(objIndex))
	local obj = getObj(objIndex)
	if not obj then return end
	obj.walkSpeed = walkSpeed
end

local objSetPos = |objIndex, x, y|do
--print'objSetPos'
--print('currentPartyIndex', currentPartyIndex)
--print('objIndex', objIndex, 'obj', getObj(objIndex))
	if not currentStage then
		print('need to y-flip this...')
	else
		y = currentStage.size.y - 1 - y
	end
	local obj = getObj(objIndex)
	if not obj then return end
	obj:setStandPos(x, y, 0)
end

local objScrollTo = |objIndex|do
	local obj = getObj(objIndex)
	if not obj then return end
	-- skip pathfinding:
	local l = math.max(1, math.ceil(math.sqrt(
		(obj.standPos.x - view.standPos.x)^2
		+ (obj.standPos.y - view.standPos.y)^2
	)))
	view:walkAlongPath(range(0, l):mapi(|i| do
		local f = i / l
		return vec3(
			view.standPos.x + (obj.standPos.x - view.standPos.x) * f,
			view.standPos.y + (obj.standPos.y - view.standPos.y) * f,
			0
		)
	end))
end

local objSetDir = |objIndex, ff6dir|do
	-- convert from theirs (clock hand) to mine (graph angle)
	local obj = getObj(objIndex)
	if not obj then return end
	obj.dirIndex = (1 - ff6dir) & 3
end

local objMove = |objIndex, ff6dir, dist| do
	objSetDir(objIndex, ff6dir)
	local obj = getObj(objIndex)
	if not obj then return end
	local v = dirForIndex[obj.dirIndex]
	--[[ skipping pathfinding so ...
	obj:walkTo((obj.standPos + v * dist):unpack())
	--]]
	-- [[
	obj:walkAlongPath(
		range(0,dist):mapi(
			|i| obj.standPos + v * i
		)
	)
	--]]
end

local diags = {
	[0] = vec3(1, 1, 0),	-- up 1 right 1
	vec3(1, -1, 0),			-- down 1 right 1
	vec3(-1, -1, 0),		-- down 1 left 1
	vec3(-1, 1, 0),			-- up 1 left 1
	vec3(1, 2, 0),			-- up 1 right 2
	vec3(2, 1, 0),			-- up 2 right 1
	vec3(2, -1, 0),			-- down 1 right 2
	vec3(1, -2, 0),			-- down 2 right 1
	vec3(-1, -2, 0),		-- down 2 left 1
	vec3(-2, -1, 0),		-- down 1 left 2
	vec3(-2, 1, 0),			-- up 1 left 2
	vec3(-1, 2, 0),			-- up 2 left 1
}
local objMoveDiag = |objIndex, moveCmd| do
	local obj = getObj(objIndex)
	if not obj then return end
	local delta = diags[moveCmd]
	--[[ doesn't handle diag so ...
	obj:walkTo((obj.standPos + delta):unpack())
	--]]
	-- [[
	obj:walkAlongPath(table{
		obj.standPos:clone(),
		obj.standPos + delta
	})
	--]]
end

local objJump = |objIndex|do
end

local objJumpHigh = |objIndex|do
end

local objScriptThreads = table()	-- keys = 0-63 to correspond with object indexes
local objScript = |args|do
	local objIndex = args!.objIndex
	local block = args.block
	local th = fork(args!.cb, objIndex)
	-- what if two are issued for the same object?
	-- do we block until the first is finished?
	local oldth = objScriptThreads[objIndex]
	if oldth and coroutine.status(oldth) == 'suspended' then
		threads:remove(oldth)
		print('!!! WARNING !!! objScript called when the object already had a script')
		print(traceback())
	end

	objScriptThreads[objIndex] = th
	if block then
		join(th)
		objScriptThreads[objIndex] = nil
	end
end
local objWaitFor = |objIndex| do
	join(objScriptThreads[objIndex])
	objScriptThreads[objIndex] = nil
end

local sortObjects = ||do end

-- in fact this function can be called from event-cmds and object-cmds, so TODO obj->objIndex
local objSetVehicle = |objIndex, vehicleIndex, showRider| do
	local obj = getObj(objIndex)
	if not obj then return end
	-- should this set magitech or should status flag 8 set magitech?
	if vehicleIndex == 2 then
		obj.magitech = true
	-- TODO other vehicles?
	else
		obj.magitech = nil
	end
	-- TODO showRider or not
end

local objIncHP=|objIndex, x|do
	local obj = getObj(objIndex)
	if not obj then return end
	if x == math.huge then
		obj.hp = obj:stat'hpMax'
	else
		obj.hp += x
	end
end

local objIncMP=|objIndex, x|do
	local obj = getObj(objIndex)
	if not obj then return end
	if x == math.huge then
		obj.mp = obj:stat'mpMax'
	else
		obj.mp += x
	end
end

-- character commands ... but are all character commands really object commands, that htey can be chars 0-15 and also objs 49-52 ?
-- TODO map flags to attributes and add/remove those.
local objSetStatus = |objIndex, statusFlags|do
	--getObj(objIndex).statusFlags |= statusFlags
	local obj = getObj(objIndex)
	if not obj then return end
	if 0 ~= statusFlags & 8 then
		-- wait is magitech status-8 or is it vehicle-2 ?
		-- or is it both?
		-- or is one the sprite and the other the battle command?
		obj.magitech = true
	end
end

local objRemoveStatus = |objIndex, statusFlags|do
	--getObj(objIndex).statusFlags &= ~statusFlags
	local obj = getObj(objIndex)
	if not obj then return end
	if 0 ~= statusFlags & 8 then
		obj.magitech = false
	end
end

local objToggleStatus = |objIndex, statusFlags|do
	--getObj(objIndex).statusFlags ~~= statusFlags
	local obj = getObj(objIndex)
	if 0 ~= statusFlags & 8 then
		obj.magitech = not obj.magitech
	end
end


local cutscene = ||do end
local loadGame = ||do end
local restoreGame = ||do end

local parentMapInfo
local setParentMap = |args|do parentMapInfo = args end

local setMap = |args|do
-- [[ if we're changing maps then kill all our obj scripts ... ? or not?
-- hmm but will setMap be called mid-obj-thread?
	for _,th in ipairs(objScriptThreads:values()) do
		threads:remove(th)
	end
	objScriptThreads = table()
--]]

	--{mapIndex=23, dir=2, pos={0x12, 0x19}, noFadeIn=true}
	currentStage = loadStage(stageIndexForName!["generated maps #"..math.floor(args!.mapIndex)])
	currentStage.onClientExitBorder = ||do end -- instead, there should be touch-triggers everywhere ...
print('setMap', args.mapIndex)

	-- and move all previously createObj'd objs into it ...
	-- or just move the clients army into it?
	-- note there is a separate move-party-to-map command...
	local destPos = vec3(
		args.pos[1],
		currentStage.size.y-1-args.pos[2],
		0)
	view.army:moveToStage(currentStage, destPos)	-- necessary or nah?

	client.stage = currentStage	-- client always use this stage, regardless of his army/ents

	client.view.destCenter:set(destPos)
	-- move all? current? any?
	-- hmm but don't set the entities positions? I guess? or do?
	local charPoss = characters:mapi(|ch| ch.standPos:clone())
	for i=1,3 do
		-- only move client armies to currentStage upon setMap
		client.armies[i]:moveToStage(currentStage, destPos)
	end
	for i=1,16 do
		-- preserve characater positions?
		--characters[i]:setStandPos(charPoss[i]:unpack())
		-- or reset all to map start pos?
		characters[i]:setStandPos(destPos:unpack())
	end
	-- setup voxel flags, bg, etc
	client:refreshStage(currentStage)

-- [[ only here after we have assigned currentStage should we run the start functions...
-- how come this is stalling things?
-- should it get its own thread?
-- I guess it needs to for the narshe npcs to walk around
	if args.useStartEvent then
		for i,n in ipairs(currentStage.npcs) do
			n.hidden = false
			n.solid = true
		end
		-- store in npcState as well?
		for _,n in ipairs(npcState) do
			n.hidden = false
			n.solid = true
		end
		_G['map'..args.mapIndex..'_start']?()
	-- if this isn't set then do I clear all entities? maybe?
	else
		for i,n in ipairs(currentStage.npcs) do
			n.hidden = true
			n.solid = false
		end
		for _,n in ipairs(npcState) do
			n.hidden = true
			n.solid = false
		end
	end
--]]
end

-- global for src/ff6/stage/*.lua Entrance->TouchTrigger (so I can fix the client.stage)
entranceSetMap = |getArgs, touchEnt, who|do
	-- only operate on human players
	local army = who.army
	if not army then return end
	local client = army.client
	if not client then return end

	local args = getArgs()
	setMap{
		mapIndex = args!.mapIndex,
		pos = args!.pos,	-- not flipped so setMap() can flip it
		dir = args!.dir,
	}
end

-- this is supposed to modify tiles, but meh
local setMapLayer = ||do end
local refreshMapLayerChanges = ||do end

local screenLocked 	-- ??? on = follow 'view', off = follow party ... ?
local playSong = |songIndex| do end
local playSound = |sfxIndex| do end
local spcInterrupt = ||do end
local fadeInSong = |args|do end	-- TODO
local fadeOutSong = |args|do end

local fadeThread	-- drawThreads
local fadeAmount = 1	--- start fully black
local fadeTo = |dt, fadeEnd|do
	if fadeThread then
		client.drawThreads:remove(fadeThread)
		fadeThread = nil
	end
	-- what's the default fade time?
	if not dt then
		fadeAmount = fadeEnd
		return
	end
	local startTime = time()
	local fadeStart = fadeAmount
	-- drawThreads are called right before clearing HD2DFlags and Lights:endFrame
	-- so go ahead and do that anyways?
	fadeThread = client:fork(|| do
		while true do
			local f = (time() - startTime) / dt
			fadeAmount = math.mix(fadeStart, fadeEnd, f)
			if f > 1 then return end
			yield()
		end
	end)
end
local fadeIn = |dt| fadeTo(dt, 0)
local fadeOut = |dt| fadeTo(dt, 1)

local waitForFade = ||do
	if fadeThread then join(fadeThread) end
	fadeThread = nil
end

local shakeScreen = |arg|do
	-- is arg the duration?
end

local flashAmount = 0		-- 0 to 1
local flashColorIndex = 0	-- colorIndex ... but which palette?
local flashScreenColor = |colorIndex|do
	flashColorIndex = colorIndex
	local dt = 1
	local startTime = time()
	local endTime = startTime + dt
	client:fork(||do
		local frac
		repeat
			frac = math.clamp((time() - startTime) / dt, 0, 1)
			flashAmount = .5 - .5 * math.cos(frac * 2 * math.pi)	-- 0 -> 1 -> 0
			yield()
		until frac == 1
		flashAmount = 0
	end)
end

local timers = range(4):mapi(|| {})

--[[
args:
.cb .flags .duration
flags is 4 bits, so each flag for each timer?
--]]
local startTimer=|args|do
	local flags = args!.flags	-- always has flags, right?
	local duration = args!.duration
	for i=0,3 do
		if 0 ~= bit.band(1, bit.rshift(flags, i)) then
			local t = timers[1+i]
			t.duration = duration
			t.startTime = time()
			t.endTime = t.startTime + duration
			t.cb = cb
		end
	end
end

-- 0-3
local stopTimer=|timerIndex|do
	timers[1+timerIndex] = {}
end

local promptIndex
local dialog
dialog = |text, args| do
	--[[
	TODO probably best to turn this function into a parser...
	- parse control codes
	- parse unicode -> convert to whatever font i'm using
	- properly handle win / threads / async / keypresses
	--]]
	-- wait does 'async' mean don't close the window until the [END] command?

	-- replace [TAB]
	text = text:gsub('%[TAB (%d+)%]', |i| ((' '):rep((tonumber(i)))))

	-- clip to [END]
	text = text:match'^(.*)%[END%]' or text

	-- handle SLEEP's in client.lua and don't close the window until the sleep is done
	-- does [SLEEP][KEYPRESS] mean that the user can interrupt the sleep with a keypress?
	local i,j = text:find'%[SLEEP (%d+)%]'
	if i then
		local before = text:sub(1, i-1)
		local frames = assert(tonumber(assert(text:sub(i,j):match'^%[SLEEP (%d+)%]$')))
		local after = text:sub(j+1)

		-- assuming it is async ... ? or nah?
		assert(args?.async, "expected args.async")
		local win, th = dialog(before, args)

		sleep(frames/60)
		win:close()
		join(th)

		args = table.union({}, args, {async=false})
		dialog(after, args)
		return
	end

	-- handle [CLEAR]
	if text:find'%[CLEAR%]' then
		local parts = string.split(text, '%[CLEAR%]')
		for _,part in ipairs(parts) do
			part = part:match'^\n*(.-)$'	-- remove \n after [CLEAR].  is one always there?
			dialog(part, args)
		end
		return
	end

	-- handle [PROMPT]
	if text:find'%[PROMPT%]' then
		local parts = string.split(text, '%[PROMPT%]')
		args = table.union({}, args, {canCancel=false})
		local _, k = client:prompt(parts:sub(2), parts[1], args)
print('got promptIndex', promptIndex)
		promptIndex = k
		return
	end

	-- regular dialog
	-- if it's async then we are gonna wanna run it on another thread tho right?
	if args?.async then
		local th = fork(||do
			local win = client:dialog(text, args)
			while not win.closed do
				yield()
			end
		end)
		local _, win = coroutine.resume(th)
		assert(win, "expected win")	-- it has to run to the first yield, right?
		return win, th
	else
		client:dialog(text, args)
	end
end

local callForDialogResult = |...|do
	-- TODO
	-- if dialog() got a [PROMPT] then we gotta break it into a prompt()
	-- and store its result
	-- and call according to this ...
	assert.type(promptIndex, 'number')
	local choice = select(promptIndex, ...)
	assert.type(choice, 'function')
	-- can you have multiple callForDialogResult's after a dialog-PROMPT?
	choice()
end

-- global for stageargs to call
scriptStopUserControl=||do
	-- on start thread
	client.canTurnCamera = false
	client.canControlLeader = false
	client.view.manual = true
	for _,ent in ipairs(characters) do
		-- reset walk speed ...
		ent.walkSpeed = 7
		-- reset all our animations before entering into script
		ent.seq = nil
	end
	client.armies[currentPartyIndex].client = nil	-- don't do auto-follow or touch-triggers
end

scriptStartUserControl=||do
	-- do we always regain party control after the event script ends?
	client.canTurnCamera = true
	client.canControlLeader = true
	--- have view follow party
	client.view.manual = false
	for _,ent in ipairs(characters) do
		-- reset walk speed ...
		ent.walkSpeed = 7
		-- reset all our animations before entering into script
		ent.seq = nil
	end
	-- set the current army to the client's armies so that the touch-triggers register (TODO such a mess...)
	client.armies[currentPartyIndex].client = client
end

-- I should put this somewhere else I bet ...
-- TODO maybe a whole folder for the ff6 stuff?


-- global for src/stages.lua's loadStage args.randomBattleIndex (which is generated-stage-specific)
-- still autogen-centric
formationBattle=|formationIndex|do
	local Stage = require 'stage'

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
	for i,n in ipairs(currentStage.npcs) do
		n.hidden = true
		n.solid = false
	end

	local battle, monsterArmy = Stage.battleAgainstFormation(client, formationIndex)

	-- wait for battle to finish
	join(battle.updateThread)

	-- remove monsters
	for _,ent in ipairs(monsterArmy.ents) do
		ent:delete()
	end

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
	for i,n in ipairs(currentStage.npcs) do
		n.hidden = npcState[i].hidden
		n.solid = npcState[i].solid
	end
end

-- TODO rename to 'eventBattle'
-- only 'args.eventBattleOptionsIndex' used for eventBattleOptions getting formationIndex  
-- maybe I should call this 'eventBattle' ?
local battle = |args|do
	scriptStartUserControl()	-- regain control for battle

	local eventBattleOptions = require 'monsterstats'.eventBattleOptions
	formationBattle(table.pickRandom(eventBattleOptions![args!.eventBattleOptionsIndex]))

	scriptStopUserControl()	-- back you go
end


----------------------------------------------------------------
-- THE GENERATED GAME SCRIPT                                  --
----------------------------------------------------------------

---------------- Generic ----------------

--[[
sets the for-chracacter-flags 416-419
based on the party-direction flags 432-435

This means a subsequent charSwitch() indexes imply...
	0 = up
	1 = right
	2 = down
	3 = left
...instead of the typcial TERRA->UMARO
--]]
--_0aca64:
SetCharFlagForDir=||do
	for i=0,3 do
		mapFlagSet(mapFlagIndex.charSwitchFlags+i, mapFlagGet(mapFlagIndex.partyDir+i))
	end
end

-- "this is a classroom for beginners" calls this ...
-- and celes "grandad you have to eat"
-- and edgar "get ready" "yes sir"
--_0aca8d:
MoveToFaceUpAtNPC=||do
	SetCharFlagForDir()
	charSwitch{
		-- if facing down
		{2, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
		end},
		-- if facing right
		{1, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
		end},
		-- if facing left
		{3, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 0)
			end}
		end},
	}
end

--_0ac766:
UpdateAndShowParty=||do
	updateParty()
	objSetVisible(49, true)
	objSetVisible(50, true)
	objSetVisible(51, true)
	objSetVisible(52, true)
end

-- set party to the character whose flag is set
-- I guess this is proof charSwitch is just one and not all
-- now is it sync or async?
--_0ac6ac:
SetPartyForCharFlag=||do
	setCharSwitchFlags(0xde)
	for i=0,13 do
		if mapFlagGet(mapFlagIndex.charSwitchFlags + i) then
			UpdateAndShowParty()
			partySetChars(i)
			return
		end
	end
end

--_0acb95:
PartyHideAllExceptLeaderAndGiveUserControl=||do
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	updateParty()
	setUserControl(true)
end

--_0b2e2b:
PartySetSolid=||do
	objSetSolid(49, true)
	objSetSolid(50, true)
	objSetSolid(51, true)
	objSetSolid(52, true)
end

--_0b2e34:
PartySetNotSolid=||do
	objSetSolid(49, false)
	objSetSolid(50, false)
	objSetSolid(51, false)
	objSetSolid(52, false)
end

--_0ce499:
RestoreParty=||do
	-- why not use objSetFullHPMP?
	objIncHP(49, math.huge)
	objIncHP(50, math.huge)
	objIncHP(51, math.huge)
	objIncHP(52, math.huge)
	objIncMP(49, math.huge)
	objIncMP(50, math.huge)
	objIncMP(51, math.huge)
	objIncMP(52, math.huge)
	objRemoveStatus(49, 0x4000)	-- "interceptor" flag
	objRemoveStatus(50, 0x4000)
	objRemoveStatus(51, 0x4000)
	objRemoveStatus(52, 0x4000)
end

--_0ce566:
GameOver=||do
	setMap{mapIndex=5, dir=3, pos={0x08, 0x07}, noFadeIn=true}
	fadeOutSong{speed=160}
	objSetVehicle(49, 0, false)
	objSetVehicle(50, 0, false)
	objSetVehicle(51, 0, false)
	objSetVehicle(52, 0, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objSetVisible(49, true)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	clearOverlay()
	shakeScreen(244)
	if not (
		mapFlagGet(mapFlagIndex.timer1)
		or mapFlagGet(mapFlagIndex.timer2)
		or mapFlagGet(mapFlagIndex.timer3)
		or mapFlagGet(mapFlagIndex.timer4)
	) then
		stopTimer(0)
		stopTimer(1)
		stopTimer(2)
		stopTimer(3)
	end

	fadeIn(4)
	waitForFade()
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 21, false)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1)
	playSong(62)
	sleep(1)
	dialog("[KEYPRESS 96][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	fadeOutSong{speed=128}
	fadeOut(4)
	waitForFade()
	sleep(6/4)
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	setScreenLocked(false)
	reloadSavedGame()
end

--_0a5ea9:
PostBattle=||do
	if not battleFlagGet(64) then
		GameOver()
	end
end

--_0c9aeb:
SavePoint=map9_touch0:=map34_touch0:=map41_touch3:=map50_touch1:=map84_touch2:=map88_touch0:=map103_touch0:=map107_touch0:=map110_touch1:=map114_touch0:=map114_touch1:=map126_touch0:=map146_touch10:=map149_touch6:=map153_touch4:=map179_touch1:=map207_touch5:=map240_touch3:=map270_touch0:=map272_touch0:=map279_touch0:=map291_touch1:=map300_touch6:=map315_touch63:=map317_touch8:=map322_touch0:=map331_touch1:=map353_touch0:=map354_touch3:=map355_touch7:=map358_touch0:=map375_touch2:=map386_touch0:=map394_touch20:=map402_touch0:=map405_touch4:=map410_touch3:=map412_touch1:=||do
	if mapFlagGet(mapFlagIndex.somethingAboutSavePoints_437) then return end
	if mapFlagGet(mapFlagIndex.somethingAboutSavePoints_307) then
		playSound(209)
		flashScreenColor(128)
		mapFlagSet(mapFlagIndex.somethingAboutSavePoints_437, true)
		mapFlagSet(mapFlagIndex.partyIsOnASavePoint, true)
		setUserControl(true)
		return
	end
--_0c9b01:
	playSound(209)
	flashScreenColor(128)
	sleep(1)
	mapFlagSet(mapFlagIndex.somethingAboutSavePoints_437, true)
	mapFlagSet(mapFlagIndex.somethingAboutSavePoints_307, true)
	mapFlagSet(mapFlagIndex.partyIsOnASavePoint, true)
	dialog"An eerie glow surrounds you.\n[CLEAR]\nWant info about Save Points?\n [PROMPT] Yes\n [PROMPT] No"
	callForDialogResult(
		||do
			dialog"At Save Points you can use a “Sleeping Bag” or “Tent”, and also save a game.\n[CLEAR]\nIf you should perish, you'll automatically be able to play from your last save.\n[CLEAR]\nThough any GP, treasures, etc. you found will have to be found again, your Level and Exp. data will be retained.\n[CLEAR]\nYou can save a game anywhere on the world map."
			setUserControl(true)
			-- wait does this's "return" return from this lambda or return to SavePoint()
			-- i.e. is this call-for-dialog-result
			-- or is it goto-for-dialog-result?
		end,
		||do end
	)
	setUserControl(true)
end

--_0c36a6:
MagiciteGhost=map104_npc4:=map221_npc18:=||do
	dialog"Seems you have a piece of Magicite.\n[CLEAR]\nWant to learn more about Espers?\n[PROMPT] Yes\n[PROMPT] No"
	callForDialogResult(
		||do
			dialog"To use an Esper it must be equipped. Choose “Skills” from the menu, then select “Espers.”\n[CLEAR]\nDuring battle, select Magic, and press up on the Control Pad. Press the A Button to use the Esper.\n[CLEAR]\nRemember, an Esper can only be used once per battle.\n[CLEAR]\n\n[TAB 9]Learning Magic\n[CLEAR]\nLearn new spells by equipping Espers. Switch Espers to learn different sets of spells.\n[CLEAR]\nThe higher the “Learning Speed” the faster a spell is learned.\n[CLEAR]\nWhen equipped, some Espers will raise qualities (Strength, HP, MP etc.) to their maximum limits at the next “level up.”[END]"
		end,
		||do end
	)
end

---------------- Start ----------------

--_0a5e33
local GameStart=||do
	repeat
		cutscene'title'

		objSetName(0, 29)		-- set terra's name to ??????
		charResetStats(0, 0)				-- set terra's props to baseline[0]

		-- what would createObj even do here?
		-- set it to visible?
		-- set it to solid?
		-- bring it to the current map?
		createObj(0)

		charSetParty(0, 1)

		objSetSprite(0, 0)	-- sprite == 0 <-> terra
		objSetPal(0, 2)

		mapFlagSet(mapFlagIndex.charInit_terra, true)		-- "Terra initialized" ... etc for following bits and following characters
		mapFlagSet(mapFlagIndex.charAvail_terra, true)		-- "Terra available" ... etc

		objSetName(14, 32)
		charResetStats(14, 32)
		createObj(14)
		charSetParty(14, 1)
		objSetSprite(14, 14)
		objSetPal(14, 1)

		objSetName(15, 33)
		charResetStats(15, 33)
		createObj(15)
		charSetParty(15, 1)
		objSetSprite(15, 14)
		objSetPal(15, 1)

		partySetChars(0)	-- terra
		partySetActive(1)

		-- status 0x0008 <-> magitech so ...
		objSetStatus(0, 0x0008)
		objSetStatus(14, 0x0008)
		objSetStatus(15, 0x0008)

		mapFlagSet(mapFlagIndex.WoBFigaroCastleIsEast, true)
		mapFlagSet(mapFlagIndex.rareItem_pendant, true)

		setParentMap{mapIndex=0, dir=84, pos={33, 0}}

		if mapFlagGet(mapFlagIndex.atLeastOneSaveGame) then
			loadGame()
			if mapFlagGet(mapFlagIndex.atLeastOneSaveGame) then
				restoreGame()
				return
			end
			mapFlagSet(mapFlagIndex.gotoNarsheAfterMagitekMarch, true)
		end

--_0a5e8e
		Prologue()

		-- play the credits while showing the magitek walking in the snow
		cutscene"intro"

		if not mapFlagGet(mapFlagIndex.gotoNarsheAfterMagitekMarch) then break end
	until mapFlagGet(mapFlagIndex.atLeastOneSaveGame)

	if mapFlagGet(mapFlagIndex.gotoNarsheAfterMagitekMarch) then
		loadGame()
		if mapFlagGet(mapFlagIndex.atLeastOneSaveGame) then
			restoreGame()
			return
		end
	end

	StartNarsheIntro()
end

-- "Long ago..."
--_0c985b
Prologue=||do
	mapFlagSet(mapFlagIndex.songOverride, true)
	playSong(0)
	setMap{mapIndex=23, dir=2, pos={0x12, 0x19}, noFadeIn=true}
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
	end}
	dialog(" Long ago, the War of the Magi\n     reduced the world to a\nscorched wasteland, and magic\n[TAB 5]simply ceased to exist. [SLEEP 255][KEYPRESS][END]1", {async=true,hideBG=true})
	objSetVisible(49, false)
	sortObjects()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
	end}
	sleep(1/2)
	playSong(3)
	sleep(1/2)
	fadeIn(2)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	sleep(36/4)
	fadeOut(8)
	objWaitFor(48)
	mapFlagSet(mapFlagIndex.Narshe_GuardsAtFrontEntrance, true)	-- wait if there's only 768 map flags, and only 1024 npc flags ... is this a npc flag?
	setMap{mapIndex=20, dir=2, pos={0x26, 0x36}, noFadeIn=true, useStartEvent=true}
	objSetVisible(49, false)	-- does setMap auto visible the lead party member?
	sortObjects()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
	end}
	dialog("1000 years have passed… Iron,\ngunpowder, and steam engines\n  have been rediscovered, and\n[TAB 5]high technology reigns… [SLEEP 255][KEYPRESS][END] ", {async=true,hideBG=true})
	sleep(6/4)
	fadeIn(2)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=39, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=40, cb=|objIndex|do
		objMove(objIndex, 2, 8)
	end}
	sleep(49/4)
	fadeOut(8)
	objWaitFor(48)
	setMap{mapIndex=244, dir=2, pos={0x07, 0x1b}, noFadeIn=true}
	objSetVisible(49, false)
	sortObjects()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
	end}
	dialog("    But there are some who\n  would enslave the world by\nreviving the dread destructive\n    force known as “magic.” [SLEEP 255][KEYPRESS][END]", {async=true,hideBG=true})
	sleep(2)
	fadeIn(2)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 6)
	end}
	sleep(27/4)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	sleep(48/4)
	fadeOut(8)
	objWaitFor(48)
	mapFlagSet(mapFlagIndex.Narshe_GuardsAtFrontEntrance, false)

	-- Narshe Cliff Intro:
	setMap{mapIndex=18, dir=0, pos={0x0b, 0x07}, noFadeIn=true}
	objSetVisible(49, false)
	sortObjects()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
	end}
	dialog("[TAB 8]Can it be that those\n  in power are on the verge of\n[TAB 7]repeating a senseless\n[TAB 8]and deadly mistake? [SLEEP 42][KEYPRESS][END]An ", {async=true,hideBG=true})
	sleep(2)
	fadeIn(2)
	sleep(20/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	waitForFade()
	sleep(40/4)
	fadeInSong{song=57, speed=32, altStart=true}
	sleep(16/4)
	createObj(0)
	createObj(14)
	createObj(15)
	sortObjects()
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 12, 21)
	end}
	partySetChars(14, 15, 0)	-- vicks, wedge, terra
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 10, 21)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 11, 23)
	end}
	objSetVisible(0, true)
	objSetVisible(14, true)
	objSetVisible(15, true)
	sortObjects()
	objSetSolid(0, false)
	objSetSolid(14, false)
	objSetSolid(15, false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 2)
	end}
	objSetVehicle(0, 2, true)
	objSetVehicle(14, 2, true)
	objSetVehicle(15, 2, true)
	objScript{objIndex=15, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 0, 5)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 0, 6)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 0, 8)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		sleep(16/15)
	end}
	for i=1,6 do
		playSound(153)
		sleep(1/4)
	end
	for i=1,4 do
		playSound(153)
		sleep(1/2)
	end
	playSound(153)
	sleep(3/4)
	playSound(153)
	objWaitFor(14)
	sleep(1)
	setScreenLocked(false)
	objScript{objIndex=14, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	playSound(153)
	sleep(3/4)
	playSound(153)
	objWaitFor(14)
	sleep(6/4)
	setScreenLocked(true)
	dialog"VICKS: There's the town…[KEYPRESS 24][KEYPRESS]\n[CLEAR]\nWEDGE: Hard to believe an Esper's been found intact there, 1000 years after the War of the Magi…[KEYPRESS 24][KEYPRESS][END]V"
	sleep(1)
	objScript{objIndex=15, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	playSound(153)
	sleep(1/4)
	playSound(153)
	objWaitFor(15)
	sleep(1)
	dialog"VICKS: Think it's still alive?\nWEDGE: Probably…\n…judging from the urgency of our orders. [KEYPRESS 24][KEYPRESS][END]"
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=15, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	playSound(153)
	sleep(1/2)
	playSound(153)
	sleep(1/2)
	playSound(153)
	objWaitFor(15)
	sleep(1/2)
	dialog"VICKS: And this woman, this…sorcerer. Why's she here?[KEYPRESS 24][KEYPRESS]\n[CLEAR]\nI heard she fried 50 of our Magitek Armored soldiers in under 3 minutes.[KEYPRESS 24][KEYPRESS][END]W"
	sleep(1)
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	playSound(153)
	objWaitFor(14)
	sleep(1/2)
	dialog"WEDGE: Not to worry. The Slave Crown on her head robs her of all conscious thought. She'll follow orders.[KEYPRESS 24][KEYPRESS][END]"
	sleep(1)
	objScript{objIndex=14, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 3)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	for i=1,4 do
		playSound(153)
		sleep(1/4)
	end
	sleep(1/2)
	playSound(153)
	objWaitFor(14)
	sleep(1/2)
	dialog"WEDGE: We'll approach from the east.\nMove out![KEYPRESS 12][KEYPRESS][END]"
	sleep(1/2)
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=15, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		sleep(3/15)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	playSound(153)
	playSound(153)
	for i=1,14 do
		playSound(153)
		sleep(1/4)
	end
	spcInterrupt(0x802082)
	playSound(153)
	sleep(1/4)
	playSound(153)
	sleep(1/4)
	spcInterrupt(0x402082)
	playSound(153)
	sleep(1/4)
	playSound(153)
	sleep(1/4)
	spcInterrupt(0x101082)
	playSound(153)
	sleep(1/4)
	playSound(153)
	objWaitFor(0)
	objSetVisible(0, false)
	objSetVisible(14, false)
	objSetVisible(15, false)
	sortObjects()
	fadeOutSong{speed=160}
	fadeOut(2)
	waitForFade()
	sleep(2)
	setScreenLocked(false)
	spcInterrupt(0xff0082)
end

-- Narshe Intro, aka map #19...
-- TODO add init param stuff for npcs, touches, doors, bigdoors, treasures...

-- _0c9a4f
StartNarsheIntro=||do
	setMap{mapIndex=19, dir=0, pos={0x26, 0x3a}, noFadeIn=true}
	sleep(1/2)
	fadeInSong{song=57, speed=32, altStart=true}
	mapFlagSet(mapFlagIndex.songOverride, false)
	spcInterrupt(0xff0082)
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0, 14, 15)	-- terra, vicks, wedge
	objSetVisible(0, true)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 37, 60)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 60)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(14, true)
	objSetVisible(15, true)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objSetVehicle(0, 2, true)
	objSetVehicle(14, 2, true)
	objSetVehicle(15, 2, true)
	giveGP(3000)
	setScreenLocked(false)
	fadeIn(4)
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=15, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objSetDir(objIndex, 3)
		sleep(10/15)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	dialog"WEDGE: Let's put her on point.\nNo sense taking any risks.\nForward!"
	objSetSolid(14, false)
	objSetSolid(15, false)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objSetSolid(14, true)
	objSetSolid(15, true)

	mapFlagSet(mapFlagIndex.disableSprintShoes, true)
end

-- TODO make a 'narshe' script section for all the narshe maps...
--_0cb1e7:
NarsheOpenSecretCave=||do
	setMapLayer{layer=1, x=14, y=54, w=3, h=3, data={246, 247, 210, 82, 0, 248, 98, 0, 97}}
	setMapLayer{layer=2, x=14, y=54, w=3, h=3, data={219, 219, 1, 219, 219, 219, 219, 251, 240}}
	refreshMapLayerChanges()
end

---------------- map18_ ----------------
-- Narshe Mountaintop

---------------- map19_ ----------------
-- Narshe South Exterior Intro

--_0c9b1d:
map19_touch0=||do
	objSetSolid(14, false)
	objSetSolid(15, false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0)	-- terra (what happened to vicks and wedge?)
						-- or maybe when script is done, we restore the party to the char party flags?
						-- then that means partySetChars shouldn't modify those flags?????!??L!JW?KLEJWLK
	objSetVisible(0, true)
	sortObjects()
	createObj(14)
	createObj(15)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 50)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 50)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(14, true)
	objSetVisible(15, true)
	sortObjects()
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	dialog"WEDGE: The Esper's gotta be in here.\nMove out!"
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(6/15)
		objMove(objIndex, 0, 1)
	end}
	objSetSolid(14, true)
	objSetSolid(15, true)
end

--_0c9b71:
map19_touch1=||do
	if mapFlagGet(mapFlagIndex.NarsheGuards1) then return end
	createObj(16)
	createObj(17)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 37, 32)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 32)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	dialog("GUARD: Imperial Magitek Armor?\nNot even Narshe's safe anymore!", {bottomOfScreen=true})
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 3)
	end}
	battle{eventBattleOptionsIndex=1, background=63}
	PostBattle()
	objSetVisible(16, false)
	objSetVisible(17, false)
	sortObjects()
	fadeIn()
	waitForFade()
	mapFlagSet(mapFlagIndex.NarsheGuards1, true)
	setUserControl(true)
end

--_0c9bb3:
map19_touch2=map19_touch3:=||do
	if mapFlagGet(mapFlagIndex.NarsheGuards2) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	createObj(16)
	createObj(18)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 46, 30)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 46, 31)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(16, true)
	objSetVisible(18, true)
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	dialog("GUARD: Machine-riding,\nself-important swine!\nTake this!", {bottomOfScreen=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	playSound(151)
	sleep(1/4)
	playSound(151)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	battle{eventBattleOptionsIndex=0, background=63}
	PostBattle()
	objSetVisible(18, false)
	sortObjects()
	fadeIn()
	waitForFade()
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	mapFlagSet(mapFlagIndex.NarsheGuards2, true)
	setUserControl(true)
end

--_0c9c08:
map19_touch4=||do
	if mapFlagGet(mapFlagIndex.NarsheGuards3) then return end
	createObj(16)	-- getObj(16) <-> npcs[0]
	createObj(17)
	createObj(18)
	createObj(19)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 44, 19)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 45, 19)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 44, 20)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 45, 20)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	objSetVisible(18, true)
	objSetVisible(19, true)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 7)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
	end}
	dialog"GUARD: Narshe's freedom depends on us!"
	sleep(1/2)
	playSound(151)
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 3, 4)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 4)
	end}
	battle{eventBattleOptionsIndex=2, background=63}
	PostBattle()
	objSetVisible(18, false)
	objSetVisible(19, false)
	sortObjects()
	fadeIn()
	waitForFade()
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 3, 4)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 4)
	end}
	battle{eventBattleOptionsIndex=1, background=63}
	PostBattle()
	objSetVisible(16, false)
	objSetVisible(17, false)
	sortObjects()
	fadeIn()
	waitForFade()
	mapFlagSet(mapFlagIndex.NarsheGuards3, true)
	setUserControl(true)
end

--_0c9c94:
map19_touch5=||do
	if mapFlagGet(mapFlagIndex.NarsheGuards4) then return end
	createObj(16)
	createObj(17)
	createObj(18)
	createObj(19)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 9)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 10)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 24)
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 25)
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 3)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	objSetVisible(18, true)
	objSetVisible(19, true)
	sortObjects()
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"GUARD: We've got 'em trapped, now!"
	playSound(151)
	sleep(1/4)
	playSound(151)
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	battle{eventBattleOptionsIndex=3, background=63}
	PostBattle()
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(16, false)
	objSetVisible(17, false)
	sortObjects()
	fadeIn()
	waitForFade()
	mapFlagSet(mapFlagIndex.NarsheGuards4, true)
	setUserControl(true)
end

---------------- map20_ ----------------
-- Narshe South Exterior WoB

--_0c33b8:
map20_npc26=||do
	MoveToFaceUpAtNPC()
	objScript{objIndex=42, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"This is a classroom for the beginner. Here we answer your questions about the world.\nThink of us as your advisors…"
	sleep(1/2)
	objScript{objIndex=42, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	playSound(44)
	-- open the door
	setMapLayer{layer=1, x=33, y=54, w=1, h=2, data={4, 20}, refresh=true}
	sleep(1/2)
	objScript{objIndex=42, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
	end}
	objSetVisible(42, false)
	mapFlagSet(mapFlagIndex.Narshe_GuyOutsideTutorialHouse, false)
	setUserControl(true)
end

--_0c70ab:
map20_touch9=||do
	if mapFlagGet(118) or not mapFlagGet(mapFlagIndex.MagitekResearchLab_CraneBattle) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	createObj(22)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(22, true)
	sortObjects()
	objSetSolid(22, false)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	sleep(1/2)
	dialog"We've been waiting for you.\nThis way, please…"
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(4/15)
		objMove(objIndex, 0, 4)
	end}
	fadeOut(8)
	waitForFade()
	mapFlagSet(mapFlagIndex.Narshe_EldersHouse_ArvisBanonElder, true)
	mapFlagSet(mapFlagIndex.Narshe_ArvisHouse_ArvisBanon, false)
	setMap{mapIndex=30, dir=0, pos={0x6e, 0x1a}, noFadeIn=true, useStartEvent=true}
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 6)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
	end}
	setScreenLocked(true)
	SetPartyForCharFlag()
	setCharSwitchFlags(0xde)

	if mapFlagGet(mapFlagIndex.charSwitch_terra) then
		partySetChars(0)
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		end}
		if mapFlagGet(559) then return end
	else
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		end}
	end

	sleep(1/2)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("BANON: Oh, you're here!\nThe people of Narshe have finally decided to battle the Empire.\n[CLEAR]\nHow did it go at Vector…?", {bottomOfScreen=true})
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1)
	end
	sleep(1/2)
	dialog("ARVIS: I see… Your plan would combine Narshe's money with Figaro's machinery to storm the Empire…\n[CLEAR]\nnot enough manpower, though…", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(6/4)
	dialog("BANON: We have to open the sealed gate…", {bottomOfScreen=true})
	sleep(1/2)
	setCharSwitchFlags(0xde)

	if not mapFlagGet(mapFlagIndex.charSwitch_terra) then
		createObj(0)
		sortObjects()
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetPos(objIndex, 110, 26)
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		objSetVisible(0, true)
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 8)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=50, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=38, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=40, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog("[TERRA]!?", {bottomOfScreen=true})
		if not mapFlagGet(559) then goto _0c71c9 end
	end

	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=40, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}

::_0c71c9::
	sleep(6/4)
	dialog("[TERRA]: To the Esper World…?", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=40, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("ARVIS: We'll never beat the Empire without them.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	dialog("BANON: When the gate has been opened, the Espers can attack from the east.\n[CLEAR]\nWe'll storm in at the same time, from the north.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	setCharSwitchFlags(0xde)

	if not mapFlagGet(mapFlagIndex.charSwitch_terra) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
	end

	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog("No way around it.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog("BANON: We MUST get the Espers to understand.\n[CLEAR]\nWe have to establish a bond of trust between humans and Espers. Only one person can do this…", {bottomOfScreen=true})
	fadeOutSong{speed=128}
	sleep(1/2)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	setCharSwitchFlags(0xde)

	if not mapFlagGet(mapFlagIndex.charSwitch_terra) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
	end

	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(6/4)
	playSong(5)
	sleep(2)
	dialog("[TERRA]…", {bottomOfScreen=true})
	sleep(14/4)
	dialog("Half human, half Esper…\nMy existence is proof\nthat such a bond CAN exist…", {hideBG=true})
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(6/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	sleep(6/4)
	dialog("[TERRA]: I'll do it.\nI'm the only one who can!", {bottomOfScreen=true})
	sleep(6/4)
	fadeOut(2)
	waitForFade()
	mapFlagSet(mapFlagIndex.Narshe_EldersHouse_ArvisBanonElder, true)
	setCharSwitchFlags(0xde)
	if not mapFlagGet(mapFlagIndex.charSwitch_terra) then
		objSetVisible(0, false)
		deleteObject(0)
		sortObjects()
	end

	PartySetNotSolid()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 19)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 19)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 19)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 19)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	PartySetSolid()
	objScript{objIndex=40, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	fadeIn()
	waitForFade()
	mapFlagSet(118, true)
	mapFlagSet(1118, false)
	mapFlagSet(1119, false)
	mapFlagSet(1120, false)
	mapFlagSet(1121, false)
	mapFlagSet(1122, false)
	mapFlagSet(1123, false)
	mapFlagSet(1124, false)
	mapFlagSet(1125, false)
	mapFlagSet(1126, false)
	mapFlagSet(1127, false)
	setScreenLocked(false)
	setUserControl(true)
end

--_0c7083:
map20_touch8=||do
	if mapFlagGet(118) or not mapFlagGet(mapFlagIndex.MagitekResearchLab_CraneBattle) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	if not mapFlagGet(559) then map20_touch9() end
end

--_0c7097:
map20_touch10=||do
	if mapFlagGet(118) or not mapFlagGet(mapFlagIndex.MagitekResearchLab_CraneBattle) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	if not mapFlagGet(559) then map20_touch9() end
end

--_0ca279:
map20_touch3=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end
	if mapFlagGet(301) then return end
	createObj(29)
	createObj(30)
	createObj(31)
	createObj(32)
	objSetVisible(29, true)
	objSetVisible(30, true)
	objSetVisible(31, true)
	objSetVisible(32, true)
	sortObjects()
	dialog"She's up there!"
	objScript{objIndex=32, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objSetSolid(29, false)
	objScript{objIndex=32, cb=|objIndex|do
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 0, 6)
	end}
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	objSetVisible(32, false)
	sortObjects()
	objSetSolid(29, true)
	mapFlagSet(301, true)
	mapFlagSet(mapFlagIndex.Narshe_ArvisHouseInside_LockedBackDoor, false)
	mapFlagSet(mapFlagIndex.Narshe_ArvisHouse_LockedFrontDoor, false)
end

--_0cb054:
map20_touch0=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end
	if not mapFlagGet(mapFlagIndex.intro_locke) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	map20_touch1()
end

--_0cb06a:
map20_touch2=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end
	if not mapFlagGet(mapFlagIndex.intro_locke) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	map20_touch1()
end

--_0cb07b:
map20_touch1=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end
	if not mapFlagGet(mapFlagIndex.intro_locke) then return end
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 1)
	end}
	createObj(22)
	sortObjects()
	objSetSolid(22, false)
	PartySetNotSolid()
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 32)
	end}
	objSetVisible(22, true)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 7)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	dialog"Eh?……\nWho [SLEEP 1]might [SLEEP 1]you [SLEEP 1]be?[END][LOCKE]: "
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)

	if not mapFlagGet(mapFlagIndex.intro_edgar) then
		SetPartyForCharFlag()
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 2)
			sleep(6/15)
		end}
		dialog"[LOCKE]: This is the pits.\nWe'd better hightail it southward, to Figaro."
		sleep(1/2)
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 3)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 2)
			sleep(6/15)
		end}
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
	end

	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objSetVisible(22, false)
	sortObjects()
	objSetSolid(22, true)
	PartySetSolid()
	setUserControl(true)
end


--_0cb133:
map20_touch4=||do
	if mapFlagGet(mapFlagIndex.localControl)
	or not mapFlagGet(mapFlagIndex.anyButtonPressed)
	or not mapFlagGet(mapFlagIndex.partyDirUp)
	or not mapFlagGet(mapFlagIndex.Narshe_SecretEntrance)
	then
--_0cb154:
		if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
		or mapFlagGet(mapFlagIndex.localControl)
		or not mapFlagGet(mapFlagIndex.anyButtonPressed)
		or not mapFlagGet(mapFlagIndex.partyDirUp)
		then return end

		objScript{objIndex=4, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=14, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objSetSpeed(objIndex, 2)
		end}
		partySetChars(4, 0, 14)
		objSetVisible(0, true)
		objSetVisible(4, true)
		objSetVisible(14, true)
		sortObjects()
		objSetSolid(0, false)
		objSetSolid(14, false)
		objScript{objIndex=4, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=14, block=true, cb=|objIndex|do
			changeLayerPriority(2)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		dialog"[TERRA]: When [LOCKE] first helped me, he fiddled with somethihg right around here."
		objScript{objIndex=14, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		dialog"[EDGAR]: Knowing him there's probably some secret switch in this rock wall…"
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 28, false)
			sleep(1/15)
			objAction(objIndex, 27, false)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 28, false)
			sleep(1/15)
			objAction(objIndex, 27, false)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		NarsheOpenSecretCave()
		shakeScreen(243)
		playSound(187)
		sleep(1/2)
		objScript{objIndex=0, cb=|objIndex|do
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=14, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 0)
			changeLayerPriority(0)
		end}
		PartyHideAllExceptLeaderAndGiveUserControl()
		objSetSolid(0, true)
		objSetSolid(14, true)
		mapFlagSet(mapFlagIndex.localControl, true)
		mapFlagSet(mapFlagIndex.Narshe_SecretEntrance, true)
		mapFlagSet(mapFlagIndex.Narshe_ArvisHouseOutside_LockedBackDoor, false)

	elseif mapFlagGet(118)
	or not mapFlagGet(mapFlagIndex.MagitekResearchLab_CraneBattle)
	then
--_0cb148:
		NarsheOpenSecretCave()
		shakeScreen(243)
		playSound(187)
		sleep(1/2)
		mapFlagSet(mapFlagIndex.localControl, true)
	end
end

--_0cb205:
map20_touch5=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end

	if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
	or mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
	then
--_0cb35c:
		if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
		or not mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
		or mapFlagGet(mapFlagIndex.Narshe_BanonElder)
		then return end

		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		end}
		map20_0cb37f()

	else
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		end}
		map20_touch6()
	end
end


--_0cb21d:
map20_touch7=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end

	if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
	or mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
	then
		--_0cb370:
		if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
		or not mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
		or mapFlagGet(mapFlagIndex.Narshe_BanonElder)
		then return end

		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		map20_0cb37f()
	else
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		map20_touch6()
	end
end

map20_0cb37f=||do
	if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
	or not mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
	or mapFlagGet(mapFlagIndex.Narshe_BanonElder)
	then return end

	createObj(29)
	createObj(30)
	createObj(31)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 37, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(29, true)
	objSetVisible(30, true)
	objSetVisible(31, true)
	sortObjects()
	objSetSolid(29, false)
	objSetSolid(30, false)
	objSetSolid(31, false)
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objSetDir(objIndex, 3)
	end}
	dialog"Get out of here!\nIf you don't…"
	sleep(1/2)
	setScreenLocked(true)
	playSound(230)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 5)
	end}
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 5)
	end}
	objSetSolid(29, true)
	objSetSolid(30, true)
	objSetSolid(31, true)
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	sortObjects()
	setScreenLocked(false)
	setUserControl(true)
end



--_0cb230:
map20_touch6=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end

	if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
	or mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
	then return map20_0cb37f() end

	createObj(29)
	createObj(30)
	createObj(31)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 37, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(29, true)
	objSetVisible(30, true)
	objSetVisible(31, true)
	sortObjects()
	objSetSolid(29, false)
	objSetSolid(30, false)
	objSetSolid(31, false)
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	dialog("Hey, lady…didn't you just bust in here wearing Magitek armor?", {bottomOfScreen=true})
	updateParty()
	objSetVisible(49, false)
	objSetVisible(0, true)
	objSetVisible(4, true)
	objSetVisible(14, true)
	sortObjects()
	setScreenLocked(true)
	objSetSolid(0, false)
	objSetSolid(4, false)
	objSetSolid(14, false)
	objScript{objIndex=14, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	dialog("BANON: Wait a sec!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("Get out of here!\nIf you don't…", {bottomOfScreen=true})
	sleep(1/2)
	playSound(230)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 6)
		objSetSpeed(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	dialog("[EDGAR]: Hold on.\nI'm King [EDGAR] of Figaro…\nGUARD: Liar!!!", {bottomOfScreen=true})
	sleep(1/2)
	playSound(230)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 5)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"BANON: Aye yai yai…\n[EDGAR]: That kind of attitude is deadly!\nHe won't even listen!\n[CLEAR]\n[TERRA]: It's all my fault…"
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1/2)
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	sortObjects()
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
			sleep(1/15)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
			sleep(1/15)
		end}
	end
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	partySetChars(4)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setScreenLocked(false)
	objSetSolid(29, true)
	objSetSolid(30, true)
	objSetSolid(31, true)
	objSetSolid(0, true)
	objSetSolid(4, true)
	objSetSolid(14, true)
	mapFlagSet(mapFlagIndex.Narshe_BanonGuard, true)
end

map20_start=||do
	if mapFlagGet(mapFlagIndex.localControl) then
		setMapLayer{layer=1, x=14, y=54, w=3, h=3, data={246, 247, 210, 82, 0, 248, 98, 0, 97}, refresh=true}
		setMapLayer{layer=2, x=14, y=54, w=3, h=3, data={219, 219, 1, 219, 219, 219, 219, 251, 240}, refresh=true}
	end

	if mapFlagGet(438) then return end

	objScript{objIndex=16, cb=|objIndex|do
		while true do
			objAction(objIndex, 44, false)
			sleep(32/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objMove(objIndex, 1, 3)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 0)
			sleep(32/15)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 3, 3)
			objSetDir(objIndex, 2)
			sleep(16/15)
		end
	end}
	objScript{objIndex=17, cb=|objIndex|do
		while true do
			objAction(objIndex, 44, false)
			sleep(32/15)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 0, 4)
			objMove(objIndex, 3, 3)
			sleep(32/15)
			objMove(objIndex, 1, 3)
			objMove(objIndex, 2, 4)
			objMove(objIndex, 1, 4)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 2)
			sleep(4/15)
		end
	end}
	objScript{objIndex=18, cb=|objIndex|do
		while true do
			sleep(48/15)
			objSetDir(objIndex, 1)
			sleep(48/15)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 2)
			sleep(16/15)
			objSetDir(objIndex, 0)
			sleep(32/15)
			objSetDir(objIndex, 1)
			sleep(16/15)
			objSetDir(objIndex, 0)
			sleep(32/15)
			objSetDir(objIndex, 1)
			objSetDir(objIndex, 0)
			sleep(32/15)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
		end
	end}
	objScript{objIndex=19, cb=|objIndex|do
		while true do
			objAction(objIndex, 44, false)
			sleep(48/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objMove(objIndex, 2, 1)
			sleep(32/15)
			objAction(objIndex, 44, false)
			sleep(48/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objMove(objIndex, 0, 1)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
		end
	end}
	objScript{objIndex=20, cb=|objIndex|do
		while true do
			objMove(objIndex, 3, 5)
			objMove(objIndex, 0, 1)
			sleep(64/15)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 5)
			sleep(48/15)
		end
	end}
	objScript{objIndex=21, cb=|objIndex|do
		while true do
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 2)
			objSetDir(objIndex, 0)
			sleep(16/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 3, 2)
			sleep(47/15)
		end
	end}
	objScript{objIndex=37, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		while true do
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 6)
			objSetDir(objIndex, 0)
			sleep(8/15)
			objSetDir(objIndex, 1)
			sleep(8/15)
			objSetDir(objIndex, 2)
			sleep(8/15)
			objAction(objIndex, 44, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
			objAction(objIndex, 44, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
			objMove(objIndex, 3, 6)
			objMove(objIndex, 2, 1)
			sleep(8/15)
		end
	end}
	objScript{objIndex=38, cb=|objIndex|do
		while true do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 7)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
			sleep(32/15)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 7)
			objMove(objIndex, 1, 2)
			sleep(16/15)
		end
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		while true do
			sleep(16/15)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 5)
			objMove(objIndex, 2, 4)
			sleep(16/15)
			objMove(objIndex, 0, 4)
			objMove(objIndex, 3, 5)
			objMove(objIndex, 0, 2)
		end
	end}
end

--_0cd1ef:
map20_npc0=map20_npc6:=||do
	dialog"I saw some Moogles walkin' with a sasquatch."
end

--_0cd1f3:
map20_npc1=||do
	dialog"Geothermal devices keep this town warm!"
end

--_0cd1f7:
map20_npc2=||do
	dialog"Moogles live deep within the mines!"
end

--_0cd1fb:
map20_npc3=||do
	dialog"We follow our Elder's advice!"
end

--_0cd1ff:
map20_npc4=||do
	dialog"So…magic really DOES exist!?"
end

--_0cd203:
map20_npc5=||do
	dialog"Magic?!\nPshaw! What nonsense!"
end

--_0cd207:
map20_npc18=||do
	if mapFlagGet(118) then
--_0cd211:
		dialog"Looks like war's a'comin'!"
	else
		dialog"Narshe is a neutral city.\nWe want no war here.\nBut that #@%!* Empire won't\nlisten…"
	end
end

--_0cd215:
map20_npc19=||do
	if mapFlagGet(118) then
		dialog"There's a sasquatch that lives inside the mine…or so I heard."
	else
		dialog"Figaro Castle can burrow under the desert, and take you to Kohlingen!"
	end
end

--_0cd223:
map20_npc20=||do
	if mapFlagGet(118) then
		dialog"Lone Wolf, the infamous thief, has been sighted here.\nAre my treasures safe?"
	else
		dialog"The house to the far right contains the treasures I've collected! Take them, before the Empire does!"
		dialog"Only one of them is locked. Now what do ya suppose is inside…?!"
	end
end

--_0cd231:
map20_npc21=||do
	if mapFlagGet(118) then
		dialog"Weapon and Armor shops are selling some new stuff for the coming war."
	else
		dialog"A glowing form soared off toward Figaro Castle.\nIt seemed almost…human."
	end
end

--_0cd23f:
map20_npc22=||do
	if mapFlagGet(118) then
		dialog"Can we harness the Esper's power? I think not…!"
	else
		dialog"Curse the day we dug up that Esper! That's what brought the Empire here!"
	end
end

--_0cd331:
map20_touch11=||do
	setCharSwitchFlags(0xde)
	if not mapFlagGet(mapFlagIndex.charSwitch_shadow) then return end
	if mapFlagGet(93) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	if not mapFlagGet(559) then map20_touch12() end
end

--_0cd34a:
map20_touch13=||do
	setCharSwitchFlags(0xde)
	if not mapFlagGet(mapFlagIndex.charSwitch_shadow) then return end
	if mapFlagGet(93) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	map20_touch12()
end

--_0cd35c:
map20_touch12=map20_touch14:=||do
	setCharSwitchFlags(0xde)
	if not mapFlagGet(mapFlagIndex.charSwitch_shadow) then return end
	if mapFlagGet(93) then return end
	updateParty()
	SetPartyForCharFlag()
	partySetChars(255, 3)
	PartySetNotSolid()
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"[SHADOW]: I've worn out my welcome…"
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	sleep(1)
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(1)
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 7)
	end}
	objSetVisible(3, false)
	sortObjects()
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	charSetParty(3, 0)
	deleteObject(3)
	sortObjects()
	mapFlagSet(mapFlagIndex.charAvailFlag_shadow, false)
	PartyHideAllExceptLeaderAndGiveUserControl()
	RestoreParty()
	setScreenLocked(false)
end

--_0cd424:
map20_touch15=||do
	if not mapFlagGet(569) or mapFlagGet(570) then return end
	objSetSolid(41, false)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	dialog("G'heh!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
	end}
	setUserControl(true)
	sleep(1)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 4)
	end}
	objSetVisible(41, false)
	sortObjects()
	mapFlagSet(mapFlagIndex.WoB_Narshe_LoneWolf, false)
	mapFlagSet(570, true)
	objSetSolid(41, true)
end

--_0cd456:
map20_touch16=map20_touch17:=map20_touch18:=||do
	if not mapFlagGet(570) or mapFlagGet(571) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	createObj(41)
	objSetSolid(41, false)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 13)
		objSetSpeed(objIndex, 3)
	end}
	objSetVisible(41, true)
	sortObjects()
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	sleep(1/2)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 2)
		sleep(4/15)
	end}
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 3)
	end}
	objSetVisible(41, false)
	objSetSolid(41, true)
	mapFlagSet(571, true)
	sortObjects()
	setUserControl(true)
end

---------------- map23_ ----------------

--_0cd4a8:
map23_touch0=||do
	if not mapFlagGet(572) or mapFlagGet(573) then return end
	createObj(26)
	objSetVisible(26, true)
	sortObjects()
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(4/15)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 3)
	end}
	objSetVisible(26, false)
	sortObjects()
	mapFlagSet(573, true)
	mapFlagSet(mapFlagIndex.Narshe_Cliffs_LoneWolfMog, true)
	createObj(28)
	createObj(27)
	objSetVisible(28, true)
	objSetVisible(27, true)
	sortObjects()
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 9, false)
	end}
	mapFlagSet(1603, false)
	setUserControl(true)
end

--_0cd4dd:
map23_touch1=||do
	if not mapFlagGet(573) or mapFlagGet(575) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	if not mapFlagGet(559) then map23_touch2() end
end

--_0cd4f1:
map23_touch3=||do
	if not mapFlagGet(573) or mapFlagGet(575) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	map23_touch2()
end

--_0cd4fe:
map23_touch2=||do
	if not mapFlagGet(573) or mapFlagGet(575) then return end
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"Halt!\nDon't move or this one's dust…!"
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 9, false)
	end}
	setUserControl(true)
	mapFlagSet(574, true)
	startTimer{duration=240, flags=2, cb=||do
		if not mapFlagGet(574) or mapFlagGet(575) then return end
		setUserControl(false)
		stopTimer(0)
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		for i=1,4 do
			objScript{objIndex=28, block=true, cb=|objIndex|do
				objAction(objIndex, 35, false)
			end}
			objScript{objIndex=28, block=true, cb=|objIndex|do
				objAction(objIndex, 35, true)
			end}
		end
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog("Kupo!!", {bottomOfScreen=true})
		objScript{objIndex=28, cb=|objIndex|do
			while true do
				objAction(objIndex, 26, false)
				sleep(1/15)
				objAction(objIndex, 13, true)
				sleep(1/15)
				objAction(objIndex, 28, false)
				sleep(1/15)
				objAction(objIndex, 14, false)
				sleep(1/15)
			end
		end}
		dialog("G'heh!\nGot a wild one, here…!\nUwaaa!", {bottomOfScreen=true})
		sleep(6/4)
		objSetSolid(27, false)
		objSetSolid(28, false)
		objScript{objIndex=27, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objSetDir(objIndex, 3)
			objSetSpeed(objIndex, 4)
			objJump(objIndex)
			objMove(objIndex, 1, 3)
			objSetDir(objIndex, 0)
			objDisableAnimation(objIndex)
		end}
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objAction(objIndex, 31, false)
			objSetSpeed(objIndex, 4)
			objJump(objIndex)
			objMove(objIndex, 3, 4)
			objAction(objIndex, 9, false)
			objDisableAnimation(objIndex)
		end}
		playSound(187)
		shakeScreen(243)
		sleep(1)
		dialog("\n[TAB 5]Grrrr…\n[TAB 5]You'll never get this\n[TAB 5]“Gold Hairpin”![END]Ku", {hideBG=true,bottomOfScreen=true})
		mapFlagSet(mapFlagIndex.Narshe_Cliffs_BlockedBridge, true)
		createObj(29)
		objSetVisible(29, true)
		sortObjects()
		mapFlagSet(575, true)
		objSetSolid(27, true)
		objSetSolid(28, true)
		setUserControl(true)
	end}
end

--_0cd523:
map23_touch4=map23_touch5:=map23_touch6:=||do
	if mapFlagGet(575) then return end
	stopTimer(0)
	setUserControl(true)
end

--_0cd594:
map23_npc11=||do
	if not mapFlagGet(575) then return end
	dialog"Took the treasure from Lone Wolf, the pickpocket!\n[CLEAR]\n\n[TAB 6]Got “Gold Hairpin”![END]"
	sleep(1/2)
	giveItem(205)
	dialog("\n\n\nKupo…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	playSound(186)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 4)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objMove(objIndex, 2, 8)
	end}
	objSetVisible(28, false)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 4)
		objSetSpeed(objIndex, 2)
	end}
	sleep(1)
	dialog"WOLF: Hmmm…if this is how it's gonna be then…take this!"
	objSetSolid(27, false)
	playSound(186)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 4)
	end}
	objSetVisible(27, false)
	sortObjects()
	objSetVisible(29, false)
	sortObjects()
	mapFlagSet(mapFlagIndex.Narshe_Cliffs_LoneWolfMog, false)
	mapFlagSet(mapFlagIndex.Narshe_Cliffs_BlockedBridge, false)
	objSetSolid(27, true)
	setUserControl(true)
end

--_0cd5df:
map23_npc12=||do
	if not mapFlagGet(575) then return end
	charResetStats(10, 10)
	createObj(10)
	objSetSprite(10, 10)
	objSetPal(10, 5)
	mapFlagSet(762, true)
	mapFlagSet(746, true)
	sortObjects()
	objScript{objIndex=49, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		sleep(6/15)
	end}
	mapFlagSet(mapFlagIndex.songOverride, true)
	playSong(49)
	dialog"Thankupo!"
	sleep(1/2)
	for i=1,6 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"Can you talk?!"
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,12 do
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 29, false)
	end}
	objSetVisible(49, false)
	objSetVisible(27, false)
	objSetVisible(16, false)
	sortObjects()
	_0ad00f()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
	end}
	dialog("Human-loving, fast-talking,\nstreet-smart, SLAM-dancing…\nMoogle…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	fadeOut()
	waitForFade()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
	end}
	setScreenLocked(false)
	charSetName(10, 10)
	characterNameChange(10)
	createObj(16)
	createObj(27)
	objSetVisible(49, true)
	objSetVisible(27, true)
	objSetVisible(16, true)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	fadeIn()
	waitForFade()
	_0ad015()
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"That old psycho, Ramuh, came to me in a dream and told me to be expectin' you!\n[CLEAR]\nAnd now… [PAUSE] I'm… [PAUSE]\ngonna join your party!"
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
	end}
	sleep(6/4)
	dialog"WOLF: Hmmm…if this is how it's gonna be then…take this!"
	objSetSolid(27, false)
	playSound(186)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 4)
	end}
	objSetVisible(27, false)
	sortObjects()
	objSetSolid(27, true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 4)
	end}
	sleep(2)
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"I'll wait in the airship, kupo!"
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
	end}
	sleep(1)
	objSetSolid(28, false)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 2)
	end}
	objSetVisible(28, false)
	sortObjects()
	mapFlagSet(mapFlagIndex.songOverride, false)
	mapFlagSet(671, true)
	objSetVisible(29, false)
	sortObjects()
	mapFlagSet(mapFlagIndex.Narshe_Cliffs_LoneWolfMog, false)
	mapFlagSet(mapFlagIndex.Narshe_Cliffs_BlockedBridge, false)
	setUserControl(true)
end

---------------- map39_ ----------------
-- Narshe South Exterior Intro

map39_touch3=||do
	if mapFlagGet(305) then return end
	createObj(16)
	createObj(17)
	createObj(18)
	createObj(19)
	sortObjects()
	objSetSolid(16, false)
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 30)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 29)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 28)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 27)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	objSetVisible(18, true)
	objSetVisible(19, true)
	sortObjects()
	dialog"GUARD: We must defend the mines!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 6)
	end}
	sleep(3/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
	end}
	battle{eventBattleOptionsIndex=4, background=63}
	PostBattle()
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(16, false)
	objSetVisible(17, false)
	sortObjects()
	fadeIn()
	waitForFade()
	mapFlagSet(305, true)
	setUserControl(true)
end

map39_touch1=||do
	if mapFlagGet(299) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	map39_touch0()
end

map39_touch2=||do
	if mapFlagGet(299) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	map39_touch0()
end

map39_touch0=||do
	if mapFlagGet(299) then return end
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0, 14, 15, 255)
	objSetVehicle(0, 2, true)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objSetVisible(0, true)
	createObj(14)
	createObj(15)
	objSetSolid(14, false)
	objSetSolid(15, false)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 31, 22)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 31, 22)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVehicle(14, 2, true)
	objSetVehicle(15, 2, true)
	objSetVisible(14, true)
	objSetVisible(15, true)
	sortObjects()
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=14, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=15, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"WEDGE: According to our source, the frozen Esper was found in a new mine shaft.\n…Maybe this one."
	sleep(1)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	objSetSolid(14, true)
	objSetSolid(15, true)
	mapFlagSet(299, true)
end

---------------- map41_ ----------------
-- Narshe Mines Intro

--_0c9e23:
map41_touch0=||do
	if mapFlagGet(300) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(14, 15, 0, 255)
	objSetVehicle(14, 2, true)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objSetVisible(14, true)
	createObj(15)
	objSetSolid(0, false)
	objSetSolid(15, false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 42, 9)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 42, 9)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVehicle(0, 2, true)
	objSetVehicle(15, 2, true)
	objSetVisible(0, true)
	objSetVisible(15, true)
	sortObjects()
	objScript{objIndex=15, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"VICKS: I'll handle this.\nStand back!"
	objScript{objIndex=14, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, cb=|objIndex|do
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(6/4)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
	end}
	setMapLayer{layer=1, x=41, y=5, w=3, h=4, data={17, 13, 17, 17, 146, 17, 146, 146, 146, 146, 146, 146}}
	setMapLayer{layer=2, x=41, y=5, w=3, h=3, data={28, 135, 12, 135, 135, 28, 146, 146, 146}}
	playSound(25)
	refreshMapLayerChanges()
	shakeScreen(243)
	objScript{objIndex=15, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 2)
	end}
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0, 14, 15, 255)
	objSetVisible(14, false)
	objSetVisible(15, false)
	sortObjects()
	objSetSolid(0, true)
	objSetSolid(15, true)
	mapFlagSet(300, true)
end

--_0c9ef2:
map41_start=||do
	if not mapFlagGet(300) then
		setMapLayer{layer=1, x=41, y=5, w=3, h=4, data={29, 13, 13, 150, 146, 12, 91, 91, 91, 17, 17, 17}, refresh=true}
		setMapLayer{layer=2, x=41, y=5, w=3, h=4, data={95, 95, 95, 95, 95, 95, 146, 146, 146, 146, 146, 146}, refresh=true}
	end
	if mapFlagGet(1) then return end
	objSetVehicle(0, 2, true)
	objSetVehicle(14, 2, true)
	objSetVehicle(15, 2, true)
end

map41_touch1=||do
	if mapFlagGet(1) then return end
	setMap{mapIndex=39, dir=2, pos={0x1f, 0x16}}
end

map41_touch2=||do
	if mapFlagGet(309) then return end
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"GUARD: We won't hand over the Esper!!"
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objSetVisible(16, false)
	sortObjects()
	dialog"GUARD: Whelk! Get them!"
	mapFlagSet(700, false)
	battle{eventBattleOptionsIndex=64, background=63}
	PostBattle()
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
	end}
	mapFlagSet(309, true)
end

---------------- map244_ ----------------
-- Vector Ziggurat Roof

--_0c88bf:
VectorRoof_0c88bf=||do
	for i=0,23 do
		local flag = i == 0 and 335 or 511 + i
		if not mapFlagGet(flag) then
			mapFlagSet(flag, true)
			vars[0] += 1
			-- TODO I don't really know if vars[0] holds the # of people talked to...
			dialog("         "..vars[0].." person[END]", {hideBG=true})
			return
		end
	end
end

--_0c86eb:
map244_npc20=||do
	dialog"Kefka's scum…\nIt serves him right!"
	if mapFlagGet(544) or not mapFlagGet(124) or mapFlagGet(316) then return end
	VectorRoof_0c88bf()
	mapFlagSet(544, true)
end -- return

--_0c86ff:
map244_npc21=||do
	dialog"My whole family was lost in the war…"
	if mapFlagGet(545) or not mapFlagGet(124) or mapFlagGet(316) then return end
	VectorRoof_0c88bf()
	mapFlagSet(545, true)
end -- return

--_0c8713:
map244_npc22=||do
	dialog"The war ended before we could use this machine…"
	if mapFlagGet(546) or not mapFlagGet(124) or mapFlagGet(316) then return end
	VectorRoof_0c88bf()
	mapFlagSet(546, true)
end -- return

--_0c8727:
map244_npc23=||do
	dialog"Kefka's in jail!"
	if mapFlagGet(547) or not mapFlagGet(124) or mapFlagGet(316) then return end
	VectorRoof_0c88bf()
	mapFlagSet(547, true)
end -- return

--_0c87a6:
map244_npc24=||do
	dialog"You're not wanted!"
	if mapFlagGet(549) then return end
	VectorRoof_0c88bf()
	mapFlagSet(549, true)
end -- return

--_0c92b1:
map244_npc25=||do
	dialog"MAJESTY: General Leo's waiting in Albrook. Please head for Crescent Island and look for the Espers…"
end -- return


----------------------------------------------------------------
-- THE SCENE OBJECT.  IDK WHY I HAVE SCENE OBJECTS.           --
----------------------------------------------------------------


-- TODO get rid of scenes, just use the game script start function
local scene = {}

scene.startClient = |:, client_, loaded|do
	client = client_
	-- do things through the generated game script
	-- to do this, make sure the 0-15 characters are first generated
	-- even if they aren't put in any stage
	-- but they need a stage
	-- time to put them in a dummy loaded stage
	dummyStage = loadStage(stageIndexForName!["generated dummy"])
	dummyStage.onClientExitBorder = nil -- instead, there should be touch-triggers everywhere ...
	currentStage = dummyStage	-- for charSetParty on GameStart before setMap is called

	client.stage = currentStage

	-- also make dummy armies.  1-3 is typical 1-3, 4 is view-only?
	for i=1,4 do
		client.armies[i] = Army{
			affiliation = 'good',
			player = client.player,
			-- don't set client tho, cuz that is atm tied to party-follow stuff, and don't do that? idk, it's a mess wip
		}
	end
	client.army = client.armies[1]

	view = BattleEnt{	-- BattleEnt just so it can go in an army, just so it can have a stage, just so client can have a stage ...
		stage = dummyStage,
		name = 'view',
		standPos = vec3(0, 0, 0),
		dirIndex = 0,
		-- we do want the view with the client, just for setting and drawing the stage...
		-- or should I have a separate army for the view, and another separate army for the non-party characters?
		--army = client.armies[4],
		army = Army{affiliation='good', player=Player()},
		hidden = true,
	}
	-- even when the party is nonzero the view will move, so ...
	client.view.tiltUpAngle = 10
	client.view.distBase = 1
	client.view.altBase = 8
	-- TODO dist and alt, but they are now based on zoomParam...
	client.view.manual = true

	-- how to even handle view-as-ent ...
	for i=0,15 do
		charArmies[1+i] = Army{affiliation='good', player=Player()}
		characters[1+i] = BattleEnt{
			stage = dummyStage,
			name = '??????',
			standPos = vec3(0, 0, 0),
			dirIndex = 0,
			army = charArmies![1+i],
			-- match init jobs by the anim names
			job = select(2, table.findi(jobs, nil, |j| do
assert.type(j.sprite, 'string')
assert.type(anims![1+i].name, 'string')
				return j.sprite == anims![1+i].name
			end)),
		}
		-- should we start all characters invisible, or just the party characters?
		characters[1+i].hidden = true
	end

	--[[
	same with NPCs?
	in fact when we switch maps should we copy across NPC flags?
	and should I be tracking NPC state for slots beyond the map NPC limit?
	i.e. there's room for 32 NPCs, but a map has just 8, if the map sets flags on the 9th then I'll need to save them for when the next map starts?
	--]]
	for _,ns in ipairs(npcState) do
		ns.hidden = true
		ns.solid = false
	end

	mainThread = not loaded and fork(||do
		inScript = true
		scriptStopUserControl()
		GameStart()
		scriptStartUserControl()
		inScript = false
	end)
end

scene.update = |:|do
	local t = time()
	for i,timer in ipairs(timers) do
		if timer.cb
		and timer.endTime <= t then
			timer.cb()
			-- clear? or multiple callbacks?
			timers[i] = {}
		end
	end
end

-- TODO just do a drawThread?
scene.updateClient = |:, client|do
	-- manual update view until I do this in client.lua ...
	if view
	and client.view.manual
	then
		-- manual means client tracks view-ent
		client.view.destCenter:set(view.pos)
	else
		-- not-manual means view-ent tracks client?
		local leader = client?.army?.leader
		if leader then
			view:setStandPos(leader.standPos:unpack())
		end
	end
end

local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local colors = require 'util'.colors
local UI = require 'ui'
scene.preDrawUI = |:, client|do
-- [=[
-- TODO TODO TODO why is the lightmap being drawn with the solid rect?
	if fadeAmount > 0 then
		poke(ramaddr'HD2DFlags', 1) -- this fixes the lightmap bug but kills shadows ...
		local l = math.floor(31 * math.clamp(fadeAmount, 0, 1))
		local c = l
			| (l << 5)
			| (l << 10)
			| 0x8000	-- does alpha matter for subtract blend with constant color?
		pokew(ramaddr'blendColor', c)
		blend(6)	-- subtract from constant color
		rect(0, 0, UI.size.x * 8, UI.size.y * 8, colors.white)	-- push/pop palette also?
		--[[
		TODO this will fade black but notice, the lighting is in post-processing, so it hasnnt been applied yet.
		so specular can still make this lighter
		so i really need a 'flush lighting' peek function ...
		--]]
		blend(-1)
		poke(ramaddr'HD2DFlags', 0)
	end
	-- flash before fade or after?
	if flashAmount > 0 then
		poke(ramaddr'HD2DFlags', 1) -- this fixes the lightmap bug but kills shadows ...
		local c = peekw(blobaddr'palette' + (flashColorIndex << 1))	-- TODO which blob
		local r = (c & 0x1f) * flashAmount
		local g = ((c >> 5) & 0x1f) * flashAmount
		local b = ((c >> 10) & 0x1f) * flashAmount
		pokew(ramaddr'blendColor', r | (g << 5) | (b << 10) | 0x8000)
		blend(4)	-- add with constant color
		rect(0, 0, UI.size.x * 8, UI.size.y * 8, colors.black)
		blend(-1)
		poke(ramaddr'HD2DFlags', 0)
	end

--]=]
--[=[ does using spr() over rect() fix anything?
-- this is all probably because i have multiple color attachments and blend with multiple color attachments is undefined
--  unless you use glEnablei(GL_BLEND, attachment#), but that's not available until GLES 3.2, which means it's not in WebGL 2....
	--if fadeAmount <= 0 then return end
	local l = math.floor(31 * fadeAmount)
	local c = l
		| (l << 5)
		| (l << 10)
		| 0x8000	-- does alpha matter for subtract blend with constant color?
	--pokew(ramaddr'blendColor', c)
	blend(6)	-- subtract from constant color
	-- is solid color my lightmap problem?
	local blendColorIndex = 0
	local palAddr = blobaddr('palette', 0)
	pokew(palAddr + (blendColorIndex << 1), c)
	--[[
	rect(0, 0, UI.size.x * 8, UI.size.y * 8, colors.white)	-- push/pop palette also?
	--]]
	-- [[
	local sheetAddr = blobaddr('sheet', 8)
	for i=0,15 do
		for j=0,15 do
			poke(sheetAddr + (i + 256 * (j + 240)), blendColorIndex)
		end
	end
	spr(
		(0 << 1) | (15 << 6) | (8 << 10),	-- lower left sheet 8 is empty...
		2, 2,
		nil,
		UI.size.x / 8, UI.size.y / 8,
		nil, nil, nil, nil
	)
	--]]
	--[[
	TODO this will fade black but notice, the lighting is in post-processing, so it hasnnt been applied yet.
	so specular can still make this lighter
	so i really need a 'flush lighting' peek function ...
	--]]
	blend(-1)
--]=]
end

return scene
