local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map200_ ----------------
-- Jidoor: Auction House

local commonEvents = require 'ff6.event.common'
local Return = commonEvents!.Return

map.start = require 'ff6.event.jidoor'!.InitSongIfNeeded

-- only called by map.npc[11]
local _0b4eb1=||do
	playSound(29)
	setMapLayer{layer=1, x=17, y=15, w=1, h=1, data={19}, refresh=true}
end

-- only called by map.npc[11]
local _0b4eba=||do
	playSound(166)
	setMapLayer{layer=1, x=17, y=15, w=1, h=1, data={18}, refresh=true}
end

local _0b4ec3=||do
	setMapLayer{layer=1, x=17, y=15, w=1, h=1, data={81}, refresh=true}
	playSound(29)
end

-- losing track of the connectivity...
local _0b5559

-- (_0b527c) -> _0b52ea -> _0b522a
local _0b522a

local _0b52ea=||do
	dialog"\n    Not enough money…"
	if not eventFlagGet(374) then
		return _0b522a()
	end
end

local _0b527c=||do
	sleep(1)
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	dialog"\n[TAB 8]20000 GP![END]"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	takeGP(20000)
	if eventFlagGet(446) then return _0b52ea() end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	playSound(225)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objWaitFor(48)
	deleteObj(30)
	sortObjects()
	objSetVisible(30, false)
	playSound(141)
	giveEsper(76)
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Golem.”[END]\n"
	eventFlagSet(365, true)
	playSound(255)
	dialog"Well, that's all for today!\nCome back again real soon!"
end

-- declared above
_0b522a=||do
	sleep(6/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	playSound(225)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		changeLayerPriority(1)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
	end}
	playSound(141)
	deleteObj(30)
	sortObjects()
	objSetVisible(30, false)
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 6)
		objSetVisible(objIndex, false)
	end}
	playSound(255)
	dialog"Well, that's all for today!\nCome back again real soon!"
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	if not eventFlagGet(374) then return end
	return _0b527c()
end

-- _0b5af1 -> _0b5b2c -> _0b52fe -> ... loop
local _0b5af1

-- called by _0b5b2c & _0b5407 (map.npc[11])
local _0b52fe=||do
	dialog"\n    Not enough money…"
	if not eventFlagGet(374) then
		return _0b5af1()
	end
end

-- called from _0b5ac5 and _0b5af1 (map.npc[11])
local _0b5b2c=||do
	sleep(1)
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	dialog"\n[TAB 8]10000 GP![END]"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	takeGP(10000)
	if eventFlagGet(446) then
		return _0b52fe()
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	playSound(225)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	deleteObj(30)
	sortObjects()
	objSetVisible(30, false)
	playSound(141)
	giveEsper(72)
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“ZoneSeek.”[END]\n"
	eventFlagSet(364, true)
	sleep(1)
	playSound(255)
	dialog"Well, that's all for today!\nCome back again real soon!"
end

-- only called by map.npc[11]
-- declared 'local' above
_0b5af1=||do
	sleep(6/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	playSound(225)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
	end}
	deleteObj(30)
	sortObjects()
	objSetVisible(30, false)
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 6)
		objSetVisible(objIndex, false)
	end}
	playSound(255)
	dialog"Well, that's all for today!\nCome back again real soon!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	if eventFlagGet(374) then
		return _0b5b2c()
	end
end

-- begin chain #2

local _0b5508=||do
	sleep(6/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	playSound(225)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		changeLayerPriority(1)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
	end}
	playSound(141)
	_0b4ec3()
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 6)
		objSetVisible(objIndex, false)
	end}
	playSound(255)
	dialog"Well, that's all for today!\nCome back again real soon!"
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	if not eventFlagGet(374) then return end
	return _0b5559()
end

-- declared above
_0b5559=||do
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	dialog"\n[TAB 8]20000 GP![END]"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	takeGP(20000)
	if eventFlagGet(446) then
		--_0b52f4
		dialog"\n    Not enough money…"
		if not eventFlagGet(374) then
			return _0b5508()
		end
		return
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	playSound(225)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objWaitFor(48)
	playSound(141)
	_0b4ec3()
	giveItem(189)
	dialog"\n    Bought a “Cure Ring”!"
	playSound(255)
	dialog"Well, that's all for today!\nCome back again real soon!"
