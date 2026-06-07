local range = require 'ext.range'
local vec3 = require 'vec.vec3'
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local dirForIndex = require 'util'.dirForIndex
local fork = require 'util'.fork
local sleep = require 'util'.sleep
local join = require 'util'.join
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


local client		-- welp the game was only ever one player at a time so ...
local currentStage

-- ok I'll stuff the generated functions here I guess

----------------------------------------------------------------
-- THE GENERATED SCRIPT'S BINDING LAYER                       --
----------------------------------------------------------------
-- here's where functions that the generated code calls to intermediate with my F.C."ROM"s stuff.

-- holds game-state flags
local gameState = {}

-- in the game i wrote, there was no master ent list per client, just clients -> armies -> ents
-- so I'll store the master list here separately
-- 1-based because lua
local characters = {}

-- same with view? make a temp obj?  cuz i'm lazy? hmm
local view

-- I think my current system keeps all ents in an army on the same stage so
-- so this is 1:1 with inactive characters while
local charArmies = {}

-- and here's where we hide characters while they are not being used
local dummyStage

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
local getObj = |index| do
	if index < 16 then
		return characters[1+index]
	end
	if index < 48 then
		return currentStage.npcs[1 + index - 16]
	end
	if index == 48 then
		-- hmm how to handle view-as-object stuff...
		return view
	end
	if index < 53 then
		return client.army.ents[1 + index - 49]
	end
	error("got unknown objIndex "..tostring(index))
end

local charResetStats = |charIndex, statsIndex|do
	local char = characters![1+charIndex]
	local stats = charBaselineStats![1+statsIndex]
	for k,v in pairs(stats) do
		-- TODO setters? for jobs?
		char[k] = v
	end
end

local objSetSprite = |objIndex, spriteIndex| do
	getObj(objIndex).anim = anims![1+spriteIndex]
end

local objAction = |objIndex, actionIndex, hflip| do
	getObj(objIndex).hflip = hflip
	--getObj(objIndex):runAction(actionIndex)
end

local charSetParty = |charIndex, partyIndex|do
	-- 1,2,3 = controllable parties
	-- 0 = not in a party
	if partyIndex == 0 then
		charArmies![1+charIndex]:addEnt(characters[1+charIndex])
		charArmies![1+charIndex]:moveToStage(dummyStage)
	else
		client.armies[partyIndex]:addEnt(characters[1+charIndex])
		-- and move to current stage
	end
end

local objSetName = |objIndex, nameIndex|do
	getObj(objIndex).name = charNames![1+nameIndex]
end

local giveGP = |gp|do
	-- is it "give gp" or is it "set gp" ?
	client.player.gold += gp
end

--[[
there's 4 parties ... 0 is uncontrolled?  1 is primary, 2,3 are also used in phoenix cave, kefka's tower ...
which is this for?  active party?  but this call is before partySetActive ...
--]]
local partySetChars = |...|do
end

local partySetActive = |partyIndex|do
	-- what does partySetActive(0) mean?
	if partyIndex == 0 then
		client.army = client.armies[4]
	else
		client.army = client.armies[partyIndex]
	end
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

local objSetVisible = |objIndex, visible|do
	getObj(objIndex).hidden = not visible
end
local objSetSolid = |objIndex, solid|do
	getObj(objIndex).solid = solid
end

local objSetPal = |objIndex, palIndex|do
	local obj = getObj(objIndex)
	obj.palette = paletteBlobIndexForName!['Characters #1'] + (palIndex >> 4)
	obj.paletteOffset = (palIndex & 0xf) << 4
end

-- TODO convert the object-commands to objIndex for consistency

local objSetSpeed = |objIndex, walkSpeed|do
	local obj = getObj(objIndex)
	obj.walkSpeed = walkSpeed
end

local objSetPos = |objIndex, x, y|do
	if not currentStage then
		print('need to y-flip this...')
	else
		y = currentStage.size.y - 1 - y
	end
	local obj = getObj(objIndex)
	obj:setStandPos(x, y, 0)
end

