local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map108_ ----------------
-- Returner's Hideout: Entrance

local returnersHideoutEnv = require 'ff6.event.returners-hideout'
local MakeNPCs_1_4_5 = returnersHideoutEnv!.MakeNPCs_1_4_5
local HeadedToNarshe = returnersHideoutEnv!.HeadedToNarshe
local BanonsMeeting = returnersHideoutEnv!.BanonsMeeting

-- called from map.npc[0]
-- right after "Banon: I have a plan! Get everyone together"
local _0afba6=||do
	eventFlagSet(1043, false)
	eventFlagSet(1045, false)
	eventFlagSet(1046, false)
	eventFlagSet(1054, false)
	eventFlagSet(1055, false)
	eventFlagSet(1056, false)
	eventFlagSet(1057, false)
	eventFlagSet(1047, true)
	eventFlagSet(1048, true)
	eventFlagSet(1049, true)
	eventFlagSet(1050, true)
	eventFlagSet(1051, true)
	eventFlagSet(460, false)
	eventFlagSet(19, true)	-- ReturnersHideout_BanonsPlan
	fadeOutSong(32)
	fadeOut(8)
	waitForFade()
	sleep(1)
end

map.start=||do
	if eventFlagGet(438) then return end
	if not eventFlagGet(18)	-- ReturnersHideout_meetBanon2
	or eventFlagGet(606)
	then
		playSong(6)
	else
		playSong(5)
	end
end