end

local _0b54c9=||do
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]7000 GP![END]"
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"Ho, ho, ho…\nThere's nothing I can't buy!"
	dialog"\n[TAB 8]10000 GP![END]"
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 20000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		assert(_0b5559),
		assert(_0b5508)
	)
end

-- only called by _0b5312 (map.npc[11])
local _0b5460=||do
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"Okay! [PAUSE]\nHere's our next item!"
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	_0b4eb1()
	sleep(6/4)
	dialog"Here's a splendid chest.\nInside is…"
	_0b4eba()
	dialog"\n[TAB 8]A “Cure Ring”![CLEAR]\nDo I hear 1500 GP?![END]"
	sleep(1)
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]2000 GP![END]"
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]3000 GP![END]"
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]4000 GP![END]"
	sleep(1)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 5000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]5000 GP![END]"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			return _0b54c9()
		end,
		assert(_0b54c9)
	)
end

local _0b5407=||do
	sleep(1)
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	dialog"\n[TAB 8]10000 GP![END]"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	takeGP(10000)
	if eventFlagGet(446) then
		return _0b52fe()
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	playSound(225)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	deleteObj(30)
	sortObjects()
	objSetVisible(30, false)
	playSound(141)
	giveEsper(72)
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“ZoneSeek.”[END]\n"
	eventFlagSet(364, true)
	sleep(1)
	playSound(255)
	dialog"Well, that's all for today!\nCome back again real soon!"
end

local _0b53a0=||do
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"Ho, ho, ho…\nThere's nothing I can't buy!"
	dialog"\n[TAB 8]8000 GP![END]"
	sleep(2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 10000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		assert(_0b5407),
		||do
			--_0b53cc
			sleep(6/4)
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 2)
			end}
			dialog"Sold, to this lucky person.\nTake it away, please!"
			playSound(225)
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 3)
				objSetDir(objIndex, 0)
			end}
			deleteObj(30)
			sortObjects()
			objSetVisible(30, false)
			sleep(1/2)
			objScript{objIndex=20, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=28, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 6)
				objSetVisible(objIndex, false)
			end}
			playSound(255)
			dialog"Well, that's all for today!\nCome back again real soon!"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
			end}
			if not eventFlagGet(374) then return end
			return _0b5407()
		end
	)
end

-- only called by _0b5197 (map.npc[11])
local _0b5312=||do
	if not eventFlagGet(107) or eventFlagGet(364) or math.random() < .5 then
		return _0b5460()
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"Okay! [PAUSE]\nHere's our next item!"
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	playSound(29)
	createObj(30)
	sortObjects()
	objSetVisible(30, true)
	sleep(6/4)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"\n   The Magicite, “ZoneSeek”![CLEAR]\nWho'll give me 500 GP?"
	sleep(1)
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]1000 GP![END]"
	sleep(1)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"Ho, ho, ho…\nThere's nothing I can't buy!"
	dialog"\n[TAB 8]2000 GP![END]"
	sleep(1)
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]3000 GP![END]"
	sleep(1)
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]4000 GP![END]"
	sleep(1)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]5000 GP![END]"
	sleep(1)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 7000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			--_0b5394
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]7000 GP![END]"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			return _0b53a0()
		end,
		assert(_0b53a0)
	)
end

local _0b5201=||do
	sleep(1)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]18000 GP![END]"
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 20000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		assert(_0b527c),
		assert(_0b522a)
	)
end

-- only called by _0b501d (map.npc[11])
local _0b5197=||do
	if not eventFlagGet(107) or eventFlagGet(365) or math.random() < .5 then
		return _0b5312()
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"Okay! [PAUSE]\nHere's our next item!"
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	playSound(29)
	createObj(30)
	sortObjects()
	objSetVisible(30, true)
	sleep(6/4)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"\n    The Magicite, “Golem”![CLEAR]\nWho'll give me 1000 GP?"
	sleep(1)
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]5000 GP![END]"
	sleep(1)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]10000 GP![END]"
	sleep(1)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 15000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			-- _0b51f5
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]15000 GP![END]"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			return _0b5201()
		end,
		assert(_0b5201)
	)
end