local objScrollTo = |objIndex|do
	local obj = getObj(objIndex)
	view:walkTo(obj.standPos:unpack())	-- TODO walkAlongPath cuz it just lerps
end

local objSetDir = |objIndex, ff6dir|do
	-- convert from theirs (clock hand) to mine (graph angle)
	getObj(objIndex).dirIndex = (1 - ff6dir) & 3
end

local objMove = |objIndex, ff6dir, dist| do
	objSetDir(objIndex, ff6dir)
	local obj = getObj(objIndex)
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

local objScriptThreads = table()	-- keys = 0-63 to correspond with object indexes
local objScript = |args|do
	local objIndex = args!.objIndex
	local block = args.block
	local th = fork(args!.cb, objIndex)
	-- what if two are issued for the same object?
	-- do we block until the first is finished?
	local oldth = objScriptThreads[objIndex]
	if oldth and coroutine.status(oldth) == 'suspended' then
		print('!!! WARNING !!! objScript called when the object already had a script')
		print(traceback())
	end

	objScriptThreads[objIndex] = th
	if block then
		join(objScriptThreads:values():unpack())
		objScriptThreads = table()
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
	-- should this set magitech or should status flag 8 set magitech?
	if vehicleIndex == 2 then
		obj.magitech = true
	-- TODO other vehicles?
	else
		obj.magitech = nil
	end
	-- TODO showRider or not
end

-- character commands ... but are all character commands really object commands, that htey can be chars 0-15 and also objs 49-52 ?
-- TODO map flags to attributes and add/remove those.
local objSetStatus = |objIndex, statusFlags|do
	--getObj(objIndex).statusFlags |= statusFlags
	local obj = getObj(objIndex)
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
local setParentMap = |info|do parentMapInfo = info end

local setMap = |info|do
	--{mapIndex=23, dir=2, pos={0x12, 0x19}, vehicle=0, manualFadeIn=true}
	currentStage = loadStage(stageIndexForName!["generated maps #"..math.floor(info!.mapIndex)])
	-- and move all previously createObj'd objs into it ...
	-- or just move the clients army into it?
	-- note there is a separate move-party-to-map command...
	local destPos = vec3(
		info.pos[1],
		currentStage.size.y-1-info.pos[2],
		0)
	view:moveToStage(currentStage, destPos)
	client.army?:moveToStage(currentStage, destPos)
	client:refreshStage(currentStage)
	client.stage = currentStage
end

local screenLocked 	-- ???
local playSong = |songIndex| do end
local playSound = |sfxIndex| do end
local spcInterrupt = ||do end
local fadeInSong = |args|do end	-- TODO
local fadeOutSong = |args|do end

local fadeThread
local fadeIn = |dt| do
	-- need to block old fadeThread?
	fadeThread = fork(|| do
		-- TODO
		sleep(dt)
	end)
end
local fadeOut = |dt| do
	fadeThread = fork(|| do
		-- TODO
		sleep(dt)
	end)
end
local waitForFade = ||do
	if fadeThread then join(fadeThread) end
	fadeThread = nil
end

local dialog = |text, args| do
	client:dialog(text, args)
end

----------------------------------------------------------------
-- THE GENERATED GAME SCRIPT                                  --
----------------------------------------------------------------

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

		gameState.mapFlag736 = true		-- "Terra initialized" ... etc for following bits and following characters
		gameState.mapFlag752 = true		-- "Terra available" ... etc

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

		gameState.mapFlag267 = true	-- "WoB / Figaro Castle is East"
		gameState.mapFlag483 = true	-- "pendant"

		setParentMap{mapIndex=0, dir=84, pos={33, 0}}

		if gameState.mapFlag767 then		-- "at least one save game"
			loadGame()
			if gameState.mapFlag767 then		-- "at least one save game"
				restoreGame()
				return
			end
			gameState.mapFlag766 = true	-- "go to Narshe scene after Magitech march"
		end