map.npc[0]=||do
	dialog"BANON: Have you made a decision?[CLEAR]Will you become our last ray of hope?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			if eventFlagGet(23) then	-- ReturnersHideout_woundedReturner
				--_0afbc9
				if eventFlagGet(433) then
					objScript{objIndex=16, cb=|objIndex|do
						objAction(objIndex, 34, false)
						sleep(3/15)
						objSetDir(objIndex, 3)
						sleep(2/15)
						objAction(objIndex, 34, false)
						sleep(1/15)
						objSetDir(objIndex, 3)
					end}
					dialog"BANON: You will? Really!!"
					objScript{objIndex=0, block=true, cb=|objIndex|do
						sleep(6/15)
						objAction(objIndex, 34, true)
						sleep(2/15)
						objAction(objIndex, 32, false)
						sleep(4/15)
						objAction(objIndex, 34, false)
					end}
					dialog"[TERRA]: But… [PAUSE]\nI'm scared…"
					objScript{objIndex=16, cb=|objIndex|do
						objAction(objIndex, 15, false)
						sleep(1/15)
						objSetDir(objIndex, 3)
						sleep(1/15)
						objAction(objIndex, 34, false)
						sleep(1/15)
						objSetDir(objIndex, 3)
						sleep(1/15)
						objAction(objIndex, 34, false)
						sleep(1/15)
						objSetDir(objIndex, 3)
					end}
					dialog"BANON: If everyone works together we'll be successful.\nNever give up hope!"
					objScript{objIndex=0, block=true, cb=|objIndex|do
						sleep(16/15)
						objSetDir(objIndex, 2)
						sleep(2/15)
						objSetDir(objIndex, 1)
						sleep(4/15)
						objAction(objIndex, 34, true)
						sleep(3/15)
						objSetDir(objIndex, 1)
						sleep(8/15)
					end}
					objScript{objIndex=16, cb=|objIndex|do
						objSetDir(objIndex, 2)
						sleep(2/15)
						objAction(objIndex, 32, false)
						sleep(1/15)
						objSetDir(objIndex, 2)
					end}
					dialog"BANON: I have a plan!\nPlease get everyone together!"
					objScript{objIndex=0, block=true, cb=|objIndex|do
						objAction(objIndex, 34, true)
						sleep(2/15)
						objSetDir(objIndex, 1)
						sleep(10/15)
					end}
				end
				--_0afc2b
				if eventFlagGet(432) then
					objScript{objIndex=16, cb=|objIndex|do
						objAction(objIndex, 32, false)
						sleep(3/15)
						objSetDir(objIndex, 2)
						sleep(2/15)
						objAction(objIndex, 32, false)
						sleep(1/15)
						objSetDir(objIndex, 2)
					end}
					dialog"BANON: You will? Really!!"
					objScript{objIndex=0, block=true, cb=|objIndex|do
						sleep(6/15)
						objAction(objIndex, 33, false)
						sleep(2/15)
						objAction(objIndex, 34, false)
						sleep(4/15)
						objAction(objIndex, 32, false)
					end}
					dialog"[TERRA]: But… [PAUSE]\nI'm scared…"
					objScript{objIndex=16, cb=|objIndex|do
						objAction(objIndex, 22, false)
						sleep(1/15)
						objSetDir(objIndex, 2)
						sleep(1/15)
						objAction(objIndex, 32, false)
						sleep(1/15)
						objSetDir(objIndex, 2)
						sleep(1/15)
						objAction(objIndex, 32, false)
						sleep(1/15)
						objSetDir(objIndex, 2)
					end}
					dialog"BANON: If everyone works together we'll be successful.\nNever give up hope!"
					objScript{objIndex=0, block=true, cb=|objIndex|do
						sleep(16/15)
						objSetDir(objIndex, 3)
						sleep(2/15)
						objSetDir(objIndex, 0)
						sleep(4/15)
						objAction(objIndex, 33, false)
						sleep(3/15)
						objSetDir(objIndex, 0)
						sleep(8/15)
					end}
					objScript{objIndex=16, cb=|objIndex|do
						objSetDir(objIndex, 2)
						sleep(2/15)
						objAction(objIndex, 32, false)
						sleep(1/15)
						objSetDir(objIndex, 2)
					end}
					dialog"BANON: I have a plan!\nPlease get everyone together!"
					objScript{objIndex=0, block=true, cb=|objIndex|do
						objAction(objIndex, 33, false)
						sleep(2/15)
						objSetDir(objIndex, 0)
						sleep(10/15)
					end}
				end
				--_0afc8d
				_0afba6()
				eventFlagSet(606, true)
				BanonsMeeting()
				return
			end
			if eventFlagGet(432) then
				objScript{objIndex=16, cb=|objIndex|do
					objAction(objIndex, 32, false)
					sleep(2/15)
					objSetDir(objIndex, 2)
					sleep(1/15)
					objAction(objIndex, 32, false)
					sleep(2/15)
					objSetDir(objIndex, 2)
				end}
				dialog"BANON: You will? Really!!"
				objScript{objIndex=0, block=true, cb=|objIndex|do
					sleep(8/15)
					objSetDir(objIndex, 3)
					sleep(5/15)
					objAction(objIndex, 34, false)
				end}
				dialog"[TERRA]: But… [PAUSE]\nI'm scared…"
				objScript{objIndex=16, cb=|objIndex|do
					objSetDir(objIndex, 2)
				end}
				dialog"BANON: The person who possesses this relic need not fear harm."
				objScript{objIndex=16, block=true, cb=|objIndex|do
					objSetDir(objIndex, 0)
					sleep(4/15)
					objAction(objIndex, 33, false)
					sleep(8/15)
					objSetDir(objIndex, 0)
					sleep(4/15)
					objSetDir(objIndex, 2)
				end}
				dialog"BANON: Please, [TERRA]…\nI'd like you to take it with you."
				objScript{objIndex=0, block=true, cb=|objIndex|do
					objSetDir(objIndex, 0)
					sleep(2/15)
				end}
				dialog"[TERRA]: What is this??? [PAUSE]"
				giveItem(208)
				dialog"BANON: A lucky charm. Take it![CLEAR]\n[TAB 5]Received “Gauntlet”![END]"
				objScript{objIndex=0, block=true, cb=|objIndex|do
					sleep(8/15)
					objAction(objIndex, 33, false)
					sleep(2/15)
					objSetDir(objIndex, 0)
					sleep(6/15)
				end}
				objScript{objIndex=16, cb=|objIndex|do
					objSetDir(objIndex, 2)
					sleep(2/15)
					objAction(objIndex, 32, false)
					sleep(1/15)
					objSetDir(objIndex, 2)
				end}
				dialog"BANON: I have a plan!\nPlease get everyone together!"
				objScript{objIndex=0, block=true, cb=|objIndex|do
					objAction(objIndex, 33, false)
					sleep(2/15)
					objSetDir(objIndex, 0)
					sleep(10/15)
				end}
			end
			--_0afb31
			if eventFlagGet(433) then
				objScript{objIndex=16, cb=|objIndex|do
					objAction(objIndex, 34, false)
					sleep(2/15)
					objSetDir(objIndex, 3)
					sleep(1/15)
					objAction(objIndex, 34, false)
					sleep(2/15)
					objSetDir(objIndex, 3)
				end}
				dialog"BANON: You will? Really!!"
				objScript{objIndex=0, block=true, cb=|objIndex|do
					sleep(8/15)
					objSetDir(objIndex, 2)
					sleep(5/15)
					objAction(objIndex, 32, false)
				end}
				dialog"[TERRA]: But… [PAUSE]\nI'm scared…"
				objScript{objIndex=16, cb=|objIndex|do
					objSetDir(objIndex, 2)
				end}
				dialog"BANON: The person who possesses this relic need not fear harm."
				objScript{objIndex=16, block=true, cb=|objIndex|do
					objSetDir(objIndex, 0)
					sleep(4/15)
					objAction(objIndex, 33, false)
					sleep(8/15)
					objSetDir(objIndex, 0)
					sleep(4/15)
					objSetDir(objIndex, 3)
				end}
				dialog"BANON: Please, [TERRA]…\nI'd like you to take it with you."
				objScript{objIndex=0, block=true, cb=|objIndex|do
					objSetDir(objIndex, 1)
					sleep(2/15)
				end}
				dialog"[TERRA]: What is this??? [PAUSE]"
				giveItem(208)
				dialog"BANON: A lucky charm. Take it![CLEAR]\n[TAB 5]Received “Gauntlet”![END]"
				objScript{objIndex=0, block=true, cb=|objIndex|do
					sleep(8/15)
					objAction(objIndex, 34, true)
					sleep(2/15)
					objSetDir(objIndex, 1)
					sleep(6/15)
				end}
				objScript{objIndex=16, cb=|objIndex|do
					objSetDir(objIndex, 2)
					sleep(2/15)
					objAction(objIndex, 32, false)
					sleep(1/15)
					objSetDir(objIndex, 2)
				end}
				dialog"BANON: I have a plan!\nPlease get everyone together!"
				objScript{objIndex=0, block=true, cb=|objIndex|do
					objAction(objIndex, 34, true)
					sleep(2/15)
					objSetDir(objIndex, 1)
					sleep(10/15)
				end}
			end
			--_0afb99
			_0afba6()
			BanonsMeeting()
			eventFlagSet(23, true)	-- ReturnersHideout_woundedReturner
			eventFlagSet(606, true)
		end,
		||do

			if not eventFlagGet(20) then

				if eventFlagGet(433) then
					objScript{objIndex=0, block=true, cb=|objIndex|do
						objSetDir(objIndex, 2)
						sleep(4/15)
						objAction(objIndex, 35, false)
						sleep(2/15)
						objAction(objIndex, 35, true)
						sleep(2/15)
						objAction(objIndex, 35, false)
						sleep(2/15)
						objAction(objIndex, 35, true)
						sleep(2/15)
						objAction(objIndex, 32, false)
					end}
					objScript{objIndex=16, cb=|objIndex|do
						objAction(objIndex, 34, false)
					end}
				end
				--_0afcbb
				if eventFlagGet(432) then
					objScript{objIndex=0, block=true, cb=|objIndex|do
						objSetDir(objIndex, 2)
						sleep(4/15)
						objAction(objIndex, 35, false)
						sleep(2/15)
						objAction(objIndex, 35, true)
						sleep(2/15)
						objAction(objIndex, 35, false)
						sleep(2/15)
						objAction(objIndex, 35, true)
						sleep(2/15)
						objAction(objIndex, 32, false)
					end}
					objScript{objIndex=16, cb=|objIndex|do
						objAction(objIndex, 32, false)
					end}
				end
				--_0afcd8
				dialog"BANON: I see…"
				eventFlagSet(20, true)
				eventFlagSet(1043, false)
				setMap{mapIndex=109, zUpper=true, dir=0, pos={0x09, 0x1d}}
				objScript{objIndex=0, block=true, cb=|objIndex|do
					objMove(objIndex, 0, 1)
				end}

			else
				--_0afcea
				if not eventFlagGet(21) then
					if eventFlagGet(433) then
						objScript{objIndex=0, block=true, cb=|objIndex|do
							objSetDir(objIndex, 2)
							sleep(4/15)
							objAction(objIndex, 35, false)
							sleep(2/15)
							objAction(objIndex, 35, true)
							sleep(2/15)
							objAction(objIndex, 35, false)
							sleep(2/15)
							objAction(objIndex, 35, true)
							sleep(2/15)
							objAction(objIndex, 32, false)
						end}
						objScript{objIndex=16, cb=|objIndex|do
							objSetDir(objIndex, 2)
							sleep(2/15)
							objAction(objIndex, 32, false)
						end}
					end
					--_0afd10
					if eventFlagGet(432) then
						objScript{objIndex=0, block=true, cb=|objIndex|do
							objSetDir(objIndex, 2)
							sleep(4/15)
							objAction(objIndex, 35, false)
							sleep(2/15)
							objAction(objIndex, 35, true)
							sleep(2/15)
							objAction(objIndex, 35, false)
							sleep(2/15)
							objAction(objIndex, 35, true)
							sleep(2/15)
							objAction(objIndex, 32, false)
						end}
						objScript{objIndex=16, cb=|objIndex|do
							objSetDir(objIndex, 1)
							sleep(2/15)
							objAction(objIndex, 34, true)
						end}
					end
					--_0afd30
					dialog"BANON: I thought as much…"
					eventFlagSet(21, true)
					setMap{mapIndex=109, zUpper=true, dir=0, pos={0x09, 0x1d}}
					objScript{objIndex=0, block=true, cb=|objIndex|do
						objMove(objIndex, 0, 1)
					end}
					return
				end
				--_0afd40
				if eventFlagGet(433) then
					objScript{objIndex=0, block=true, cb=|objIndex|do
						objSetDir(objIndex, 2)
						sleep(4/15)
						objAction(objIndex, 35, false)
						sleep(2/15)
						objAction(objIndex, 35, true)
						sleep(2/15)
						objAction(objIndex, 35, false)
						sleep(2/15)
						objAction(objIndex, 35, true)
						sleep(2/15)
						objAction(objIndex, 32, false)
					end}
					objScript{objIndex=16, cb=|objIndex|do
						objSetDir(objIndex, 2)
						sleep(3/15)
						objSetDir(objIndex, 1)
						sleep(6/15)
						objAction(objIndex, 34, true)
					end}
				end
				--_0afd63
				if eventFlagGet(432) then
					objScript{objIndex=0, block=true, cb=|objIndex|do
						objSetDir(objIndex, 2)
						sleep(4/15)
						objAction(objIndex, 35, false)
						sleep(2/15)
						objAction(objIndex, 35, true)
						sleep(2/15)
						objAction(objIndex, 35, false)
						sleep(2/15)
						objAction(objIndex, 35, true)
						sleep(2/15)
						objAction(objIndex, 32, false)
					end}
					objScript{objIndex=16, cb=|objIndex|do
						objSetDir(objIndex, 1)
						sleep(3/15)
						objSetDir(objIndex, 0)
						sleep(6/15)
						objAction(objIndex, 33, false)
					end}
				end
				--_0afd86
				dialog"BANON: You're sure about this?"
				eventFlagSet(22, true)
				setMap{mapIndex=109, zUpper=true, dir=0, pos={0x09, 0x1d}}
				objScript{objIndex=0, block=true, cb=|objIndex|do
					objMove(objIndex, 0, 1)
				end}
				eventFlagSet(1057, false)
				eventFlagSet(606, true)
				--_0afdcb
				playSong(5)
				eventFlagSet(1175, false)
				objScript{objIndex=0, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 1)
					objMove(objIndex, 0, 3)
					sleep(16/15)
					objAction(objIndex, 33, false)
				end}
				dialog"[TERRA]: Hope…\nHow can anyone put their hope in me?"
				objScript{objIndex=0, block=true, cb=|objIndex|do
					objMove(objIndex, 0, 1)
					sleep(4/15)
					objMoveDiag(objIndex, 0)
					sleep(6/15)
					objMoveDiag(objIndex, 0)
				end}
				MakeNPCs_1_4_5()
				eventFlagSet(1048, true)
				eventFlagSet(1049, true)
				eventFlagSet(1050, true)
				createObj(21)
				createObj(22)
				createObj(23)
				sortObjects()
				objSetVisible(21, true)
				objSetVisible(22, true)
				objSetVisible(23, true)
				eventFlagSet(1046, false)
				objSetVisible(19, false)
				eventFlagSet(1045, false)
				objSetVisible(18, false)
				eventFlagSet(1047, true)
				createObj(20)
				setScreenLocked(true)
				objScript{objIndex=0, block=true, cb=|objIndex|do
					objMove(objIndex, 1, 1)
					sleep(8/15)
					objMove(objIndex, 1, 1)
					sleep(10/15)
					objMove(objIndex, 1, 1)
					sleep(12/15)
					objAction(objIndex, 34, true)
					sleep(12/15)
				end}
				fadeOutSong(255)
				eventFlagSet(460, false)
				setScreenLocked(true)
				eventFlagSet(1052, true)
				createObj(25)
				objSetVisible(20, true)
				sortObjects()
				playSound(44)
				objScript{objIndex=20, block=true, cb=|objIndex|do
					objSetPos(objIndex, 9, 29)
					objSetDir(objIndex, 2)
					objSetSpeed(objIndex, 3)
					objDisableAnimation(objIndex)
					objMove(objIndex, 0, 4)
					objSetDir(objIndex, 3)
					objMove(objIndex, 1, 1)
				end}
				dialog"BANON: What's going on?\nWhat happened?"
				playSong(27)
				objScript{objIndex=25, block=true, cb=|objIndex|do
					objSetPos(objIndex, 9, 29)
				end}
				objSetVisible(25, true)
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
				objScript{objIndex=5, cb=|objIndex|do
					objSetPos(objIndex, 23, 27)
				end}
				objScript{objIndex=24, cb=|objIndex|do
					objSetPos(objIndex, 19, 28)
				end}
				objScript{objIndex=4, block=true, cb=|objIndex|do
					objSetPos(objIndex, 20, 28)
					sleep(1/15)
				end}
				objScript{objIndex=48, cb=|objIndex|do
					objSetSpeed(objIndex, 3)
					objMove(objIndex, 0, 3)
				end}
				objScript{objIndex=25, cb=|objIndex|do
					objMove(objIndex, 0, 1)
					sleep(3/15)
					objMove(objIndex, 0, 3)
				end}
				objScript{objIndex=20, block=true, cb=|objIndex|do
					sleep(24/15)
					objSetDir(objIndex, 3)
					sleep(6/15)
					objSetDir(objIndex, 0)
					objEnableAnimation(objIndex)
					sleep(4/15)
				end}
				objScript{objIndex=0, cb=|objIndex|do
					sleep(7/15)
					objSetDir(objIndex, 3)
					sleep(2/15)
					objSetDir(objIndex, 0)
				end}
				objScript{objIndex=25, block=true, cb=|objIndex|do
					sleep(2/15)
					objMove(objIndex, 0, 1)
					sleep(1/15)
					objMoveDiag(objIndex, 0)
					sleep(3/15)
					objMove(objIndex, 0, 1)
					sleep(1/15)
					objMoveDiag(objIndex, 0)
				end}
				objScript{objIndex=25, block=true, cb=|objIndex|do
					sleep(2/15)
					objMove(objIndex, 0, 1)
				end}
				objScript{objIndex=0, cb=|objIndex|do
					objDisableAnimation(objIndex)
					objMove(objIndex, 2, 1)
					objEnableAnimation(objIndex)
				end}
				objScript{objIndex=25, cb=|objIndex|do
					objSetDir(objIndex, 1)
					objAction(objIndex, 45, false)
				end}
				objScript{objIndex=20, cb=|objIndex|do
					objMove(objIndex, 0, 5)
					objSetDir(objIndex, 1)
					objAction(objIndex, 34, true)
				end}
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
					objMove(objIndex, 3, 2)
					objSetDir(objIndex, 2)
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
				objScript{objIndex=24, cb=|objIndex|do
					objSetSpeed(objIndex, 3)
					sleep(4/15)
					objMove(objIndex, 3, 3)
					objMoveDiag(objIndex, 3)
					objMove(objIndex, 0, 5)
					objMoveDiag(objIndex, 3)
					objSetDir(objIndex, 3)
				end}
				objScript{objIndex=4, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 3)
					sleep(32/15)
					objMove(objIndex, 3, 4)
					objMoveDiag(objIndex, 3)
					objMove(objIndex, 0, 5)
					objMove(objIndex, 3, 2)
					objSetDir(objIndex, 0)
				end}
				objScript{objIndex=0, block=true, cb=|objIndex|do
					objMove(objIndex, 0, 1)
				end}
				dialog"BANON: Someone did a number on him…"
				dialog"S…South Figaro…"
				dialog("What? WHAT IS IT?", {async=true})
				dialog"E…Empire…took Figaro…\nComing…this way…unnnh…"
				objScript{objIndex=20, cb=|objIndex|do
					objSetDir(objIndex, 2)
					sleep(2/15)
					objAction(objIndex, 35, true)
				end}
				dialog"BANON: They've found us…\nWe haven't a moment to lose!"
				objScript{objIndex=4, cb=|objIndex|do
					objSetDir(objIndex, 3)
					sleep(1/15)
					objAction(objIndex, 34, false)
					sleep(1/15)
					objSetDir(objIndex, 3)
				end}
				objScript{objIndex=1, cb=|objIndex|do
					sleep(10/15)
					objAction(objIndex, 34, true)
					sleep(1/15)
					objSetDir(objIndex, 1)
				end}
				dialog"[EDGAR]: [LOCKE]![CLEAR][LOCKE]: I know…\n“Someone” has to sneak into South Figaro and slow the Empire down, right?[CLEAR][EDGAR]: This's right up your alley! Good luck!"
				objScript{objIndex=1, cb=|objIndex|do
					objMoveDiag(objIndex, 0)
					objMove(objIndex, 1, 2)
					objSetDir(objIndex, 2)
				end}
				objScript{objIndex=0, cb=|objIndex|do
					sleep(8/15)
					objSetDir(objIndex, 0)
				end}
				dialog"[LOCKE]: [TERRA]…\nPlease wait for me…\nAnd…please…[CLEAR]…don't let a lecherous young king, who shall remain nameless, near you!\n[EDGAR]: [LOCKE]!!!"
				objScript{objIndex=4, cb=|objIndex|do
					objSetSpeed(objIndex, 3)
					objMove(objIndex, 0, 1)
					objSetDir(objIndex, 1)
				end}
				objScript{objIndex=1, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 3)
					objSetDir(objIndex, 1)
					objMoveDiag(objIndex, 1)
					objMove(objIndex, 2, 4)
				end}
				objSetVisible(1, false)
				for i=1,3 do
					objScript{objIndex=4, block=true, cb=|objIndex|do
						objAction(objIndex, 31, false)
						sleep(1/15)
						objSetDir(objIndex, 2)
						sleep(1/15)
						objAction(objIndex, 31, false)
						sleep(1/15)
						objSetDir(objIndex, 2)
						sleep(1/15)
					end}
				end
				sleep(32/60)
				objScript{objIndex=5, cb=|objIndex|do
					objAction(objIndex, 33, false)
					sleep(1/15)
					objSetDir(objIndex, 0)
					sleep(1/15)
					objAction(objIndex, 33, false)
					sleep(1/15)
					objSetDir(objIndex, 0)
					sleep(1/15)
					objAction(objIndex, 33, false)
					sleep(1/15)
					objSetDir(objIndex, 0)
				end}
				dialog"[SABIN]: Big brother…\nAren't you EVER going to grow up?"
				sleep(16/60)
				objScript{objIndex=20, cb=|objIndex|do
					objSetDir(objIndex, 2)
					sleep(1/15)
					objAction(objIndex, 35, true)
					sleep(1/15)
					objSetDir(objIndex, 1)
				end}
				objScript{objIndex=4, cb=|objIndex|do
					sleep(8/15)
					objSetDir(objIndex, 3)
				end}
				dialog"BANON: What're we going to do?[CLEAR][EDGAR]: We'll escape down the Lete River, and make our way to Narshe. I want to see that Esper for myself…[CLEAR]BANON: Right. There's a raft by the back entrance.\nIt's a gamble, but we're fresh out of options…"
				objScript{objIndex=0, cb=|objIndex|do
					sleep(2/15)
					objSetDir(objIndex, 3)
				end}
				objScript{objIndex=4, block=true, cb=|objIndex|do
					objMove(objIndex, 2, 1)
					objSetDir(objIndex, 1)
					sleep(1/15)
					objAction(objIndex, 34, true)
					sleep(1/15)
					objSetDir(objIndex, 1)
				end}
				dialog"[EDGAR]: You're in danger here. Come with us to Narshe.[CLEAR]You'll probably even gain some understanding of your own abilities…"
				objScript{objIndex=0, block=true, cb=|objIndex|do
					sleep(2/15)
					objAction(objIndex, 34, false)
					sleep(16/15)
					objSetDir(objIndex, 3)
					sleep(6/15)
					objAction(objIndex, 34, false)
					sleep(2/15)
					objSetDir(objIndex, 3)
				end}
				sleep(24/60)
				objScript{objIndex=20, block=true, cb=|objIndex|do
					objAction(objIndex, 34, true)
					objSetDir(objIndex, 1)
					objAction(objIndex, 34, true)
					objSetDir(objIndex, 1)
				end}
				dialog"BANON: We've no time to dilly-dally. Let's make for Narshe!"
				objUnequipAll(1)
				if eventFlagGet(23) then	-- ReturnersHideout_woundedReturner
					--_0affe8
					HeadedToNarshe()
					eventFlagSet(24, true)	-- ReturnersHideout_BanonJoined
					setUserControl(true)
					return
				end
				objScript{objIndex=22, block=true, cb=|objIndex|do
					sleep(8/15)
					objSetSpeed(objIndex, 2)
					objMove(objIndex, 1, 4)
					objSetDir(objIndex, 2)
				end}
				objScript{objIndex=0, cb=|objIndex|do
					objSetDir(objIndex, 0)
				end}
				dialog"I understand your unease.\nBut even as we speak, innocent lives are being lost…[CLEAR]Please. We need your abilities.\nThis relic will keep you safe.[CLEAR]\n[TAB 5]Received “Genji Glove”![END]"
				giveItem(209)
				objScript{objIndex=0, block=true, cb=|objIndex|do
					sleep(2/15)
					objAction(objIndex, 33, false)
					sleep(2/15)
					objSetDir(objIndex, 0)
				end}
				sleep(1)
				HeadedToNarshe()
				eventFlagSet(23, true)	-- ReturnersHideout_woundedReturner
				eventFlagSet(24, true)	-- ReturnersHideout_BanonJoined
				setUserControl(true)
			end
		end
	)
end

return map