local _0b50b2=||do
	sleep(1)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(3/15)
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Are there any more bids?"
	objWaitFor(20)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog"PAPA: 500000 GP!"
	playSound(225)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	dialog"G'huh?! 500000 GP?!"
	sleep(1)
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	objWaitFor(20)
	playSound(255)
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
	end}
	dialog"CHILD: Yahoo!!!\nThanks, Papa! Yahoo!"
	objWaitFor(26)
	sleep(1/2)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objSetSolid(29, false)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	sleep(1/4)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"PAPA: Well, we have our treat for the day. Let's go home![CLEAR]CHILD: Yahoo! Yippy!!!!"
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
	end}
	sleep(1/2)
	playSound(217)
	nop()
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	dialog"Well, that's all for today!\nCome back again real soon!"
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
end

-- only called by _0b4ecc (map.npc[11])
local _0b501d=||do
	if math.random() < .5 then return _0b5197() end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"Okay! [PAUSE]\nHere's our next item!"
	playSound(29)
	createObj(23)
	sortObjects()
	objSetVisible(23, true)
	sleep(6/4)
	playSound(217)
	dialog"This is astounding!\nA real, talking Chocobo!![CLEAR]\nDo I hear 1000 GP?"
	sleep(1)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]5000 GP![END]"
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]7000 GP![END]"
	sleep(1/2)
	objScript{objIndex=26, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
	end}
	dialog"CHILD: Papa!!\nI want that! Please!"
	objWaitFor(26)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"PAPA: No, you don't!\nNow, pipe down!"
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
	end}
	dialog"CHILD: I want it…I want it!\nBuy it! [PAUSE]Pretty please!!"
	objWaitFor(26)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 10000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			--_0b509c
			objScript{objIndex=49, cb=|objIndex|do
				objSetDir(objIndex, 1)
				sleep(2/15)
				objSetDir(objIndex, 3)
				sleep(2/15)
				objSetDir(objIndex, 1)
				sleep(2/15)
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]10000 GP![END]"
			objWaitFor(49)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			return _0b50b2()
		end,
		assert(_0b50b2)
	)
end

-- end chain #2

-- begin chain #1

local _0b5dcb=||do
	sleep(1)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(3/15)
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Are there any more bids?"
	objWaitFor(20)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog"PAPA: 1000000 GP!"
	playSound(225)
	objScript{objIndex=31, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"WHAT?! 1000000 GP?!"
	sleep(1)
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	objWaitFor(20)
	playSound(255)
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
	end}
	dialog"CHILD: Yahoo!!!\nThanks, Papa! Yahoo!"
	objWaitFor(26)
	dialog"PAPA: Ho, ho, ho…All right!\nBut just this once! And… [PAUSE]… [PAUSE]\nKeep it a secret from Mama!"
	sleep(1/2)
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objSetSolid(29, false)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	sleep(3/4)
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"PAPA: Well, we have our treat for the day. Let's go home![CLEAR]CHILD: Yahoo! Yippy!!!!"
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
	end}
	sleep(1/2)
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
	end}
	playSound(199)
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	sleep(1/2)
	playSound(57)
	nop()
	sleep(1/2)
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	dialog"Well, that's all for today!\nCome back again real soon!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
end

local _0b5d49=||do
	sleep(6/4)
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
	end}
	dialog"CHILD: Papa!!\nI want that! Please!"
	objWaitFor(26)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"PAPA: No, you don't!\nNow, pipe down!"
	sleep(1)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]10000 GP![END]"
	sleep(1/2)
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
	end}
	dialog"CHILD: I want it…I want it!\nBuy it! [PAUSE]Pretty please!!"
	objWaitFor(26)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]20000 GP![END]"
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 30000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			--_0b5dc0
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]30000 GP![END]"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			return _0b5dcb()
		end,
		assert(_0b5dcb)
	)
end