--_0a5e8e
		Prologue()

		-- play the credits while showing the magitek walking in the snow
		cutscene"intro"

		if not gameState.mapFlag766 then break end	-- "go to Narshe scene after Magitech march"
	until gameState.mapFlag767	-- "at least one save game"

	if gameState.mapFlag766 then	-- "go to Narshe scene after Magitech march"
		loadGame()
		if gameState.mapFlag767 then	-- "at least one save game"
			restoreGame()
			return
		end
	end

	StartNarsheIntro()
end

-- "Long ago..."
--_0c985b
Prologue=||do
	gameState.mapFlag460 = true	-- "song override"
	playSong(0)
	setMap{mapIndex=23, dir=2, pos={0x12, 0x19}, vehicle=0, manualFadeIn=true}
	screenLocked = true
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
	end}
	dialog(" Long ago, the War of the Magi\n     reduced the world to a\nscorched wasteland, and magic\n   simply ceased to exist. [17]e.[18]", {dontWait=true,hideBG=true})
	objSetVisible(49+0, false)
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
	gameState.mapFlag1578 = true
	setMap{mapIndex=20, dir=2, pos={0x26, 0x36}, vehicle=0, manualFadeIn=true, enableEapEvent=true}
	objSetVisible(49+0, false)
	sortObjects()
	screenLocked = true
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
	end}
	dialog("1000 years have passed... Iron,\ngunpowder, and steam engines\n  have been rediscovered, and\n   high technology reigns... [17]e.[18]", {dontWait=true,hideBG=true})
	sleep(3/2)
	fadeIn(2)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=16+23, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=16+24, cb=|objIndex|do
		objMove(objIndex, 2, 8)
	end}
	sleep(49/4)
	fadeOut(8)
	objWaitFor(48)
	setMap{mapIndex=244, dir=2, pos={0x07, 0x1b}, vehicle=0, manualFadeIn=true}
	objSetVisible(49+0, false)
	sortObjects()
	screenLocked = true
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
	end}
	dialog("    But there are some who\n  would enslave the world by\nreviving the dread destructive\n    force known as \"magic.\" [17]e.[18]", {dontWait=true,hideBG=true})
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
	objScript{objIndex=16+0, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	sleep(48/4)
	fadeOut(8)
	objWaitFor(48)
	gameState.mapFlag1578 = false

	-- Narshe Cliff Intro:
	setMap{mapIndex=18, dir=0, pos={0x0b, 0x07}, vehicle=0, manualFadeIn=true}
	objSetVisible(49+0, false)
	sortObjects()
	screenLocked = true
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
	end}
	dialog("      Can it be that those\n  in power are on the verge of\n     repeating a senseless\n      and deadly mistake? [17]K[18]", {dontWait=true,hideBG=true})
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
	for i=1,7-1 do
		playSound(153)
		sleep(1/4)
	end
	for i=1,5-1 do
		playSound(153)
		sleep(1/2)
	end
	playSound(153)
	sleep(3/4)
	playSound(153)
	objWaitFor(14)
	sleep(1)
	screenLocked = false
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
	sleep(6)
	screenLocked = true
	dialog"VICKS: There's the town...[22][24][18]"
	dialog"WEDGE: Hard to believe an Esper's been found intact there, 1000 years after the War of the Magi...[22][24][18]"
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
	dialog"VICKS: Think it's still alive?\nWEDGE: Probably...\n...judging from the urgency of our orders. [22][24][18]"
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
	dialog"VICKS: And this woman, this...sorcerer. Why's she here?[22][24][18]"
	dialog"I heard she fried 50 of our Magitek Armored soldiers in under 3 minutes.[22][24][18]"
	sleep(1)
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	playSound(153)
	objWaitFor(14)
	sleep(1/2)
	dialog"WEDGE: Not to worry. The Slave Crown on her head robs her of all conscious thought. She'll follow orders.[22][24][18]"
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
	for i=1,5-1 do
		playSound(153)
		sleep(1/4)
	end
	sleep(1/2)
	playSound(153)
	objWaitFor(14)
	sleep(1/2)
	dialog"WEDGE: We'll approach from the east.\nMove out![22][MOG][18]"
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
	for i=1,15-1 do
		playSound(153)
		sleep(1/4)
	end
	spcInterrupt(8396930)
	playSound(153)
	sleep(1/4)
	playSound(153)
	sleep(1/4)
	spcInterrupt(4202626)
	playSound(153)
	sleep(1/4)
	playSound(153)
	sleep(1/4)
	spcInterrupt(1052802)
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
	screenLocked = false
	spcInterrupt(16711810)
