----------------------------------------------------------------
-- THE GENERATED SCRIPT'S BINDING LAYER                       --
----------------------------------------------------------------
-- this isn't just event-script env, but rather for event/world/vehicle/object
-- object and event use the same API
-- world needs an extra wrapper "worldScript"
-- vehicle ... ???

local range = require 'ext.range'
local vec2 = require 'vec.vec2'
local vec3 = require 'vec.vec3'
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local dirForIndex = require 'util'.dirForIndex
local fork = require 'util'.fork
local join = require 'util'.join
local killed = require 'util'.killed
local threads = require 'util'.threads
local rgba_5551_to_4ch = require 'util'.rgba_5551_to_4ch
local rgba_4ch_to_5551 = require 'util'.rgba_4ch_to_5551
local anims = require 'anims'
local charBaselineStats = require 'charstats'.charBaselineStats
local charNames = require 'charstats'.charNames	-- 1-based

-- TODO if it is pulling a lot from require 'ff6.gamestate'
--  then maybe don't put those functions in ff6.gamestate
--  maybe just put them here
--  and if both this and monster-battle-script use the same gamestate
--  maybe they should use the same env binding layer? idk.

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
battleFlagIndex = gameState!.battleFlagIndex
battleFlagSet = gameState!.battleFlagSet
battleFlagGet = gameState!.battleFlagGet
setMap = gameState!.setMap
getWalkSpeedFromFF6 = gameState!.getWalkSpeedFromFF6
getDirFromFF6 = gameState!.getDirFromFF6
eventFlagIndex = gameState!.eventFlagIndex
eventFlagGet = gameState!.eventFlagGet

-- event-cmds, world-cmds, vehicle-cmds
eventFlagSet = gameState!.eventFlagSet


--[[
gameState?
or is this saved ever?
0 = banquet points, or also used in narshe battle or something?
1 = I see this cleared and compared in map 49...
6 = #dragons left
7 = solitary island cid's life
--]]
eventVars = range(0,7):mapi(|i| (0, i)):setmetatable(nil)

eventVarCmp = |value, cmp|do
print('eventVarCmp', value, cmp)
	for i=0,15 do
		eventFlagSet(eventFlagIndex.charSwitchFlags+i, false, true)
	end
	if value > cmp then
		eventFlagSet(eventFlagIndex.charSwitchFlags+1, true, true)
	elseif value < cmp then
		eventFlagSet(eventFlagIndex.charSwitchFlags+2, true, true)
	else	-- equal
		eventFlagSet(eventFlagIndex.charSwitchFlags+0, true, true)
	end
end

-- called when an event-script ends or when a mid-event battle begins
scriptStopUserControl = ||do
	local gameState = require 'ff6.gamestate'
	local client = gameState!.client
	-- on start thread
	gameState.userControl = false
	client.view.manual = true
	gameState.refreshClientControl()
	for _,ent in ipairs(client.ents) do
		-- reset walk speed ...
		ent.walkSpeed = 3.25
		-- reset all our animations before entering into script
		ent.seq = nil
		ent.hflip = nil
		ent.scriptFreezeAnimation = false
	end
	-- don't do auto-follow or touch-triggers
	client.army.disableTouch = true
end

-- called when an event-script begins or when a mid-event battle ends
scriptStartUserControl = ||do
	local gameState = require 'ff6.gamestate'
	local client = gameState!.client
	--[[ do we always regain party control after the event script ends?
	client.canTurnCamera = true
	client.canControlLeader = true
	--- have view follow party
	--]]
	-- [[
	client.view.manual = false
	-- should ending script always restore control?
	gameState.userControl = true
	-- should it always restore view to follow player?
	--gameState.screenLocked = false
	gameState.refreshClientControl()
	--]]
	for _,ent in ipairs(client.ents) do
		-- reset walk speed ...
		ent.walkSpeed = 3.25
		-- reset all our animations before entering into script
		ent.seq = nil
		ent.hflip = nil
		ent.scriptFreezeAnimation = false
	end
	-- set the current army to the client's armies so that the touch-triggers register (TODO such a mess...)
	client.army.disableTouch = nil
end

-- cmd 0xbe
-- call a callback associated with a character-index
--  based on whether that character's flag is set (flags 416-431)
-- this must be first-come first-serve because $0a0857 they do multiple charSwitch cmds for each chacter...
charSwitch = |opts|do
	for _,opt in ipairs(opts) do
		local charIndex, cb = table.unpack(opt)
		assert.ge(charIndex, 0)
		assert.lt(charIndex, 16)	-- or do party indexes work?
		if eventFlagGet(eventFlagIndex.charSwitchFlags+charIndex) then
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
		local ch = gameState.client.ents[1+objIndex]
		if not ch then error("failed to find character "..objIndex) end
		return ch
	end
	if objIndex < 48 then
--print('getting NPCs', objIndex-16)
--print('stage has', #gameState.client.stage.npcs)
		local charIndex = 1 + objIndex - 16
		local ch = gameState.client.stage.npcs[charIndex]
		--if not ch then error("failed to find obj "..objIndex.." == npc "..charIndex) end
		return ch
	end
	if objIndex == 48 then
		-- hmm how to handle view-as-object stuff...
		if not gameState.view then error("how did you lose the view?") end
		return gameState.view
	end
	if objIndex < 53 then
		local indexInParty = 1 + objIndex - 49

		-- turns out behind-the-scenes this is all a big mess
		if gameState.sortedObjs then
			return gameState.sortedObjs[indexInParty] or nil
		else
			return gameState.client.army.ents[indexInParty] or nil
		end
	end
	error("got unknown objIndex "..tostring(objIndex))
end

charResetStats = |charIndex, statsIndex|do
print('charResetStats', charIndex, statsIndex)
	local char = gameState.client.ents![1+charIndex]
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
event cmd $3f

1,2,3 = controllable parties
0 = not in a party
errors if the party is full
(original game just ovewrote the 4th party member)

disasm looks like this searches for an empty slot to put the char
it determines "emptiness" of a party-slot based on whether any character "active" (not-scriptDeleted) has matching party and index-in-party
--]]
charSetParty = |charIndex, partyIndex|do
print('charSetParty', charIndex, partyIndex)
	if charIndex == 255 then return end

	assert.ge(partyIndex, 0)	-- 1-7 = used parties
	assert.le(partyIndex, gameState.maxArmies)
	local char = gameState.client.ents![1+charIndex]