-- only called by _0b5b85 (map.npc[11])
local _0b5cad=||do
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"Okay! [PAUSE]\nHere's our next item!"
	playSound(29)
	createObj(31)
	sortObjects()
	objSetVisible(31, true)
	sleep(6/4)
	objScript{objIndex=31, cb=|objIndex|do
		objAction(objIndex, 22, false)
		sleep(8/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 19, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objAction(objIndex, 19, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"You're not gonna believe this! Quality, high-tech merchandise!\nAn “Imp Robot”!![CLEAR]\nDo I hear 5 GP?"
	objWaitFor(31)
	sleep(1)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]10 GP![END]"
	sleep(1/2)
	objScript{objIndex=21, cb=|objIndex|do
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
	end}
	dialog"\n[TAB 8]50 GP![END]"
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
		sleep(4/15)
		objAction(objIndex, 24, false)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]500 GP![END]"
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]2000 GP![END]"
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objAction(objIndex, 29, false)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 5000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			--_0b5d28
			objScript{objIndex=49, cb=|objIndex|do
				objSetDir(objIndex, 1)
				sleep(2/15)
				objSetDir(objIndex, 3)
				sleep(2/15)
				objSetDir(objIndex, 1)
				sleep(2/15)
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]5000 GP![END]"
			objWaitFor(49)
			objScript{objIndex=31, block=true, cb=|objIndex|do
				objAction(objIndex, 35, false)
				sleep(4/15)
				objAction(objIndex, 29, false)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=31, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			return _0b5d49()
		end,
		assert(_0b5d49)
	)
end

-- only called by _0b5b85 (map.npc[11])
local _0b5c1d=||do
	sleep(6/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	playSound(225)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 8)
		objSetDir(objIndex, 0)
	end}
	_0b4ec3()
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 6)
		objSetVisible(objIndex, false)
	end}
	playSound(255)
	dialog"Well, that's all for today!\nCome back again real soon!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	if not eventFlagGet(374) then return end
	return _0b5c57()
end

local _0b5be5=||do
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"Ho, ho, ho…\nThere's nothing I can't buy!"
	dialog"\n[TAB 8]7000 GP![END]"
	sleep(6/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]8000 GP![END]"
	sleep(1)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 10000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			sleep(1)
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]10000 GP![END]"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			takeGP(10000)
			if eventFlagGet(446) then
				--_0b5308
				dialog"\n    Not enough money…"
				if not eventFlagGet(374) then
					return _0b5c1d()
				end
				return
			end
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 2)
			end}
			dialog"Sold, to this lucky person.\nTake it away, please!"
			playSound(225)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objJump(objIndex)
				sleep(4/15)
				objJump(objIndex)
				sleep(4/15)
				objJump(objIndex)
				sleep(4/15)
			end}
			objScript{objIndex=20, cb=|objIndex|do
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=28, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=48, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 2)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 2)
				objSetDir(objIndex, 0)
			end}
			_0b4ec3()
			giveItem(192)
			dialog"Bought a “Zephyr Cape”!"
			sleep(1)
			playSound(255)
			dialog"Well, that's all for today!\nCome back again real soon!"
			eventFlagSet(605, true)
		end,
		assert(_0b5c1d)
	)
end

-- only called by _0b5a39 (map.npc[11])
local _0b5b85=||do
	if eventFlagGet(605) or math.random() < .5 then
		return _0b5cad()
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"Okay! [PAUSE]\nHere's our next item!"
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	playSound(29)
	_0b4eb1()
	sleep(6/4)
	_0b4eba()
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"\n[TAB 8]A “Zephyr Cape”![CLEAR]\nDo I hear 3000 GP?![END]"
	sleep(1)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]4000 GP![END]"
	sleep(1)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 5000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			--_0b5bd9
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]5000 GP![END]"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			return _0b5be5()
		end,
		assert(_0b5be5)
	)
end

-- called from _0b5a39 (map.npc[11])
local _0b5ac5=||do
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"Ho, ho, ho…\nThere's nothing I can't buy!"
	dialog"\n[TAB 8]8000 GP![END]"
	sleep(2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 10000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		assert(_0b5b2c),
		assert(_0b5af1)
	)
end

