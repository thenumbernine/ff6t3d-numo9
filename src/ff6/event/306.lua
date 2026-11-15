local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map306_ ----------------
-- Tzen: Exterior (WoB)

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local Return = commonEvents!.Return

local TzenStart = require 'ff6.event.tzen'!.Start

map.start=||do
	TzenStart()
	if eventFlagGet(438) then return end
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 2)
			sleep(6/15)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 1)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 2)
			sleep(2/15)
			changeLayerPriority(2)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
			objDisableAnimation(objIndex)
			sleep(1/15)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objJump(objIndex)
			objSetDir(objIndex, 2)
			objMove(objIndex, 1, 1)
			objEnableAnimation(objIndex)
			changeLayerPriority(0)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 1)
			sleep(2/15)
			objMove(objIndex, 1, 1)
			sleep(2/15)
			objMove(objIndex, 3, 1)
			sleep(2/15)
			objMove(objIndex, 1, 1)
			sleep(2/15)
			objMove(objIndex, 3, 2)
			sleep(2/15)
			objMove(objIndex, 1, 2)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objSetDir(objIndex, 1)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(2/15)
			objSetDir(objIndex, 3)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		repeat
			objMove(objIndex, 2, 3)
			objMove(objIndex, 1, 4)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 3, 4)
		until false
	end}
end

map.npc[0]=||do
	if eventFlagGet(125) then
		dialog"Our poor kids'll be back soon, won't they?"
	else
		dialog"Most of the town's youths were led off to serve as Imperial troopers."
	end
end

map.npc[1]=||do
	if eventFlagGet(125) then
		dialog"Time to put Tzen back together!"
	else
		dialog"I heard there's a huge gate deep inside a cave to the east."
	end
end

map.npc[2]=||do
	if eventFlagGet(125) then
		dialog"Thanks to you people peace has been achieved!"
	else
		dialog"Our royal family was slaughtered by the Empire."
	end
end

map.npc[3]=||do
	if eventFlagGet(125) then
		dialog"The world seems to be getting back to normal…"
	else
		dialog"Some friendly advice! There's a weapon called the Guardian.\nIt can't move, but it's very powerful. Run, if you meet it!"
	end
end

map.npc[5]=||do
	if eventFlagGet(125) then
		dialog"Waaah! I wanna play outside!"
	else
		dialog"I said it's dangerous outside,\nso you can't go out!"
	end
end

map.npc[4]=||do
	if eventFlagGet(125) then
		dialog"The Imperial troopers are gone. Now we can live in peace."
	else
		dialog"Our kid's still not home.\nEven though we said it was dangerous outside!"
	end
end

-- also map305_npc0
map.npc[6]=||do
	if eventFlagGet(636) then
		--_0c5e27
		dialog"Got any juicy gossip?!"
	elseif eventFlagGet(164) then
		--_0c5df4
		dialog"The world's going to heck in a hand basket…just look at this weird stone![CLEAR]If you want it, just give me 10 GP.\n[PROMPT] Yes\n[PROMPT] No"
		return callForDialogResult(
			||do
				takeGP(10)
				if eventFlagGet(446) then return NotEnoughGP() end
				giveEsper(75)
				eventFlagSet(636, true)
				playSound(141)
				dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Sraphim.”[END]Th"
				setUserControl(true)
			end,
			assert(Return)
		)
	else
		dialog"Oh, NO! [PAUSE]\nWhew…don't SCARE people like that! I thought you were a trooper![CLEAR]A while ago someone broke into the Magitek Research Facility, and raised a ruckus! I took the opportunity to grab this.[CLEAR]For 3000 GP this glowing stone's yours.\n[PROMPT] Yes\n[PROMPT] No"
		return callForDialogResult(
			||do
				takeGP(3000)
				if eventFlagGet(446) then return NotEnoughGP() end
				giveEsper(75)
				eventFlagSet(636, true)
				playSound(141)
				dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Sraphim.”[END]Th"
				setUserControl(true)
			end,
			assert(Return)
		)
	end
end

map.npc[7]=||do
	dialog"The Empire strings up anyone who opposes it."
end
map.npc[8]=||do
	dialog"3 cheers for the Empire!"
end
map.npc[9]=||do
	dialog"You're in the way! Git!"
end
map.npc[10]=||do
	dialog"Everything belongs to the Empire!"
end
map.npc[11]=||do
	dialog"Mess with the Empire and…!"
end

return map
