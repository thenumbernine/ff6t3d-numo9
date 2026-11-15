local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map284_ ----------------
-- Maranda: Exterior

local commonEvents = require 'ff6.event.common'
local Return = commonEvents!.Return
local BirdChirp = commonEvents!.BirdChirp
local DogBark2 = commonEvents!.DogBark2

map.npc[3] = DogBark2
map.npc[4] = DogBark2

map.npc[17]=||do
	if not eventFlagGet(471) then return BirdChirp() end
	eventFlagSet(471, false)
	eventFlagSet(664, true)	-- 664 = WoRZozo_RustRidForSale
	eventFlagSet(900, true)
	playSound(192)
	sleep(1/4)
	playSound(192)
	sleep(1/4)
	objSetSolid(33, false)
	objSetSolid(34, false)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(2/15)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
	end}
	createObj(34)
	sortObjects()
	objSetVisible(34, true)
	objSetVisible(33, false)
	objSetSolid(34, false)
	sleep(1/2)
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(2/15)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=34, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
	end}
	sleep(1/2)
	fadeOut(8)
	waitForFade()
	eventFlagSet(460, true)
	playSong(57)
	setMap{mapIndex=1, dir=0, pos={0x45, 0xb8}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		vehicleSetGfx"bird"
		vehicleMove(48, 238)
		sleep(16/60)
		airshipMoveFwd(640)
		vehicleMove(32, 96)
		vehicleMove(8, 16)
		vehicleMove(32, 16)
		vehicleMove(8, 16)
		vehicleMove(32, 144)
		vehicleMove(32, 144)
		vehicleMove(8, 34)
		vehicleMove(32, 180)
		airshipMoveFwd(768)
		vehicleMove(16, 128)
		airshipMoveFwd(0)
		vehicleMove(80, 112)
		sleep(8/60)
		fadeOut()
		sleep(6/60)
	end}
	setMap{mapIndex=284, zUpper=true, dir=3, pos={0x17, 0x0a}, noFadeIn=true, useStartEvent=true}
	eventFlagSet(460, false)
	playSong(52)
	eventFlagSet(1660, false)
	objSetVisible(33, false)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	setScreenLocked(false)
	fadeIn(8)
	waitForFade()
	setUserControl(true)
end

local map196_start = require 'ff6.event.196'!.start

