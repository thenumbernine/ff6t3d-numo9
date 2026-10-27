local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map187_ ----------------
-- Nikeah: Docks

local commentEvents = require 'ff6.event.common'
local Return = commentEvents!.Return
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local ChooseAScenarioKupo = require 'ff6.event.story-3-fork'!.ChooseAScenarioKupo

-- here only
local _0a8cef=||do
	fadeOutSong(64)
	mapFlagSet(460, true)
	waitForSPC(3)
	playSong(58)
end

local _0a92ca=||do
	setMap{mapIndex=1, dir=0, pos={0x8e, 0x4c}}
	worldScript{cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		changeToShip()
		objMove(objIndex, 3, 7)
		objMove(objIndex, 3, 7)
		objMove(objIndex, 3, 7)
		objMove(objIndex, 3, 5)
		objMove(objIndex, 2, 7)
		objMove(objIndex, 2, 7)
	end}
	setMap{mapIndex=91, zUpper=true, dir=3, pos={0x0e, 0x0c}}
	setParentMap{mapIndex=1, dir=0, pos={113, 95}}
	if mapFlagGet(172) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	local _0a92f1=|objIndex|do
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 7)
		objSetVisible(objIndex, false)
	end
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		return _0a92f1(objIndex)
	end}
	sleep(1)
	local _0a92f9=|objIndex|do
		objMove(objIndex, 1, 2)
		return _0a92f1(objIndex)
	end
	objScript{objIndex=18, cb=_0a92f9}
	local _0a92ff=|objIndex|do
		objMove(objIndex, 0, 1)
		return _0a92f9(objIndex)
	end
	objScript{objIndex=19, cb=_0a92ff}
	local _0a9305=|objIndex|do
		objMove(objIndex, 0, 1)
		return _0a92ff(objIndex)
	end
	objScript{objIndex=20, cb=_0a9305}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		return _0a9305(objIndex)
	end}
	sleep(16/4)
	mapFlagSet(172, true)
	mapFlagSet(1022, false)
	mapFlagSet(887, false)
	mapFlagSet(888, false)
	mapFlagSet(894, true)
end