-- somewhere army removes char but charstill points to army...

	-- remove from old army
	if char.army then
		local army = char.army
		if army == gameState.client.armies[partyIndex] then
			return
		end
		-- [[ this removes and keeps dense...
		army:removeEnt(char)
		while #army.ents < 4 do army.ents:insert(false) end
		army.leader = army:getLeader()
		--]]
		--[[ instead, don't? just put empty placeholder at that slot?
		for i=1,#army.ents do
			if army.ents[i] == char then
				army.ents[i] = false
			end
		end
		char.army = nil
		army.leader = army:getLeader()
		--]]

		-- if we changed the current party then refresh it in eventPriorityChars
		if army == gameState.client.army then
			gameState.rebuildSortedObjs()
		end
	end

	if partyIndex == 0 then return end

	-- add to new army
	local army = gameState.client.armies![partyIndex]
	army:addEnt(char)
	army.leader = army:getLeader()

	-- if we changed the current party then refresh it in eventPriorityChars
	if army == gameState.client.army then
		gameState.rebuildSortedObjs()
	end

	-- [[
	-- everything8215/ff6/src/field/event.asm EventCmd_3f
	-- hmm I see pop char, and then it assigns the party and char slot
	-- does it not touch flags?
	-- `lda...; and #$e0; ora $1a; sta ...;`
	-- looks like it preserves #$c0 hidden and active flags
	--]]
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
	yield()
end

giveGP = |gp|do
	-- is it "give gp" or is it "set gp" ?
	gameState.client.gold += gp
end
takeGP = |gp|do
	eventFlagSet(eventFlagIndex.notEnoughGP, false, true)
	local client = gameState.client
	if client.gold < gp then
		eventFlagSet(eventFlagIndex.notEnoughGP, true, true)
	else
		client.gold -= gp
	end
end

local itemForArg = |item|do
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
	return item
end

giveItem = |item| gameState.client:addItem(itemForArg(item))
takeItem = |item| gameState.client:removeItem(itemForArg(item))

giveEsper = |esperIndex|do
	esperIndex -= 54	-- because in-script they are +54 idk why
	giveItem(256+esperIndex)
end

takeEsper = |esperIndex|do
	esperIndex -= 54	-- because in-script they are +54 idk why
	takeItem(256+esperIndex)
end

-- event cmd $3a (true) / $3b (false)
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
	 (gameState.client.ents:findi(e)
		or error("couldn't find army ent in client.ents...")
	)-1
)

showPortraitForCharacter = |charIndex|print('showPortraitForCharacter', charIndex)

setCharSwitchFlags=|cond|do
--print('setCharSwitchFlags', cond)
	local client = gameState.client
	for i=0,15 do
		eventFlagSet(eventFlagIndex.charSwitchFlags+i, false, true)
	end
	if cond == 0xde then
		--0xde = all characters in the current active party.
		-- technically this cycles all characters and flags those pointed to the current-party
		-- remember, in snes ff6, chars point to parties distinct of parties pointing to chars
		for _,ch in ipairs(client.army.ents) do
			if ch then
				local charIndex = client.ents:findi(ch)-1
				eventFlagSet(eventFlagIndex.charSwitchFlags+charIndex, true, true)
			end
		end
	elseif cond == 0xdf then
		--0xdf = all characters that are currently active i.e. not-script-deleted
		for i=0,15 do
			local ch = client.ents[1+i]
			if not ch.scriptDeleted then
				eventFlagSet(eventFlagIndex.charSwitchFlags+i, true, true)
			end
		end
	elseif cond == 0xe0 then
	--0xe0 = all initialied characters (name, properties, etc)
		for i=0,15 do
			eventFlagSet(eventFlagIndex.charSwitchFlags+i, eventFlagGet(eventFlagIndex.charInitFlags+i), true)
		end
	elseif cond == 0xe1 then
	--0xe1 = all characters available in the party select screen
		for i=0,15 do
			eventFlagSet(eventFlagIndex.charSwitchFlags+i, eventFlagGet(eventFlagIndex.charAvailFlags+i), true)
		end
	elseif cond == 0xe2 then
	--0xe2 = the topmost character in the party (/ leader)
		for _,ch in ipairs(client.army.ents) do
			if ch then
				local charIndex = client.ents:findi(ch)-1
				eventFlagSet(eventFlagIndex.charSwitchFlags+charIndex, true, true)
				break
			end
		end
	elseif cond == 0xe3 then
	--0xe3 = all characters in all parties
		for i=1,gameState.maxArmies do
			for _,ch in ipairs(client.armies[i].ents) do
				if ch then
					local charIndex = client.ents:findi(ch)-1
					eventFlagSet(eventFlagIndex.charSwitchFlags+charIndex, true, true)
				end
			end
		end
	elseif cond == 0xe4 then
	--0xe4 = "sets a switch for the current active party index"
		-- looks like 416-431 are referenced after
		-- and 708-719 are referenced after
		-- party #1-3 flag #0-2
		local armyIndex = client.armies:findi(client.army) or 0
		eventFlagSet(eventFlagIndex.charSwitchFlags+armyIndex, true, true)
	else
		error("setCharSwitchFlags unknown cond "..cond)
	end
end

-- event script 0x45
-- this sets a "objsNeedSort" flag
-- the flag is set by this event cmd and partySetChars().
-- and then every event-script execution that flag is checked.
sortObjects=||do
print('sortObjects')
	-- technically this is flagged then done once every 4 frames...
	gameState.rebuildSortedObjs()
end

--[[
sets the eventPriorityChars (those that have priority when sorting)
the disasm looks like:
1) init party map slots 2,3,4 to invalid
2) for i=1,4 do
	if eventPriorityChars[i] == 255 then break end
	party map slot[i] = getObj(mapPartyChar[i])
end
--]]
partySetChars = |...|do
print('partySetChars{'..table{...}:concat','..'} when it was {'
	..gameState.eventPriorityChars:mapi(|c|do
		local i = client.ents:findi(c)
		return i and i-1 or 'nil'
	end):concat', '
	..'}'
)
	gameState.eventPriorityChars = table()
	for i=1,select('#', ...) do
		local x = select(i, ...)
		if x >= 16 then break end
		gameState.eventPriorityChars[i] = client.ents[1+x]
	end
	gameState.rebuildSortedObjs()
end

-- everything8215's docs say this should "give user control"
-- but this is called lots in the intro script while there isnt yet given control...
-- maybe it means "set the user-controlled party" ?
partySetActive = |partyIndex|do
print('partySetActive', partyIndex)
	assert.ge(partyIndex, 1)
	assert.le(partyIndex, gameState.maxArmies)
	-- what does partySetActive(0) mean?
	-- can't use ?. and assignment?
	gameState.client.army = gameState.client.armies[partyIndex]
	gameState.eventPriorityChars = table()
	gameState.rebuildSortedObjs()
