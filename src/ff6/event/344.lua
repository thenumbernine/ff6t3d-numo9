local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map344_ ----------------
-- Thamasa: Exterior (WoR)

local commonEvents = require 'ff6.event.common'

map.npc[9] = commonEvents!.DogBark

local map340 = require 'ff6.event.340'

map.start = map340!.start
map.npc[5] = map340.npc![17]
map.npc[1] = map340.npc![8]
map.npc[6] = map340.npc![18]
map.npc[2] = map340.npc![9]
map.npc[3] = map340.npc![10]
map.npc[4] = map340.npc![11]
map.touch[0] = map340.touch![0]

map.touch[1]=||do
	setCharSwitchFlags(0xde)
	if eventFlagGet(410) or not eventFlagGet(423) or not eventFlagGet(424) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	if not eventFlagGet(295) then return map.touch[2]() end
end

map.touch[2]=||do
	setCharSwitchFlags(0xde)
	if eventFlagGet(410) or not eventFlagGet(423) or not eventFlagGet(424) then return end
	eventFlagSet(1527, true)
	createObj(23)
	createObj(24)
	sortObjects()
	objSetVisible(23, true)
	objSetVisible(24, true)
	objSetVisible(49, false)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
		objSetDir(objIndex, 2)
		sleep(4/15)
	end}
	objSetSolid(23, false)
	objSetSolid(24, false)
	objScript{objIndex=24, cb=|objIndex|do
		repeat
			objAction(objIndex, 22, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
		until false
	end}
	dialog("[RELM]: Yea!! We're back![CLEAR]It's like old times!", {bottomOfScreen=true})
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 32, false)
	end}
	dialog("[STRAGO]: Time to relax!\n[PAUSE]Home sweet home!", {bottomOfScreen=true})
	sleep(2)
	dialog"Grandpa!"
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(8/15)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		repeat
			objAction(objIndex, 22, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
		until false
	end}
	dialog("[RELM]: This is terrible!\nGungho's hurt!", {bottomOfScreen=true})
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog("[STRAGO]: G…Gungho?!", {bottomOfScreen=true})
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
	end}
	sleep(3/4)
	fadeOut(4)
	waitForFade()
	objWaitFor(23)
	eventFlagSet(1372, true)
	sleep(1)
	setMap{mapIndex=349, dir=0, pos={0x3f, 0x0c}, async=true}
	sleep(6/4)
	dialog"[STRAGO]: Gungho, wake up!"
	objScript{objIndex=27, block=true, cb=|objIndex|do
		sleep(10/15)
		objSetDir(objIndex, 3)
		sleep(5/15)
	end}
	dialog"[STRAGO]: Who did this to you?[CLEAR]GUNGHO: It was…Hidon, the beast you and I used to hunt.\nI almost had it…"
	objScript{objIndex=29, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog"[STRAGO]: You took on Hidon…?"
	objScript{objIndex=27, block=true, cb=|objIndex|do
		sleep(5/15)
		objSetDir(objIndex, 1)
	end}
	dialog"GUNGHO: Oooh…cough, cough…"
	objScript{objIndex=29, cb=|objIndex|do
		repeat
			objAction(objIndex, 15, true)
			sleep(2/15)
			objSetDir(objIndex, 1)
			sleep(2/15)
		until false
	end}
	dialog"[STRAGO]: G…Gungho?!"
	sleep(1)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"GUNGHO: [STRAGO]…\nPlease…you must avenge me."
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		sleep(6/15)
		objSetDir(objIndex, 1)
	end}
	dialog"GUNGHO: Oooh…cough, cough…"
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		sleep(10/15)
		objAction(objIndex, 34, true)
		sleep(18/15)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 34, false)
		sleep(15/15)
		objSetDir(objIndex, 2)
		sleep(8/15)
		objAction(objIndex, 32, false)
	end}
	sleep(2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	for i=1,3 do
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 13, true)
		end}
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 12, true)
		end}
	end
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 24, true)
	end}
	dialog"[RELM]: Gramps!\nWhy are you hesitating!"
	sleep(10/4)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		sleep(15/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[STRAGO]: Well… [PAUSE]I spent my\nyouth chasing that creature.\nTo do it again at this age is more than I bargained for."
	objScript{objIndex=29, block=true, cb=|objIndex|do
		sleep(6/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[STRAGO]: Gungho…\nrest easy, I'll do it for you!"
	objScript{objIndex=28, cb=|objIndex|do
		sleep(5/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 7)
	end}
	fadeOut(4)
	objWaitFor(28)
	setMap{mapIndex=349, dir=0, pos={0x27, 0x0a}, async=true}
	eventFlagSet(1526, true)
	createObj(31)
	setScreenLocked(true)
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 5)
	end}
	playSound(44)
	setMapLayer{layer=1, x=37, y=16, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 5)
	end}
	dialog("Grandpa!", {bottomOfScreen=true})
	objSetVisible(31, true)
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 8)
		sleep(6/15)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(6/15)
	end}
	dialog("[RELM]: Just a minute!\nYou don't think you're going alone, do you?", {bottomOfScreen=true})
	sleep(2)
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(10/15)
	end}
	dialog("[STRAGO]: I spent too many years of my life hunting that thing. It is my obsession, not yours.", {bottomOfScreen=true})
	objScript{objIndex=31, block=true, cb=|objIndex|do
		sleep(6/15)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		sleep(15/15)
		objSetDir(objIndex, 3)
	end}
	dialog("[RELM]: But Grandpa!\nThis “obsession” of yours could easily slay you![CLEAR]You're my Grandfather.\nI can't just sit idly by and watch you go.", {bottomOfScreen=true})
	sleep(10/4)
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
		objAction(objIndex, 32, false)
		sleep(21/15)
		objSetDir(objIndex, 2)
		sleep(16/15)
		objSetDir(objIndex, 1)
	end}
	dialog("[STRAGO]: Sorry, [RELM].\nI'm so grateful that you care![CLEAR]But as its name implies, the Hidon is extremely difficult to find.[CLEAR]Unless I go alone, it will not show itself.", {bottomOfScreen=true})
	objScript{objIndex=31, cb=|objIndex|do
		repeat
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
			sleep(2/15)
		until false
	end}
	sleep(6/4)
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog("[STRAGO]: Next stop,\nEbot's Rock.", {bottomOfScreen=true})
	objScript{objIndex=31, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		sleep(6/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
		objSetVisible(objIndex, false)
	end}
	sleep(6/4)
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
		sleep(6/15)
		objAction(objIndex, 32, false)
	end}
	dialog("[RELM]: Phew…", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=31, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(5/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objSetVisible(objIndex, false)
	end}
	sleep(1)
	fadeOut(4)
	waitForFade()
	objSetVisible(49, true)
	eventFlagSet(410, true)
	eventFlagSet(1526, false)
	eventFlagSet(1527, false)
	objSetSolid(23, true)
	objSetSolid(24, true)
	setScreenLocked(false)
	eventVars[7] = 0
	eventFlagSet(1374, true)
	setMap{mapIndex=344, dir=2, pos={0x1d, 0x0f}, async=true}
end

map.touch[13]=map.touch[14]:=map.touch[15]:=||do
	if not eventFlagGet(409) or eventFlagGet(503) then return end
	eventFlagSet(503, true)
	eventFlagSet(406, true)
end

map.touch[3]=map.touch[4]:=map.touch[5]:=map.touch[6]:=map.touch[7]:=map.touch[8]:=map.touch[9]:=map.touch[10]:=map.touch[11]:=map.touch[12]:=||do
	if not eventFlagGet(406) then return end
	eventFlagSet(406, false)
	if eventFlagGet(414) then
		--_0b7d7a
		eventFlagSet(1366, false)
		eventFlagSet(1382, false)
		eventFlagSet(1371, false)
		eventFlagSet(415, true)
	else
		eventFlagSet(414, true)
	end
end

return map
