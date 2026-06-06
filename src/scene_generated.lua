local range = require 'ext.range'
local vec3 = require 'vec.vec3'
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

-- upon setmap, make this a 0-based array of npc objects in the stage
-- hmm ... that means storing them upon creation ... which needs to be done in code-gen ...
local npcs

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
		return stageNPCs[index - 16]
	end
	if index == 48 then
		-- hmm how to handle view-as-object stuff...
		return client.view
	end
	if index < 53 then
		return client.army.ents[index-49+1]
	end
	error("got unknown objIndex "..tostring(index))
end

local setCharInitStats = |charIndex, statsIndex|do
	local char = characters![1+charIndex]
	local stats = charBaselineStats![1+statsIndex]
	for k,v in pairs(stats) do
		-- TODO setters? for jobs?
		char[k] = v
	end
end

local setCharSprite = |charIndex, spriteIndex| do
	characters![1+charIndex].anim = anims![1+spriteIndex]
end

local setCharParty = |charIndex, partyIndex|do
	-- 1,2,3 = controllable parties
	-- 0 = not in a party
	if partyIndex == 0 then
		charArmies[charIndex]:addEnt(characters[1+charIndex])
		charArmies[charIndex]:moveToStage(dummyStage)
	else
		client.armies[partyIndex]:addEnt(characters[1+charIndex])
		-- and move to current stage
	end
end

local charSetName = |charIndex, nameIndex|do
	characters![1+charIndex].name = charNames![1+nameIndex]
end


local partySetVisible = |partyIndex, visible|do
end

--[[
there's 4 parties ... 0 is uncontrolled?  1 is primary, 2,3 are also used in phoenix cave, kefka's tower ...
which is this for?  active party?  but this call is before setActiveParty ...
--]]
local partySetChars = |...|do
end

local setActiveParty = |partyIndex|do
	-- what does setActiveParty(0) mean?
	client.army = client.armies[partyIndex]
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

local objSetPal = |objIndex, palIndex|do
	local obj = getObj(objIndex)
	obj.palette = palIndex >> 4
	obj.paletteOffset = (palIndex & 0xf) << 4
end

local objSetSpeed = |obj, speed|do
end

local objSetPos = |obj, x,y|do
	obj:setStandPos(x,y,0)
end

local objSetDir = |obj, ff6dir|do
	-- convert from theirs to mine
	obj.dirIndex = (1 - ff6dir) & 3
end

local objMove = |obj, dir, dist| do
	objSetDir(obj, dir)
	local v = dirvecs[obj.dirIndex]
	obj:walkTo(
		obj.standPos.x + v.x * dist,
		obj.standPos.y + v.y * dist,
		0
	)
end

local diags = {
	[0] = {1, 1},	-- up 1 right 1
	{1, -1},		-- down 1 right 1
	{-1, -1},		-- down 1 left 1
	{-1, 1},		-- up 1 left 1
	{1, 2},			-- up 1 right 2
	{2, 1},			-- up 2 right 1
	{2, -1},		-- down 1 right 2
	{1, -2},		-- down 2 right 1
	{-1, -2},		-- down 2 left 1
	{-2, -1},		-- down 1 left 2
	{-2, 1},		-- up 1 left 2
	{-1, 2},		-- up 2 left 1
}
local objMoveDiag = |obj, moveCmd| do
	local x, y = table.unpack(diags[moveCmd])
	obj:walkTo(x, y, 0)
end

local objScriptThreads = table()	-- keys = objects ... should be object-index?
local objScript = |args|do
	local obj = args!.obj
	local block = args!.block
	local th = fork(args!.cb, obj)
	-- what if two are issued for the same object?
	-- do we block until the first is finished?
	objScriptThreads[obj] = th
	if args.block then
		join(objScriptThreads:values():unpack())
		objScriptThreads = table()
	end
end
local waitFor = |obj| do
	join(objScriptThreads[obj])
	objScriptThreads[obj] = nil
end

local sortObjects = ||do end

local objSetVehicle = |args| do
	local obj = args!.obj
	if args.vehicle == 2 then
		obj.magitech = true
	-- TODO other vehicles?
	else
		obj.magitech = nil
	end
	-- TODO .showRider or not
end

local cutscene = ||do end
local loadGame = ||do end
local restoreGame = ||do end

local parentMapInfo
local setParentMap = |info|do parentMapInfo = info end

local currentStage
local setMap = |info|do
	--{mapIndex=23, dir=2, pos={0x12, 0x19}, vehicle=0, manualFadeIn=true}
	currentStage = loadStage(stageIndexForName!["generated maps #0"] + info!.mapIndex)
	-- and move all previously createObj'd objs into it ...
	-- or just move the clients army into it?
	client.armies[1]:moveToStage(
		currentStage,
		vec3(info.pos[1], info.pos[2], 0)
	)
