local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map238_ ----------------
-- Opera House: Backstage (During Opera)

local commonEvents = require 'ff6.event.common'
local _0ac807 = commonEvents!._0ac807
local MoveToFaceLeftAtNPC = commonEvents!.MoveToFaceLeftAtNPC
local Return = commonEvents!.Return

local operaHouseEvents = require 'ff6.event.opera-house'
local _0abdba = operaHouseEvents!._0abdba

-- only called from map.start
local _0aba44=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
	end}
	MoveToFaceLeftAtNPC()
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	for i=1,3 do _0ac807() end
	sleep(1/4)
	if eventFlagGet(275) then
		--_0abacf
		dialog"[LOCKE]: Don't make any more mistakes!"
		objScript{objIndex=1, cb=|objIndex|do
			objMove(objIndex, 2, 3)
			sleep(6/15)
			objAction(objIndex, 35, false)
		end}
		sleep(1/4)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
		objWaitFor(1)
		sleep(1/2)
	else
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 34, false)
			sleep(8/15)
			objSetDir(objIndex, 3)
			sleep(8/15)
			objSetDir(objIndex, 2)
		end}
		for i=1,15 do
			changeSpritePalette{func=4, color=3, intensity=3, 22, 22}
		end
		sleep(2)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		dialog"[LOCKE]: Aye yai yai!\nIzzat…you!?"
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 1)
		end}
		sleep(3/4)
		dialog"[CELES]: [LOCKE].\nWhy did you help me escape back there?[CLEAR][LOCKE]: I…once abandoned someone when she needed me."
		sleep(1)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		sleep(1)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 3)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			objSetSpeed(objIndex, 2)
		end}
		if eventFlagGet(79) then	-- Kohlingen_CrazyManFlashbackDone
			dialog"[CELES]: Somewhere inside you were saving…her, weren't you…?"
		end
		--_0aba96
		sleep(12/4)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		dialog"[LOCKE]: That ribbon suits you."
		sleep(1)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		sleep(3/4)
		dialog("[CELES]: On with the show!\nThis is a big scene in which Maria senses that something's happened to Draco!", {bottomOfScreen=true})
	end

	--_0abaa8
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 11)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	charSetParty(6, 1)
	sortObjects()
	charSetParty(1, 6)
	sortObjects()
	partySetMap(6, 238)

	-- only called from map.start
	local _0abaca=||do
		dialog"[LOCKE]: You'd better check the score one last time."
		setUserControl(true)
	end
	objSetScript(1, _0abaca)
	setScreenLocked(false)
	eventFlagSet(86, true)
	eventFlagSet(449, true)
	eventFlagSet(450, true)
	return _0abaca()
end

-- only called by map.touch[1]
local _0abd97=||do
	spcInterrupt(0x7f1084)
	spcInterrupt(0x7f1085)
	sleep(2)
	fadeOutSong(0)
	spcInterrupt(0x000084)
	spcInterrupt(0x000085)
	sleep(2)
	playSound(200)
	sleep(1)
end

-- only called by map.touch[1]
local _0abdaf=||do
	sleep(10/4)
	_0abd97()
	dialog"Something's wrong…eh?\n[PAUSE]Oops…sorry!"
	fadeOut()
	waitForFade()
	return _0abdba()
end

timerAddrs[0x0abd21 ]=||do
	stopTimer(0)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	_0abd97()
	dialog"Uhnn…not in time…\nWe messed up."
	fadeOut()
	waitForFade()
	_0abdba()
end

map.npc[2] = require 'ff6.event.232'.npc![1]

