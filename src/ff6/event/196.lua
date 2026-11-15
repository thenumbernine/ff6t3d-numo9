local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map196_ ----------------
-- Maranda: Lola's House

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return
local CountParty = commonEvents!.CountParty

-- called by 196 only
local _0c3dbc=||do
	if not eventFlagGet(432) then
		--_0c3dd4
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objJump(objIndex)
			objSetDir(objIndex, 3)
			sleep(4/15)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
	else
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objJump(objIndex)
			objSetDir(objIndex, 2)
			sleep(4/15)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		if eventFlagGet(559) then return end
	end
	--_0c3ddf
	sleep(1/2)
	dialog"LOLA: Could you please attach this reply to a carrier pigeon?[CLEAR]Do this favor for Lola?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objJump(objIndex)
				objSetDir(objIndex, 2)
				sleep(4/15)
			end}
			sleep(1/2)
			dialog"LOLA: Thank you."
			eventFlagSet(662, true)
			eventFlagSet(471, true)
			setUserControl(true)
		end,
		assert(Return)
	)
end

map.npc[1]=||do
	if eventFlagGet(668) then
		--_0c3eeb
		dialog"I feel like I have a future now! I'll take your words to heart… [PAUSE]\nI'll be okay."
		return
	end
	if eventFlagGet(210) then
		--_0c3e45
		MoveToFaceUpAtNPC()
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog"LOLA: I knew that these flowers and letters weren't sent by my boyfriend. I just didn't want to admit it.[CLEAR]I was lying to myself…\nBut I'm all right now.\nAs I read those letters…[CLEAR]…the pain I felt in my heart became bearable…\nI'm sure whoever wrote them has suffered greatly… [PAUSE][CLEAR]I wish I could meet him…"
		setCharSwitchFlags(0xde)
		if not eventFlagGet(418) then return end
		CountParty()
		if eventFlagGet(416) then return end
		sleep(1/2)
		SetPartyForCharFlag()
		PartySetNotSolid()
		partySetChars(2, 255, 255, 255)
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
			sleep(4/15)
		end}
		dialog"Actually, …"
		sleep(1/2)
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 1)
		end}
		sleep(1/2)
		objScript{objIndex=50, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
			objEnableAnimation(objIndex)
		end}
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
		end}
		sleep(1/2)
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
			sleep(2/15)
			objAction(objIndex, 35, true)
			sleep(2/15)
		end}
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
			sleep(2/15)
			objAction(objIndex, 35, true)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		dialog"[CYAN]: Look to the future…\nWe have a lot of life left to live…"
		sleep(1/2)
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(3/15)
			objSetDir(objIndex, 0)
		end}
		sleep(1)
		objScript{objIndex=50, cb=|objIndex|do
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
			sleep(4/15)
		end}
		PartySetSolid()
		PartyHideAllExceptLeaderAndGiveUserControl()
		eventFlagSet(668, true)
		return
	end
	if eventFlagGet(662) then
		--_0c3dfc
		dialog"LOLA: I hope his reply comes soon!"
		return
	end
	if eventFlagGet(661) then return _0c3dbc() end
	dialog"LOLA: Look!\nMy boyfriend in Mobliz sent me all these flowers![CLEAR]They're all hand-made of silk. And these are letters he has written to me."
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	createObj(18)
	sortObjects()
	objSetVisible(18, true)
	eventFlagSet(1704, true)
	if eventFlagGet(660) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,4 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(1/2)
	dialog"???\nBut wasn't Mobliz demolished by Kefka? Somebody else must have written these…"
	eventFlagSet(660, true)
	setUserControl(true)
end

map.npc[2]=||do
	if eventFlagGet(210) then
		--_0c3eef
		if not eventFlagGet(669) then
			setCharSwitchFlags(0xde)
			if eventFlagGet(418) then
				dialog"[CYAN] exchanged the letters…"
				eventFlagSet(669, true)
				setUserControl(true)
				return
			end
		else
			--_0c3f03
			dialog"Read the letter?\n[PROMPT] Yes\n[PROMPT] No"
			return callForDialogResult(
				||dialog"Dear Lola,\nI am writing to beg for your forgiveness. I am guilty of perpetuating a terrible lie…[CLEAR]I have only now realized the error of my ways. I hope I can correct a great wrong.[CLEAR]Your boyfriend, who you thought was in Mobliz, passed away some time ago. I have been writing in his stead…[CLEAR]We humans tend to allow the past to destroy our lives.\nI implore you not to let this happen.[CLEAR]It is time to look forward, to rediscover love, and embrace the beauty of life.[CLEAR]You have so much of life left to live.\n[TAB 12][CYAN][END]",
				assert(Return)
			)
		end
	end
	--_0c3e06
	if not eventFlagGet(660) then return end
	dialog"Read the letter?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			dialog"My beloved Lola,\nWe're still busy trying to rebuild this town…[CLEAR]If all goes well I'll be able to come home to you soon…"
			if eventFlagGet(661) then return end
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 3)
				sleep(1/15)
				objSetDir(objIndex, 2)
			end}
			sleep(1/2)
			for i=1,4 do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 19, false)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			end--for
			sleep(1/2)
			dialog"…this handwriting…\nIt looks a lot like [CYAN]'s… But where is he mailing them from?"
			eventFlagSet(661, true)
			sleep(1)
			_0c3dbc()
			setUserControl(true)
		end,
		assert(Return)
	)
end

-- also map180_npc0, map180_npc1, map180_npc2, map180_npc3, map180_npc4, map180_npc5, map180_npc6
map.npc[3]=map.npc[4]:=map.npc[5]:=map.npc[6]:=map.npc[7]:=map.npc[8]:=map.npc[9]:=map.npc[10]:=map.npc[11]:=map.npc[12]:=map.npc[13]:=||do
	dialog"Silk flowers…\nBeautifully made, too…"
end

map.start=||do
	if eventFlagGet(164) then
		playSong(52)
	elseif eventFlagGet(155) or not eventFlagGet(125) then
		playSong(29)
	else
		playSong(42)
	end
end

map.npc[0]=||do
	if eventFlagGet(648) and not eventFlagGet(638) then
		dialog"He sent that book!\nI'll read it every evening, before bed!"
	elseif eventFlagGet(647) and not eventFlagGet(638) then
		dialog"A letter came from him!\nHe's all right!"
	elseif eventFlagGet(646) and not eventFlagGet(638) then
		dialog"He sent some Tonic for Mom!\nHe's so kind!"
	elseif eventFlagGet(645) and not eventFlagGet(638) then
		dialog"He sent me a record!\nI'm so happy!"
	elseif eventFlagGet(644) and not eventFlagGet(638) then
		dialog"A letter came from him!\nHe's all right!"
	else
		dialog"My love hasn't sent me back any letters since he's been gone. I'm sick with worry…"
	end
end

return map
