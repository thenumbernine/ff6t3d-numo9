local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map109_ ----------------
-- Returner's Hideout: Main Room

local MakeNPCs_1_4_5 = require 'ff6.event.returners-hideout'!.MakeNPCs_1_4_5

map.npc[10]=||do
	openShopMenu(36)
end

map.npc[0]=||do
--[=[ broken?
	if mapFlagGet(17) then	-- ReturnersHideout_meetBanon
		--_0afa67
		if mapFlagGet(499) then
			--_0afab4
			dialog"Banon?\nHe went outside a moment ago."
		elseif not mapFlagGet(346) or not mapFlagGet(347) or not mapFlagGet(348) then
			--_0af962
			dialog"We're a small organization now, but our membership is starting to soar."
		elseif mapFlagGet(432) then
			--_0afaa9
			objScript{objIndex=16, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 3)
			end}
			mapFlagSet(349, true)
			mapFlagSet(499, true)
		elseif mapFlagGet(435) then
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
			mapFlagSet(349, true)
			mapFlagSet(499, true)
			mapFlagSet(1057, true)
		else
			dialog"Banon?\nHe went outside a moment ago."
			objScript{objIndex=16, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 3)
			end}
			mapFlagSet(349, true)
			mapFlagSet(499, true)
			mapFlagSet(1057, true)
		end
	elseif mapFlagGet(496) then
		--_0af764
		dialog"King [EDGAR]!\nThis way, please!"
		mapFlagSet(496, true)
	elseif not mapFlagGet(432) then
		--_0af6bc
		mapFlagSet(496, true)
		dialog"King [EDGAR]!\nThis way, please!"
		if mapFlagGet(435) then
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
			end}
		end
		--_0af6cc
		if mapFlagGet(434) then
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
		mapFlagSet(496, true)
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
		mapFlagSet(797, true)
	end
--]=]
-- [=[
	if mapFlagGet(17) then	-- ReturnersHideout_meetBanon
		--_0afa67
		if mapFlagGet(499) then
			--_0afab4
			dialog"Banon?\nHe went outside a moment ago."
			return
		end
		if not mapFlagGet(346) or not mapFlagGet(347) or not mapFlagGet(348) then
			--_0af962
			dialog"We're a small organization now, but our membership is starting to soar."
			return
		end
		if mapFlagGet(432) then
			--_0afaa9
			objScript{objIndex=16, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 3)
			end}
			mapFlagSet(349, true)
			mapFlagSet(499, true)
			return
		end
		if mapFlagGet(435) then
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
			mapFlagSet(349, true)
			mapFlagSet(499, true)
			mapFlagSet(1057, true)
			return
		end
		dialog"Banon?\nHe went outside a moment ago."
		objScript{objIndex=16, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
		end}
		mapFlagSet(349, true)
		mapFlagSet(499, true)
		mapFlagSet(1057, true)
		return
	end
	-- TODO for some reason 496 is already set, and the guy doesn't walk where he should...
	-- if it's true then set it to true?
	if mapFlagGet(496) then
		--_0af764
		dialog"King [EDGAR]!\nThis way, please!"
		mapFlagSet(496, true)
		return
	end
	if not mapFlagGet(432) then
		--_0af6bc
		mapFlagSet(496, true)
		dialog"King [EDGAR]!\nThis way, please!"
		if mapFlagGet(435) then
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
			end}
		end
		--_0af6cc
		if mapFlagGet(434) then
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
	mapFlagSet(496, true)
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
	mapFlagSet(797, true)
--]=]
end

map.touch[0]=||do
	if not mapFlagGet(496) then return end
	if not mapFlagGet(434) then return end
	if mapFlagGet(497) then return end
	mapFlagSet(497, true)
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
	if not mapFlagGet(496) then return end
	if not mapFlagGet(432) then return end
	if mapFlagGet(497) then return end
	mapFlagSet(497, true)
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
	if not mapFlagGet(496) then return end
	if not mapFlagGet(497) then return end
	if mapFlagGet(498) then return end
	mapFlagSet(498, true)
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
	if not mapFlagGet(17) then	-- ReturnersHideout_meetBanon
		dialog"Not even the Empire'd think of looking here for us!"
	--_0af98f
	elseif not mapFlagGet(24) then	-- ReturnersHideout_BanonJoined
		dialog"The Empire is arresting Returners everywhere.\nWe have to discover some means of fighting back, or…"
	--_0af78e
	elseif not mapFlagGet(26) then
		dialog"We'll handle things here…\nPlease leave for Narshe!"
	else
		--_0af798
		dialog"Welcome back!\nGlad you're okay."
	end
