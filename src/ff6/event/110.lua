local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map110_ ----------------
-- Returner's Hideout: Other Rooms

local commonEvents = require 'ff6.event.common'
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

-- map.npc[3] only
local _0afa5f=||do
	dialog"[LOCKE]: Someone important to me was jailed by the Empire. I've hated the Empire ever since…[CLEAR]I joined the Returners when I realized the Empire was rotten to the core. I wanted to make a difference."
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end

map.touch[1] = commonEvents!.SavePoint

map.npc[0]=||do
	fadeOutSong(32)
	if eventFlagGet(434) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 2)
		end}
	--_0af7ae
	elseif eventFlagGet(433) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 1, 1)
		end}
	--_0af7bf
	elseif eventFlagGet(432) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 4)
			objMove(objIndex, 1, 1)
		end}
	else
		--_0af7d1
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 3, 1)
		end}
	end
	--_0af7dc
	playSong(23)
	setScreenLocked(true)
	SetPartyForCharFlag()
	sortObjects()
	sleep(8/60)
	objScript{objIndex=4, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
		sleep(2/15)
	end}
	dialog"[EDGAR]: Banon!\nWe brought the girl with us."
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetDir(objIndex, 0)
		sleep(5/15)
		objMove(objIndex, 3, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(5/15)
	end}
	dialog"BANON: Is she the girl who can talk to Espers…?!\n[TERRA]: Espers…?[CLEAR][EDGAR]: Seemed the Empire had complete control over her."
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetDir(objIndex, 2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
		objAction(objIndex, 32, false)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		sleep(12/15)
		objSetDir(objIndex, 3)
		sleep(3/15)
		objSetDir(objIndex, 2)
		sleep(12/15)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	dialog"BANON: Carrier pigeons brought word that she wiped out 50 of the Empire's best soldiers in a few minutes."
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 34, false)
	end}
	dialog"[TERRA]: That's a lie!!!"
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 33, false)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		sleep(12/15)
		objSetDir(objIndex, 3)
		sleep(8/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[LOCKE]: [TERRA]!\n[EDGAR]: Banon! She doesn't remember ANYTHING!"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	dialog"BANON: Stay where you are!"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(16/15)
	end}
	dialog("BANON: Perhaps you've heard this story? Once, when people were pure and innocent,[CLEAR]there was a box they were told never to open. But one man went and opened it anyway.[CLEAR]He unleashed all the evils of the world: envy… [PAUSE]greed… [PAUSE]pride. [PAUSE]violence… [PAUSE]control…[CLEAR]All that was left in the box was a single ray of light: Hope.", {async=true})
	objScript{objIndex=4, cb=|objIndex|do
		sleep(16/15)
		sleep(24/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		sleep(16/15)
		sleep(40/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		sleep(16/15)
		sleep(56/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		sleep(16/15)
		objMove(objIndex, 0, 1)
		sleep(4/15)
		objMove(objIndex, 0, 1)
		sleep(4/15)
		objMove(objIndex, 0, 2)
		sleep(4/15)
		objMove(objIndex, 0, 1)
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(24/15)
		objSetDir(objIndex, 2)
		sleep(8/15)
		objSetDir(objIndex, 1)
	end}
	waitForDialogWindow()
	dialog"[TERRA]: ……\nBANON: We now confront those evils…[CLEAR]And you are that last ray of light, our only hope."
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	dialog"[EDGAR]: Banon!"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(16/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(16/15)
	end}
	dialog"BANON: I'm so tired…\nLet me rest a while."
	fadeOutSong(192)
	objScript{objIndex=16, cb=|objIndex|do
		sleep(8/15)
		objMove(objIndex, 0, 2)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 5)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(6/15)
		objAction(objIndex, 32, false)
		sleep(12/15)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(8/15)
		objAction(objIndex, 33, false)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		sleep(16/15)
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(8/15)
		objAction(objIndex, 33, false)
		sleep(24/15)
	end}
	setScreenLocked(false)
	eventFlagSet(17, true)	-- ReturnersHideout_meetBanon
	eventFlagSet(18, true)	-- ReturnersHideout_meetBanon2
	fadeOut(5)
	sleep(5/4)
	partySetChars(0, 255, 255, 255)
	charSetParty(4, 0)
	deleteObj(4)
	charSetParty(5, 0)
	deleteObj(5)
	charSetParty(1, 0)
	deleteObj(1)
	objSetVisible(4, false)
	objSetVisible(5, false)
	objSetVisible(1, false)
	sortObjects()
	setMap{mapIndex=110, zUpper=true, dir=3, pos={0x15, 0x30}, async=true}
	playSong(5)
	objSetVisible(16, false)
	eventFlagSet(1056, true)
	createObj(19)
	objSetVisible(19, true)
	eventFlagSet(1044, false)
	eventFlagSet(1053, false)
	eventFlagSet(1046, true)
	eventFlagSet(1055, true)
	eventFlagSet(1175, true)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(4/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(5/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
	end}
	eventFlagSet(460, true)
	eventFlagSet(797, true)
	setUserControl(true)
end

map.start = require 'ff6.event.109'!.start

map.npc[1]=||do
	if eventFlagGet(24) then	-- ReturnersHideout_BanonJoined
		--_0af981
		if eventFlagGet(26) then
			--_0af98b
			dialog"Welcome back!"
		else
			dialog"The Lete River runs through some underground caverns."
		end
	elseif eventFlagGet(20) then
		--_0af966
		if eventFlagGet(19)	-- ReturnersHideout_BanonsPlan
		or eventFlagGet(23)	-- ReturnersHideout_woundedReturner
		then
			--_0af97d
			dialog"Please join us in our battle!"
		else
			dialog"I understand your unease.\nBut even as we speak, innocent lives are being lost…[CLEAR]Please. We need your abilities.\nThis relic will keep you safe.[CLEAR]\n[TAB 5]Received “Genji Glove”![END]"
			giveItem(209)
			dialog"We truly need your help!"
			eventFlagSet(23, true)	-- ReturnersHideout_woundedReturner
		end
	else
		dialog"Please join us in our battle!"
	end
end

map.npc[2]=||do
	dialog"[EDGAR]: It's gonna be tough to talk you into helping us…[CLEAR]If we push you too hard, we're no different than the Empire.[CLEAR]So we want you to make up your own mind."
	eventFlagSet(348, true)
end

map.npc[3]=||do
	if not eventFlagGet(433) then
		--_0afa01
		if not eventFlagGet(434) then
			--_0afa33
			if eventFlagGet(350) then return _0afa5f() end
			dialog"[LOCKE]: Someone important to me was jailed by the Empire. I've hated the Empire ever since…[CLEAR]I joined the Returners when I realized the Empire was rotten to the core. I wanted to make a difference."
			eventFlagSet(346, true)
			objScript{objIndex=0, block=true, cb=|objIndex|do
				sleep(3/15)
				objSetDir(objIndex, 0)
				sleep(15/15)
				objAction(objIndex, 33, false)
			end}
			dialog"[TERRA]: But…I have no significant “other” in my life…[CLEAR][LOCKE]: That's not entirely true.[CLEAR]Besides, I'm sure there are people who feel YOU'RE important to them! They are counting on you…"
			sleep(16/60)
			objScript{objIndex=19, block=true, cb=|objIndex|do
				objAction(objIndex, 22, false)
				sleep(1/15)
				objAction(objIndex, 32, false)
				sleep(1/15)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=0, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			objSetVisible(16, false)
			eventFlagSet(350, true)
			return
		end
		if eventFlagGet(350) then return _0afa5f() end
		dialog"[LOCKE]: Someone important to me was jailed by the Empire. I've hated the Empire ever since…[CLEAR]I joined the Returners when I realized the Empire was rotten to the core. I wanted to make a difference."
		eventFlagSet(346, true)
		objScript{objIndex=0, block=true, cb=|objIndex|do
			sleep(3/15)
			objSetDir(objIndex, 2)
			sleep(15/15)
			objAction(objIndex, 32, false)
		end}
		dialog"[TERRA]: But…I have no significant “other” in my life…[CLEAR][LOCKE]: That's not entirely true.[CLEAR]Besides, I'm sure there are people who feel YOU'RE important to them! They are counting on you…"
		sleep(16/60)
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objAction(objIndex, 23, false)
			sleep(1/15)
			objAction(objIndex, 33, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objSetVisible(16, false)
		eventFlagSet(350, true)
		return
	end
	if eventFlagGet(350) then return _0afa5f() end
	dialog"[LOCKE]: Someone important to me was jailed by the Empire. I've hated the Empire ever since…[CLEAR]I joined the Returners when I realized the Empire was rotten to the core. I wanted to make a difference."
	eventFlagSet(346, true)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		sleep(3/15)
		objSetDir(objIndex, 2)
		sleep(15/15)
		objAction(objIndex, 32, false)
	end}
	dialog"[TERRA]: But…I have no significant “other” in my life…[CLEAR][LOCKE]: That's not entirely true.[CLEAR]Besides, I'm sure there are people who feel YOU'RE important to them! They are counting on you…"
	sleep(16/60)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
		sleep(1/15)
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objSetVisible(16, false)
	eventFlagSet(350, true)
end

map.npc[5]=||do
	if eventFlagGet(26) then
		--_0b03f6
		dialog"Is Banon well?"
	else
		dialog"Give our regards to Banon."
	end
end

map.npc[4]=||do
	if eventFlagGet(26) then
		--_0b040e
		dialog"My wounds are healing."
	else
		dialog"Urgh…uhnn…"
	end
end

map.touch[0]=||do
	if eventFlagGet(26) then return end
	if not eventFlagGet(24) then return end	-- ReturnersHideout_BanonJoined
	if eventFlagGet(501) then return end
	eventFlagSet(501, true)
	fadeOutSong(255)
	dialog"Uwaaaa!\nThe Empire's invading!"
	playSong(28)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(8/15)
	end}
	dialog"!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 5)
		sleep(1/15)
		objMove(objIndex, 2, 2)
		sleep(8/15)
	end}
	fadeOutSong(64)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 4)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(4/15)
	end}
	dialog"What the…?\nSleep talking?"
end

return map