end

partySetMap = |partyIndex, mapIndex|do
print('partySetMap', partyIndex, mapIndex)
	assert.ge(partyIndex, 1)
	assert.le(partyIndex, gameState.maxArmies)
	local army = gameState.client.armies[partyIndex]
	-- TODO to what position on the stage?
	local Stages = require 'stages'
	local destStage = Stages.loadStage(
		gameState.get2Dor3DStageIndex(
			math.floor(mapIndex),
			-- chicken-and-egg... what stage to set to? depends on where we are going, which we dont know...
			--dest stage's ._3Dto2D(army.leader.standPos)
			-- meh
			vec2(
				army.leader.standPos.x,
				(army.leader.stage.autogenSize or army.leader.stage.size).y - 1 - army.leader.standPos.y
			)
		)
	)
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
		if e then
			e.hidden = false
			e.solid = true
		end
	end
end

GetTopChar=||do
	gameState.client.army.leader?.hidden = false
	gameState.eventPriorityChars = table{gameState.client.army.leader}
	-- technically GetTopChar in asm would set a request and call this in the next 4 frames
	gameState.rebuildSortedObjs()
end

-- event cmd $47
updateParty=||do
print('updateParty')
	GetTopChar()
end

-- cmd 0x7b
-- "restore default party" in disasm
restoreDefaultParty=||do
print('restoreDefaultParty')
end

-- cmd 0x82
-- in disasm all this does is assign mem[0x55d] = 1, nothing else.
resetDefaultParty=||do
print('resetDefaultParty')
	local client = gameState.client
	client.army = client.armies[1]
	client:refreshStage(client.stage)
	gameState.initStagePalette()
end

-- this is run from object-script mode I guess?
-- or it can be (for the baddies walking to terra)
-- but also can be in map npc events like map51_npc3
curPartySetPos=|x,y|do
print('curPartySetPos', x, y)
	for _,e in ipairs(gameState.client.army.ents) do
		if e then
			e:setStandPos(vec3(gameState.client.stage:_2Dto3D(x, y, -1)):floor():unpack())
		end
	end
	yield()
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

	-- do the 16 characters even have distinct stages in the vanilla game?
	if gameState.client.ents:findi(obj) then
		obj:moveToStage(gameState.client.stage)
	end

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

	-- looks like vanilla game, characters remember their party and position-in-party even after being deleted
	-- even if another character takes their old place...
	-- and then when adding char to party, it can overwrite the place of a scriptDelete'd character ...
--[[ doing this will erase entire parties too soon, esp kefka battle stage 22
	for i,army in ipairs(gameState.client.armies) do
		for j,ent in ipairs(army.ents) do
			if ent == obj then
				army.ents[j] = false
				army.leader = army:getLeader()
				-- so technically when I delete an ent from a party, I should remember its party and position-in-party
				--ent.lastParty = i
				--ent.lastPlaceInParty = j
				-- but do I need this ever?  will createObj be called on deleteObj without a charSetParty between it?
			end
		end
	end
--]]

	-- everything8215/ff6/src/field/event.asm EventCmd_3e
	if obj.scriptDeleted then return end	-- already deleted
	obj.scriptDeleted = true	-- set disabled
	obj.hidden = true			-- set hidden
end

objSetSprite = |objIndex, spriteIndex| do
print('objSetSprite', objIndex, spriteIndex)
	local obj = getObj(objIndex)
	if not obj then return end
	obj.anim = anims![1+spriteIndex]
end

-- object-cmds and world-cmds
objAction = |objIndex, actionIndex, hflip| do
--print('objAction', objIndex, actionIndex, hflip)
	local obj = getObj(objIndex)
	if not obj then return end
	-- TODO hflip versus dirIndex ... and boolean vs nil ...
	obj.hflip = hflip
	local seq = 'frame'..actionIndex
	obj.seq = seq
	for i=1,6 do yield() end
end

objEnableCollisionEvent = |objIndex, enabled|do
	local obj = getObj(objIndex)
	if not obj then return end
	obj.scriptCollisionEnabled = enabled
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
			in fact, should that TODO be applied to all mapTouch's, or all eventEnv.run's?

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
-- object-cmds
objDisableAnimation = |objIndex|do
--print('objDisableAnimation')
	local obj = getObj(objIndex)
	if not obj then return end
	obj.scriptFreezeAnimation = true
	-- also while we're here, assign the seq to the frame being used for stand if necessary
	-- TODO walk and jump as well?
	obj.seq = obj.seq or 'stand'
end
-- object-cmds
objEnableAnimation = |objIndex|do
--print('objEnableAnimation')
	local obj = getObj(objIndex)
	if not obj then return end
	obj.scriptFreezeAnimation = false
end

-- TODO how is this different from charSetName?
objSetName = |objIndex, nameIndex|do
	local newname = charNames[1+nameIndex]
print('objSetName', objIndex, nameIndex, newname)
	local obj = getObj(objIndex)
	if not obj then return end
	obj.name = newname
end

-- event-cmds, object-cmds, vehicle-cmds, world-cmds
-- map19_touch4 is a great example that obj setters for empty objects just do nothing
--  who knows maybe they set the state without the object present, and that means I'll have to start tracking the object state here even if there's no object...
objSetVisible = |objIndex, visible|do
print('objSetVisible', objIndex, visible)
	-- TODO lhs ?. that just skips the statement on fail
	--getObj(objIndex).hidden = not visible
	local hidden = not visible
	local obj = getObj(objIndex)
	if not obj then return end

	-- per everything8215/ff6/src/field/event.asm's EventCmd_41
	-- it looks like, for 'show object', if it's deleted then don't change its visibillity
	if not hidden and obj.scriptDeleted then return end

-- if it's made visible then move to current stage?
	if obj.stage ~= gameState.client.stage then
		obj:moveToStage(gameState.client.stage)
	end

	obj.hidden = hidden

	if hidden then
		-- also hidden objects dont do obj-scripts, right?
		-- per the moogle battle in the caves
		local th = gameState.objScriptThreads[objIndex]
		if th then
			-- I hope hidden==killed thread and not paused thread
			-- if it's paused then I have to set this aside and restore it upon restoring visibility...
			-- or add a condition to just not pump the hidden objects threads...
			threads:remove(th)
			killed[th] = true
			-- but if we remove the thread then Celes wont walk back in the Crazy Mans house and instead the event gets stuck.
			-- yup there are 3 "objSetVisible(objIndex, false)" ending objScript commands
			-- those *do* need to kill their obj-script, as per 3-way-battle compat,
			-- but also anything blocking on that script needs to be alerted
			-- and luajit has no way to remotely kill threads, only from within the thread..
			gameState.objScriptThreads[objIndex] = nil
		end
	end
