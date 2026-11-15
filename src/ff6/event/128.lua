local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map128_ ----------------
-- Duncan's House: Interior

map.start=||do
	if eventFlagGet(687) then
		objScript{objIndex=17, cb=|objIndex|do
			objAction(objIndex, 24, false)
		end}
		return
	end
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objDisableAnimation(objIndex)
			objAction(objIndex, 10, true)
			sleep(8/15)
			objAction(objIndex, 15, true)
			objJumpHigh(objIndex)
			objMove(objIndex, 1, 2)
			objAction(objIndex, 9, true)
			sleep(4/15)
			objAction(objIndex, 10, true)
			sleep(8/15)
			objAction(objIndex, 36, true)
			objJumpHigh(objIndex)
			objMove(objIndex, 1, 2)
			objAction(objIndex, 9, true)
			sleep(4/15)
			objSetDir(objIndex, 1)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(8/15)
			objAction(objIndex, 10, false)
			sleep(8/15)
			objAction(objIndex, 15, false)
			objJumpHigh(objIndex)
			objMove(objIndex, 3, 2)
			objAction(objIndex, 9, false)
			sleep(4/15)
			objAction(objIndex, 10, false)
			sleep(8/15)
			objAction(objIndex, 30, false)
			objJumpHigh(objIndex)
			objMove(objIndex, 3, 2)
			objAction(objIndex, 9, false)
			sleep(4/15)
			objSetDir(objIndex, 3)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(8/15)
		until false
	end}
end

map.npc[0]=||do
	dialog"DUNCAN: Look out! Move!\nCough…wheeze…\nDarn this old body…\nHey…you deaf?"
end

map.npc[1]=||do
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 29, false)
	end}
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"DUNCAN: Cough…wheeze… [PAUSE]\nDon't worry about me! Go!\nDestroy Kefka!"
	sleep(1/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
end

return map