end

local playSong = |songIndex| do end
local playSound = |sfxIndex| do end
local spcInterrupt = ||do end

local fadeIn = |dt| do sleep(dt) end	-- TODO

local dialog = |text, args| do
	-- TODO args.showTextOnly means hide the window background
	if args?.dontWait then
		Window{
			client = client,
			hideCursor = true,
			lines = {},
		}
		for j=1,#text do
			win:setLines(text:sub(1,j))
			flip()	-- yield
		end
		sleep(1)
		win:close()
	else
		-- blocks
		client:dialog(text)
	end
end

----------------------------------------------------------------
-- THE GENERATED GAME SCRIPT                                  --
----------------------------------------------------------------

local GameStart=||do
	repeat
		cutscene'title'

		charSetName(0, 29)		-- set terra's name to ??????
		setCharInitStats(0, 0)				-- set terra's props to baseline[0]

		createObj(0)

		--remove character #0 from party
		-- but everything8215's says "char_party TERRA, 1" ...
		-- are all my remove-char commands broken?
		setCharParty(0, 1)

		setCharSprite(0, 0)	-- sprite == 0 <-> terra
		objSetPal(0, 2)

		gameState.mapFlag736 = true
		gameState.mapFlag752 = true

		charSetName(14, 32)
		setCharInitStats(14, 32)
		createObj(14)
		setCharParty(14, 1)
		setCharSprite(14, 14)
		objSetPal(14, 1)

		charSetName(15, 33)
		setCharInitStats(15, 33)
		createObj(15)
		setCharParty(15, 1)
		setCharSprite(15, 14)
		objSetPal(15, 1)

		partySetChars(0)	-- terra
		setActiveParty(1)

		-- status 0x0008 <-> magitech so ...
		characters[0].magitech = true
		characters[14].magitech = true
		characters[15].magitech = true

		gameState.mapFlag267 = true
		gameState.mapFlag483 = true

		setParentMap{mapIndex=0, dir=84, pos={33, 0}}

		if gameState.mapFlag767 then
			loadGame()
			if gameState.mapFlag767 then
				restoreGame()
				return
			end
			gameState.mapFlag766 = true
		end

		Prologue()

		-- play the credits while showing the magitek walking in the snow
		cutscene"intro"

		if not gameState.mapFlag766 then break end
	until gameState.mapFlag767

	if gameState.mapFlag766 then
		loadGame()
		if gameState.mapFlag767 then
			restoreGame()
			return
		end
	end

	StartNarsheIntro()
end