-- TODO docks.lua?
map.npc[0]=||do
	if mapFlagGet(164) then
		--_0a8cda
		if not mapFlagGet(172) then
			dialog"This ship belongs to the Crimson Robbers."
		else
			--_0a8ce4
			dialog"South Figaro-bound ferry.\n[PROMPT] (Still need to shop.)\n[PROMPT] (Hop aboard?)"
			return callForDialogResult(
				assert(Return),
				assert(_0a92ca)
			)
		end
	else
		dialog"South Figaro-bound ferry.\n[PROMPT] (Still need to shop.)\n[PROMPT] (Hop aboard?)"
		if not mapFlagGet(68) then
			--_0a8cd2
			return callForDialogResult(
				assert(Return),
				||do
					_0a8cef()
					setMap{mapIndex=0, dir=0, pos={0x79, 0x3d}}
					worldScript{cb=|objIndex|do
						objSetSpeed(objIndex, 1)
						changeToShip()
						objMove(objIndex, 1, 7)
					end}
					setMap{mapIndex=187, zUpper=true, dir=3, pos={0x0e, 0x10}, noFadeIn=true}
					SetPartyForCharFlag()
					partySetChars(2, 5, 255, 255)
					objScript{objIndex=2, cb=|objIndex|do
						objSetDir(objIndex, 3)
					end}
					objScript{objIndex=51, cb=|objIndex|do
						objSetPos(objIndex, 9, 17)
						objAction(objIndex, 9, false)
					end}
					objScript{objIndex=5, block=true, cb=|objIndex|do
						objSetPos(objIndex, 20, 18)
						objSetDir(objIndex, 2)
					end}
					setMapLayer{layer=1, x=7, y=9, w=15, h=3, data={30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30}, refresh=true}
					setMapLayer{layer=1, x=16, y=12, w=5, h=1, data={30, 30, 30, 30, 30}, refresh=true}
					setMapLayer{layer=1, x=16, y=13, w=2, h=2, data={71, 71, 55, 55}, refresh=true}
					setMapLayer{layer=1, x=16, y=19, w=2, h=1, data={135, 135}, refresh=true}
					setMapLayer{layer=1, x=7, y=20, w=15, h=3, data={30, 30, 148, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 14, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30}, refresh=true}
					setMapLayer{layer=2, x=9, y=10, w=5, h=3, data={244, 244, 244, 244, 244, 244, 244, 244, 244, 244, 244, 244, 244, 244, 244}, refresh=true}
					setMapLayer{layer=2, x=14, y=10, w=2, h=2, data={244, 244, 244, 244}, refresh=true}
					setMapLayer{layer=2, x=18, y=10, w=2, h=2, data={244, 244, 244, 244}, refresh=true}
					setMapLayer{layer=2, x=21, y=11, w=1, h=2, data={244, 244}, refresh=true}
					setMapLayer{layer=2, x=7, y=12, w=2, h=2, data={244, 244, 244, 244}, refresh=true}
					setMapLayer{layer=2, x=12, y=21, w=2, h=1, data={244, 244}, refresh=true}
					setMapLayer{layer=2, x=20, y=21, w=1, h=1, data={244}, refresh=true}
					setMapLayer{layer=2, x=7, y=22, w=7, h=1, data={244, 244, 244, 244, 244, 244, 244}, refresh=true}
					setMapLayer{layer=2, x=16, y=18, w=2, h=1, data={8, 9}, refresh=true}
					setMapLayer{layer=3, x=7, y=20, w=15, h=3, data={7, 7, 7, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7}, refresh=true}
					setMapLayer{layer=3, x=7, y=9, w=15, h=5, data={7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 132, 132, 132, 132, 132, 132, 132, 132, 132, 132, 132, 132}, refresh=true}
					fadeIn()
					waitForFade()
					dialog"[CYAN]: Narshe is just a stone's throw away!"
					objScript{objIndex=5, block=true, cb=|objIndex|do
						objSetSpeed(objIndex, 2)
						sleep(10/15)
						objAction(objIndex, 35, false)
						sleep(8/15)
						objMoveDiag(objIndex, 10)
						objMove(objIndex, 3, 2)
					end}
					dialog"[SABIN]: I hope the others arrived safely!"
					sleep(1/2)
					objScript{objIndex=2, block=true, cb=|objIndex|do
						objAction(objIndex, 35, true)
					end}
					sleep(3/4)
					dialog"[CYAN]: I'm sure they did."
					sleep(1/4)
					setCharSwitchFlags(0xde)
					charSwitch{
						{11, ||do
							objScript{objIndex=11, block=true, cb=|objIndex|do
								objSetSpeed(objIndex, 2)
								objAction(objIndex, 9, true)
								sleep(6/15)
								objJump(objIndex)
								objMove(objIndex, 1, 1)
								objAction(objIndex, 9, true)
							end}
							dialog"[GAU]: Me hope so, too…"
						end},
					}
					sleep(1)
					fadeOut(8)
					mapFlagSet(68, true)
					mapFlagSet(460, false)
					mapFlagSet(810, false)
					return ChooseAScenarioKupo()
				end
			)
		else
			return callForDialogResult(
				assert(Return),
				||do
					_0a8cef()
					setMap{mapIndex=0, dir=0, pos={0x79, 0x3d}}
					worldScript{cb=|objIndex|do
						objSetSpeed(objIndex, 2)
						changeToShip()
						objMove(objIndex, 2, 7)
						objMove(objIndex, 2, 7)
						objMove(objIndex, 2, 7)
						objMove(objIndex, 2, 7)
						objMove(objIndex, 2, 7)
						objMove(objIndex, 2, 7)
						objMove(objIndex, 2, 7)
						objMove(objIndex, 2, 7)
						objMove(objIndex, 2, 1)
						objMove(objIndex, 3, 7)
						objMove(objIndex, 3, 7)
						objMove(objIndex, 3, 7)
						objMove(objIndex, 3, 7)
						objMove(objIndex, 3, 2)
						objMove(objIndex, 0, 7)
						objMove(objIndex, 0, 3)
					end}
					setMap{mapIndex=91, zUpper=true, dir=3, pos={0x0c, 0x0b}, useStartEvent=true}
					mapFlagSet(460, false)
					setParentMap{mapIndex=0, dir=0, pos={84, 112}}
				end
			)
		end
	end
end

local map91_npc2 = require 'ff6.event.91'.npc![2]
map.npc[1] = map91_npc2
map.npc[2] = map91_npc2
map.npc[3] = map91_npc2
map.npc[4] = map91_npc2

map.touch[0]=||do
	if mapFlagGet(172) or not mapFlagGet(888) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		sleep(4/15)
		objAction(objIndex, 9, false)
		sleep(6/15)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 9, true)
		objEnableAnimation(objIndex)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	dialog"GERAD: Oh, yeah, you know how to get into Figaro Castle, don't you?![CLEAR]HENCHMAN: G'ho ho, do we ever!"
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objAction(objIndex, 22, false)
		sleep(2/15)
		objAction(objIndex, 24, false)
	end}
	dialog"GERAD: Yeah, You lead the way since it's buried."
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 8)
	end}
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 2, 4)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 9, false)
	end}
	sleep(2)
	mapFlagSet(1022, true)
	return _0a92ca()
end

map.start=||do
	if mapFlagGet(164) then
		playSong(29)
	else
		playSong(42)
	end
end

return map