-- only called by _0b58fa (map.npc[11])
local _0b5a39=||do
	if eventFlagGet(364) or math.random() < .5 then
		return _0b5b85()
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"Okay! [PAUSE]\nHere's our next item!"
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	playSound(29)
	createObj(30)
	sortObjects()
	objSetVisible(30, true)
	sleep(6/4)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"\n   The Magicite, “ZoneSeek”![CLEAR]\nWho'll give me 500 GP?"
	sleep(1)
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]1000 GP![END]"
	sleep(1)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"Ho, ho, ho…\nThere's nothing I can't buy!"
	dialog"\n[TAB 8]1500 GP![END]"
	sleep(1)
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]2000 GP![END]"
	sleep(1)
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]3000 GP![END]"
	sleep(1)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]5000 GP![END]"
	sleep(1)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 7000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			-- _0b5ab9
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]7000 GP![END]"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			return _0b5ac5()
		end,
		assert(_0b5ac5)
	)
end

local _0b59df=||do
	sleep(1)
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	dialog"\n[TAB 8]20000 GP![END]"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	takeGP(20000)
	if eventFlagGet(446) then return _0b52ea() end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	playSound(225)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objWaitFor(48)
	deleteObj(30)
	sortObjects()
	objSetVisible(30, false)
	playSound(141)
	giveEsper(76)
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Golem.”[END]\n"
	eventFlagSet(365, true)
	playSound(255)
	dialog"Well, that's all for today!\nCome back again real soon!"
end

local _0b5964=||do
	sleep(1)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]15000 GP![END]"
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 20000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		assert(_0b59df),
		||do
			--_0b598d
			sleep(6/4)
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 2)
			end}
			dialog"Sold, to this lucky person.\nTake it away, please!"
			playSound(225)
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				changeLayerPriority(1)
				objJump(objIndex)
				sleep(4/15)
				objJump(objIndex)
				sleep(4/15)
				objJump(objIndex)
				sleep(4/15)
			end}
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 3)
				objSetDir(objIndex, 0)
			end}
			playSound(141)
			deleteObj(30)
			sortObjects()
			objSetVisible(30, false)
			sleep(1/2)
			objScript{objIndex=20, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=28, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 6)
				objSetVisible(objIndex, false)
			end}
			playSound(255)
			dialog"Well, that's all for today!\nCome back again real soon!"
			objScript{objIndex=49, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
			end}
			objScript{objIndex=48, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 0, 1)
			end}
			if not eventFlagGet(374) then return end
			return _0b59df()
		end
	)
end

-- only called by _0b570c (map.npc[11])
local _0b58fa=||do
	if not eventFlagGet(107) or eventFlagGet(365) or math.random() < .5 then
		return _0b5a39()
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"Okay! [PAUSE]\nHere's our next item!"
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	playSound(29)
	createObj(30)
	sortObjects()
	objSetVisible(30, true)
	sleep(6/4)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"\n    The Magicite, “Golem”![CLEAR]\nWho'll give me 1000 GP?"
	sleep(1)
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]4000 GP![END]"
	sleep(1)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]8000 GP![END]"
	sleep(1)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 12000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			--_0b5958
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]12000 GP![END]"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			return _0b5964()
		end,
		assert(_0b5964)
	)
end

local _0b581a=||do
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	dialog"PAPA: 1000000 GP!"
	playSound(225)
	objScript{objIndex=16, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	dialog"WHAT?! 1000000 GP?!"
	sleep(1)
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	objWaitFor(20)
	playSound(255)
	objScript{objIndex=26, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
	end}
	dialog"CHILD: Yahoo!!!\nThanks, Papa! Yahoo!"
	objWaitFor(26)
	dialog"PAPA: Ho, ho, ho…All right!\nBut just this once! And… [PAUSE]… [PAUSE]\nKeep it a secret from Mama!"
	sleep(1/2)
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objSetSolid(29, false)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	sleep(3/4)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"PAPA: Well, we have our treat for the day. Let's go home![CLEAR]CHILD: Yahoo! Yippy!!!!"
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
	end}
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	dialog"Well, that's all for today!\nCome back again real soon!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
end

local _0b57a5=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objSetDir(objIndex, 0)
	end}
	sleep(6/4)
	objScript{objIndex=26, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
	end}
	dialog"CHILD: Papa!!\nI want that! Please!"
	objWaitFor(26)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"PAPA: No, you don't!\nNow, pipe down!"
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
	end}
	dialog"CHILD: I want it…I want it!\nBuy it! [PAUSE]Pretty please!!"
	objWaitFor(26)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]50000 GP![END]"
	sleep(3/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 60000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			--_0b580f
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]60000 GP![END]"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			return _0b581a()
		end,
		assert(_0b581a)
	)