-- "Long ago..."
Prologue=||do
	gameState.mapFlag460 = true
	playSong(0)
	setMap{mapIndex=23, dir=2, pos={0x12, 0x19}, vehicle=0, manualFadeIn=true}
	screenLocked = true
	objScript{obj=view, block=true, cb=|obj|do
	    objSetSpeed(obj, 4)
	    objMove(obj, 0, 8)
	    objMove(obj, 0, 8)
	    objMove(obj, 0, 2)
	end}
	dialog(" Long ago, the War of the Magi\n     reduced the world to a\nscorched wasteland, and magic\n[20][SHADOW]simply ceased to exist. [17]e.[18]", {dontWait=true,showTextOnly=true})
	partySetVisible(0, false)
	sortObjects()
	objScript{obj=view, block=true, cb=|obj|do
	    objSetSpeed(obj, 1)
	end}
	sleep(1/2)
	playSong(3)
	sleep(1/2)
	fadeIn(2)
	objScript{obj=view, cb=|obj|do
	    objMove(obj, 2, 8)
	    objMove(obj, 2, 8)
	    objMove(obj, 2, 2)
	end}
	sleep(36)
	fadeOut(8)
	waitFor(view)
	gameState.mapFlag1578 = true
	setMap{mapIndex=20, dir=2, pos={0x26, 0x36}, vehicle=0, manualFadeIn=true, enableEapEvent=true}
	partySetVisible(0, false)
	sortObjects()
	screenLocked = true
	objScript{obj=view, block=true, cb=|obj|do
	    objSetSpeed(obj, 1)
	end}
	dialog("1000 years have passed... Iron,\ngunpowder, and steam engines\n  have been rediscovered, and\n[20][SHADOW]high technology reigns... [17]e.[18]", {dontWait=true,showTextOnly=true})
	sleep(6)
	fadeIn(2)
	objScript{obj=view, cb=|obj|do
	    objMove(obj, 0, 8)
	    objMove(obj, 0, 8)
	    objMove(obj, 0, 8)
	end}
	objScript{obj=npc[23], cb=|obj|do
	    objMove(obj, 2, 2)
	    objMoveDiag(obj, 1)
	    objMove(obj, 2, 3)
	    objMoveDiag(obj, 2)
	    objMove(obj, 2, 2)
	end}
	objScript{obj=npc[24], cb=|obj|do
	    objMove(obj, 2, 8)
	end}
	sleep(49)
	fadeOut(8)
	waitFor(view)
	setMap{mapIndex=244, dir=2, pos={0x07, 0x1b}, vehicle=0, manualFadeIn=true}
	partySetVisible(0, false)
	sortObjects()
	screenLocked = true
	objScript{obj=view, block=true, cb=|obj|do
	    objSetSpeed(obj, 1)
	end}
	dialog("    But there are some who\n  would enslave the world by\nreviving the dread destructive\n    force known as \"magic.\" [17]e.[18]", {dontWait=true,showTextOnly=true})
	sleep(2)
	fadeIn(2)
	objScript{obj=view, cb=|obj|do
	    objMove(obj, 0, 8)
	    objMove(obj, 0, 3)
	    objMoveDiag(obj, 0)
	    objMoveDiag(obj, 0)
	    objMoveDiag(obj, 0)
	    objMoveDiag(obj, 0)
	    objMoveDiag(obj, 0)
	    objMoveDiag(obj, 0)
	    objMoveDiag(obj, 0)
	    objMoveDiag(obj, 0)
	    objMove(obj, 1, 3)
	    objMove(obj, 2, 8)
	    objMove(obj, 2, 6)
	end}
	sleep(27)
	objScript{obj=npc[0], cb=|obj|do
	    objMove(obj, 2, 8)
	    objMove(obj, 2, 8)
	    objMove(obj, 2, 2)
	end}
	sleep(48)
	fadeOut(8)
	waitFor(view)
	gameState.mapFlag1578 = false

	-- Narshe Cliff Intro:
	setMap{mapIndex=18, dir=0, pos={0x0b, 0x07}, vehicle=0, manualFadeIn=true}
	partySetVisible(0, false)
	sortObjects()
	screenLocked = true
	objScript{obj=view, block=true, cb=|obj|do
	    objSetSpeed(obj, 1)
	end}
	dialog("[20][CELES]Can it be that those\n  in power are on the verge of\n[20][SABIN]repeating a senseless\n[20][CELES]and deadly mistake? [17]K[18]", {dontWait=true,showTextOnly=true})
	sleep(2)
	fadeIn(2)
	sleep(20)
	objScript{obj=view, block=true, cb=|obj|do
	    objMove(obj, 2, 5)
	end}
	waitForFade()
	sleep(40)
	fadeInSong{song=57, speed=32, altStart=true}
	sleep(16)
	createObj(0)
	createObj(14)
	createObj(15)
	sortObjects()
	objScript{obj=character[14], block=true, cb=|obj|do
	    objSetPos(obj, 12, 21)
	end}
	partySetChars(14, 15, 0)	-- vicks, wedge, terra
	objScript{obj=character[15], block=true, cb=|obj|do
	    objSetPos(obj, 10, 21)
	end}
	objScript{obj=character[0], block=true, cb=|obj|do
	    objSetPos(obj, 11, 23)
	end}
	character[0].visible = true
	character[14].visible = true
	character[15].visible = true
	sortObjects()
	character[0].solid = false
	character[14].solid = false
	character[15].solid = false
	objScript{obj=character[0], block=true, cb=|obj|do
	    objSetDir(obj, 0)
	    objSetSpeed(obj, 2)
	end}
	objScript{obj=character[14], block=true, cb=|obj|do
	    objSetDir(obj, 0)
	    objSetSpeed(obj, 2)
	end}
	objScript{obj=character[15], block=true, cb=|obj|do
	    objSetDir(obj, 0)
	    objSetSpeed(obj, 2)
	end}
	objSetVehicle{obj=getObj(0), vehicle=2, showRider=true}
	objSetVehicle{obj=getObj(14), vehicle=2, showRider=true}
	objSetVehicle{obj=getObj(15), vehicle=2, showRider=true}
	objScript{obj=character[15], cb=|obj|do
	    sleep(4 * 4 / 60)
	    objMove(obj, 0, 5)
	    objSetSpeed(obj, 1)
	    objMove(obj, 0, 2)
	    objSetDir(obj, 3)
	end}
	objScript{obj=character[0], cb=|obj|do
	    sleep(4 * 4 / 60)
	    objMove(obj, 0, 6)
	    objSetSpeed(obj, 1)
	    objMoveDiag(obj, 0)
	    objMove(obj, 0, 1)
	    objMove(obj, 0, 2)
	    objSetDir(obj, 3)
	end}
	objScript{obj=character[14], cb=|obj|do
	    sleep(4 * 4 / 60)
	    objMove(obj, 0, 8)
	    objSetSpeed(obj, 1)
	    objMove(obj, 0, 1)
	    objMove(obj, 3, 1)
	    sleep(16 * 4 / 60)
	end}
	for i=1,7 do
		playSound(153)
		sleep(1/4)
	end
	for i=1,5 do
		playSound(153)
		sleep(1/2)
	end
	playSound(153)
	sleep(3/4)
	playSound(153)
	waitFor(character[14])
	sleep(1)
	screenLocked = false
	objScript{obj=character[14], cb=|obj|do
	    objSetSpeed(obj, 2)
	    objMove(obj, 3, 1)
	    objSetSpeed(obj, 1)
	    objMove(obj, 3, 1)
	end}
	playSound(153)
	sleep(3/4)
	playSound(153)
	waitFor(character[14])
	sleep(6)
	screenLocked = true
	dialog"VICKS: There's the town...[22][24][18]"
	dialog"WEDGE: Hard to believe an Esper's been found intact there, 1000 years after the War of the Magi...[22][24][18]"
	sleep(1)
	objScript{obj=character[15], cb=|obj|do
	    objSetSpeed(obj, 1)
	    objMove(obj, 3, 1)
	end}
	playSound(153)
	sleep(1/4)
	playSound(153)
	waitFor(character[15])
	sleep(1)
	dialog"VICKS: Think it's still alive?\nWEDGE: Probably...\n...judging from the urgency of our orders. [22][24][18]"
	objScript{obj=character[14], block=true, cb=|obj|do
	    objSetDir(obj, 2)
	    sleep(1 * 4 / 60)
	    objSetDir(obj, 1)
	end}
	sleep(1/2)
	objScript{obj=character[15], block=true, cb=|obj|do
	    objSetDir(obj, 2)
	    sleep(1 * 4 / 60)
	    objSetDir(obj, 1)
	end}
	sleep(1)
	objScript{obj=character[15], cb=|obj|do
	    objMove(obj, 1, 2)
	end}
	playSound(153)
	sleep(1/2)
	playSound(153)
	sleep(1/2)
	playSound(153)
	waitFor(character[15])
	sleep(1/2)
	dialog"VICKS: And this woman, this...sorcerer. Why's she here?[22][24][18]"
	dialog"I heard she fried 50 of our Magitek Armored soldiers in under 3 minutes.[22][24][18]"
	sleep(1)
	objScript{obj=character[14], cb=|obj|do
	    objMove(obj, 1, 1)
	end}
	playSound(153)
	waitFor(character[14])
	sleep(1/2)
	dialog"WEDGE: Not to worry. The Slave Crown on her head robs her of all conscious thought. She'll follow orders.[22][24][18]"
	sleep(1)
	objScript{obj=character[14], cb=|obj|do
	    objSetSpeed(obj, 2)
	    objSetDir(obj, 2)
	    sleep(1 * 4 / 60)
	    objMoveDiag(obj, 2)
	    objMove(obj, 2, 3)
	    objSetSpeed(obj, 1)
	    objMove(obj, 2, 1)
	end}
	for i=1,5 do
		playSound(153)
		sleep(1/4)
	end
	sleep(1/2)
	playSound(153)
	waitFor(character[14])
	sleep(1/2)
	dialog"WEDGE: We'll approach from the east.\nMove out![22][MOG][18]"
	sleep(1/2)
	objScript{obj=character[15], block=true, cb=|obj|do
	    objSetDir(obj, 2)
	end}
	sleep(1/2)
	objScript{obj=character[15], cb=|obj|do
	    objSetSpeed(obj, 2)
	    objMove(obj, 2, 2)
	    objMoveDiag(obj, 1)
	    objMove(obj, 2, 4)
	end}
	objScript{obj=character[14], cb=|obj|do
	    sleep(3 * 4 / 60)
	    objMove(obj, 2, 2)
	    objSetSpeed(obj, 2)
	    objMove(obj, 2, 3)
	end}
	objScript{obj=character[0], cb=|obj|do
	    objSetSpeed(obj, 2)
	    objMove(obj, 3, 1)
	    objSetDir(obj, 2)
	    sleep(1 * 4 / 60)
	    objMove(obj, 2, 8)
	    objMove(obj, 2, 2)
	end}
	playSound(153)
	playSound(153)
	for i=1,15 do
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
	waitFor(character[0])
	character[0].visible = false
	character[14].visible = false
	character[15].visible = false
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
	gameState.mapFlag460 = false
	spcInterrupt(16711810)
	sleep(1/2)
	objScript{obj=character[0], block=true, cb=|obj|do
	    obj:scrollTo()
	end}
	partySetChars(0, 14, 15)	-- terra, vicks, wedge
	character[0].visible = true
	objScript{obj=character[14], block=true, cb=|obj|do
	    objSetPos(obj, 37, 60)
	    objSetSpeed(obj, 2)
	end}
	objScript{obj=character[15], block=true, cb=|obj|do
	    objSetPos(obj, 39, 60)
	    objSetSpeed(obj, 2)
	end}
	character[14].visible = true
	character[15].visible = true
	sortObjects()
	objScript{obj=character[0], block=true, cb=|obj|do
	    objSetDir(obj, 0)
	end}
	objScript{obj=character[14], block=true, cb=|obj|do
	    objSetDir(obj, 0)
	end}
	objScript{obj=character[15], cb=|obj|do
	    objSetDir(obj, 0)
	end}
	objSetVehicle{obj=getObj(0), vehicle=2, showRider=true}
	objSetVehicle{obj=getObj(14), vehicle=2, showRider=true}
	objSetVehicle{obj=getObj(15), vehicle=2, showRider=true}
	giveGP(3000)
	screenLocked = false
	fadeIn(4)
	objScript{obj=character[0], cb=|obj|do
	    objMove(obj, 0, 8)
	end}
	objScript{obj=character[15], cb=|obj|do
	    objMove(obj, 0, 6)
	    objMove(obj, 1, 1)
	    objMove(obj, 0, 1)
	end}
	objScript{obj=character[14], block=true, cb=|obj|do
	    objMove(obj, 0, 3)
	    objSetDir(obj, 3)
	    sleep(10 * 4 / 60)
	    objMove(obj, 0, 3)
	    objMove(obj, 1, 1)
	    objSetDir(obj, 0)
	end}
	objScript{obj=character[15], block=true, cb=|obj|do
	    sleep(8 * 4 / 60)
	    objSetDir(obj, 3)
	end}
	dialog"WEDGE: Let's put her on point.\nNo sense taking any risks.\nForward!"
	character[14].solid = false
	character[15].solid = false
	objScript{obj=character[14], block=true, cb=|obj|do
	    objMove(obj, 0, 1)
	end}
	objScript{obj=character[14], cb=|obj|do
	    objMove(obj, 0, 3)
	    obj.visible = false
	end}
	objScript{obj=character[15], block=true, cb=|obj|do
	    objMove(obj, 3, 2)
	    objMove(obj, 0, 3)
	    obj.visible = false
	end}
	sortObjects()
	objScript{obj=character[0], block=true, cb=|obj|do
	    objMove(obj, 0, 1)
	end}
	character[14].solid = true
	character[15].solid = true
	gameState.mapFlag449 = true
