----------------------------------------------------------------
-- THE GENERATED SCRIPT'S BINDING LAYER                       --
----------------------------------------------------------------
-- this isn't just event-script env, but rather for event/world/vehicle/object
-- object and event use the same API
-- world needs an extra wrapper "worldScript"
-- vehicle ... ???

local range = require 'ext.range'
local vec3 = require 'vec.vec3'
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local dirForIndex = require 'util'.dirForIndex
local fork = require 'util'.fork
local join = require 'util'.join
local threads = require 'util'.threads
local anims = require 'anims'
local charBaselineStats = require 'charstats'.charBaselineStats
local charNames = require 'charstats'.charNames	-- 1-based

-- TODO if it is pulling a lot from require 'ff6.gamestate'
--  then maybe don't put those functions in ff6.gamestate
--  maybe just put them here
--  and if both this and monster-battle-script use the same gamestate
--  maybe they should use the same env binding layer? idk.

--[[
when integrating with save(), what to save ...
- current 16 character stats
- current map
- gameState's mapFlags
- view position? or nah?
- currentPartyIndex
- partyCharIndexes ... and maybe a mapping between them and the underlying entity system? or to the client.armies[i].ents[j] ?
- and then the underlying save-client-armies system
--]]

-- ok I'll stuff the generated functions here I guess

local env = setmetatable({}, {__index=_G})
setfenv(1, env)

-- here's where functions that the generated code calls to intermediate with my F.C."ROM"s stuff.

-- TODO move gameState to here?
-- or just put common envs between event-env and monster-battle-script-env in gameState?
local gameState = require 'ff6.gamestate'
local formationBattle = gameState!.formationBattle

-- used by events env:
sleep = require 'util'.sleep
battleFlagSet = gameState!.battleFlagSet
battleFlagGet = gameState!.battleFlagGet
setMap = gameState!.setMap
sortObjects = gameState!.sortObjects
getWalkSpeedFromFF6 = gameState!.getWalkSpeedFromFF6
getDirFromFF6 = gameState!.getDirFromFF6
mapFlagIndex = gameState!.mapFlagIndex
mapFlagGet = gameState!.mapFlagGet
mapFlagSet = gameState!.mapFlagSet


-- gameState?
-- or is this saved ever?
-- var #6 is # dragons left ... thats saved? i think?
eventVars = range(0,7):mapi(|i| (0, i)):setmetatable(nil)
eventVarCmp = |value, cmp|do
	-- wait is it returned to the var, or stored somewhere else?
	if value < cmp then return 1 end
	if value > cmp then return 2 end
	return 0
end

endScript=|| print'endScript'

-- called when an event-script ends or when a mid-event battle begins
scriptStopUserControl = ||do
	local gameState = require 'ff6.gamestate'
	local client = gameState!.client
	-- on start thread
	gameState.userControl = false
	client.view.manual = true
	gameState.refreshClientControl()
	for _,ent in ipairs(gameState.characters) do
		-- reset walk speed ...
		ent.walkSpeed = 3.25
		-- reset all our animations before entering into script
		ent.seq = nil
	end
	client.armies[gameState.currentPartyIndex].client = nil	-- don't do auto-follow or touch-triggers
end

-- called when an event-script begins or when a mid-event battle ends
scriptStartUserControl = ||do
	local gameState = require 'ff6.gamestate'
	local client = gameState!.client
	--[[ do we always regain party control after the event script ends?
	client.canTurnCamera = true
	client.canControlLeader = true
	--- have view follow party
	client.view.manual = false
	--]]
	-- [[
	-- should ending script always restore control?
	gameState.userControl = true
	-- should it always restore view to follow player?
	--gameState.screenLocked = false
	gameState.refreshClientControl()
	--]]
	for _,ent in ipairs(gameState.characters) do
		-- reset walk speed ...
		ent.walkSpeed = 3.25
		-- reset all our animations before entering into script
		ent.seq = nil
	end
	-- set the current army to the client's armies so that the touch-triggers register (TODO such a mess...)
	client!.armies[gameState.currentPartyIndex].client = client
end

-- call a callback associated with a character-index
--  based on whether that character's flag is set (flags 416-431)
-- this must be first-come first-serve because $0a0857 they do multiple charSwitch cmds for each chacter...
charSwitch = |opts|do
	for _,opt in ipairs(opts) do
		local charIndex, cb = table.unpack(opt)
		assert.ge(charIndex, 0)
		assert.lt(charIndex, 16)	-- or do party indexes work?
		if mapFlagGet(mapFlagIndex.charSwitchFlags+charIndex) then
			return cb()
		end
	end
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
getObj = |objIndex| do
	if objIndex < 16 then
		local ch = gameState.characters[1+objIndex]
		if not ch then error("failed to find character "..objIndex) end
		return ch
	end
	if objIndex < 48 then
