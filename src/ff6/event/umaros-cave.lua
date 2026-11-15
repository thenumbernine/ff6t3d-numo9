local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- umaro's cave generic scripts

-- called by 35, 281, 282
--_0cd9a6
M.LandFromFall=||do
	setScreenLocked(true)
	objSetVisible(49, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
	end}
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	playSound(181)
	setScreenLocked(false)
	eventFlagSet(460, false)
	setUserControl(true)
end

return M