end

-- Narshe Intro, aka map #19...
-- TODO add init param stuff for npcs, touches, doors, bigdoors, treasures...

StartNarsheIntro=||do
	setMap{mapIndex=19, dir=0, pos={0x26, 0x3a}, vehicle=0, manualFadeIn=true}
	sleep(1/2)
	fadeInSong{song=57, speed=32, altStart=true}
	gameState.mapFlag460 = false	-- "song override"
	spcInterrupt(16711810)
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
	screenLocked = false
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

	-- "disable sprint shoes"
	gameState.mapFlag449 = true
end


----------------------------------------------------------------
-- THE SCENE OBJECT.  IDK WHY I HAVE SCENE OBJECTS.           --
----------------------------------------------------------------


-- TODO get rid of scenes, just use the game script start function
local scene_generated = {}

scene_generated.startClient = |:, client_, loaded|do
	client = client_
	-- [=[ do things through the generated game script
	-- to do this, make sure the 0-15 characters are first generated
	-- even if they aren't put in any stage
	-- but they need a stage
	-- time to put them in a dummy loaded stage
	dummyStage = loadStage(stageIndexForName!["generated dummy"])

	-- also make dummy armies.  1-3 is typical 1-3, 4 is view-only?
	for i=1,4 do
		client.armies[i] = Army{affiliation='good', player=client.player}
	end
	client.army = client.armies[4]

	view = BattleEnt{	-- BattleEnt just so it can go in an army, just so it can have a stage, just so client can have a stage ...
		stage = dummyStage,
		name = 'view',
		standPos = vec3(0, 0, 0),
		dirIndex = 0,
		-- we do want the view with the client, just for setting and drawing the stage...
		-- or should I have a separate army for the view, and another separate army for the non-party characters?
		army = client.armies[4],--Army{affiliation='good', player=Player()},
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
	end

	GameStart()
	--]=]
	--[=[ my engine's stuff that works but doesnt follow the game script perfectly so ....

	-- load server intro stage <-> #18
	self.stage = loadStage(stageIndexForName!["generated maps #18"])
	-- refresh client for stage
	client:refreshStage(self.stage)

	-- init cutscene or whatever
	local terra = BattleEnt{
		stage = self.stage,
		name = 'Terra',	-- TODO full baseline
		magitech = true,
		standPos = vec3(6, 0, 0),
		dirIndex = 1,
		army = client.army,
		job = jobs.BlackMage,
	}

	local vicksArmy = Army{affiliation='good', player=Player()}
	local vicks = BattleEnt(table.union({},
		charBaselineStats[33],
		{
			stage = self.stage,
			--name = 'Vicks',	-- TODO full baseline
			--job = jobs.Knight,
			paletteOffset = 1 << 4,
			magitech = true,
			standPos = vec3(7, 0, 0),
			dirIndex = 1,
			army = vicksArmy,
		}
	))

	local wedgeArmy = Army{affiliation='good', player=Player()}
	local wedge = BattleEnt(table.union({},
		charBaselineStats[34],
		{
			--name = 'Wedge',
			--job = jobs.Knight,
			paletteOffset = 1 << 4,
			stage = self.stage,
			magitech = true,
			standPos = vec3(5, 0, 0),
			dirIndex = 1,
			army = wedgeArmy,
		}
	))

	client.army:mergeArmy(vicksArmy)
	client.army:mergeArmy(wedgeArmy)

	client.canTurnCamera = true
	client.canControlLeader = true
	--]=]
end

scene_generated.updateClient = |:, client|do
	-- manual update view until I do this in client.lua ...
	if view then
		client.view.destCenter:set(view.pos)
	end
end

return scene_generated
