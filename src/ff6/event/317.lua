local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map317_ ----------------
-- Cyan's Dream: 3 Stooges

local commonEvents = require 'ff6.event.common'
local _0b6a09 = commonEvents!._0b6a09
local PostBattle = commonEvents!.PostBattle
local MoveToFaceLeftAtNPC = commonEvents!.MoveToFaceLeftAtNPC
local CountParty = commonEvents!.CountParty

map.touch[8] = commonEvents!.SavePoint

-- 317 only
local _0b8b9d=||do
	dialog"Back off!\nI'm not gonna mess with ya unless my brothers are here!\nSee ya!"
	playSound(69)
	flashScreenColor(128)
	sleep(1/2)
	playSound(69)
	flashScreenColor(128)
end

-- 317 only
local _0b9a8d=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
end

map.start=||do
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=36, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=37, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=38, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=39, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=40, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=41, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
end

map.npc[0]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(16, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(16, true)
	objSetVisible(16, false)
	deleteObj(16)
	eventFlagSet(1316, false)
	createObj(0)
	charSetParty(0, 1)
end
map.npc[1]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(17, false)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(17, true)
	objSetVisible(17, false)
	deleteObj(17)
	eventFlagSet(1317, false)
	createObj(1)
	charSetParty(1, 1)
end
map.npc[2]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(18, false)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(18, true)
	objSetVisible(18, false)
	deleteObj(18)
	eventFlagSet(1318, false)
	createObj(3)
	charSetParty(3, 1)
end
map.npc[3]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(19, false)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(19, true)
	objSetVisible(19, false)
	deleteObj(19)
	eventFlagSet(1319, false)
	createObj(4)
	charSetParty(4, 1)
end
map.npc[4]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(20, false)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(20, true)
	objSetVisible(20, false)
	deleteObj(20)
	eventFlagSet(1320, false)
	createObj(5)
	charSetParty(5, 1)
end
map.npc[5]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(21, false)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(21, true)
	objSetVisible(21, false)
	deleteObj(21)
	eventFlagSet(1321, false)
	createObj(6)
	charSetParty(6, 1)
end
map.npc[6]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(22, false)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(22, true)
	objSetVisible(22, false)
	deleteObj(22)
	eventFlagSet(1322, false)
	createObj(7)
	charSetParty(7, 1)
end
map.npc[7]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(23, false)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(23, true)
	objSetVisible(23, false)
	deleteObj(23)
	eventFlagSet(1323, false)
	createObj(8)
	charSetParty(8, 1)
end
map.npc[8]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(24, false)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(24, true)
	objSetVisible(24, false)
	deleteObj(24)
	eventFlagSet(1324, false)
	createObj(9)
	charSetParty(9, 1)
end
map.npc[9]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=25, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=25, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(25, false)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(25, true)
	objSetVisible(25, false)
	deleteObj(25)
	eventFlagSet(1325, false)
	createObj(10)
	charSetParty(10, 1)
end
map.npc[10]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(26, false)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(26, true)
	objSetVisible(26, false)
	deleteObj(26)
	eventFlagSet(1326, false)
	createObj(11)
	charSetParty(11, 1)
end
map.npc[11]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=27, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=27, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(27, false)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(27, true)
	objSetVisible(27, false)
	deleteObj(27)
	eventFlagSet(1327, false)
	createObj(12)
	charSetParty(12, 1)
end
map.npc[12]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(28, false)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(28, true)
	objSetVisible(28, false)
	deleteObj(28)
	eventFlagSet(1328, false)
	createObj(13)
	charSetParty(13, 1)
end
map.npc[13]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=29, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=29, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(29, false)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(29, true)
	objSetVisible(29, false)
	deleteObj(29)
	eventFlagSet(1329, false)
	createObj(0)
	charSetParty(0, 1)
end
map.npc[14]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=30, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=30, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(30, false)
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(30, true)
	objSetVisible(30, false)
	deleteObj(30)
	eventFlagSet(1330, false)
	createObj(1)
	charSetParty(1, 1)
end
map.npc[15]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=31, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=31, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(31, false)
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(31, true)
	objSetVisible(31, false)
	deleteObj(31)
	eventFlagSet(1331, false)
	createObj(3)
	charSetParty(3, 1)
end
map.npc[16]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=32, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=32, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(32, false)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(32, true)
	objSetVisible(32, false)
	deleteObj(32)
	eventFlagSet(1332, false)
	createObj(4)
	charSetParty(4, 1)
end
map.npc[17]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(33, false)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(33, true)
	objSetVisible(33, false)
	deleteObj(33)
	eventFlagSet(1333, false)
	createObj(5)
	charSetParty(5, 1)
end
map.npc[18]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=34, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=34, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=34, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=34, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(34, false)
	objScript{objIndex=34, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(34, true)
	objSetVisible(34, false)
	deleteObj(34)
	eventFlagSet(1334, false)
	createObj(6)
	charSetParty(6, 1)
end
map.npc[19]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=35, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=35, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=35, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=35, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(35, false)
	objScript{objIndex=35, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(35, true)
	objSetVisible(35, false)
	deleteObj(35)
	eventFlagSet(1335, false)
	createObj(7)
	charSetParty(7, 1)
end
map.npc[20]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=36, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=36, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(36, false)
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(36, true)
	objSetVisible(36, false)
	deleteObj(36)
	eventFlagSet(1336, false)
	createObj(8)
	charSetParty(8, 1)
end
map.npc[21]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=37, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=37, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(37, false)
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(37, true)
	objSetVisible(37, false)
	deleteObj(37)
	eventFlagSet(1337, false)
	createObj(9)
	charSetParty(9, 1)
end
map.npc[22]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=38, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=38, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(38, false)
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(38, true)
	objSetVisible(38, false)
	deleteObj(38)
	eventFlagSet(1338, false)
	createObj(10)
	charSetParty(10, 1)
end
map.npc[23]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(39, false)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(39, true)
	objSetVisible(39, false)
	deleteObj(39)
	eventFlagSet(1339, false)
	createObj(11)
	charSetParty(11, 1)
end
map.npc[24]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=40, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=40, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=40, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=40, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(40, false)
	objScript{objIndex=40, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(40, true)
	objSetVisible(40, false)
	deleteObj(40)
	eventFlagSet(1340, false)
	createObj(12)
	charSetParty(12, 1)
end
map.npc[25]=||do
	MoveToFaceLeftAtNPC()	-- common
	sleep(1/2)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=41, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=41, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetSolid(41, false)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(41, true)
	objSetVisible(41, false)
	deleteObj(41)
	eventFlagSet(1341, false)
	createObj(13)
	charSetParty(13, 1)
end
map.touch[0]=map.touch[1]:=||do
	if eventFlagGet(395) then return end
	objScript{objIndex=44, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objJump(objIndex)
			sleep(3/15)
		until false
	end}
	_0b8b9d()
	objSetVisible(44, false)
	eventFlagSet(1342, false)
	eventFlagSet(395, true)
end
map.touch[2]=map.touch[3]:=||do
	if eventFlagGet(393) then return end
	objScript{objIndex=43, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objJump(objIndex)
			sleep(3/15)
		until false
	end}
	_0b8b9d()
	objSetVisible(43, false)
	eventFlagSet(1343, false)
	eventFlagSet(393, true)
end

map.touch[4]=map.touch[5]:=map.touch[6]:=||do
	CountParty()	-- common
	if eventFlagGet(418) and eventFlagGet(395) and eventFlagGet(393) then return end
	flashScreenColor(96)
	sleep(1/4)
	flashScreenColor(96)
	sleep(1/4)
	if eventFlagGet(432) then
		return _0b9a8d()
	elseif eventFlagGet(433) then
		--_0b9a98
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 11, false)
			objSetSpeed(objIndex, 2)
			objDisableAnimation(objIndex)
			objJump(objIndex)
			objMove(objIndex, 3, 1)
			objEnableAnimation(objIndex)
			objSetDir(objIndex, 1)
		end}
	elseif eventFlagGet(435) then
		--_0b9aa3
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 11, false)
			objSetSpeed(objIndex, 2)
			objDisableAnimation(objIndex)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			objEnableAnimation(objIndex)
			objSetDir(objIndex, 3)
		end}
	end
