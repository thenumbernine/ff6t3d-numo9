local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map169_ ----------------
-- Nikeah: Exterior

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local MoveToFaceDownAtNPC = commonEvents!.MoveToFaceDownAtNPC

map.npc[1]=||do
	if not eventFlagGet(164) then
		openShopMenu(13)
	else
		openShopMenu(56)
	end
end
map.npc[2]=||do
	dialog"You took one look at me and thought I was a loser, right?[CLEAR]You're obligated to buy from me, now!"
	if not eventFlagGet(164) then
		openShopMenu(16)
	else
		openShopMenu(59)
	end
end
map.npc[3]=||do
	if not eventFlagGet(164) then
		openShopMenu(14)
	else
		openShopMenu(57)
	end
end

map.npc[0]=||do
	if not eventFlagGet(164) then
		openShopMenu(15)
	else
		openShopMenu(58)
	end
end
map.npc[4]=||do
	if not eventFlagGet(164) then
		dialog"Looks like junk, but…"
	else
		dialog"After the end of the world,\nI awoke all alone in Doma Castle.[CLEAR]When I would try to sleep there, demons would come for me. Oh! I don't want to remember that!"
	end
end
map.npc[5]=||do
	if not eventFlagGet(164) then
		dialog"Have any imported goods?"
	else
		dialog"The ship to South Figaro's about to leave."
	end
end
map.npc[6]=||do
	if not eventFlagGet(164) then
		dialog"The land to the east, Doma, fell to the Empire."
	else
		dialog"While traveling under the desert, Figaro Castle hit an obstacle and came to a halt."
	end
end
map.npc[7]=||do
	if not eventFlagGet(164) then
		dialog"Move along, now.\nYou're in the way!"
	else
		dialog"The thieves are hanging out at the coffee shop. They all escaped from Figaro Castle."
	end
end
map.npc[8]=||do
	if not eventFlagGet(164) then
		dialog"No one can reach Nikeah unless they have a ship!"
	else
		dialog"The road you followed here used to be under water."
	end
end
map.npc[9]=||do
	if eventFlagGet(164) then
		--_0a8fb0
		dialog"I'm hiding away from Kefka."
	elseif eventFlagGet(68) then
		--_0a8fac
		dialog"The path leading north is now clear."
	else
		dialog"A rock slide has blocked the path leading north."
	end
end

map.npc[10]=||do
	if eventFlagGet(499) then
		--_0a921a
		MoveToFaceDownAtNPC()
		SetPartyForCharFlag()
		partySetChars(6, 255, 255, 255)
		objScript{objIndex=49, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
		dialog"GERAD: I'll be busy getting ready for our departure to Figaro.[CLEAR][CELES]: Don't play possum with me! [EDGAR]?\nOr have you somehow lost your memory?"
		sleep(3/4)
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		sleep(3/4)
		dialog"GERAD: Listen, my lady,\nI've been “Gerad” all my life!"
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 2)
		end}
		dialog"[CELES]: Only [EDGAR] would say, “my lady.”"
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(3/15)
			objSetDir(objIndex, 2)
			sleep(6/15)
			objAction(objIndex, 35, true)
		end}
		sleep(8/4)
		objScript{objIndex=26, cb=|objIndex|do
			repeat
				objAction(objIndex, 36, false)
				sleep(1/15)
				objAction(objIndex, 37, false)
				sleep(1/15)
			until false
		end}
		sleep(1)
		dialog"GERAD: What's all the bloomin' fuss about?\nThe words, “my lady” are used the world over!"
		objScript{objIndex=26, cb=|objIndex|do
			objMove(objIndex, 2, 3)
			objSetVisible(objIndex, false)
		end}
		PartySetNotSolid()
		objScript{objIndex=50, cb=|objIndex|do
			objMove(objIndex, 1, 1)
		end}
		sleep(1)
		PartyHideAllExceptLeaderAndGiveUserControl()
		PartySetSolid()
		eventFlagSet(886, false)
		eventFlagSet(888, true)
	elseif eventFlagGet(497) then
		--_0a9204
		if not eventFlagGet(498) then
			dialog"[CELES]: [EDGAR]?[CLEAR]GERAD: Enough of this nonsense! I have things to do."
			eventFlagSet(498, true)
			objScript{objIndex=26, cb=|objIndex|do
				objMoveDiag(objIndex, 8)
				objMove(objIndex, 3, 4)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 2, 1)
				eventFlagSet(499, true)
			end}
		end
	else
		dialog"GERAD: What's your problem?[CLEAR][CELES]: Y…\nyou're [EDGAR], aren't you?!"
		if not eventFlagGet(496) then
			eventFlagSet(496, true)
			objScript{objIndex=26, cb=|objIndex|do
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 4)
				objMove(objIndex, 3, 1)
				objMove(objIndex, 2, 4)
				objSetDir(objIndex, 1)
				eventFlagSet(497, true)
				repeat
					objAction(objIndex, 34, true)
					sleep(1/15)
					objSetDir(objIndex, 1)
					sleep(1/15)
				until false
			end}
		end
	end
end

map.start=||do
	if eventFlagGet(164) then
		eventFlagSet(688, true)
		playSong(29)
		if eventFlagGet(295) then
			--_0aed9b
			playSong(42)
		end
		--_0aed9d
	else
		--_0aed9b
		playSong(42)
	end
	if eventFlagGet(438) then return end
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			sleep(80/15)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
			sleep(48/15)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 2)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 3)
			sleep(8/15)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 3)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 2)
			objMove(objIndex, 1, 2)
		until false
	end}
	if not eventFlagGet(885) then return end
	setMapLayer{layer=1, x=16, y=54, w=1, h=2, data={4, 20}, refresh=true}
	eventFlagSet(885, false)
	local _0aedd5=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 5)
		objSetVisible(objIndex, false)
	end
	objScript{objIndex=27, cb=_0aedd5}
	local _0aeddd=|objIndex|do
		objSetPos(objIndex, 16, 55)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 2)
		return _0aedd5(objIndex)
	end
	objScript{objIndex=28, cb=|objIndex|do
		sleep(16/15)
		return _0aeddd(objIndex)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		sleep(20/15)
		return _0aeddd(objIndex)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		sleep(24/15)
		return _0aeddd(objIndex)
	end}
end

return map