map.start=||do
	map196_start()
	if eventFlagGet(438) then return end
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=29, cb=|objIndex|do
		repeat
			sleep(32/15)
			objMove(objIndex, 0, 2)
			sleep(8/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 3)
			sleep(16/15)
			objSetDir(objIndex, 2)
			sleep(8/15)
			objMove(objIndex, 2, 3)
			sleep(4/15)
			objSetDir(objIndex, 1)
			sleep(8/15)
			objSetDir(objIndex, 2)
		until false
	end}
	if eventFlagGet(125) then return end
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			sleep(6/15)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			sleep(16/15)
			objDisableAnimation(objIndex)
			objJump(objIndex)
			objMove(objIndex, 3, 1)
			sleep(8/15)
			objEnableAnimation(objIndex)
			objMove(objIndex, 1, 1)
			sleep(8/15)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 1)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 1)
			sleep(32/15)
			objDisableAnimation(objIndex)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objJump(objIndex)
			objMove(objIndex, 3, 1)
			sleep(4/15)
			objEnableAnimation(objIndex)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objJump(objIndex)
			objMove(objIndex, 3, 1)
			sleep(4/15)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objMove(objIndex, 3, 1)
			sleep(16/15)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
			sleep(16/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			objAction(objIndex, 25, false)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
			objAction(objIndex, 25, false)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(8/15)
			objAction(objIndex, 31, false)
			sleep(6/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(8/15)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		repeat
			objAction(objIndex, 35, false)
			sleep(1/15)
			objAction(objIndex, 35, true)
			sleep(1/15)
			objAction(objIndex, 35, false)
			sleep(1/15)
			objAction(objIndex, 35, true)
			sleep(1/15)
			objAction(objIndex, 35, false)
			sleep(1/15)
			objAction(objIndex, 35, true)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objAction(objIndex, 36, false)
			sleep(1/15)
			objAction(objIndex, 37, false)
			sleep(1/15)
			objAction(objIndex, 36, false)
			sleep(1/15)
			objAction(objIndex, 37, false)
			sleep(1/15)
			objAction(objIndex, 36, false)
			sleep(1/15)
			objAction(objIndex, 37, false)
			sleep(1/15)
			objAction(objIndex, 36, false)
			sleep(1/15)
			objAction(objIndex, 37, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
		until false
	end}
	objScript{objIndex=30, cb=|objIndex|do
		repeat
			objAction(objIndex, 15, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objAction(objIndex, 15, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objAction(objIndex, 10, true)
			sleep(8/15)
			objSetDir(objIndex, 1)
			sleep(4/15)
			objAction(objIndex, 16, true)
			sleep(1/15)
			objAction(objIndex, 17, true)
			sleep(1/15)
			objAction(objIndex, 16, true)
			sleep(1/15)
			objAction(objIndex, 17, true)
			sleep(1/15)
			objAction(objIndex, 10, true)
			sleep(8/15)
			objSetDir(objIndex, 1)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=31, cb=|objIndex|do
		repeat
			objSetDir(objIndex, 0)
			sleep(8/15)
			objAction(objIndex, 33, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objAction(objIndex, 33, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objAction(objIndex, 23, false)
			sleep(8/15)
			objAction(objIndex, 27, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objAction(objIndex, 27, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		repeat
			objJump(objIndex)
			objSetDir(objIndex, 1)
			sleep(2/15)
			sleep(16/15)
			objJump(objIndex)
			objSetDir(objIndex, 1)
			sleep(2/15)
			objJump(objIndex)
			objSetDir(objIndex, 1)
			sleep(2/15)
			objJump(objIndex)
			objSetDir(objIndex, 1)
			sleep(2/15)
			sleep(16/15)
		until false
	end}
end

map.npc[0]=||do
	if eventFlagGet(164) then
		dialog"Recently Lola has been receiving a lot of letters.\nMust be from that guy in Mobliz…?"
	elseif eventFlagGet(125) then
		dialog"I feel a little down…"
	else
		dialog"Say, you wanna get hitched?"
	end
end

map.npc[1]=||do
	dialog"Aishya, no!!"
end
map.npc[14]=||do
	dialog"You should hear the gossip floating around here!"
end
map.npc[5]=||do
	dialog"Phew!"
end
map.npc[6]=||do
	dialog"My dog's the fiercest!"
end
map.npc[7]=||do
	dialog"Place all bets here!"
end
map.npc[8]=||do
	dialog"Scram!!"
end
map.npc[9]=||do
	dialog"This is our only means of recreation."
end
map.npc[10]=||do
	if eventFlagGet(164) then
		dialog"A Knight came through here recently…\nHe was amazing! But his heart was full of chaos…[CLEAR]When he can cope with his pain, he'll be the mightiest warrior alive."
	elseif eventFlagGet(125) then
		dialog"We must begin to rebuild!"
	else
		dialog"Maranda used to be this continent's most beautiful town! Look what the Empire's done to it!"
	end
end

map.npc[2]=||do
	if eventFlagGet(164) then
		--_0c09ab
		dialog"I've learned a lot about our new world from the thieves and travelers that have come through here.[CLEAR]What shall I talk about?[CLEAR][PROMPT] (Narshe)\n[PROMPT] (The Veldt)\n[PROMPT] (Doma Castle)\n[PROMPT] (Nothing, thanks!)"
		return callForDialogResult(
			||do
				sleep(1/2)
				eventFlagSet(460, true)
				setMap{mapIndex=1, dir=0, pos={0x73, 0x24}, vehicle=1}
				vehicleScript{cb=|objIndex|do
					objSetVisible(objIndex, false)
					vehicleMove(32, 64)
					sleep(64/60)
					fadeOut()
					sleep(2/60)
				end}
				setMap{mapIndex=284, zUpper=true, dir=0, pos={0x0e, 0x0a}, noFadeIn=true, useStartEvent=true}
				updateParty()
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetDir(objIndex, 0)
				end}
				fadeIn()
				waitForFade()
				eventFlagSet(460, false)
				setUserControl(true)
			end,
			||do
				sleep(1/2)
				eventFlagSet(460, true)
				setMap{mapIndex=1, dir=0, pos={0xcf, 0x5c}, vehicle=1}
				vehicleScript{cb=|objIndex|do
					objSetVisible(objIndex, false)
					vehicleMove(32, 64)
					sleep(64/60)
					fadeOut()
					sleep(2/60)
				end}
				setMap{mapIndex=284, zUpper=true, dir=0, pos={0x0e, 0x0a}, noFadeIn=true, useStartEvent=true}
				updateParty()
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetDir(objIndex, 0)
				end}
				fadeIn()
				waitForFade()
				eventFlagSet(460, false)
				setUserControl(true)
			end,
			||do
				sleep(1/2)
				eventFlagSet(460, true)
				setMap{mapIndex=1, dir=0, pos={0xab, 0x4e}, vehicle=1}
				vehicleScript{cb=|objIndex|do
					objSetVisible(objIndex, false)
					vehicleMove(32, 64)
					sleep(64/60)
					fadeOut()
					sleep(2/60)
				end}
				setMap{mapIndex=284, zUpper=true, dir=0, pos={0x0e, 0x0a}, noFadeIn=true, useStartEvent=true}
				updateParty()
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetDir(objIndex, 0)
				end}
				fadeIn()
				waitForFade()
				eventFlagSet(460, false)
				setUserControl(true)
			end,
			assert(Return)
		)
	elseif eventFlagGet(125) then
		--_0c650a
		dialog"That boy made to serve as a soldier has returned!"
	else
		dialog"My son's being forced to serve in the Empire's army."
	end
end

map.npc[12]=||do
	if eventFlagGet(164) then
		dialog"A spell ago, some oddball came strolling through here.\nKept callin' people “thou.”"
	elseif eventFlagGet(125) then
		dialog"When peace was reached, the soldiers left our town."
	else
		dialog"These troopers are crazy!\nHow long can things keep going on like this?"
	end
end

map.npc[11]=||do
	if eventFlagGet(164) then
		--_0c653a
		eventFlagSet(1690, true)
		dialog"Your own past can be your worst enemy. Friends…family…gotta let 'em all go…"
		sleep(1/2)
		setCharSwitchFlags(0xde)
		if eventFlagGet(418) and not eventFlagGet(218) then
			dialog"Could that have been you,\n[CYAN]…?\nYou look so confused, maybe\nyou'd better go back home."
		end
	elseif eventFlagGet(125) then
		dialog"The Imperial troopers are gone! Let's dance! Let's sing!"
	else
		dialog"Tzen and Albrook, too, fell to the Empire."
	end
end

map.npc[15]=||do
	dialog"Hee, hee…\nThis town is ours to play with!"
end

map.npc[16]=||do
	if eventFlagGet(164) then
		dialog"You know that guy in Zozo who says,\n“This place is dangerous!”?[CLEAR]He's the only one guy in that town who tells the truth.\nMaybe he can help you."
	else
		dialog"I was forced into the Empire's army. They made me do some awful things…"
	end
end

map.npc[20]=||do
	dialog"I used to be a thief.\nBut one day I uncovered a secret so awesome, I had to run and hide!"
end

map.npc[19]=||do
	dialog"I used to be a thief. I climbed the tower of Kefka's followers, in spite of the danger.[CLEAR]But I got hurt, and had to turn back after the first treasure room…"
end

return map