map.touch[0]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	dialog"Read the score?\n[PROMPT] (Yes)\n[PROMPT] (No)"
	return callForDialogResult(
		||do
			dialog"Scene 1[CLEAR]Oh my hero, so far away now. Will I ever see your smile?\nLove goes away, like night into day. It's just a fading dream…[CLEAR]I'm the darkness, you're the stars. Our love is brighter than the sun. For eternity, for me there can be,[CLEAR]only you, my chosen one.\nMust I forget you? Our solemn promise? Will autumn take the place of spring?[CLEAR]What shall I do? I'm lost without you. Speak to me once more![CLEAR]…here you pick up the flowers.\nClimb the stairs to the balcony high atop the castle. Raise the flowers to the stars.[CLEAR](Hurry! You have just moments before Scene 2 starts!\n[TAB 7]The Impresario)[CLEAR]Scene 2\n…………………………[END]"
		end,
		assert(Return)
	)
end

map.touch[1]=||do
	if not eventFlagGet(86) or eventFlagGet(87) then return end
	fadeOutSong(16)
	fadeOut()
	sleep(16/4)
	playSong(39)
	setMap{mapIndex=236, zUpper=true, dir=2, pos={0x0d, 0x1a}, noFadeIn=true, async=true}
	for i=1,10 do
		changeBackgroundPalette{func=4, color=6, intensity=3}
	end
	fadeIn(8)
	sleep(16/4)
	dialog("The forces of the West fell,\nand Maria's castle was taken. [SLEEP 16][KEYPRESS][CLEAR]Prince Ralse, of the East, took her hand by force.\nBut she never stopped yearning for Draco… [SLEEP 16][KEYPRESS][END]Th", {hideBG=true})
	sleep(16/4)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		sleep(48/15)
		objMove(objIndex, 2, 1)
	end}
	dialog("The next line is…?\n   [PROMPT](Oh my hero…)\n   [PROMPT](Alas, Draco…)[KEYPRESS 17][KEYPRESS][END]", {hideBG=true})
	syncSPC(1)
	return callForDialogResult(
		||do
			dialog("♬ Oh [SLEEP 3]my [SLEEP 4]hero, [SLEEP 9]\n   so far away now. [SLEEP 12][KEYPRESS]\n   Will I ever [SLEEP 10]see your smile? [SLEEP 16][KEYPRESS][CLEAR]♬ Love goes away, [SLEEP 13]\n   like night into day. [SLEEP 12][KEYPRESS][CLEAR]♬ It's just a fading dream… ♬ [SLEEP 8][KEYPRESS]\n   [PROMPT](I wish I…)\n   [PROMPT](I'm the darkness) [KEYPRESS 14][KEYPRESS][END]♬ Alas, Drac", {async=true,hideBG=true})
			for i=1,3 do
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 55, false)
				end}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 54, false)
				end}
				sleep(37/60)
			end--for
			sleep(15/60)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(78/60)
			for i=1,3 do
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 55, false)
				end}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 54, false)
				end}
				sleep(27/60)
			end--for
			sleep(16/60)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(92/60)
			for i=1,3 do
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 55, false)
				end}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 54, false)
				end}
				sleep(16/60)
			end--for
			sleep(54/60)
			for i=1,2 do
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 55, false)
				end}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 54, false)
				end}
				sleep(24/60)
			end--for
			sleep(25/60)
			for i=1,2 do
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 55, false)
				end}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 54, false)
				end}
				sleep(34/60)
			end--for
			sleep(144/60)
			for i=1,2 do
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 55, false)
				end}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 54, false)
				end}
				sleep(16/60)
			end--for
			sleep(34/60)
			for i=1,3 do
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 55, false)
				end}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 54, false)
				end}
				sleep(16/60)
			end--for
			sleep(56/60)
			for i=1,2 do
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 55, false)
				end}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 54, false)
				end}
				sleep(16/60)
			end--for
			sleep(34/60)
			for i=1,3 do
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 55, false)
				end}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 54, false)
				end}
				sleep(16/60)
			end--for
			sleep(64/60)
			for i=1,2 do
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 55, false)
				end}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 54, false)
				end}
				sleep(13/60)
			end--for
			sleep(88/60)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(48/60)
			for i=1,3 do
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 55, false)
				end}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objAction(objIndex, 54, false)
				end}
				sleep(13/60)
			end--for
			sleep(82/60)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(86/60)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			sleep(32/60)
			syncSPC(2)
			return callForDialogResult(
				||do
					dialog("♬ I wish I…uh? [SLEEP 16][KEYPRESS][END]", {async=true,hideBG=true})
					_0abdaf()
				end,
				||do
					dialog("♬ I'm the darkness, [SLEEP 14]\n   you're the stars. [SLEEP 11][KEYPRESS]\n   Our love [SLEEP 8]is brighter than\n   the sun. [SLEEP 17][KEYPRESS][CLEAR]♬ For eternity, [SLEEP 10]\n   for me there can be, [SLEEP 12][KEYPRESS][CLEAR]♬ only you, my chosen one. ♬ [SLEEP 8][KEYPRESS]\n   [PROMPT](Must I…)\n   [PROMPT](Prince Ralse.)[KEYPRESS 10][KEYPRESS][END]♬ I wish", {async=true,hideBG=true})
					objScript{objIndex=6, block=true, cb=|objIndex|do
						objSetSpeed(objIndex, 0)
						objMove(objIndex, 3, 1)
						sleep(32/15)
						objMove(objIndex, 3, 1)
						sleep(48/15)
						objMove(objIndex, 2, 1)
					end}
					sleep(8/60)
					for i=1,2 do
						objScript{objIndex=49, block=true, cb=|objIndex|do
							objAction(objIndex, 55, false)
						end}
						objScript{objIndex=49, block=true, cb=|objIndex|do
							objAction(objIndex, 54, false)
						end}
						sleep(24/60)
					end--for
					sleep(25/60)
					for i=1,2 do
						objScript{objIndex=49, block=true, cb=|objIndex|do
							objAction(objIndex, 55, false)
						end}
						objScript{objIndex=49, block=true, cb=|objIndex|do
							objAction(objIndex, 54, false)
						end}
						sleep(34/60)
					end--for
					sleep(144/60)
					objScript{objIndex=6, block=true, cb=|objIndex|do
						objMove(objIndex, 0, 1)
						objMove(objIndex, 3, 2)
						sleep(32/15)
						objMove(objIndex, 0, 2)
						objMove(objIndex, 3, 3)
						sleep(1/15)
						objSetDir(objIndex, 2)
					end}
					syncSPC(3)
					return callForDialogResult(
						||do
							dialog("♬ Must I forget you? [SLEEP 10]\n   Our solemn promise? [SLEEP 11][KEYPRESS]\n   Will autumn [SLEEP 9]take the place\n   of spring? [SLEEP 16][KEYPRESS][CLEAR]♬ What shall I do? [SLEEP 10]\n   I'm lost without you. [SLEEP 12][KEYPRESS]\n   Speak [SLEEP 6]to me [SLEEP 3]once more! ♬ [SLEEP 16][KEYPRESS][END]♬ Prince R", {async=true,hideBG=true})
							for i=1,3 do
								objScript{objIndex=49, block=true, cb=|objIndex|do
									objAction(objIndex, 55, false)
								end}
								objScript{objIndex=49, block=true, cb=|objIndex|do
									objAction(objIndex, 54, false)
								end}
								sleep(14/60)
							end--for
							sleep(17/60)
							objScript{objIndex=49, block=true, cb=|objIndex|do
								objAction(objIndex, 55, false)
							end}
							objScript{objIndex=49, block=true, cb=|objIndex|do
								objAction(objIndex, 54, false)
							end}
							sleep(88/60)
							for i=1,3 do
								objScript{objIndex=49, block=true, cb=|objIndex|do
									objAction(objIndex, 55, false)
								end}
								objScript{objIndex=49, block=true, cb=|objIndex|do
									objAction(objIndex, 54, false)
								end}
								sleep(15/60)
							end--for
							sleep(23/60)
							objScript{objIndex=49, block=true, cb=|objIndex|do
								objAction(objIndex, 55, false)
							end}
							objScript{objIndex=49, block=true, cb=|objIndex|do
								objAction(objIndex, 54, false)
							end}
							sleep(96/60)
							for i=1,3 do
								objScript{objIndex=49, block=true, cb=|objIndex|do
									objAction(objIndex, 55, false)
								end}
								objScript{objIndex=49, block=true, cb=|objIndex|do
									objAction(objIndex, 54, false)
								end}
								sleep(16/60)
							end--for
							sleep(54/60)
							for i=1,2 do
								objScript{objIndex=49, block=true, cb=|objIndex|do
									objAction(objIndex, 55, false)
								end}
								objScript{objIndex=49, block=true, cb=|objIndex|do
									objAction(objIndex, 54, false)
								end}
								sleep(24/60)
							end--for
							sleep(25/60)
							for i=1,2 do
								objScript{objIndex=49, block=true, cb=|objIndex|do
									objAction(objIndex, 55, false)
								end}
								objScript{objIndex=49, block=true, cb=|objIndex|do
									objAction(objIndex, 54, false)
								end}
								sleep(34/60)
							end--for
							sleep(144/60)
							objScript{objIndex=6, block=true, cb=|objIndex|do
								objMove(objIndex, 3, 2)
								sleep(16/15)
								objMove(objIndex, 0, 1)
								sleep(48/15)
								objSetDir(objIndex, 1)
								sleep(84/15)
							end}
							setScreenLocked(true)
							objScript{objIndex=48, cb=|objIndex|do
								objSetSpeed(objIndex, 1)
								objMove(objIndex, 0, 4)
							end}
							objScript{objIndex=6, cb=|objIndex|do
								sleep(2/15)
								objMove(objIndex, 0, 2)
								objSetPos(objIndex, 5, 20)
								objMove(objIndex, 2, 1)
								objSetSpeed(objIndex, 2)
							end}
							sleep(16/4)
							setScreenLocked(false)
							objScript{objIndex=19, cb=|objIndex|do
								objMove(objIndex, 2, 5)
								objSetDir(objIndex, 3)
							end}
							sleep(6/4)
							for i=1,31 do
								changeSpritePalette{func=1, color=7, intensity=3, 64, 79}
							end--for
							for i=1,31 do
								changeSpritePalette{func=3, color=7, intensity=3, 64, 79}
							end--for
							for i=1,31 do
								changeSpritePalette{func=1, color=7, intensity=3, 64, 79}
							end--for
							for i=1,31 do
								changeSpritePalette{func=3, color=7, intensity=3, 64, 79}
							end--for
							objSetSolid(6, false)
							objSetSolid(19, false)
							startTimer{duration=2336, timerIndex=0, endsBattle=true, cb=0x0abd21}
						end,
						||do
							dialog("♬ Prince Ralse…yeah, so?\n   I hate him! [PAUSE]Everyone does. [SLEEP 16][KEYPRESS][END]", {async=true,hideBG=true})
							_0abdaf()
						end
					)
				end
			)
		end,
		||do
			dialog("♬ Alas, Draco!\n   You're outta here! [SLEEP 16][KEYPRESS][END]", {async=true,hideBG=true})
			_0abdaf()
		end
	)
end

map.npc[0]=||do
	dialog"I owe you one, so I'm gonna jam up your opera!\n[TAB 21]Ultros[END]"
	objSetVisible(16, false)
	dialog"[LOCKE]: Uh oh…\nBetter tell the Impresario!"
	eventFlagSet(837, false)
	eventFlagSet(88, true)
end

map.start=||do
	spcInterrupt(0x601081)
	if not eventFlagGet(85) or eventFlagGet(86) then return end
	objSetScript(6, _0aba44)
	objSetVisible(6, true)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 99, 19)
		objSetDir(objIndex, 0)
	end}
end

return map
