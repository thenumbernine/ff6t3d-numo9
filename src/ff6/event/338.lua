local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map338_ ----------------
-- Kefka's Tower: Minerva Room and Tack Star Room

map.touch[0]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1/4)
	for i=1,3 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 22, false)
		end}
		sleep(2/60)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		sleep(2/60)
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(4/60)
	playSound(186)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 9, false)
	end}
	playSound(181)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
		objEnableAnimation(objIndex)
	end}
	setUserControl(true)
end

return map