end
map.touch[7]=||do
	if eventFlagGet(377) then
		--_0b8c59
		pixelateScreen(5)
		fadeOut(5)
		waitForFade()
		eventFlagSet(1303, true)
		eventFlagSet(401, true)
		setMap{mapIndex=143, dir=2, pos={0x6b, 0x08}, noFadeIn=true, useStartEvent=true, async=true}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		sleep(2)
		pixelateScreen(8)
		fadeIn(4)
		waitForFade()
		_0b6a09()	-- common
		return
	end
	flashScreenColor(32)
	sleep(1/4)
	flashScreenColor(32)
	sleep(1/4)
	for i=1,3 do _0b9a8d() end
	eventFlagSet(1342, true)
	eventFlagSet(1343, true)
	eventFlagSet(1344, true)
	createObj(42)
	createObj(43)
	createObj(44)
	sleep(3/4)
	objScript{objIndex=43, cb=|objIndex|do
		objSetPos(objIndex, 46, 56)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=44, block=true, cb=|objIndex|do
		objSetPos(objIndex, 46, 56)
		objSetDir(objIndex, 2)
	end}
	playSound(85)
	objSetVisible(42, true)
	objSetSolid(42, false)
	objScript{objIndex=42, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objSetVisible(43, true)
	objSetVisible(44, true)
	playSound(85)
	objScript{objIndex=43, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=44, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	dialog("We're the 3 Dream Stooges!", {bottomOfScreen=true})
	playSound(85)
	objScript{objIndex=42, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=43, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=44, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	dialog("Good, everyone's here!\nLet's rumble!", {bottomOfScreen=true})
	eventBattle{eventBattleOptionsIndex=90, background=63}
	PostBattle()
	eventFlagSet(1342, false)
	eventFlagSet(1343, false)
	eventFlagSet(1344, false)
	eventFlagSet(388, false)
	eventFlagSet(389, false)
	eventFlagSet(390, false)
	objSetVisible(42, false)
	objSetVisible(43, false)
	objSetVisible(44, false)
	fadeIn()
	eventFlagSet(377, true)
end

return map