--print('getting NPCs', objIndex-16)
--print('currentStage has', #gameState.currentStage.npcs)
		local charIndex = 1 + objIndex - 16
		local ch = gameState.currentStage.npcs[charIndex]
		--if not ch then error("failed to find obj "..objIndex.." == npc "..charIndex) end
		return ch
	end
	if objIndex == 48 then
		-- hmm how to handle view-as-object stuff...
		if not gameState.view then error("how did you lose the view?") end
		return gameState.view
	end
	if objIndex < 53 then
--print('getting party')
--print('currentPartyIndex', gameState.currentPartyIndex)
--print('parties')
--print(getfenv(0).require'ext.tolua'(gameState.partyCharIndexes))
		local partyCharIndex = 1 + objIndex - 49
		local charIndex = gameState.partyCharIndexes[gameState.currentPartyIndex][partyCharIndex]
		if charIndex == 255 then
-- happens often:
--print("!!! getting empty party slot! obj "..objIndex.." partyCharIndex "..partyCharIndex.." charIndex "..charIndex)
			return
		end
		local ch = gameState.characters[1+charIndex]
		if ch == nil then error("failed to find obj "..objIndex.." partyCharIndex "..partyCharIndex.." charIndex "..charIndex) end
		return ch
	end
	error("got unknown objIndex "..tostring(objIndex))
end

charResetStats = |charIndex, statsIndex|do
print('charResetStats', charIndex, statsIndex)
	local char = gameState.characters![1+charIndex]
	local stats = charBaselineStats![1+statsIndex]
	for k,v in pairs(stats) do
		-- TODO setters? for jobs?
		char[k] = v
	end

	-- everything8215/ff6/src/field/event.asm EventCmd_40
	-- looks like you should also clear active and visible
	-- and also what party it is in , what slot it is in in that party ,etc
	char.hidden = true
	char.scriptDeleted = true
end

--[[
1,2,3 = controllable parties
0 = not in a party
... wait does this do the same as partySetChars,
 or is it separate?

errors if the party is full
--]]
charSetParty = |charIndex, partyIndex|do
print('charSetParty', charIndex, partyIndex)
	if partyIndex == 0 then partyIndex = 4 end	-- make 1-based index and 1:1 with .armies[]

	assert.ge(partyIndex, 1)	-- 1-3 = used parties
	assert.le(partyIndex, 4)	-- 4 = party of unused characters
	if charIndex == 255 then return end
	local char = gameState.characters![1+charIndex]
	-- remove from all
	for i,p in pairs(gameState.partyCharIndexes) do
		for j=1,#p do
			if p[j] == charIndex then
				--[[ only keep party #4 compact
				if i == 4 then
					table.remove(p, j)
					table.insert(p, 255)
				else
					p[j] = 255
				end
				--]]
				-- [[ keep all compact?
				-- this is because
				-- at the narshe-locke intro,
				-- it adds locke then removes terra, vicks, wedge)
				-- Locke is added to the party sortObjects()
				-- I guess by here the party should be {1, 255, 255, 255} i.e locke in first slot
				-- but locke is getting put in the 2nd slot (cuz he's added when terra is already there before she gets deleted)
				-- ... and that makes it so the next objSetVisible 50/51/52 false makes Locke invisible
				table.remove(p, j)
				table.insert(p, 255)
				--]]
			end
		end
	end
	-- move the char ent to its individual army
	local charArmy = gameState.client.armies![4]
	charArmy:addEnt(char)

	-- TODO, if we put all our party ents in other groups then this will be a group without a leader......
	charArmy.leader = charArmy.ents[1]

	-- add to party
	local p = gameState.partyCharIndexes![partyIndex]

	for _,j in ipairs(range(1, #p)) do
		if p[j] == 255 then
			p[j] = charIndex
			-- set ent to party-army
			-- TODO ... what positions?  char prev pos? party leader pos?
			char:moveToStage(gameState.currentStage, char.standPos)
			-- otherwise for partyIndex==4 it should already be there
			goto done
		end
	end
	error("failed to move char "..charIndex.." to party "..partyIndex)

::done::

	--  don't trust army to line up,
	-- instead rebuild army.ents to match partyCharIndexes[partyIndex]
	local partyArmy = gameState.client.armies![partyIndex]
	-- assume the ents in partyArmy are all in characters[]
	-- remove all this party's characters
	for _,i in ipairs(p) do
		if i ~= 255 then
			local ch = gameState.characters[1+i]
			ch.army?:removeEnt(ch)
			assert.eq(ch.army, nil)
		end
	end
	assert.eq(#partyArmy.ents, 0)
	partyArmy.leader = nil
	-- add them to the party army
	for _,i in ipairs(p) do
		if i ~= 255 then
			local ch = gameState.characters[1+i]
			partyArmy:addEnt(ch)
		end
	end
	if #partyArmy.ents > 0 then assert.eq(partyArmy.leader, partyArmy.ents[1]) end

	--[[ and also refresh deleted/hidden state?
	-- doing this for Locke intro, going from Terra in party , to  charSetParty 1->1, 0->0, then objSetVisible all but leader...
	-- but this still sets locke to 2nd-from-leader, whicch would still auto-hide him...
	-- maybe always visible newly created objs?
	if partyIndex == gameState.currentPartyIndex then
		for _,e in ipairs(partyArmy.ents) do
			e.scriptDeleted = false
			e.solid = e == e.army.leader
			e.hidden = e ~= e.army.leader
		end
	end
	--]]
	--[[ just make it visible?
	-- helps with locke&terra intro
	-- but bad with vicks&wedge intro, it reveals them...
	if partyIndex == 4 then
		char.scriptDeleted = true
		--char.hidden = false
		--char.solid = true
	else
		char.scriptDeleted = false
		char.hidden = false
		char.solid = true
	end
	--]]
	-- [[
	-- everything8215/ff6/src/field/event.asm EventCmd_3f
	-- hmm I see pop char, and then it assigns the party and char slot
	-- does it not touch flags?
	-- `lda...; and #$e0; ora $1a; sta ...;`
	-- looks like it preserves #$c0 hidden and active flags
	--]]

	-- somewhere in here things are going out of sync ...
	-- so I'll refresh the partyCharIndexes[4] here ...
	do
		local partyIndex = 4
		local unusedPartyIndexes = gameState.partyCharIndexes[partyIndex]
		for i=1,#unusedPartyIndexes do unusedPartyIndexes[i] = nil end
		local entArmy = gameState.client.armies[partyIndex]
		for entArmyIndex,oent in ipairs(entArmy.ents) do
			local charIndex = gameState.characters:findi(oent)	-- 1-based
			assert(charIndex, "found a ent in army that wasn't a character...")
			unusedPartyIndexes[entArmyIndex] = charIndex-1
		end
		for i=#unusedPartyIndexes+1,16 do
			unusedPartyIndexes[i] = 255
		end
	end
end

-- TODO how is this different from objSetName?
charSetName=|charIndex, nameIndex|do
	local newname = charNames[1+nameIndex]
print('charSetName', charIndex, nameIndex, newname)
	local obj = getObj(charIndex)
	if not obj then return end
	obj.name = newname
end

charNameChange=|charIndex|do
print('charNameChange', charIndex)
	local obj = getObj(charIndex)
	if not obj then return end
	-- TODO let the user change names
end

giveGP = |gp|do
	-- is it "give gp" or is it "set gp" ?
	gameState.client.gold += gp
end
takeGP = |gp|do
	mapFlagSet(mapFlagIndex.notEnoughGP, false, true)
	local client = gameState.client
	if client.gold < gp then
		mapFlagSet(mapFlagIndex.notEnoughGP, true, true)
	else
		client.gold -= gp
	end
end

giveItem = |item|do
	local Item = require 'item'
	if Item:isa(item) then
	elseif type(item) == 'number' then
		if item == 255 then return end	-- empty
		item = require 'dbgen'.getItem(item)
		if not item then return end	-- or warn or error?
	elseif type(item) == 'string' then
		local items = require 'items'
		item = items![item]	-- or warn?
	else
		error("idk how to giveItem "..tostring(item))
	end
	-- TODO which army to add items to?
	gameState.client:addItem(item)
end

giveEsper = |esperIndex|do
	esperIndex -= 54	-- because in-script they are +54 idk why
	giveItem(256+esperIndex)
end

takeEsper = |esperIndex|do
	esperIndex -= 54	-- because in-script they are +54 idk why
	takeItem(256+esperIndex)
end

-- maybe this is the variable that really determines whether the view tracks the party or not?
setUserControl = |value|do
print('setUserControl', value)
	-- "true" means "can control" right?
	-- idk that this is what I think it is ...
	-- this is called before entering the 3-party battle...
	gameState.userControl = value
	--[[ NOTICE gameState.userControl == false doesn't always mean manual-view == true
	-- namely: stage after 3-way-moogle battle
	-- and lete river
	maybe only refresh controls when setting control to true?
	--]]
	gameState.refreshClientControl()
end

--[[
intro has a bunch of setMap() then setScreenLocked(true)
maybe setScreenLocked(true) means "follow the view"
and setScreenLocked(false) means "follow the party" ?
and setting map always calls setScreenLocked(false) ?
--]]
setScreenLocked = |value|do
print('setScreenLocked', value)
-- "false" means "can control" right? no.
	-- "false" means "follows party" ... ?
	gameState.screenLocked = value
	gameState.refreshClientControl()

	-- TODO update properties set in scriptStartUserControl
end

-- what was I using this for?
local charEntGetIndex=|e|(
	 (gameState.characters:findi(e)
		or error("couldn't find army ent in characters...")
	)-1
)

setCharSwitchFlags=|cond|do
	print('setCharSwitchFlags', cond)
	for i=0,15 do
		mapFlagSet(mapFlagIndex.charSwitchFlags+i, false, true)
	end
	if cond == 0xde then
	--0xde = all characters in the current active party.
		for _,charIndex in ipairs(gameState.partyCharIndexes[gameState.currentPartyIndex]) do
			if charIndex ~= 255 then
				mapFlagSet(mapFlagIndex.charSwitchFlags+charIndex, true, true)
			end
		end
	elseif cond == 0xdf then
	--0xdf = all characters that are currently active objects.
		for i=0,15 do
			mapFlagSet(mapFlagIndex.charSwitchFlags+i, not gameState.characters[1+i]?.scriptDeleted, true)
		end
	elseif cond == 0xe0 then
	--0xe0 = all initialied characters (name, properties, etc)
		for i=0,15 do
			mapFlagSet(mapFlagIndex.charSwitchFlags+i, mapFlagGet(mapFlagIndex.charInitFlags+i), true)
		end
	elseif cond == 0xe1 then
	--0xe1 = all characters available in the party select screen
		for i=0,15 do
			mapFlagSet(mapFlagIndex.charSwitchFlags+i, mapFlagGet(mapFlagIndex.charAvailFlags+i), true)
		end
	elseif cond == 0xe2 then
	--0xe2 = the topmost character in the party (/ leader)
		for _,charIndex in ipairs(gameState.partyCharIndexes[gameState.currentPartyIndex]) do
			if charIndex ~= 255 then
				mapFlagSet(mapFlagIndex.charSwitchFlags+charIndex, true, true)
				break
			end
		end
	elseif cond == 0xe3 then
	--0xe3 = all characters in all parties
		for i=1,3 do
			for _,charIndex in ipairs(gameState.partyCharIndexes[i]) do
				if charIndex ~= 255 then
					mapFlagSet(mapFlagIndex.charSwitchFlags+charIndex, true, true)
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

-- tracks which characters the script cutscenes want to track the view
-- (separate of the battle, which is handled by charSetParty.  not confusing at all.)
--mapPartyChars = {}
partySetChars = |...|do
print('partySetChars{'..table{...}:concat','..'} when party #'..gameState.currentPartyIndex..' was {'..table.concat(gameState.partyCharIndexes[gameState.currentPartyIndex], ',')..'}')
	mapPartyChars = {...}
	for i=#mapPartyChars,1,-1 do
		if mapPartyChars[i] == 255 then
			table.remove(mapPartyChars, i)
		end
	end
end

-- everything8215's docs say this should "give user control"
-- but this is called lots in the intro script while there isnt yet given control...
-- maybe it means "set the user-controlled party" ?
partySetActive = |partyIndex|do
print('partySetActive', partyIndex)
	assert.ge(partyIndex, 1)
	assert.le(partyIndex, 3)
	-- what does partySetActive(0) mean?
	-- can't use ?. and assignment?
	gameState.currentPartyIndex = partyIndex
	gameState.client.army = gameState.client.armies[gameState.currentPartyIndex]
end

partySetMap = |partyIndex, mapIndex|do
print('partySetMap', partyIndex, mapIndex)
	assert.ge(partyIndex, 1)
	assert.le(partyIndex, 3)
	local army = gameState.client.armies[partyIndex]
	-- TODO to what position on the stage?
	local Stages = require 'stages'
	local destStage = Stages.loadStage(Stages.stageIndexForName!["generated maps #"..math.floor(mapIndex)])
	army:moveToStage(destStage)

	--[[
	maybe this is reveal-all?
	but what hides parties?
	it looks like, in map51_npc2() after you defeat the boss,
	it hides the party leaders of the other two groups
	also charSetParty(0..15, 0) and/or deleteObj(0..15) to make the party empty also might hide the party ...
	aha it is map flag 462 - enablePartySwitching
	(TODO does it hide or delete them?)
	--]]
	--army.hidden = false
	for _,e in ipairs(army.ents) do
		e.hidden = false
		e.solid = true
	end
end

-- ???
-- let me guess, this copies from 'partySetChars' sram contents to 'charSetParty' whatever contents
-- it usually come right after objSetVisible on 49, 50, 51, 52
updateParty=||do
print('updateParty')
	--[=[
	for _,e in ipairs(gameState.client.army.ents) do
		--[[
		it's called in tritoch cave right before changing to arvis' house
		it's called in arvis' house after showing the dogs outside
		but it's called in lete river after calling objSetVisible 49/50/51/52 to true/false/false/false
		so in that case it is bad to reset visibility of the team
		--]]
		--e.hidden = false
		--[[
		but looks like the disasm says chars not used are removed from map
		so .... use .scriptDeleted?
		hmm actually the narshe script manually deletes unused characters after selection, hmm
		so maybe this should clear all char del flags?
		ok this is gonna un-delete chars, argument is because everything8215's event-cmd $47 `update_party` calls `GetTopChar` which I think does this?
			nah GetTopChar reveals top-party that is active, doesn't say it sets active
		--]]
		e.scriptDeleted = false
	end
	--]=]
	-- everything8215/ff6/src/field/event.asm EventCmd_47 ("update party objects") calls GetTopChar which sets the top character to visible
	for _,e in ipairs(gameState.client.army.ents) do
		e.hidden = e ~= e.army.leader
	end
end

-- cmd 0x7b
restorePreviousParty=||do
print('TODO restorePreviousParty')
end

-- cmd 0x82
resetPreviousParty=||do
print('TODO resetPreviousParty')
end

-- this is run from object-script mode I guess?
-- or it can be (for the baddies walking to terra)
-- but also can be in map npc events like map51_npc3
curPartySetPos=|x,y|do
print('TODO curPartySetPos', x, y)
end

--[[
since ff6 is assigning props to objs before 'creating' them,
 this function just moves them from the void stage to the active stage

but this is called before the stage is loaded
whereas in my game, stages need to be loaded before you put ents in them

so this function is just gonna flag objs as 'created' or not, idk what to do with that info
--]]
createObj = |objIndex|do
print('createObj', objIndex)
	local obj = getObj(objIndex)
	if not obj then return end

	-- everything8215/ff6/src/field/event.asm EventCmd_3d
	if not obj.scriptDeleted then return end	-- already created
	obj.scriptDeleted = false	-- set enabled
	obj.hidden = true			-- set hidden
end

-- more than just hidden?
-- looking at everything8215's disasm,
-- this clears animation data
deleteObj = |objIndex|do
print('deleteObj', objIndex)
	local obj = getObj(objIndex)
	if not obj then return end

	-- everything8215/ff6/src/field/event.asm EventCmd_3e
	if obj.scriptDeleted then return end	-- already deleted
	obj.scriptDeleted = true	-- set disabled
	obj.hidden = true			-- set hidden
end

objSetSprite = |objIndex, spriteIndex| do
	local obj = getObj(objIndex)
	if not obj then return end
	obj.anim = anims![1+spriteIndex]
end

-- this is for animation sequence playbacks
-- from everything8215's mapSpriteActions:
local actionToSeq = {
	[0x00] = {seq='frame'..0x00},	-- Walking Down 1
	[0x01] = {seq='frame'..0x01},	-- Facing Down
	[0x02] = {seq='frame'..0x02},	-- Walking Down 2
	[0x03] = {seq='frame'..0x03},	-- Walking Up 1
	[0x04] = {seq='frame'..0x04},	-- Facing Up
	[0x05] = {seq='frame'..0x05},	-- Walking Up 2
	[0x06] = {seq='frame'..0x06},	-- Walking Left 1
	[0x07] = {seq='frame'..0x07},	-- Facing Left
	[0x08] = {seq='frame'..0x08},	-- Walking Left 2
	[0x09] = {seq='frame'..0x09},	-- Kneeling, Facing Left
	[0x0A] = {seq='frame'..0x0A},	-- Ready to Attack, Facing Left
	[0x0B] = {seq='frame'..0x0B},	-- Hit
	[0x0C] = {seq='frame'..0x0C},	-- Facing Left, Battle
	[0x0D] = {seq='frame'..0x0D},	-- Back Arm Raised, Facing Left
	[0x0E] = {seq='frame'..0x0E},	-- Front Arm Raised, Facing Left
	[0x0F] = {seq='frame'..0x0F},	-- Arms Up, Facing Left
	[0x10] = {seq='frame'..0x10},	-- Casting 1
	[0x11] = {seq='frame'..0x11},	-- Casting 2
	[0x12] = {seq='frame'..0x12},	-- Knocked Out
	[0x13] = {seq='frame'..0x13},	-- Eyes Closed, Facing Down
	[0x14] = {seq='frame'..0x14},	-- Winking
	[0x15] = {seq='frame'..0x15},	-- Eyes Closed, Facing Left
	[0x16] = {seq='frame'..0x16},	-- Arms Up, Facing Down
	[0x17] = {seq='frame'..0x17},	-- Arms Up, Facing Up
	[0x18] = {seq='frame'..0x18},	-- Angry
	[0x19] = {seq='frame'..0x19},	-- Waving 1, Facing Down
	[0x1A] = {seq='frame'..0x1A},	-- Waving 2, Facing Down
	[0x1B] = {seq='frame'..0x1B},	-- Waving 1, Facing Up
	[0x1C] = {seq='frame'..0x1C},	-- Waving 2, Facing Up
	[0x1D] = {seq='frame'..0x1D},	-- Laughing 1
	[0x1E] = {seq='frame'..0x1E},	-- Laughing 2
	[0x1F] = {seq='frame'..0x1F},	-- Surprised
	[0x20] = {seq='frame'..0x20},	-- Looking Down, Facing Down
	[0x21] = {seq='frame'..0x21},	-- Looking Down, Facing Up
	[0x22] = {seq='frame'..0x22},	-- Looking Down, Facing Left
	[0x23] = {seq='frame'..0x23},	-- Head Turned Left, Facing Down
	[0x24] = {seq='frame'..0x24},	-- Wagging Finger 1
	[0x25] = {seq='frame'..0x25},	-- Wagging Finger 2
	[0x26] = {seq='frame'..0x26},	-- Terra: Crying
	[0x27] = {seq='frame'..0x27},	-- Tent
	[0x28] = {seq='frame'..0x28},	-- Knocked Out, Alternate
	-- TODO how about these...
	-- I don't think I'e extracted them ...
	[0x29] = {seq='wave'},	-- NPC: Special
	[0x2A] = {seq='wave'},	-- NPC: Waving 1
	[0x2B] = {seq='wave'},	-- NPC: Waving 2
	[0x2C] = {seq='frame32'},	-- NPC: Looking Down
	[0x2D] = {seq='frame38'},	-- NPC: Special
	[0x2E] = {seq='frame8'},	-- Riding 1
	[0x2F] = {seq='frame7'},	-- Riding 2
	[0x30] = {seq='frame25'},	-- Ramuh: Raising Staff
	[0x31] = {seq='frame19'},	-- Ramuh: Eyes Closed
	[0x32] = {seq='frame34'},	-- Special Animation: Frame 1
	[0x33] = {seq='frame35'},	-- Special Animation: Frame 2
	[0x34] = {seq='frame36'},	-- Special Animation: Frame 3
	[0x35] = {seq='frame37'},	-- Special Animation: Frame 4
	[0x36] = {seq='frame29'},	-- Opera Singer: Mouth Open
	[0x37] = {seq='frame30'},	-- Opera Singer: Mouth Closed
}
objAction = |objIndex, actionIndex, hflip| do
	local obj = getObj(objIndex)
	if not obj then return end
	-- TODO hflip versus dirIndex ... and boolean vs nil ...
	obj.hflip = hflip
	local info = actionToSeq[actionIndex]
	if not info then return end
	if info.dir then obj.dirIndex = info.dir end
	if info.seq then
		-- ... for how long?
		obj:runAnim(
			info.seq,
			1,	-- how many anim frames?
			6	-- anim fps?
		)
		--obj.seq = info.seq
	end
end

objEnableCollisionEvent = |objIndex, enabled|do
	local obj = getObj(objIndex)
	if not obj then return end
	obj.hflip = hflip
	if not enabled then
		obj.touch = nil
		-- will this also clear the current object-script thread as well?
		-- (can't tell yet, so far the only time this function gets called is with 'true' by map 50's script for doing the moogle 3-party battle...)
	else
		obj.touch = |:,other|do
			local army = other.army
			if not army then return end
			local client = army.client
			if not client then return end

			--[[
			TODO ... pause all other running scripts
			in fact, should that TODO be applied to all mapTouch's, or all runEvent's?

			narshe locke/mog protect terra battle...
			event script is running / thread is in eventThreads ...
			last command is setMap 51, which calls map51_start ...
			... that will create the walk threads,
			... then it will end.
				no more eventThreads while the monsters walk.
				only objScriptThreads , which are separate ...
			--]]
			if eventIsRunning() then return end

			--[[ run the object interaction script on-touch
			self?:onAct(other, client)
			--]]
			-- [[ ... or, do this on the objScript
			-- (that's why the approaching NPCs in the 3-party battle of the Narshe Mines don't keep walking after they touch you, right?)

			-- will block be problematic if the callback removes the thread from the pool....
			local block = true

			-- what if two are issued for the same object?
			-- do we block until the first is finished?
			local oldth = gameState.objScriptThreads[objIndex]
			if oldth and coroutine.status(oldth) == 'suspended' then
				threads:remove(oldth)
				-- TODO if the old objScript was setup with block=true then it will be stuck forever ...
				-- ... at least until that blocking thread also gets overwritten...
				-- ... maybe there's nothing wrong with that?
				-- this is going to happen, esp with the 3 way battle
				--print('!!! WARNING !!! objScript called when the object already had a script')
				--print(traceback())
			end

			local th = fork(self.onAct, self, other, client)
			gameState.objScriptThreads[objIndex] = th
			if block then
				join(th)
				gameState.objScriptThreads[objIndex] = nil
			end
			--]]
		end
	end
end

-- probably turns off/on walking animation for objMove
-- since objMove controls lete river boat
-- and otherwise you'd see your party walking through the river
objDisableAnimation = |objIndex|do end
objEnableAnimation = |objIndex|do end

-- TODO how is this different from charSetName?
objSetName = |objIndex, nameIndex|do
	local newname = charNames[1+nameIndex]
print('objSetName', objIndex, nameIndex, newname)
	local obj = getObj(objIndex)
	if not obj then return end
	obj.name = newname
end

-- map19_touch4 is a great example that obj setters for empty objects just do nothing
--  who knows maybe they set the state without the object present, and that means I'll have to start tracking the object state here even if there's no object...
objSetVisible = |objIndex, visible|do
print('objSetVisible', objIndex, visible)
--print('currentPartyIndex', gameState.currentPartyIndex)
	-- TODO lhs ?. that just skips the statement on fail
	--getObj(objIndex).hidden = not visible
	local hidden = not visible
	local obj = getObj(objIndex)
	if not obj then return end

	-- per everything8215/ff6/src/field/event.asm's EventCmd_41
	-- it looks like, for 'show object', if it's deleted then don't change its visibillity
	if not hidden and obj.scriptDeleted then return end

	obj.hidden = hidden
end

objSetSolid = |objIndex, solid|do
print('objSetSolid', solid)
--print('currentPartyIndex', gameState.currentPartyIndex)
--print('objIndex', objIndex, 'obj', getObj(objIndex))
	local obj = getObj(objIndex)
	if not obj then return end
	obj.solid = solid
end

objSetScript = |objIndex, f|do
	local obj = getObj(objIndex)
	if not obj then return end
	local npcAct = require 'ff6.stage-env'.npcAct
	obj.onAct = |...| npcAct(f, ...)
end

objSetPal = |objIndex, palIndex|do
--print'objSetPal'
--print('currentPartyIndex', gameState.currentPartyIndex)
--print('objIndex', objIndex, 'obj', getObj(objIndex))
	local obj = getObj(objIndex)
	if not obj then return end
	obj.palette = paletteBlobIndexForName!['Characters #1'] + (palIndex >> 4)
	obj.paletteOffset = (palIndex & 0xf) << 4
end

-- TODO convert the object-commands to objIndex for consistency

--[[
from everything8215's notes:
... * (60 frames/second) * (1 tile / 16 pixels) = * 60/16
0 = 1/4 pixels/frame = 0.9375 tiles/second
1 = 1/2 pixels/frame = 1.875 tiles/second
2 = 1 pixels/frame = 3.25 tiles/second (normal walking speed)
3 = 2 pixels/frame = 7.5 tiles/second (sprint shoes)
4 = 4 pixels/frame = 15 tiles/second
5 = 8 pixels/frame = 30 tiles/second (object-script only)
--]]
objSetSpeed = |objIndex, walkSpeed|do
--print'objSetSpeed'
--print('currentPartyIndex', gameState.currentPartyIndex)
--print('objIndex', objIndex, 'obj', getObj(objIndex))
	local obj = getObj(objIndex)
	if not obj then return end
	obj.walkSpeed = getWalkSpeedFromFF6(walkSpeed)
end

objSetPos = |objIndex, x, y|do
print('objSetPos', objIndex, x, y)
	if not gameState.currentStage then
		print("!!! WARNING !!! objSetPos can't y-flip without a stage")
	else
		y = gameState.currentStage.size.y - 1 - y
	end
	local obj = getObj(objIndex)
	if not obj then return end
	obj:setStandPos(x, y, -1)
end

objScrollTo = |objIndex|do
	local obj = getObj(objIndex)
	if not obj then return end
	-- skip pathfinding:
	local l = math.max(1, math.ceil(math.sqrt(
		(obj.standPos.x - gameState.view.standPos.x)^2
		+ (obj.standPos.y - gameState.view.standPos.y)^2
	)))
	gameState.view:walkAlongPath(range(0, l):mapi(|i| do
		local f = i / l
		return vec3(
			gameState.view.standPos.x + (obj.standPos.x - gameState.view.standPos.x) * f,
			gameState.view.standPos.y + (obj.standPos.y - gameState.view.standPos.y) * f,
			-1
		)
	end))
end

objSetDir = |objIndex, ff6dir|do
	-- convert from theirs (clock hand) to mine (graph angle)
	local obj = getObj(objIndex)
	if not obj then return end
	obj.dirIndex = getDirFromFF6(ff6dir)
end

objMove = |objIndex, ff6dir, dist| do
	objSetDir(objIndex, ff6dir)
	local obj = getObj(objIndex)
	if not obj then return end
	local v = dirForIndex[obj.dirIndex]
	obj:walkAlongPath(
		range(0,dist):mapi(
			|i| obj.standPos + v * i
		)
	)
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
objMoveDiag = |objIndex, moveCmd| do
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

objJump = |objIndex|do
end

objJumpHigh = |objIndex|do
end

objScript = |args|do
	local objIndex = args!.objIndex
	local block = args.block
	local th = fork(args!.cb, objIndex)
	-- what if two are issued for the same object?
	-- do we block until the first is finished?
	local oldth = gameState.objScriptThreads[objIndex]
	if oldth and coroutine.status(oldth) == 'suspended' then
		threads:remove(oldth)
		print('!!! WARNING !!! objScript', objIndex, 'called when the object already had a script')
	end

	gameState.objScriptThreads[objIndex] = th
	if block then
		join(th)
		gameState.objScriptThreads[objIndex] = nil
	end
end
objWaitFor = |objIndex| do
	join(gameState.objScriptThreads[objIndex])
	gameState.objScriptThreads[objIndex] = nil
end

-- in fact this function can be called from event-cmds and object-cmds, so TODO obj->objIndex
objSetVehicle = |objIndex, vehicleIndex, showRider| do
print('objSetVehicle', objIndex, vehicleIndex, showRider)
	local obj = getObj(objIndex)
	if not obj then return end

	-- .vehicle == 'magitek' is driven by the ff6-status-flags
	-- this is separate, for event-scripts, not for battle.
	-- npcs will use this for vehicles
	-- chars will use this for vehicles mid-event-script, and status for vehicles out-of-event-script
	obj.eventVehicle = gameState.vehicleNames[vehicleIndex]

	-- is this "show rider" flag, or is this really "objSetVisible" flag?
	-- is this always 'false' for vehicle==0?
	obj.vehicleHideRider = not showRider
end

objIncHP=|objIndex, x|do
	local obj = getObj(objIndex)
	if not obj then return end
	if x == math.huge then
		obj.hp = obj:stat'hpMax'
	else
		obj.hp += x
	end
end

objIncMP=|objIndex, x|do
	local obj = getObj(objIndex)
	if not obj then return end
	if x == math.huge then
		obj.mp = obj:stat'mpMax'
	else
		obj.mp += x
	end
end

objSetFullHPMP=|objIndex|do
	objIncHP(objIndex, math.huge)
	objIncMP(objIndex, math.huge)
end

objOptEquip = |objIndex|do
	print('objOptEquip', objIndex)
end
objUnequipAll = |objIndex|do
	print('objUnequipAll', objIndex)
end

-- vanilla game effect flags
local effectFlagNames = table{
	-- ff6.util.Effect1
	'Dark',					-- 0x0001
	'Zombie',				-- 0x0002
	'Poison',				-- 0x0004
	'Magitek',				-- 0x0008 ... there's no Magitek attribute, instead I hardcode it to the ent.vehicle == 'magitek' flag (used by both entity and battleent)
	'Clear',				-- 0x0010
	'Imp',					-- 0x0020
	'Petrify',				-- 0x0040
	'Mortal',				-- 0x0080 ... there's no Mortal attribute yet
	-- ff6.util.Effect4
	'Rage',					-- 0x0100 ... there's no Rage attribute yet
	'Frozen',				-- 0x0200
	'Reraise',				-- 0x0400
	'Morphed',				-- 0x0800
	'Casting',				-- 0x1000 ... there's no Casting attribute yet
	'RemovedFromBattle',	-- 0x2000
	'Interceptor',			-- 0x4000
	'Float',				-- 0x8000
}
local effectFlagForName = effectFlagNames
	:mapi(|name,i| ((1<<(i-1)), name))
	:setmetatable(nil)

-- get the uint16 of the status based on the attributes[] of the entity
-- used by save.lua
getEntEffectFlagsInt = |ent|do
	local statusFlags = 0
	for _,name in ipairs(effectFlagNames) do
		if name == 'Magitek' then
			if ent.vehicle == 'magitek' then
				statusFlags |= effectFlagForName[name]
			end
		else
			-- ?: because ent could be Entity which doesn't have Attribute system at the moment...
			if ent?:hasAttribute(name) then
				statusFlags |= effectFlagForName[name]
			end
		end
	end
	return statusFlags
end
-- used by save.lua ... so not called in-event or in-battle, so we can set vehicle here
setEntEffectFlagsInt = |ent,statusFlags|do
	for _,name in ipairs(effectFlagNames) do
		if 0 ~= statusFlags & effectFlagForName[name] then
			if name == 'Magitek' then
				ent.vehicle = 'magitek'
			else
				-- TODO just attributes?
				ent:setAttribute(name)
			end
		end
	end
end

-- character commands ... but are all character commands really object commands, that htey can be chars 0-15 and also objs 49-52 ?
-- TODO map flags to attributes and add/remove those.
objStatusOr = |objIndex, statusFlags|do
print(('objStatusOr(%d, 0x%04x)'):format(objIndex, statusFlags))
	--getObj(objIndex).statusFlags |= statusFlags
	local obj = getObj(objIndex)
	if not obj then return end
	for _,name in ipairs(effectFlagNames) do
		if 0 ~= statusFlags & effectFlagForName[name] then
			if name == 'Magitek' then
				obj.vehicle = 'magitek'
			else
				-- TODO just attributes?
				obj:setAttribute(name)
			end
		end
	end
	-- wait is magitek status-8 or is it vehicle-2 ?
	-- or is it both?
	-- or is one the sprite and the other the battle command?
end

objStatusAnd = |objIndex, statusFlags|do
print(('objStatusAnd(%d, 0x%04x)'):format(objIndex, statusFlags))
	--getObj(objIndex).statusFlags &= statusFlags
	local obj = getObj(objIndex)
	if not obj then return end
	for _,name in ipairs(effectFlagNames) do
		if 0 == statusFlags & effectFlagForName[name] then
			if name == 'Magitek' then
				obj.vehicle = nil
			else
				obj:removeAttribute(name)
			end
		end
	end
end

objStatusXor = |objIndex, statusFlags|do
print(('objStatusXor(%d, 0x%04x)'):format(objIndex, statusFlags))
	--getObj(objIndex).statusFlags ~~= statusFlags
	local obj = getObj(objIndex)
	if not obj then return end
	for _,name in ipairs(effectFlagNames) do
		if 0 ~= statusFlags & effectFlagForName[name] then
			if name == 'Magitek' then
				if obj.vehicle == 'magitek' then
					obj.vehicle = nil
				else
					obj.vehicle = 'magitek'
				end
			else
				obj:toggleAttribute(name)
			end
		end
	end
end


cutscene = |...|do
	print('cutscene', ...)
end

loadGame = ||do print'loadGame' end
restoreGame = ||do print'restoreGame' end


--[[
args:
	mapIndex = #
	dir = #
	pos = {x,y}
--]]
setParentMap = |args|do
print('setParentMap', args!.mapIndex, args!.pos[1], args!.pos[2])
	gameState.parentMapIndex = args!.mapIndex
	gameState.parentMapPos:set(args!.pos)
	-- dir? or meh?
end

-- this is supposed to modify tiles, but meh
setMapLayer = ||do end
refreshMapLayerChanges = ||do end
changeLayerPriority = |layerIndex|do end
scrollBackgroundLayer = |args|do end

changeMapPalette=|...|do
--	print('changeMapPalette', ...)
end

--[[
args:
	fixed
	first
	last
--]]
tintColors=|args|do end

showLamp = |radius|do end

-- args: tile, frame
setMapAnimationCounter = |args|do end

-- args: tile, speed
setMapAnimationSpeed = |args|do end


playSong = |songIndex| do end
playSound = |sfxIndex| do end
waitForSound = ||do end
spcInterrupt = ||do end
fadeInSong = |args|do end
fadeOutSong = |args|do end
continueSong = ||do end
fadeInPrevSong = |args|do end

fadeThread = nil	-- drawThreads
fadeAmount = 1	--- start fully black
fadeTo = |dt, fadeEnd|do
	if fadeThread then
		gameState.client.drawThreads:remove(fadeThread)
		fadeThread = nil
	end
	-- what's the default fade time?
	if not dt or dt == 0 then
		fadeAmount = fadeEnd
		return
	end
	local startTime = time()
	local fadeStart = fadeAmount
	-- drawThreads are called right before clearing HD2DFlags and Lights:endFrame
	-- so go ahead and do that anyways?
	fadeThread = gameState.client:fork(|| do
		while true do
			local f = math.clamp((time() - startTime) / dt, 0, 1)
			fadeAmount = math.mix(fadeStart, fadeEnd, f)
			if f >= 1 then return end
			yield()
		end
	end)
end
fadeIn = |dt| fadeTo((dt or 0)/4, 0)
fadeOut = |dt| fadeTo((dt or 0)/4, 1)

waitForSPC=|args| print'waitForSPC'
waitForFade = ||do
	--[[
	if fadeThread then join(fadeThread) end
	--]]
	-- [[ but what if here we are blocking on fadeThread, but then fadeTo clears it?
	while fadeThread
	and coroutine.status(fadeThread) ~= 'dead'
	do
		yield()
	end
	--]]
	fadeThread = nil
end

clearOverlay = ||do print'clearOverlay' end

-- arg is 242-248 ... aka 0xf2-0xf8 ... hmm
shakeScreen = |arg|do
print('shakeScreen', arg)
	gameState.shakeEndTime = time() + .5
end

-- arg is only ever 1-15
pixelateScreen=|arg|do
	-- TODO
	print('pixelateScreen', arg)
	shakeScreen(0xf0 | arg)
end

flashAmount = 0		-- 0 to 1
flashColorIndex = 0	-- colorIndex ... but which palette?
flashScreenColor = |colorIndex|do
	flashColorIndex = colorIndex
	local dt = 1
	local startTime = time()
	local endTime = startTime + dt
	gameState.client:fork(||do
		local frac
		repeat
			frac = math.clamp((time() - startTime) / dt, 0, 1)
			flashAmount = .5 - .5 * math.cos(frac * 2 * math.pi)	-- 0 -> 1 -> 0
			yield()
		until frac == 1
		flashAmount = 0
	end)
end

timers = range(4):mapi(|| {})

--[[
args:
	cb = callback
	duration = in frames, aka 1/60'th of a second
	timerIndex = 0-3
	showInMenu = optional bool
	endsBattle = optional bool
	showInMap = optional bool
	pauseInMenu = optional bool
--]]
startTimer=|args|do
	local t = timers[1+args!.timerIndex]
	local duration = args!.duration
	t.duration = duration
	t.startTime = time()
	t.endTime = t.startTime + duration / 60
	t.showInMenu = args.showInMenu
	t.endsBattle = args.endsBattle
	t.showInMap = args.showInMap
	t.pauseInMenu = args.pauseInMenu
	t.cb = args!.cb
--print('startTimer', require'ext.tolua'(t))
end

-- 0-3
stopTimer=|timerIndex|do
--print('stopTimer', timerIndex)
	timers[1+timerIndex] = {}
end

local lastWin
local promptIndex
--[[
dialog text includes some special characters encoded as unicode, and includes some control-commands stored in []'s usu uppercase 
args:
	hideBG
	bottomOfScreen = TODO
--]]
dialog = |text, args| do
print('dialog', text)
	-- only one dialog at a time, right?
	while lastWin do
		yield()
	end

	-- I think if the prev async dialog is open then we still have to block and wait for it ...
	local UI = require 'ui'
	local maxline = UI.size.x-4	-- 2 border on either side
	local runDialog = ||do
		local Window = require 'window'
		local win

		-- meant to fix the intro [KEYPRESS][END] that should auto close, but it's not working
		local keypressCmd = 0

		local doneWithText
		local waitingForPause
		local waitForPause = ||do
			waitingForPause = true
			repeat
				yield()
				if keypressCmd > 0 then
					keypressCmd -= 1
					waitingForPause = nil
				end
			until not waitingForPause
		end
		local buttonPress = ||do
			if waitingForPause then
				waitingForPause = nil
				return
			end
			-- if we're done then ...
			if doneWithText then
				win:close()
			end
			-- if we're not done then ... skip to end of dialog
		end

		win = lastWin := Window{
			client = gameState.client,
			hideCursor = true,
			hideBG = args?.hideBG,
			lines = {''},
			--canCancel = false,
			-- by default, press button to close.  override for prompts...
			ok = buttonPress,
			cancel = buttonPress,
		}
		local currentLine = 1
		win.lines[currentLine] = Window.WindowLine{
			cantSelect = true,
		}
		win:setLines(win.lines)	-- refresh border
assert.index(win.lines, currentLine)
		local currentPromptIndex = 1

		local yieldCounter = 0
		local yeildEvery = 3	-- how many chars per frame to advance.  1 is normal.  >1 for fast-fwd.  MUST BE >0

		local str = ''
		local i = 1
		while i <= #text do
			local last
			local match = |pat|do
				local results = {text:find('^'..pat, i)}
				if #results > 0 then
					if results[1] ~= i then
						print("got bad results for:")
						print("\ttext=", text)
						print('\tpat=', pat)
						print('results', table.unpack(results))
						error'here'
					end
					i = results[2]+1
					last = results
					return results
				end
			end
			-- handle unicodes
			-- handle commands
			if match'%[END%]' then
				--[[ only close if there were no prompts
				if currentPromptIndex == 1 then
					win:close()
				end
				--]]
				if currentPromptIndex > 1 then break end	-- need this condition or Lete River locks up
				waitForPause()
				break
			elseif text:sub(i, i-1+#('”')) == '”' then
				i += #('”')
				str ..= '"'
			elseif text:sub(i, i-1+#('“')) == '“' then
				i += #('“')
				str ..= '"'
			elseif text:sub(i, i-1+#('…')) == '…' then
				i += #('…')
				str ..= '...'
			elseif text:sub(i, i-1+#('♬')) == '♬' then
				i += #('♬')
				str ..= '[HUM]'
			elseif text:sub(i, i-1+#('×')) == '×' then
				i += #('×')
				str ..= 'x'
			elseif match'%[TERRA%]'
			or match'%[LOCKE%]'
			or match'%[CYAN%]'
			or match'%[SHADOW%]'
			or match'%[EDGAR%]'
			or match'%[SABIN%]'
			or match'%[CELES%]'
			or match'%[STRAGO%]'
			or match'%[RELM%]'
			or match'%[SETZER%]'
			or match'%[MOG%]'
			or match'%[GAU%]'
			or match'%[GOGO%]'
			or match'%[UMARO%]'
			or match'%[BANON%]'	-- aka #14
			or match'%[LEO%]'	-- aka #15
			then
				str ..= text:sub(last[1]+1, last[2]-1)

			-- [CLEAR] mid-dialog waits for a pause
			elseif match'%[CLEAR%]' then
				waitForPause()

				-- clear all old lines
				str = ''
				currentLine = 1
				win.lines = table{
					Window.WindowLine{
						text = '',
						cantSelect = true,
					}
				}
				win:setLines(win.lines)
assert.index(win.lines, currentLine)
				if currentPromptIndex ~= 1 then
					print('!!! DANGER !!! [CLEAR] AND [PROMPT] both used!!!')
					-- if this happens then I have to instead go through and only clear all non-prompt lines. ... and preserve the prompts and then add successive lines later ...
					-- but I it never happens.
					-- [CLEAR]-then-[PROMPT] does happen.
					-- but [PROMPT]-then-[CLEAR} does not.
				end
			elseif match'%[PAUSE%]' then 	-- is 'PAUSE' sleep or keypress?
				waitForPause()
			elseif match'%[KEYPRESS%]' then
				-- this isn't wait-for-keypress ... ?
				-- this is is issue-keypress so that the next [END] won't wait?
				keypressCmd += 1
			elseif match'%[KEYPRESS (%d+)%]' then
				-- what is the arg of [KEYPRESS #]?  the key?
				-- and how come there's always a [KEYPRESS] following?
				-- how come intro script has [KEYPRESS 24][KEYPRESS] ?
				sleep(
					(assert(tonumber(last[3]), "failed to parse number from "..text:sub(last[1], last[2])))
					/ 60
				)
				keypressCmd += 1
			elseif match'%[SLEEP (%d+)%]' then
				-- sleep in frames or 2x or 4x frames?
				sleep(
					(assert(tonumber(last[3]), "failed to parse number from "..text:sub(last[1], last[2])))
					/ 60
				)
			elseif match'%[TAB (%d+)%]' then
				str ..= (' '):rep(
					(assert(tonumber(last[3]), "failed to parse number from "..text:sub(last[1], last[2])))
				)
			elseif match'%[PROMPT%]' then
				-- hmm, often it is \n[PROMPT], otherwise the original game will have multiple prompts on the same line ...
				-- but since I've got this fixed prompt-per-line system ... hmm maybe I should just trim off the final \n...

				-- restore original ok/cancel for prompt-choosing
				-- what will this do with pause's ?
				win.ok = Window.ok
				win.cancel = Window.cancel
				-- split into a new window line that is a selectable prompt ...
				win.hideCursor = false
				local thisPromptIndex = currentPromptIndex
				str = ''
				currentLine += 1
				currentPromptIndex += 1
				win.lines[currentLine] = Window.WindowLine{
					text = '',
					onSelect = |win|do
						promptIndex = thisPromptIndex
						win:close()
					end,
				}
				win:setLines(win.lines)	-- refresh border
assert.index(win.lines, currentLine)
			-- TODO [GP]
			-- TODO [ITEM]
			-- TODO [SPELL]
			-- but these are based on treasure chest
			elseif text:sub(i, i) == '\n' then
				i += 1
				str = ''
				currentLine += 1
				win.lines[currentLine] = Window.WindowLine{
					text = '',
					cantSelect = true,
				}
				win:setLines(win.lines)	-- refresh border
assert.index(win.lines, currentLine)
			else
				str ..= text:sub(i,i)
				i += 1
			end

--print('win.lines['..currentLine..'].text = '..str)
			win.lines[currentLine].text = str
			win:setLines(win.lines)	-- refresh border
assert.index(win.lines, currentLine)

			-- handle wraps
			if #win.lines[currentLine].text >= maxline then
				-- search back to find the word split
				local partbegin = str:find'%a+$'
				if partbegin
				and partbegin > 1	-- if we had to search back to the start of the line then don't split
				--and partbegin < #str	-- because it's %a+, we're guaranteed to have at least one character before the end of the line
				then
					win.lines[currentLine].text = str:sub(1, partbegin-1)
					str = str:sub(partbegin)
				else
					str = ''
				end
				currentLine += 1
				win.lines[currentLine] = Window.WindowLine{
					text = str,
					cantSelect = true,
				}
				win:setLines(win.lines)	-- refresh border
assert.index(win.lines, currentLine)
			end

			-- TODO yield-every n-frames for fast-fwd...
			yieldCounter += 1
			yieldCounter %= yeildEvery
			if yieldCounter == 0 then
				yield()
			end
		end

		-- wait for close
		doneWithText = true
		win:doModal()
		if lastWin then
			-- TODO this failed ... namely, when first speaking to Banon ...
			if lastWin ~= win then
				print'!!! WARNING !!! win:doModal lastWin ~= win !!! somehow it got replaced...'
			else
				lastWin = nil
			end
		end
	end

	if args?.async then
		-- fork and block on the other thread
		return fork(runDialog)
	else
		-- block and loop until done
		runDialog()
	end
end

callForDialogResult = |...|do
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

waitForDialogWindow=|| do
	lastWin?:doModal()
	lastWin = nil
end


openShopMenu = |shopIndex|do
	-- TODO this better
	local shop = require 'ff6.shops'[1+shopIndex]
	if not shop then
		return print("!!! WARNING !!! couldn't find shop "..tostring(shopIndex))
	end

	local client = gameState.client

	local modifier = 1
	if shop.modifier then
		-- either not a royal shop
		if not shop.modRoyalsOnly
		-- or if we have sabin or edgar
		or client.army.ents:findi(gameState.characters[5])
		or client.army.ents:findi(gameState.characters[6])
		then
			modifier = shop.modifier
		end
	end

	local items = require 'items'
	local Window = require 'window'
	local win, refreshWin
	win = Window{
		client = client,
	}
	refreshWin = ||
		win:setLines(
			table{
				{
					text = shop.shopType..' shop     you: $'..tostring(client?.gold),
					cantSelect = true,
				},
				{
					text = '',
					cantSelect = true,
				},
			}:append(table.mapi(shop, |itemName| items![itemName])
			:mapi(|item| do
				local count = select(2, client.backpack:findi(nil, |entry| entry.item == item))?.count ?? 0
				local itemPrice = math.ceil(item.price * modifier)
				return {
					text = 'x'..count..' $'..itemPrice..' '..item.name,
					onSelect = |win|do
						if client.gold < itemPrice then
							fork(||do
								client:dialog'Not enough GP!'
							end)
						else
							client.gold -= itemPrice
							client:addItem(item)
							refreshWin()
						end
					end,
				}
			end))
		)
	refreshWin()
	win:doModal()
end

openSelectPartyMenu = |numParties, eventIndex, reset|do
	print('openSelectPartyMenu', numParties, eventIndex, reset)
	-- based on charAvail
	local ChoosePartyWindow = require 'ff6.choosepartywindow'
	ChoosePartyWindow{
		numParties = numParties,
		eventIndex = eventIndex,
		reset = reset,
	}:doModal()
end

openColosseumMenu = ||print('openColosseumMenu')
colosseumBattle = ||print'colosseumBattle'
openFinalBattleMenu = ||print('openFinalBattleMenu')
showPyramidObject = |arg|print('showPyramidObject', arg)
hidePyramidObject = ||print'hidePyramidObject'

-- TODO these are worldScript, put them in their own env
changeToShip = ||print'changeToShip'
figaroSubmerge = ||print'figaroSubmerge'
figaroEmerge = ||print'figaroEmerge'

-- these are vehicleScript
changeCameraDir = |arg|print('changeCameraDir', arg)
changeMoveDir = |arg|print('changeMoveDir', arg)
--[[ what is dir? looks like bitflags...
from everything8215's:
0 - Sharp Turn
1 - Go Back
2 - Go Forward
3 - Turn Right
4 - Turn Left
5 - Go Up
6 - Go Down
--]]
vehicleMove = |dir, dist|do
	print('vehicleMove', dir, dist)
end
unknown_c0 = |arg|print('unknown_c0', arg)
changeDirC3 = |arg|print('changeDirC3', arg)
changeDirC4 = |arg|print('changeDirC4', arg)
airshipSetAlt = |alt|print('airshipSetAlt', alt)
airshipMoveFwd = |speed|print('airshipMoveFwd', speed)
vehicleSetDirArrows  = |cmd|print('vehicleSetDirArrows', cmd)	-- 'show', 'lock', 'hide'
unknown_de = |x,y|print('unknown_de', x,y)
airshipShowEnding = ||print'airshipShowEnding'
showLightOfJudgment1 = ||print'showLightOfJudgment1'	-- these can all be one
showLightOfJudgment2 = ||print'showLightOfJudgment2'
showLightOfJudgment3 = ||print'showLightOfJudgment3'
showLightOfJudgment4 = ||print'showLightOfJudgment4'
showFalconRiseFromWater = ||print'showFalconRiseFromWater'
airshipShowCrashing = ||print'airshipShowCrashing'
airshipShowSmoking = ||print'airshipShowSmoking'
showVectorApproach = ||print'showVectorApproach'
vehicleSetGfx = |gfx|print('vehicleSetGfx', gfx)	-- 'falcon', 'bird', 'morphed_terra'
showCinematicF6 = ||print'showCinematicF6'

-- these are both worldScript and vehicleScript
airshipSetPos = |x, y|print('airshipSetPos', x, y)
--miniMapVisible  = true / false


-- TODO new env
-- put world scripts in blocks
-- I could just clal setfenv() but it'd get a mess mixing with the function-calls of the script..
worldScript=|args|do
	-- get leader... good reason to just make a filler Entity for Army.ents and stop using this shim layer.
	local objIndex
	for _,i in ipairs(gameState.partyCharIndexes[gameState.currentPartyIndex]) do
		if i ~= 255 then objIndex = i break end
	end
	-- can I guarantee first partyCharIndexes[currentPartyIndex] will exist?
	-- or should I search for the first non-255 value?
	if objIndex == 255 then
		print'!!!!!!!!!! FIXME worldScript has bad objIndex !!!!!!!!!!'
	end
	args!.cb(objIndex)
end

-- TODO new env
-- does vehicleScript have objIndex arg like worldScript?
vehicleScript=|args|do
	-- get leader
	local objIndex
	for _,i in ipairs(gameState.partyCharIndexes[gameState.currentPartyIndex]) do
		if i ~= 255 then objIndex = i break end
	end
	-- can I guarantee first partyCharIndexes[currentPartyIndex] will exist?
	-- or should I search for the first non-255 value?
	if objIndex == 255 then
		print'!!!!!!!!!! FIXME worldScript has bad objIndex !!!!!!!!!!'
	end

	-- make sure view is on manual
	local pushScreenLocked = gameState.screenLocked
	gameState.screenLocked = true
	gameState.refreshClientControl()

	args!.cb(objIndex)

	gameState.screenLocked = pushScreenLocked
	gameState.refreshClientControl()

	for _,e in ipairs(gameState.client.army.ents) do
		if e.eventVehicle == 'airship'
		or e.eventVehicle == 'raft'
		then
			e.eventVehicle = nil
		end
	end
end

-- this should be for setting event-env back when in worldScript or vehicleScript
eventScript=|args|do
	args!.cb()
end


-- args.eventBattleOptionsIndex is 0-based
-- only 'args.eventBattleOptionsIndex' used for eventBattleOptions getting formationIndex
-- maybe I should call this 'eventBattle' ?
eventBattle = |args|do
	scriptStartUserControl()	-- regain control for battle

	-- eventBattleOptions is 1-based
	local eventBattleOptions = require 'ff6.monster-formations'.eventBattleOptions
	formationBattle(table.pickRandom(eventBattleOptions![1+args!.eventBattleOptionsIndex]))

	scriptStopUserControl()	-- back you go
end

disableFixedColorMath=|...|do
	print('TODO disableFixedColorMath', ...)
end

--[[
oops, changePalette functions were off one bit ... here's the ones I have to update:
- changeBackgroundPalette
- changeSpritePalette
--]]

--[[
args:
	func = 0-7
	color = 0-7, bits: r:g:b
	intensity = 0-3
	[1] (optional) = first color
	[2] (optional) = last color
--]]
changeBackgroundPalette=|args|do
	--print('changeBackgroundPalette', ...)	-- prints often
	local red = 4 & args.color
	local green = 2 & args.color
	local blue = 1 & args.color
	-- funcs from everything8215/ff6:
	-- what are the lower 5 bits of 'func' for?
	if args.func == 0 then		-- restore
	elseif args.func == 1 then	-- inc
	elseif args.func == 2 then	-- add
	elseif args.func == 3 then	-- 'un-increment'
	elseif args.func == 4 then	-- dec
	elseif args.func == 5 then	-- sub
	elseif args.func == 6 then	-- 'un-dec'
	elseif args.func == 7 then	-- restore
	end
end

--[[
args: (same as changeBackgroundPalette)
	func
	color
	intensity
	[1]
	[2]
--]]
changeSpritePalette=|args|do
	--print('changeSpritePalette', ...)	-- prints often
	local red = 4 & args.color
	local green = 2 & args.color
	local blue = 1 & args.color
	-- funcs from everything8215/ff6:
	-- what are the lower 5 bits of 'func' for?
	if args.func == 0 then		-- restore
	elseif args.func == 1 then	-- inc
	elseif args.func == 2 then	-- add
	elseif args.func == 3 then	-- 'un-increment'
	elseif args.func == 4 then	-- dec
	elseif args.func == 5 then	-- sub
	elseif args.func == 6 then	-- 'un-dec'
	elseif args.func == 7 then	-- restore
	end
end


-- key = thread, value = true
eventThreads = {}

-- returns true/false if any eventThreads are running
-- TODO can I now use mapFlagGet(mapFlagIndex.mapEventRunning)
eventIsRunning = ||do
	return not not next(eventThreads)
end

--[[
add function to event threads
set the in-event flag accordingly
--]]
addEventThread=|func|do
	assert.type(func, 'function')
	return fork(||do
		local th = coroutine.running()
--print('starting runEvent with #eventThreads==', #table.keys(eventThreads))
		eventThreads[th] = true
		if not mapFlagGet(mapFlagIndex.mapEventRunning) then
			-- if we're the first to enter event-script then set our mapPartyChars to our current party ... right?
			mapPartyChars = table(gameState.partyCharIndexes[gameState.currentPartyIndex])
				:filteri(|i| i ~= 255)
				:setmetatable(nil)
		end

		--[[
		TODO since I'm allowing the army to lag behind,
		here force them all to catch up to the leader
		--]]
		-- technicality, idk that it is ever read in script...
		-- but I don't want the mapFlagSet debug spam so I'll keep it disabled.
		mapFlagSet(mapFlagIndex.mapEventRunning, true, true)
		scriptStopUserControl()	-- disables client, disables further touches ...

		xpcall(func, |err| print(err..'\n'..traceback()))

		scriptStartUserControl()

		-- only if it's the last event ...
		eventThreads[th] = nil
--print('ending runEvent with #eventThreads==', #table.keys(eventThreads))
		-- wait why would this be 0?
		-- it should still be in eventThreads at this point...
		-- unless there are no yield()'s in the function, then it would be added and run immediately...?
		-- sure enough
		-- if a script has animation then this will be 1 when it ends
		if not next(eventThreads) then
			mapFlagSet(mapFlagIndex.mapEventRunning, false, true)

			-- after-script reveal-all so we can watch follow-ents
			for _,e in ipairs(gameState.client.army.ents) do
				e.hidden = false
			end

			-- clear script-map-party-tracking and reset it back to party-leader default?
			-- TODO should this be here?
			-- if Lete river uses this and lete river has battles, and after-battle calls this ...
			---   then this shouldn't be here, have it at end of script or maybe nowhere?
			mapPartyChars = nil
		end
	end)
end

-- here and in ff6/scene.lua's mainThread ...
runEvent = |func| do
	if func == nil then return end
	if type(func) == 'string' then
		local events = require 'ff6.events'
		func = events[func]
		if not func then return end
	end

	return addEventThread(func)
end

_G.EV = env	-- debugging

return env
