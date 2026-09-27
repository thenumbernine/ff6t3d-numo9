local viewMatrixIndex = require 'numo9.matstack'.viewMatrixIndex
local Light = require 'entity.light'

local PointLight = Light:subclass()
PointLight.numSides = 6
PointLight.sideTransform = |:, lightIndex| do
	if lightIndex < 4 then
		matrot(-math.rad(90), 1, 0, 0, viewMatrixIndex)	-- initial view angle is straight down ...
		matrot(-math.rad(lightIndex * 90), 0, 0, 1, viewMatrixIndex)
	elseif lightIndex == 4 then	-- down
		-- init dir is down
	elseif lightIndex == 5 then	-- up
		matrot(-math.rad(180), 1, 0, 0, viewMatrixIndex)
	end
end

return PointLight