end

objSetSolid = |objIndex, solid|do
print('objSetSolid', solid)
	local obj = getObj(objIndex)
	if not obj then return end
	obj.solid = solid
end

objSetScript = |objIndex, f|do
	local obj = getObj(objIndex)
	if not obj then return end

	-- ff6.event.common requires ff6.event-env, which requires ff6.event.common
	local Return = require 'ff6.event.common'!.Return
	if not f or f == Return then
		obj.onAct = nil
	else
		local stageEnv = require 'ff6.stage-env'
		local npcAct = stageEnv.npcAct
		-- because npcAct needs npcIndex...
		if not obj.npcIndex then
			obj.npcIndex = objIndex - 16
		end
		obj.onAct = |...| npcAct(f, ...)
	end
end

objSetPal = |objIndex, palIndex|do
print('objSetPal', objIndex, palIndex)
	local obj = getObj(objIndex)
	if not obj then return end
	obj.palette = paletteBlobIndexForName.map_dynamic
	obj.paletteOffset = ((palIndex & 0x7) + 8) << 4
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
-- object-cmds and world-cmds
objSetSpeed = |objIndex, walkSpeed|do
--print('objSetSpeed', objIndex, walkSpeed)
	local obj = getObj(objIndex)
	if not obj then return end
	obj.walkSpeed = getWalkSpeedFromFF6(walkSpeed)
end

objIsLeader=|objIndex|do
	--[[
	I tried putting in client update that, if it's a cutscene, and the leader moves, and the party is hidden, then move them too ...
	that messes up the intro where it will create-obj, set-position, then set-visible (because that will make these objs affix to the leader after setting their position)
	so alternatively, what if, when a move/setpos is issued, issue it to all other hidden objs in party as well?

	hmm it looks like in the game, all move does is change obj move-dest state
	then the busy loop does the moving
	and in it is conditions on whether it's a npc, view, etc...
	--]]
	-- eventIsRunning() and	-- is this a given?
	--obj == gameState.eventGetLeader()
	--obj == gameState.client.army.leader	-- which condition to use?
	--return getObj(objIndex) == gameState.client.army.leader
	-- for objMove, objMoveDiag, objSetPos, have the party follow if the moved entity is the leader
	-- at first i thought it was for objIndex == 49 only
	-- but phantom train map142_touch11 "noescape" does all to Sabin directly and expects the party to follow
	local obj = getObj(objIndex)
	-- maybe this messes up inn beds and other stuff?
	--if gameState.sortedObjs then return obj == gameState.sortedObjs[1] end
	--return obj == gameState.client.army.leader	-- worked well but failed on phantom train car jumping
	return obj == (gameState.eventGetLeader() or gameState.client.army.leader)	-- this fixed phantom train car jumping
		-- this too? looking at ramuh zozo scene
		and not obj.hidden
		and not obj.scriptDeleted
end

-- object-cmds
objSetPos = |objIndex, x, y|do
--print('objSetPos', objIndex, x, y)
	local stage = gameState.client.stage
	if not stage then
		print("!!! WARNING !!! objSetPos can't y-flip without a stage")
	else
		y = (stage.autogenSize or stage.size).y - 1 - y
	end
	local obj = getObj(objIndex)
	if not obj then return end

	obj:setStandPos(vec3(stage:_2Dto3D(x, y, -1)):floor():unpack())

	if objIsLeader(objIndex) then
		for _,e in ipairs(gameState.client.army.ents) do
			if e and e ~= obj and e.hidden then
				e:setStandPos(vec3(stage:_2Dto3D(x, y, -1)):floor():unpack())
			end
		end
	end
end

-- object-cmds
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
		return vec3(gameState.client.stage:_2Dto3D(
			gameState.view.standPos.x + (obj.standPos.x - gameState.view.standPos.x) * f,
			gameState.view.standPos.y + (obj.standPos.y - gameState.view.standPos.y) * f,
			-1
		))
	end))
end

local ff6DirName = {[0]='up', 'right', 'down', 'left'}

-- object-cmds and world-cmds
objSetDir = |objIndex, ff6dir|do
--print('objSetDir objIndex='..tostring(objIndex)..' dir='..tostring(ff6dir)..'/'..tostring(ff6DirName[ff6dir]))
	-- convert from theirs (clock hand) to mine (graph angle)
	local obj = getObj(objIndex)
	if not obj then return end
	if not obj.scriptFreezeAnimation then
		obj.seq = nil
		obj.hflip = nil
	end
	obj.dirIndex = getDirFromFF6(ff6dir)
end

-- object-cmds and world-cmds 0x80-0x9f
objMove = |objIndex, ff6dir, dist| do
--print(coroutine.running(), 'objMove objIndex='..tostring(objIndex)..' dir='..tostring(ff6dir)..'/'..tostring(ff6DirName[ff6dir])..' dist='..tostring(dist))
	objSetDir(objIndex, ff6dir)
	local obj = getObj(objIndex)
	if not obj then return end

	if not obj.scriptFreezeAnimation then
		obj.seq = nil
		obj.hflip = nil
	end
	local dir = dirForIndex[obj.dirIndex]
	local path = range(0,dist):mapi(|i| do
		local posX = obj.standPos.x + dir.x * i
		local posY = obj.standPos.y + dir.y * i
		-- -1 for standPos
		return vec3(gameState.client.stage:_2Dto3D_z(posX, posY, -1))
	end)
	obj:walkAlongPath(path, obj.seq)

	if objIsLeader(objIndex) then
		for _,e in ipairs(gameState.client.army.ents) do
			if e and e ~= obj and e.hidden then
				e:setPos(vec3(gameState.client.stage:_2Dto3D_z(obj.pos.x, obj.pos.y, 0)))
			end
		end
	end
--print(coroutine.running(), 'objMove done')
end

