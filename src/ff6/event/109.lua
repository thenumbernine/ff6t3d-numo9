local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map109_ ----------------
-- Returner's Hideout: Main Room

local returnersHideoutEnv = require 'ff6.event.returners-hideout'
local BanonsMeeting = returnersHideoutEnv!.BanonsMeeting

map.npc[10]=||do
	openShopMenu(36)
end

map.npc[0]=||do
--[=[ broken?
	if eventFlagGet(17) then	-- ReturnersHideout_meetBanon
		--_0afa67
		if eventFlagGet(499) then
			--_0afab4
			dialog"Banon?\nHe went outside a moment ago."
		elseif not eventFlagGet(346) or not eventFlagGet(347) or not eventFlagGet(348) then
			--_0af962
			dialog"We're a small organization now, but our membership is starting to soar."
		elseif eventFlagGet(432) then
			--_0afaa9
			objScript{objIndex=16, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 3)
			end}
			eventFlagSet(349, true)
			eventFlagSet(499, true)
		elseif eventFlagGet(435) then
			--_0afa93
			dialog"Banon?\nHe went outside a moment ago."
			objScript{objIndex=0, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=16, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 3)
			end}
			eventFlagSet(349, true)
			eventFlagSet(499, true)
			eventFlagSet(1057, true)
		else
			dialog"Banon?\nHe went outside a moment ago."
			objScript{objIndex=16, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 3)
			end}
			eventFlagSet(349, true)
			eventFlagSet(499, true)
			eventFlagSet(1057, true)
		end
	elseif eventFlagGet(496) then
		--_0af764
		dialog"King [EDGAR]!\nThis way, please!"
		eventFlagSet(496, true)
	elseif not eventFlagGet(432) then
		--_0af6bc
		eventFlagSet(496, true)
		dialog"King [EDGAR]!\nThis way, please!"
		if eventFlagGet(435) then
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
			end}
		end
		--_0af6cc
		if eventFlagGet(434) then
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
		end
		--_0af6d8
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 3)
		end}
		objScript{objIndex=16, cb=|objIndex|do
			objMove(objIndex, 1, 6)
			sleep(2/15)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			sleep(8/15)
			objMove(objIndex, 0, 2)
			sleep(4/15)
			objMove(objIndex, 1, 5)
			objSetDir(objIndex, 2)
		end}
	else
		eventFlagSet(496, true)
		dialog"King [EDGAR]!\nThis way, please!"
		objScript{objIndex=16, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 3)
			sleep(2/15)
			objMove(objIndex, 1, 6)
			sleep(2/15)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			sleep(2/15)
			objMove(objIndex, 0, 4)
			sleep(2/15)
			objMove(objIndex, 1, 6)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		eventFlagSet(797, true)
	end
--]=]
-- [=[
	if eventFlagGet(17) then	-- ReturnersHideout_meetBanon
		--_0afa67
		if eventFlagGet(499) then
			--_0afab4
			dialog"Banon?\nHe went outside a moment ago."
			return
		end
		if not eventFlagGet(346) or not eventFlagGet(347) or not eventFlagGet(348) then
			--_0af962
			dialog"We're a small organization now, but our membership is starting to soar."
			return
		end
		if eventFlagGet(432) then
			--_0afaa9
			objScript{objIndex=16, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 3)
			end}
			eventFlagSet(349, true)
			eventFlagSet(499, true)
			return
		end
		if eventFlagGet(435) then
			--_0afa93
			dialog"Banon?\nHe went outside a moment ago."
			objScript{objIndex=0, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=16, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 3)
			end}
			eventFlagSet(349, true)
			eventFlagSet(499, true)
			eventFlagSet(1057, true)
			return
		end
		dialog"Banon?\nHe went outside a moment ago."
		objScript{objIndex=16, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
		end}
		eventFlagSet(349, true)
		eventFlagSet(499, true)
		eventFlagSet(1057, true)
		return
	end
	-- TODO for some reason 496 is already set, and the guy doesn't walk where he should...
	-- if it's true then set it to true?
	if eventFlagGet(496) then
		--_0af764
		dialog"King [EDGAR]!\nThis way, please!"
		eventFlagSet(496, true)
		return
	end
	if not eventFlagGet(432) then
		--_0af6bc
		eventFlagSet(496, true)
		dialog"King [EDGAR]!\nThis way, please!"
		if eventFlagGet(435) then
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
			end}
		end
		--_0af6cc
		if eventFlagGet(434) then
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
		end
		--_0af6d8
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 3)
		end}
		objScript{objIndex=16, cb=|objIndex|do
			objMove(objIndex, 1, 6)
			sleep(2/15)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			sleep(8/15)
			objMove(objIndex, 0, 2)
			sleep(4/15)
			objMove(objIndex, 1, 5)
			objSetDir(objIndex, 2)
		end}
		return
	end
	eventFlagSet(496, true)
	dialog"King [EDGAR]!\nThis way, please!"
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
		sleep(2/15)
		objMove(objIndex, 1, 6)
		sleep(2/15)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(2/15)
		objMove(objIndex, 0, 4)
		sleep(2/15)
		objMove(objIndex, 1, 6)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	eventFlagSet(797, true)