end

local _0b5766=||do
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]20000 GP![END]"
	sleep(1/2)
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]30000 GP![END]"
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 40000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			--_0b579a
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]40000 GP![END]"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			return _0b57a5()
		end,
		assert(_0b57a5)
	)
end

-- called by _0b55b0 (map.npc[11])
local _0b570c=||do
	if math.random() < .5 then
		return _0b58fa()
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"Okay! [PAUSE]\nHere's our next item!"
	playSound(29)
	createObj(24)
	sortObjects()
	objSetVisible(24, true)
	sleep(6/4)
	dialog"\n    1/1200 of an airship![CLEAR]\nDo I hear 5000 GP?"
	sleep(1)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]7000 GP![END]"
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 10000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			--_0b5750
			objScript{objIndex=49, cb=|objIndex|do
				objSetDir(objIndex, 1)
				sleep(2/15)
				objSetDir(objIndex, 3)
				sleep(2/15)
				objSetDir(objIndex, 1)
				sleep(2/15)
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]10000 GP![END]"
			objWaitFor(49)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			return _0b5766()
		end,
		assert(_0b5766)
	)
end

local _0b566a

local _0b56b4=||do
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	dialog"\n[TAB 8]50000 GP![END]"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	takeGP(50000)
	if eventFlagGet(446) then
		--_0b52e0
		dialog"\n    Not enough money…"
		if not eventFlagGet(374) then
			return _0b566a()
		end
		return
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	playSound(225)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objWaitFor(48)
	playSound(141)
	_0b4ec3()
	giveItem(201)
	dialog"\n    Bought a “Hero Ring”!"
	playSound(255)
	dialog"Well, that's all for today!\nCome back again real soon!"
	eventFlagSet(597, true)
end

-- declared above
_0b566a=||do
	sleep(6/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	playSound(225)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		changeLayerPriority(1)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 4)
		objSetDir(objIndex, 0)
	end}
	playSound(141)
	_0b4ec3()
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 6)
		objSetVisible(objIndex, false)
	end}
	playSound(255)
	dialog"Well, that's all for today!\nCome back again real soon!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	if not eventFlagGet(374) then return end
	return _0b56b4()
end

local _0b5623=||do
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]20000 GP![END]"
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]30000 GP![END]"
	sleep(1/2)
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]40000 GP![END]"
	sleep(1)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 50000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		assert(_0b56b4),
		assert(_0b566a)
	)
end

-- called by _0b4ecc (by map.npc[11])
local _0b55b0=||do
	if math.random() < .5 or eventFlagGet(597) then
		return _0b570c()
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"Okay! [PAUSE]\nHere's our next item!"
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	_0b4eb1()
	sleep(6/4)
	dialog"Here's a splendid chest.\nInside is…"
	_0b4eba()
	dialog"\n[TAB 8]A “Hero Ring”![CLEAR]\nDo I hear 3000 GP?![END]"
	sleep(1)
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]4000 GP![END]"
	sleep(1)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]5000 GP![END]"
	sleep(1)
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]7000 GP![END]"
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 10000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			--_0b5617
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]10000 GP![END]"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			return _0b5623()
		end,
		assert(_0b5623)
	)
end

-- end chain #1

local _0b4f73
local _0b4fc7=||do
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	dialog"\n[TAB 8]10000 GP![END]"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	takeGP(10000)
	if eventFlagGet(446) then
		--_0b52d6
		dialog"\n    Not enough money…"
		if not eventFlagGet(374) then return _0b4f73() end
		return
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	playSound(225)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objWaitFor(48)
	playSound(141)
	_0b4ec3()
	giveItem(188)
	dialog"\n Bought some “Cherub Down”!"
	playSound(255)
	dialog"Well, that's all for today!\nCome back again real soon!"
end

-- declared above
_0b4f73=||do
	sleep(6/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Sold, to this lucky person.\nTake it away, please!"
	playSound(184)
	nop()
	playSound(225)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		changeLayerPriority(1)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
		objJump(objIndex)
		sleep(4/15)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
	end}
	playSound(141)
	_0b4ec3()
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 6)
		objSetVisible(objIndex, false)
	end}
	playSound(255)
	dialog"Well, that's all for today!\nCome back again real soon!"
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	if not eventFlagGet(374) then return end
	return _0b4fc7()