local ff6MoveDiagName = {
	[0] = 'up 1 right 1',
	'down 1 right 1',
	'down 1 left 1',
	'up 1 left 1',
	'up 1 right 2',
	'up 2 right 1',
	'down 1 right 2',
	'down 2 right 1',
	'down 2 left 1',
	'down 1 left 2',
	'up 1 left 2',
	'up 2 left 1',

}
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
-- object-cmds and world-cmds
objMoveDiag = |objIndex, moveCmd| do
--print(coroutine.running(), 'objMoveDiag objIndex='..tostring(objIndex)..' moveCmd='..tostring(moveCmd)..'/'..tostring(ff6MoveDiagName[moveCmd]))
	local obj = getObj(objIndex)
	if not obj then
		print('no obj - bailing')
		return
	end
	if not obj.scriptFreezeAnimation then
		obj.seq = nil
		obj.hflip = nil
	end
	local delta = diags[moveCmd]
	local path = table{
		obj.standPos:clone(),
		obj.standPos + delta
	}:mapi(|v|do
		return vec3(gameState.client.stage:_2Dto3D_z(v.x, v.y, -1))
	end)
--print(coroutine.running(), 'objMoveDiag walkAlongPath begin')
	obj:walkAlongPath(path, obj.seq)
--print(coroutine.running(), 'objMoveDiag walkAlongPath end')

	-- update everyone else once we're done walking ...
	-- (i should do a separate thread and just update while the first thread exists and is updating the leader...)
	if objIsLeader(objIndex) then
		for _,e in ipairs(gameState.client.army.ents) do
			if e and e ~= obj and e.hidden then
				e:setPos(vec3(gameState.client.stage:_2Dto3D_z(obj.pos.x, obj.pos.y, 0)))
			end
		end
	end
--print(coroutine.running(), 'objMoveDiag done')
end

-- object-cmds
objJump = |objIndex|do
	local obj = getObj(objIndex)
	if not obj then return end
	if not obj.scriptFreezeAnimation then
		obj.seq = nil
		obj.hflip = nil
	end
end

-- object-cmds
objJumpHigh = |objIndex|do
	local obj = getObj(objIndex)
	if not obj then return end
	if not obj.scriptFreezeAnimation then
		obj.seq = nil
		obj.hflip = nil
	end
end

-- event-cmds
-- (should this be event-threads?  I think no...)
objScript = |args|do
--print(coroutine.running(), 'objScript begin')
	local objIndex = args!.objIndex
	local block = args.block
	local th = fork(args!.cb, objIndex)
--print(coroutine.running(), 'objScript created', th)
	-- what if two are issued for the same object?
	-- do we block until the first is finished?
	local oldth = gameState.objScriptThreads[objIndex]
	if oldth and coroutine.status(oldth) == 'suspended' then
		threads:remove(oldth)
		print('!!! WARNING !!! objScript', objIndex, 'called when the object already had a script', oldth)
	end

	-- figaro castle, a npc that is wander-idle has its pos & dir set, and that makes it stop wandering
	-- so either objScript, or objSetPos is what clears wander-idle ?
	-- (or maybe only setMap .entrance sets wander-idle?)
	local obj = getObj(objIndex)
	if obj then
		obj.wanderIdle = false
		if obj.walkThread then
			threads:remove(obj.walkThread)
			obj.walkThread = nil
		end
	end

	gameState.objScriptThreads[objIndex] = th
	if block then
--print(coroutine.running(), 'objScript blocking on', th)
		join(th)
		gameState.objScriptThreads[objIndex] = nil
	end
--print(coroutine.running(), 'objScript done')
end

-- event cmd $35
objWaitFor = |objIndex| do
	join(gameState.objScriptThreads[objIndex])
	gameState.objScriptThreads[objIndex] = nil
end

-- event-cmds and object-cmds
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

	gameState.refreshViewForVehicle()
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
	local obj = getObj(objIndex)
	if not obj then return end
	for _,field in ipairs(require'util'.equipFields) do
		local item = obj[field]
		if item then
			obj.client:addItem(item)
			obj:setEquip(field, nil)
		end
	end
end

