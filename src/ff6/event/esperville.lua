local env = require 'ff6.events-env'
setfenv(1, env)

local M = {}
-- esper wob common

-- map391 (cave to sealed gate) and map341 (kefka at thamasa)
M._0b38ac=||do
	spcInterrupt(0xdc0083)
	changeBackgroundPalette{func=2, color=6, intensity=0, 99, 99}
	spcInterrupt(0x500082)
	playSound(227)
	changeBackgroundPalette{func=7, color=6, intensity=3, 99, 99}
	nop()
	spcInterrupt(0xff0082)
	spcInterrupt(0x800083)
end

-- map391, map341
M._0b3995=||do
	objScript{objIndex=50, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		sleep(1/15)
		changeLayerPriority(0)
	end}
end

-- map217 & map219
M._0a9eaa=||do
	dialog"A human girl made it all the way to the gate!"
end

return M
