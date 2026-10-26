local env = require 'ff6.events-env'
setfenv(1, env)

local M = {}
-- phoenix cave

M.EnterPhoenixCave=||do	-- worldScript
	setMap{mapIndex=17, setParentMap=true, zUpper=true, dir=3, pos={0x10, 0x08}}
end

-- 313, 315
M._0c27d7=||do
	playSound(139)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	for i=1,3 do
		objIncHP(49, -128)
		objIncHP(50, -128)
		objIncHP(51, -128)
		objIncHP(52, -128)
		objIncHP(49, -2)
		objIncHP(50, -2)
		objIncHP(51, -2)
		objIncHP(52, -2)
	end
	for i=1,5 do
		objIncHP(49, -2)
		objIncHP(50, -2)
		objIncHP(51, -2)
		objIncHP(52, -2)
	end
end

return M