-- vanilla game effect flags
local effectFlagNames = table{
	-- ff6.util.Effect1
	'Dark',					-- 0x0001
	'Zombie',				-- 0x0002
	'Poison',				-- 0x0004
	'Magitek',				-- 0x0008 ... there's no Magitek attribute, instead I hardcode it to the ent.vehicle == 'magitek' flag (used by both Entity and BattleEnt)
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
	gameState.refreshViewForVehicle()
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
	gameState.refreshViewForVehicle()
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
	gameState.refreshViewForVehicle()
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

	-- if this is too often then only do this when magitek status changes
	gameState.refreshViewForVehicle()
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

--[[
args:
	layer = 1,2,3
	x, y, w, h, data
	refresh = true <-> refresh changes immediately
		(or manually call refreshMapLayerChanges later...)
I think it's safe to assume refresh=false / refreshMapLayerChanges is used to amortize refresh calls
and that I can just always refresh and not worry since the FC solves that for me.

TODO rename to setMapTiles
--]]
setMapLayer = |args|do
	-- maybe don't name the args?
	local layer, x, y, w, h, data =
		args!.layer, args!.x, args!.y, args!.w, args!.h, args!.data
--print('setMapLayer', layer, x, y, w, h)
	local stage = gameState.client.stage
	local tilemapInfo = stage.aux.layers[layer]
	if not tilemapInfo then
		print('!!! WARNING !!! tried to change tilemap on map '..stage.originalIndex..' of layer '..layer..' when there was no tilemap')
		return
	end
	local di = 1
	for j=0,h-1 do
		for i=0,w-1 do
			local d = data[di]
			di += 1
			tset(
				tilemapInfo.tilemap,
				tilemapInfo.tilemapOfsX + x + i,
				tilemapInfo.tilemapOfsY + y + j,
				((d & 0xf) << 1)
				| ((d & 0xf0) << 2)
			)
		end
	end
end

refreshMapLayerChanges = || yield()

-- set's layer vel
local vec2 = require 'vec.vec2'
setLayerVel = |layer, velx, vely, _1scomp|do
print('setLayerVel', layer, velx, vely, _1scomp)
	local client = gameState.client
	local layerVel = client?.stage?.layersVel?[layer]
	if not layerVel then return end
	layerVel:set(velx, -vely)
end

-- object-cmds:
changeLayerPriority = |layerIndex|do end

--[[
dst = vram palette 0-15
src = char palette 0-31
copies the 16-color palette from 'src' to the 16-color palette in 'dst'
... wait where?
--]]
changeMapPalette=|dst, src|do
print('changeMapPalette', dst, src)
	local dstaddr = blobaddr(
		'palette',
		paletteBlobIndexForName.map_dynamic
	) + (dst << 5)
	local srcaddr = blobaddr(
		'palette',
		paletteBlobIndexForName!['Characters #1']
		+ (src >> 4)
	) + ((src & 0xf) << 5)
	memcpy(dstaddr, srcaddr, 32)	-- 16 colors x 2 bytes per color
end

tintColors=|colorFlags, first, last|do
	local stage = client and client.stage
	if not stage then return end
	for i=first,last do
		local rgba5551 = pal(
			i < 128
			and (i + stage.paletteOffset) + (stage.palette << 8)
			or (i - 128) | (paletteBlobIndexForName!['Characters #1'] << 8)
		)
		-- sometimes first/last are up to 255, so how will that work with stages with paletteOffset?
		local r,g,b,a = rgba_5551_to_4ch(rgba5551)
		local l = math.round((r+g+b)/3)
		r = 0 == colorFlags & 1 and 0 or l
		g = 0 == colorFlags & 2 and 0 or l
		b = 0 == colorFlags & 4 and 0 or l
		local pi = i | (paletteBlobIndexForName!.map_dynamic << 8)
		pal(pi, rgba_4ch_to_5551(r,g,b,a))
	end
end

showLamp = |radius|do end

-- args: tile, frame
setMapAnimationCounter = |args|do end

-- args: tile, speed
setMapAnimationSpeed = |args|do end


playSong = |songIndex, volume, altStart|print('playSong', songIndex, volume, altStart)
playSound = |sfxIndex, pan, envelope|print('playSound ', sfxIndex, pan, envelope)
fadeInSong = |songIndex, speed, altStart|print('fadeInSong', songIndex, speed, altStart)
fadeOutSong = |speed|print('fadeOutSong', speed)
continueSong = ||print'continueSong'
fadeInPrevSong = |speed|print('fadeInPrevSong', speed)
syncSPC=|pos|print('syncSPC', pos)
waitForSPC=|port| print('waitForSPC', port)
spcInterrupt = |destAddr|print('spcInterrupt', destAddr)

-- events 0xfb (used 13 times) and 0xfd (not used) are nops in script, which at least call IncEventPtrReturn in everything8215's disasm
-- the delay is 1 frame <-> 1/60 sec
nop = yield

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

-- event-cmds, world-cmds, vehicle-cmds
fadeIn = |dt| fadeTo((dt or 0)/4, 0)

-- event-cmds, world-cmds, vehicle-cmds
fadeOut = |dt| fadeTo((dt or 0)/4, 1)

stopFade = ||print'stopFade'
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

-- cmd $a2 - clear overlay tiles ... what does it mean by overlay?  layer3? sprites? z-level?
clearOverlay = ||print'clearOverlay'

-- arg is 242-248 ... aka 0xf2-0xf8 ... hmm
shakeScreen = |arg|do
print('shakeScreen', arg)
	gameState.shakeEndTime = time() + .5
end

-- arg is only ever 1-15
pixelateScreen=|arg|do
print('pixelateScreen', arg)
	gameState.pixelateEndTime = time() + (arg+1)/16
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

-- called when the timer is done.
-- always same as stopTimer() ?
clearTimer=|timerIndex|do
	local timer = timers[1+timerIndex]
	if timer then
		if timer.mapWin then
			timer.mapWin:close()
		end
	end
	timers[1+timerIndex] = {}
end

-- timers need to be serialized so, make sure anything a timer runs is stored in this table.
timerAddrs = {}


--[[
args:
	cb = callback as a 24-bit number used as key for 'timerAddrs' ... and saved
	duration = in frames, aka 1/60'th of a second
	timerIndex = 0-3
	showInMenu = optional bool
	endsBattle = optional bool
	showInMap = optional bool
	pauseInMenu = optional bool
--]]
startTimer=|args|do
	local timerIndex = args!.timerIndex
	clearTimer(timerIndex)
	local timer = timers[1+timerIndex]
	local duration = args!.duration
	timer.duration = duration
	local startTime = time()
	timer.endTime = startTime + duration / 60
	timer.showInMenu = args.showInMenu
	timer.endsBattle = args.endsBattle
	timer.showInMap = args.showInMap
	timer.pauseInMenu = args.pauseInMenu
	timer.cb = assert.type(args.cb, 'number')
print('startTimer', table.map(timer,|v,k,t|(tostring(k)..'='..tostring(v),#t+1)):concat', ')

	if timer.showInMap or timer.showInMenu then
		local Window = require 'window'
		timer.mapWin = Window{
			client = gameState.client,
			noInteraction = true,
			hideCursor = true,
			hideBG = true,
			lines = {''},
		}
	end
end

-- 0-3
stopTimer=|timerIndex|do
--print('stopTimer', timerIndex)
	clearTimer(timerIndex)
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

	-- wait until button-press goes away?  1 frame?
	for i=1,5 do
		yield()
	end

	-- I think if the prev async dialog is open then we still have to block and wait for it ...
	local UI = require 'ui'
	local maxline = UI.size.x-4	-- 2 border on either side
	local runDialog = ||do
		local Window = require 'window'
		local win

		local inPrompt
		local pressed
		local waitForPause = ||do
			while not pressed do yield() end
			pressed = nil
		end

		local winButtonPress = ||do
			pressed = true
		end

		promptIndex = 1
		win = Window{
			client = gameState.client,
			hideCursor = true,
			hideBG = args?.hideBG,
			lines = {''},
			--canCancel = false,
			-- by default, press button to close.  override for prompts...
			ok = winButtonPress,
			--cancel = winButtonPress,
			canCancel = false,
		}
		lastWin = win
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
				-- TODO this is triggering for the next dialog not the current one
				pressed = true
			elseif match'%[KEYPRESS (%d+)%]' then
				-- what is the arg of [KEYPRESS #]?  the key?
				-- and how come there's always a [KEYPRESS] following?
				-- how come intro script has [KEYPRESS 24][KEYPRESS] ?
				sleep(
					(assert(tonumber(last[3]), "failed to parse number from "..text:sub(last[1], last[2])))
					/ 60
				)
				pressed = true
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
				inPrompt = true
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

		if inPrompt then
			-- wait for prompt input to close it
			win:doModal()
		else
			-- wait for pause, close, return
			waitForPause()
			win:close()
		end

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
	print'waitForDialogWindow'
	lastWin?:doModal()
	lastWin = nil
end

waitForDialogButtonPress=||do
	print'waitForDialogButtonPress'
	waitForDialogWindow()
end

-- event cmd $9b
openShopMenu = |shopIndex|
	require 'ff6.shopwindow'(shopIndex, gameState.client)

-- event cmd $99
openSelectPartyMenu = |numParties, eventIndex, reset|do
	print('openSelectPartyMenu', numParties, eventIndex, reset)
	-- based on charAvail

	GetTopChar()

	local ChoosePartyWindow = require 'ff6.choosepartywindow'
	ChoosePartyWindow{
		numParties = numParties,
		eventIndex = eventIndex,
		reset = reset,
	}:doModal()
	yield()

	gameState.rebuildSortedObjs()	-- uses GetTopChar priority
	GetTopChar()					-- uses sortedObjs[1]
	gameState.rebuildSortedObjs()	-- usees GetTopChar's priority
end

endScript=||do
-- print'endScript' -- called often...
end

-- called from GameOver
--  which is called by PostBattle, RandomBattle, and any other thing in script that can kill you
reloadSavedGame = ||do
	print'reloadSavedGame'
	-- same with endScript, this should kill all threads or something, then force the on-event-thread-done code
	yield()
end

openColosseumMenu = ||do
	print('openColosseumMenu')
	yield()
end

-- only called from map413_npc9 ... at the colosseum
colosseumBattle = ||do
	print'colosseumBattle'
	yield()
end

openFinalBattleMenu = ||do
	print('openFinalBattleMenu')
	yield()
end

showPyramidObject = |arg|print('showPyramidObject', arg)
hidePyramidObject = ||print'hidePyramidObject'

-- world-cmds
changeToShip = ||do
	print'changeToShip'
	-- TODO draw ship sprite instead of player.  use vehicle=ship maybe?  then reset upon stage-change.
end

figaroSubmerge = ||do
	print'figaroSubmerge'
	sleep(1)
end
figaroEmerge = ||do
	print'figaroEmerge'
	sleep(1)
end

-- vehicle-cmds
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
airshipSetAlt = |alt|print('airshipSetAlt', alt)
airshipMoveFwd = |speed|print('airshipMoveFwd', speed)
changeDirC3 = |arg|print('changeDirC3', arg)
changeDirC4 = |arg|print('changeDirC4', arg)
vehicleSetDirArrows  = |cmd|print('vehicleSetDirArrows', cmd)	-- 'show', 'lock', 'hide'
unknown_c0 = |arg|print('unknown_c0', arg)
unknown_de = |x,y|print('unknown_de', x,y)
airshipShowEnding = ||print'airshipShowEnding'
showLightOfJudgment1 = ||print'showLightOfJudgment1'	-- these can all be one
showLightOfJudgment2 = ||print'showLightOfJudgment2'
showLightOfJudgment3 = ||print'showLightOfJudgment3'
showLightOfJudgment4 = ||print'showLightOfJudgment4'
showFalconRiseFromWater = ||do
	print'showFalconRiseFromWater'
	gameState.airship.hidden = false
	gameState.airship:moveToStage(
		gameState.client.stage,
		vec3(gameState.client.stage:_2Dto3D_z(
			client.army.leader.standPos.x,
			client.army.leader.standPos.y,
			-1
		))
	)
	gameState.airship.anim = require 'anims'.falcon
	gameState.airship.paletteOffset = 128
end
airshipShowCrashing = ||print'airshipShowCrashing'
airshipShowSmoking = ||print'airshipShowSmoking'
showVectorApproach = ||do
	print'showVectorApproach'
	--gameState.airship.hidden = false
	--gameState.airship:moveToStage(gameState.client.stage, client.army.leader.standPos)
end
vehicleSetGfx = |gfx|print('vehicleSetGfx', gfx)	-- 'falcon', 'bird', 'morphed_terra'
showCinematicF6 = ||print'showCinematicF6'

-- world-cmds and vehicle-cmds
airshipSetPos = |x, y|do
	print('airshipSetPos', x, y)
	local client = gameState.client
	local airship = gameState.airship
	if airship.stage ~= client.stage then
		airship:moveToStage(client.stage)
	end
	airship:setStandPos(vec3(gameState.client.stage:_2Dto3D(x, 255 - y, -1)):floor():unpack())
end

-- world-cmds and vehicle-cmds
--miniMapVisible  = true / false


-- TODO new env
-- put world scripts in blocks
-- I could just clal setfenv() but it'd get a mess mixing with the function-calls of the script..
worldScript=|args|do
	-- get leader... good reason to just make a filler Entity for Army.ents and stop using this shim layer.
	local objIndex = 255
	for _,e in ipairs(gameState.client.army.ents) do
		if e then
			objIndex = gameState.client.ents:findi(e)-1
			break
		end
	end
	if objIndex == 255 then
		print'!!!!!!!!!! FIXME worldScript has bad objIndex !!!!!!!!!!'
	end
	args!.cb(objIndex)
end

-- TODO new env
-- does vehicleScript have objIndex arg like worldScript?
vehicleScript=|args|do
	-- get leader
	local objIndex = 255
	for _,e in ipairs(gameState.client.army.ents) do
		if e then
			objIndex = gameState.client.ents:findi(e)-1
			break
		end
	end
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

	-- TODO what about airship tutorial?
	for _,e in ipairs(gameState.client.army.ents) do
		if e
		and (
			e.eventVehicle == 'airship'
			or e.eventVehicle == 'raft'
		) then
			e.eventVehicle = nil
		end
	end
	gameState.refreshViewForVehicle()
end

-- this should be for setting event-env back when in worldScript or vehicleScript
eventScript=|args|do
	args!.cb()
end


-- args.eventBattleOptionsIndex is 0-based
-- only 'args.eventBattleOptionsIndex' used for eventBattleOptions getting formationIndex
-- maybe I should call this 'eventBattle' ?
eventBattle = |args|do
	yield()
	scriptStartUserControl()	-- regain control for battle

	-- eventBattleOptions is 1-based
	local eventBattleOptions = require 'ff6.monster-formations'.eventBattleOptions
	formationBattle(table.pickRandom(eventBattleOptions![1+args!.eventBattleOptionsIndex]))

	scriptStopUserControl()	-- back you go
end

-- only called from eventscript's RandomBattle() global
-- (and it is called externally)
randomBattle=||do
	gameState.client.stage?:doRandomBattle()
	yield()
end

-- event-script $8e
-- only called from Chest_Monster global,
--  which is only called externally
monsterInABoxBattle=||do
	print'monsterInABoxBattle'
	yield()
end

unlockAllSwdTechs=||print'unlockAllSwdTechs'
unlockBumRush=||print'unlockBumRush'

-- what uses this? and what should it do?
finalBlendColor = vec3(1,1,1)
setFixedColorMathAdd=|intensity, speed, colorFlags|do
	print('setFixedColorMathAdd', intensity, speed, colorFlags)
	finalBlendMode = 0
	local lum = intensity / 7
	finalBlendColor:set(
		(colorFlags & 1) * lum,
		((colorFlags >> 1) & 1) * lum,
		((colorFlags >> 2) & 1) * lum
	)
end
setFixedColorMathSub=|intensity, speed, colorFlags|do
	print('setFixedColorMathSub', intensity, speed, colorFlags)
	finalBlendMode = 2
	local lum = intensity / 7
	finalBlendColor:set(
		(colorFlags & 1) * lum,
		((colorFlags >> 1) & 1) * lum,
		((colorFlags >> 2) & 1) * lum
	)
end
disableFixedColorMath=||do
	print'disableFixedColorMath'
	finalBlendMode = nil
	finalBlendColor:set(1,1,1)
end

--[[
args:
	target = 'background' or 'sprite'
	func = 0-7
	color flag = 0-7, bits: r:g:b
	intensity = 0-3
	[1] (optional) = first color
	[2] (optional) = last color
--]]
changePalette=|target, args|do
--print('changePalette', target, getfenv(0).require'ext.tolua'(args))
	local stage = client and client.stage
	if not stage then return end

	local rangeStart = args[1]
	local rangeEnd = args[2]
	if target == 'background' then
		rangeStart = rangeStart or 4	-- 0-3 are font colors
		rangeEnd = rangeEnd or 120      -- 120-127 are dialog window palette colors
	else
		rangeStart = 0
		rangeEnd = 128
	end
	if target == 'sprite' then
		rangeStart += 128
		rangeEnd += 128
	end
	local rflag = 0 ~= 4 & args.color
	local gflag = 0 ~= 2 & args.color
	local bflag = 0 ~= 1 & args.color
	local intensity = args.intensity
	-- 0,1,2,3 to 4,8,16,31
	local channelValue = math.min(4 << intensity, 31)

	if args.func == 0 or args.func == 7 then
		-- reset all colors, irrespective of range
		gameState.initStagePalette()
	else
		for i=rangeStart,rangeEnd-1 do
			-- original r,g,b,a
			local ro,go,bo,ao = rgba_5551_to_4ch(pal(
				(i + stage.paletteOffset) | (stage.palette << 8)
			))

			-- active r,g,b,a
			local pi = i | (paletteBlobIndexForName.map_dynamic << 8)
			local r,g,b,a = rgba_5551_to_4ch(pal(pi))

			if args.func == 1 then	-- inc
				if rflag then r = math.min(r+1, 31) end	-- channelValue) end
				if gflag then g = math.min(g+1, 31) end	-- channelValue) end
				if bflag then b = math.min(b+1, 31) end	-- channelValue) end
			elseif args.func == 2 then	-- add
				if rflag then r = math.min(r+intensity, 31) end
				if gflag then g = math.min(g+intensity, 31) end
				if bflag then b = math.min(b+intensity, 31) end
			elseif args.func == 3 then	-- 'un-increment'
				if rflag then r = math.max(r-1, ro) end
				if gflag then g = math.max(g-1, go) end
				if bflag then b = math.max(b-1, bo) end
			elseif args.func == 4 then	-- dec
				if rflag then r = math.max(r-1, 0) end	-- channelValue) end
				if gflag then g = math.max(g-1, 0) end	-- channelValue) end
				if bflag then b = math.max(b-1, 0) end	-- channelValue) end
			elseif args.func == 5 then	-- sub
				if rflag then r = math.max(r-intensity, 0) end
				if gflag then g = math.max(g-intensity, 0) end
				if bflag then b = math.max(b-intensity, 0) end
			elseif args.func == 6 then	-- 'un-dec'
				if rflag then r = math.min(r+1, ro) end
				if gflag then g = math.min(g+1, go) end
				if bflag then b = math.min(b+1, bo) end
			end
			pal(pi, rgba_4ch_to_5551(r,g,b,a))
		end
	end

	yield()