end

-- also map110_start, map111_start
map.start=||do
	if mapFlagGet(438) then return end
	if not mapFlagGet(18)	-- ReturnersHideout_meetBanon2
	or mapFlagGet(606)
	then
		playSong(46)
	else
		playSong(5)
	end
end

map.npc[3]=||do
	mapFlagSet(347, true)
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
	if not mapFlagGet(436)	-- pressedA
	or not mapFlagGet(434)	-- partyDirDown
	then return end

	if not mapFlagGet(18)	-- ReturnersHideout_meetBanon2
	or mapFlagGet(24)	-- ReturnersHideout_BanonJoined
	then return end

	if mapFlagGet(363) then return end

	mapFlagSet(363, true)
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
			mapFlagSet(362, true)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
		end
	)
end

-- also called by map108_npc0
map.npc[4]=map.npc[5]:=map.npc[6]:=map.npc[7]:=map.npc[8]:=map.npc[9]:=||do
	mapFlagSet(1175, false)
	setMap{mapIndex=109, dir=0, pos={0x18, 0x1c}, noFadeIn=true, useStartEvent=true, async=true}
	playSong(46)
	MakeNPCs_1_4_5()
	objScript{objIndex=5, cb=|objIndex|do
		objSetPos(objIndex, 24, 28)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetPos(objIndex, 24, 28)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 24, 28)
	end}
	sleep(1/4)
	objScript{objIndex=5, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		sleep(4/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
		sleep(8/15)
	end}
	fadeIn(8)
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(16/15)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		sleep(2/15)
		objMove(objIndex, 2, 1)
		sleep(2/15)
		objMove(objIndex, 1, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	if mapFlagGet(362) then
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(1/15)
			objAction(objIndex, 32, false)
		end}
		dialog"BANON: Who did this?\nWho left this piece of paper here?"
		objScript{objIndex=0, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(1/15)
			objAction(objIndex, 29, false)
			sleep(8/15)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
			sleep(2/15)
			objMove(objIndex, 1, 1)
			sleep(1/15)
			objMove(objIndex, 0, 1)
			objAction(objIndex, 27, false)
		end}
		playSound(154)
		objScript{objIndex=20, block=true, cb=|objIndex|do
			sleep(2/15)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 2, 1)
		end}
	end
	objScript{objIndex=20, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	dialog"BANON: Right…"
	objScript{objIndex=20, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	dialog"BANON: We all know that the Empire is using Magitek power in battle. The point is, how has the Emperor created it?"
	objScript{objIndex=20, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objAction(objIndex, 33, false)
		objSetDir(objIndex, 0)
		objAction(objIndex, 33, false)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objAction(objIndex, 33, false)
		objSetDir(objIndex, 0)
		objAction(objIndex, 33, false)
		objSetDir(objIndex, 0)
	end}
	dialog"[EDGAR]: I had [LOCKE] look into the rumor that the Empire is forcing the world's finest scholars to study Espers."
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 33, false)
		objSetDir(objIndex, 0)
		objAction(objIndex, 33, false)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objAction(objIndex, 33, false)
		objSetDir(objIndex, 0)
		objAction(objIndex, 33, false)
		objSetDir(objIndex, 0)
	end}
	dialog"[LOCKE]: All the trouble in Narshe is over an Esper, too…"
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	dialog"[TERRA]: You mean there's some connection between Espers and Magitek?[CLEAR]BANON: I can only recall one thing linking Espers with Magitek power…"
	objScript{objIndex=4, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		sleep(16/15)
		objSetDir(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		sleep(16/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[EDGAR]: You don't mean…[CLEAR]BANON: Indeed!\nThe ancient War of the Magi…"
	dialog("“No!”\n“It can't be!”", {async=true})
	for i=1,2 do
		objScript{objIndex=21, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(2/15)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(6/15)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=23, block=true, cb=|objIndex|do
			sleep(2/15)
			objSetDir(objIndex, 0)
			sleep(8/15)
			objSetDir(objIndex, 3)
		end}
	end
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	dialog"[LOCKE]: My Grandma used to tell me stories about magical machines…\nCould they have been true?"
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[EDGAR]: Could that ancient tragedy be playing out once again…[CLEAR]BANON: It's just speculation…[CLEAR]But historical studies have provided a number of conflicting and frightening theories…[CLEAR]According to one theory, humans and machines were imbued with powers drained from Espers…"
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	dialog"[TERRA]: That could explain Magitek power…"
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		sleep(8/15)
		objAction(objIndex, 31, false)
		objAction(objIndex, 1, false)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[EDGAR]: We can only fight Magitek enemies with Magitek weapons…"
	objScript{objIndex=20, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	dialog"BANON: It's risky, but if we have [TERRA]…speak with that Esper, it might just wake up…[CLEAR][EDGAR]: I wonder if that's wise.?"
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	dialog"BANON: Who can say?\nRegardless,\nwe need [TERRA]'s help."
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
	end}
	dialog"[LOCKE]: [TERRA]…"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		sleep(24/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[TERRA]: I'll do it![CLEAR][SABIN]: What nonsense!\nYou sound as if you're enjoying this!"
	sleep(32/60)
	fadeOutSong(128)
	sleep(1/2)
	spcInterrupt(0x140083)
	playSound(154)
	spcInterrupt(0x800083)
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		sleep(16/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		sleep(16/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		sleep(16/15)
		objSetDir(objIndex, 3)
		sleep(4/15)
	end}
	mapFlagSet(1052, true)
	createObj(25)
	objSetVisible(25, true)
	dialog"BANON: What? [PAUSE]\nWhat's that noise?"
	playSong(27)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetPos(objIndex, 9, 24)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		sleep(16/15)
		objMoveDiag(objIndex, 4)
		sleep(4/15)
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 19, 27)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 20, 27)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetPos(objIndex, 21, 27)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 22, 27)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetPos(objIndex, 20, 29)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetPos(objIndex, 23, 27)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetPos(objIndex, 19, 28)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 21, 28)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetPos(objIndex, 20, 28)
		sleep(1/15)
	end}
	sortObjects()
	dialog"Emergency!\nSir Banon…"
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(32/15)
		objSetDir(objIndex, 2)
		objAction(objIndex, 45, false)
	end}
	playSound(199)
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 5)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 5)
		objMove(objIndex, 0, 5)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 6)
		objMove(objIndex, 0, 5)
		objMove(objIndex, 3, 4)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 7)
		objMove(objIndex, 0, 6)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 0, 5)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(4/15)
		objMove(objIndex, 3, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 5)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(32/15)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 5)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(32/15)
		objMove(objIndex, 3, 5)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 5)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 3)
	end}
	dialog"S…South Figaro…"
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 5)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 3)
		sleep(6/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		sleep(2/15)
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	dialog"BANON: What's going on?\nWhat happened?"
	dialog"E…Empire…took Figaro…\nComing…this way…unnnh…"
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objAction(objIndex, 32, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	dialog"BANON: They've found us…\nWe haven't a moment to lose!"
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[EDGAR]: [LOCKE]![CLEAR][LOCKE]: I know…\n“Someone” has to sneak into South Figaro and slow the Empire down, right?[CLEAR][EDGAR]: This's right up your alley! Good luck!"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		sleep(2/15)
		objMove(objIndex, 1, 4)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[LOCKE]: [TERRA]…\nPlease wait for me…\nAnd…please…[CLEAR]…don't let a lecherous young king, who shall remain nameless, near you!\n[EDGAR]: [LOCKE]!!!"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objAction(objIndex, 13, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(8/15)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objAction(objIndex, 31, false)
		sleep(1/15)
		objAction(objIndex, 24, false)
		sleep(8/15)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(1/15)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objAction(objIndex, 33, false)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog"[SABIN]: Big brother…\nAren't you EVER going to grow up?"
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	dialog"BANON: What're we going to do?[CLEAR][EDGAR]: We'll escape down the Lete River, and make our way to Narshe. I want to see that Esper for myself…[CLEAR]BANON: Right. There's a raft by the back entrance.\nIt's a gamble, but we're fresh out of options…"
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objMove(objIndex, 2, 1)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[EDGAR]: You're in danger here. Come with us to Narshe.[CLEAR]You'll probably even gain some understanding of your own abilities…"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		sleep(6/15)
		objAction(objIndex, 34, false)
		sleep(3/15)
		objSetDir(objIndex, 3)
		sleep(6/15)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 0)
	end}
	dialog"BANON: We've no time to dilly-dally. Let's make for Narshe!"
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(16/15)
	end}
	objUnequipAll(1)
	HeadedToNarshe()
	mapFlagSet(24, true)	-- ReturnersHideout_BanonJoined
	setUserControl(true)
end

return map
