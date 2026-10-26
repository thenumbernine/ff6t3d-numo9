local env = require 'ff6.events-env'
setfenv(1, env)

local M = {}
-- imperial camp & doma castle common
-- ...maybe this is a doma-castle-common function?

-- used by map117, map121, map285
---_0ba26e
M.PoisonWaterPal=||do
	changeBackgroundPalette{func=1, color=5, intensity=3, 73, 74}
	changeBackgroundPalette{func=1, color=1, intensity=3, 75, 76}
	changeBackgroundPalette{func=1, color=4, intensity=3, 77, 77}
	changeBackgroundPalette{func=1, color=5, intensity=3, 86, 86}
	changeBackgroundPalette{func=1, color=1, intensity=3, 94, 94}
	changeBackgroundPalette{func=1, color=4, intensity=3, 91, 91}
	changeBackgroundPalette{func=1, color=5, intensity=3, 113, 113}
	changeBackgroundPalette{func=1, color=1, intensity=3, 115, 117}
	changeBackgroundPalette{func=1, color=4, intensity=3, 117, 117}
	changeBackgroundPalette{func=1, color=5, intensity=3, 114, 114}
	changeBackgroundPalette{func=1, color=1, intensity=3, 118, 118}
	changeBackgroundPalette{func=1, color=4, intensity=3, 116, 116}
end

-- map119, map124
--_0b13ff
M._0b13ff=||do
	setUserControl(true)
	playSound(71)	-- "quick a"
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 10, true)
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
	end}
	playSound(71)	-- "quick a"
end

return M
