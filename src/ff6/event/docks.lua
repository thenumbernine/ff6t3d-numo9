-- docks (south figaro, nikeah, albrook)

local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}

local commonEvents = require 'ff6.event.common'
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return

local ChooseAScenarioKupo = require 'ff6.event.story-3-fork'!.ChooseAScenarioKupo

-- but this is south figaro & nikeah
M.GetAway = ||do
	dialog"What're ya doin'?\nGet away!"
end

-- south figaro start map47 & map91
M.DocksStart = ||do
	changeMapPalette(14, 17)
end

-- I could put this in ff6.event.south-figaro ...
M.NikeahBound = ||do
	if not eventFlagGet(164) then
		dialog"The ship isn't going anywhere."
		return
	end

	--_0a77e1
	dialog"Nikeah-bound ferry.\n[PROMPT] (Still need to shop.)\n[PROMPT] (Hop aboard?)"
	return callForDialogResult(
		assert(Return),
		||do
			setMap{mapIndex=1, dir=0, pos={0x71, 0x5b}}
			worldScript{cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				changeToShip()
				objMove(objIndex, 0, 7)
				objMove(objIndex, 0, 6)
				objMove(objIndex, 1, 7)
				objMove(objIndex, 1, 7)
				objMove(objIndex, 1, 7)
				objMove(objIndex, 1, 4)
				setMap{mapIndex=187, zUpper=true, dir=3, pos={0x10, 0x10}}
			end}
			setParentMap{mapIndex=1, dir=0, pos={147, 76}}
		end
	)
end

-- here only
local _0a8cef=||do
	fadeOutSong(64)
	eventFlagSet(460, true)
	waitForSPC(3)
	playSong(58)
end

M._0a92ca=||do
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
	if eventFlagGet(172) then return end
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
	eventFlagSet(172, true)
	eventFlagSet(1022, false)
	eventFlagSet(887, false)
	eventFlagSet(888, false)
	eventFlagSet(894, true)
end

M.SouthFigaroBound = ||do
	if eventFlagGet(164) then
		--_0a8cda
		if not eventFlagGet(172) then
			dialog"This ship belongs to the Crimson Robbers."
		else
			--_0a8ce4
			dialog"South Figaro-bound ferry.\n[PROMPT] (Still need to shop.)\n[PROMPT] (Hop aboard?)"
			return callForDialogResult(
				assert(Return),
				assert(M._0a92ca)
			)
		end
	else
		dialog"South Figaro-bound ferry.\n[PROMPT] (Still need to shop.)\n[PROMPT] (Hop aboard?)"
		if not eventFlagGet(68) then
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
					eventFlagSet(68, true)
					eventFlagSet(460, false)
					eventFlagSet(810, false)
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
					eventFlagSet(460, false)
					setParentMap{mapIndex=0, dir=0, pos={84, 112}}
				end
			)
		end
	end
end

return M