end

local _0b4f3f=||do
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"Ho, ho, ho…\nThere's nothing I can't buy!"
	dialog"\n[TAB 8]7000 GP![END]"
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 10000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		assert(_0b4fc7),
		assert(_0b4f73)
	)
end

-- called by map.npc[11]
local _0b4ecc=||do
	if eventFlagGet(164) then
		return _0b55b0()
	end
	if math.random() < .5 then
		return _0b501d()
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"Okay! [PAUSE]\nHere's our next item!"
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	_0b4eb1()
	sleep(6/4)
	dialog"Here's a splendid chest.\nInside is…"
	_0b4eba()
	dialog"\n    Some “Cherub Down”![CLEAR]\nDo I hear 500 GP?!"
	sleep(1)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]1000 GP![END]"
	sleep(1)
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]1500 GP![END]"
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"\n[TAB 8]3000 GP![END]"
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"Well, how 'bout it?"
	dialog"[PROMPT] Buy it for 5000 GP.\n[PROMPT] I'll pass…"
	return callForDialogResult(
		||do
			--_0b4f33
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			dialog"\n[TAB 8]5000 GP![END]"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			return _0b4f3f()
		end,
		assert(_0b4f3f)
	)
end

map.npc[0]=||do
	dialog"Hey…you're not from around here!\nYou look…ah…dorky!"
end

map.npc[1]=||do
	if eventFlagGet(164) then
		dialog"Every once in a while something very rare is sold here…"
	else
		dialog"I need something that will bring back wayward spirits.[CLEAR]I heard only in the Imperial capital of Vector does such a thing exist."
	end
end

map.npc[2]=||do
	if not eventFlagGet(164) then
		dialog"You like art?\nNo?! Philistines!"
	elseif not eventFlagGet(496) then
		dialog"If you want to participate in the bidding, talk to the man near the entrance."
	else
		dialog"Didn't get anything today, eh?!"
	end
end
map.npc[3]=||do
	dialog"You can get some priceless things at this auction. Whether you can appreciate them or not, who knows!"
end

map.npc[6]=||do
	if eventFlagGet(496) then
		dialog"Arrrgh!\nI HATE it when that happens!"
	else
		dialog"Ho, ho, ho…\nThere's nothing I can't buy!"
	end
end

map.npc[5]=||do
	dialog"First time I've been here.\nThis ain't the kinda place a poor person usually comes!"
end

map.npc[11]=||do
	if eventFlagGet(496) or not eventFlagGet(107) then
		--_0b5ec5
		dialog"Today's auction is over."
		return
	end

	dialog"See anything you want?\nThe auction's about to start![CLEAR][PROMPT] (Bid on items!)\n[PROMPT] (Another time.)"
	return callForDialogResult(
		||do
			playSong(61)
			if eventFlagGet(435) then
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 3)
					objMoveDiag(objIndex, 3)
					objMoveDiag(objIndex, 2)
				end}
				if not eventFlagGet(374) then goto _0b4e8e end
			end
			--_0b4e72
			if eventFlagGet(434) then
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 3)
					objMoveDiag(objIndex, 2)
				end}
				if not eventFlagGet(374) then goto _0b4e8e end
			end
			--_0b4e83
			if eventFlagGet(432) then
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 3)
					objMoveDiag(objIndex, 3)
				end}
			end
::_0b4e8e::
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 4)
				objMove(objIndex, 0, 6)
			end}
			objSetSolid(49, false)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
			objSetSolid(49, true)
			setScreenLocked(true)
			objScript{objIndex=48, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 11)
				objMove(objIndex, 0, 2)
			end}
			_0b4ecc()
			objScript{objIndex=48, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 7)
				objMove(objIndex, 2, 1)
			end}
			setScreenLocked(false)
			eventFlagSet(496, true)
		end,
		assert(Return)
	)
end

map.npc[9]=||do
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	dialog"Oh, how could I refuse those cute little eyes?! Ho, ho, ho…"
end

map.npc[10]=||do
	objScript{objIndex=26, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	dialog"Papa!\nLet's buy lot's of stuff today, too!"
	objScript{objIndex=26, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
end

return map
