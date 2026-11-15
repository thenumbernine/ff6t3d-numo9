local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- cyan's dream

-- 144 & 321
M._0b6a5e=||do
	tintColors(3, 4, 119)
	tintColors(3, 240, 255)
	for i=1,31 do
		changeBackgroundPalette{func=1, color=5, intensity=3, 75, 75}
	end
end

-- 144 & 321
M._0b9013=||do
	if not eventFlagGet(497) then
		setMapLayer{layer=1, x=8, y=6, w=1, h=1, data={18}, refresh=true}
	else
		setMapLayer{layer=1, x=8, y=6, w=1, h=1, data={19}, refresh=true}
	end
end

-- 144 & 321
M._0b9027=||do
	if not eventFlagGet(498) then
		setMapLayer{layer=1, x=9, y=6, w=1, h=1, data={18}, refresh=true}
	else
		setMapLayer{layer=1, x=9, y=6, w=1, h=1, data={19}, refresh=true}
	end
end

-- 144 & 321
M._0b903b=||do
	if not eventFlagGet(499) then
		setMapLayer{layer=1, x=10, y=6, w=1, h=1, data={18}, refresh=true}
	else
		setMapLayer{layer=1, x=10, y=6, w=1, h=1, data={19}, refresh=true}
	end
end

-- 144 & 321
M._0b904f=||do
	if not eventFlagGet(500) then
		setMapLayer{layer=1, x=8, y=8, w=1, h=1, data={18}, refresh=true}
	else
		setMapLayer{layer=1, x=8, y=8, w=1, h=1, data={19}, refresh=true}
	end
end

-- 144 & 321
M._0b9063=||do
	if not eventFlagGet(501) then
		setMapLayer{layer=1, x=9, y=8, w=1, h=1, data={18}, refresh=true}
	else
		setMapLayer{layer=1, x=9, y=8, w=1, h=1, data={19}, refresh=true}
	end
end

-- 144 & 321
M._0b9077=||do
	if not eventFlagGet(502) then
		setMapLayer{layer=1, x=10, y=8, w=1, h=1, data={18}, refresh=true}
	else
		setMapLayer{layer=1, x=10, y=8, w=1, h=1, data={19}, refresh=true}
	end
end

return M