end

changeBackgroundPalette=|args| changePalette('background', args)
changeSpritePalette=|args| changePalette('sprite', args)



-- key = thread, value = true
eventThreads = {}

-- returns true/false if any eventThreads are running
-- TODO can I now use eventFlagGet(eventFlagIndex.mapEventRunning)
eventIsRunning = ||do
	return not not next(eventThreads)
end

--[[
add function to event threads
set the in-event flag accordingly

here and in ff6/scene.lua's mainThread ...
--]]
run=|func|do
	assert.type(func, 'function')
	return fork(||do
		local th = coroutine.running()
--print('begin eventEnv.run with #eventThreads==', #table.keys(eventThreads))
		eventThreads[th] = true
		if not eventFlagGet(eventFlagIndex.mapEventRunning) then
			-- if we're the first to enter event-script then rebuild our sortedObjs
			gameState.rebuildSortedObjs()
		end

		--[[
		TODO since I'm allowing the army to lag behind,
		here force them all to catch up to the leader
		--]]
		-- technicality, idk that it is ever read in script...
		-- but I don't want the eventFlagSet debug spam so I'll keep it disabled.
		eventFlagSet(eventFlagIndex.mapEventRunning, true, true)
		scriptStopUserControl()	-- disables client, disables further touches ...

		xpcall(func, |err| print(err..'\n'..traceback()))

		-- TODO only do this on the first thread?
		-- ... who else calls run?
		-- ... timer does ...
		-- ... but I wouldn't want timer events to call this ...
		-- hmmmmmmmmm
		-- TODO TODO TODO TODO TODO
		scriptStartUserControl()

		-- only if it's the last event ...
		eventThreads[th] = nil
--print('end eventEnv.run with #eventThreads==', #table.keys(eventThreads))
		-- wait why would this be 0?
		-- it should still be in eventThreads at this point...
		-- unless there are no yield()'s in the function, then it would be added and run immediately...?
		-- sure enough
		-- if a script has animation then this will be 1 when it ends
		if not next(eventThreads) then
			-- do we do this here or immediately after a battle?
			-- what about other scripts that test for battle-success after-battle?
			--require 'ff6.event.common'!.PostBattle()

			eventFlagSet(eventFlagIndex.mapEventRunning, false, true)

			-- after-script reveal-all so we can watch follow-ents
			for _,e in ipairs(gameState.client.army.ents) do
				if e then
					e.hidden = false
					e.scriptDeleted = false
				end
			end

			-- clear sortedObjs reset it back to party-leader default?
			-- TODO should this be here?
			gameState.eventPriorityChars = nil
			gameState.sortedObjs = nil
		end
	end)
end

_G.EV = env	-- debugging

-- debugging
_G.moogleCharm = ||do client.army.leader.equipRelic1 = require 'items'[223] end

return env