--]=]
end

map.touch[0]=||do
	if not eventFlagGet(496) then return end
	if not eventFlagGet(434) then return end
	if eventFlagGet(497) then return end
	eventFlagSet(497, true)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 7)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(2/15)
		objMove(objIndex, 2, 5)
		sleep(2/15)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 6)
	end}
end

map.touch[2]=||do
	if not eventFlagGet(496) then return end
	if not eventFlagGet(432) then return end
	if eventFlagGet(497) then return end
	eventFlagSet(497, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 7)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(2/15)
		objMove(objIndex, 2, 5)
		sleep(2/15)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 6)
	end}
end

map.touch[1]=||do
	if not eventFlagGet(496) then return end
	if not eventFlagGet(497) then return end
	if eventFlagGet(498) then return end
	eventFlagSet(498, true)
	setUserControl(true)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
end

map.npc[1]=||do
	dialog"Did you speak with Banon?"
	objScript{objIndex=49, cb=|objIndex|do
		sleep(6/15)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
end

map.npc[2]=||do
	if not eventFlagGet(17) then	-- ReturnersHideout_meetBanon
		dialog"Not even the Empire'd think of looking here for us!"
	--_0af98f
	elseif not eventFlagGet(24) then	-- ReturnersHideout_BanonJoined
		dialog"The Empire is arresting Returners everywhere.\nWe have to discover some means of fighting back, or…"
	--_0af78e
	elseif not eventFlagGet(26) then
		dialog"We'll handle things here…\nPlease leave for Narshe!"
	else
		--_0af798
		dialog"Welcome back!\nGlad you're okay."
	end
end

-- also map110_start, map111_start
map.start=||do
	if eventFlagGet(438) then return end
	if not eventFlagGet(18)	-- ReturnersHideout_meetBanon2
	or eventFlagGet(606)
	then
		playSong(46)
	else
		playSong(5)
	end
end

map.npc[3]=||do
	eventFlagSet(347, true)
	dialog"[SABIN]: The only thing I can add is that you can trust my brother implicitly.[CLEAR]He's always been fair with me. You can trust him, [TERRA]…"
	dialog"But don't you DARE tell him I said that!"
	setUserControl(true)
	objScript{objIndex=19, cb=|objIndex|do
		objAction(objIndex, 29, false)
		sleep(1/15)
		objAction(objIndex, 30, false)
		sleep(2/15)
		objAction(objIndex, 29, false)
		sleep(1/15)
		objAction(objIndex, 30, false)
		sleep(2/15)
		objAction(objIndex, 29, false)
		sleep(1/15)
		objAction(objIndex, 30, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
end

map.touch[3]=||do
	if not eventFlagGet(436)	-- pressedA
	or not eventFlagGet(434)	-- partyDirDown
	then return end

	if not eventFlagGet(18)	-- ReturnersHideout_meetBanon2
	or eventFlagGet(24)	-- ReturnersHideout_BanonJoined
	then return end

	if eventFlagGet(363) then return end

	eventFlagSet(363, true)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	dialog"Someone dropped a scrap of paper…[CLEAR][PROMPT] Toss it in the trash.\n[PROMPT] Leave it there."
	return callForDialogResult(
		||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objSetDir(objIndex, 2)
				sleep(2/15)
				objAction(objIndex, 35, false)
				sleep(4/15)
				objAction(objIndex, 35, true)
				sleep(4/15)
				objMove(objIndex, 1, 1)
				objMove(objIndex, 0, 1)
				objAction(objIndex, 27, false)
			end}
			playSound(154)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				sleep(2/15)
				objSetDir(objIndex, 0)
			end}
		end,
		||do
			eventFlagSet(362, true)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
		end
	)
end

map.npc[4]=map.npc[5]:=map.npc[6]:=map.npc[7]:=map.npc[8]:=map.npc[9]:=BanonsMeeting

return map