end


----------------------------------------------------------------
-- THE SCENE OBJECT.  IDK WHY I HAVE SCENE OBJECTS.           --
----------------------------------------------------------------


-- TODO get rid of scenes, just use the game script start function
local scene_generated = {}

scene_generated.startClient = |:, client_|do
	client = client_
	-- [=[ do things through the generated game script
	-- to do this, make sure the 0-15 characters are first generated
	-- even if they aren't put in any stage
	-- but they need a stage
	-- time to put them in a dummy loaded stage
	dummyStage = loadStage(stageIndexForName!["generated dummy"])
	view = Entity{
		stage = dummyStage,
		name = 'view',
		standPos = vec3(0, 0, 0),
		dirIndex = 0,
		army = Army{affiliation='good', player=Player()},
	}
	-- how to even handle view-as-ent ...
	local initJobs = range(16):mapi(|i|do
		-- match init jobs by the anim names
		local k,v = table.findi(jobs, nil, |j| do
			assert.type(j.sprite, 'string')
			assert.type(anims[i].name, 'string')
			return j.sprite == anims[i].name
		end)
		return v
	end)
	for i=0,15 do
		charArmies[i] = Army{affiliation='good', player=Player()}
		characters[i] = BattleEnt{
			stage = dummyStage,
			name = '??????',
			standPos = vec3(0, 0, 0),
			dirIndex = 0,
			army = charArmies[i],
			job = initJobs[i+1],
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

return scene_generated
