local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map6_ ----------------
-- Blackjack: Exterior

local airshipEvents = require 'ff6.event.airship'
map.touch[0] = airshipEvents!.AirshipControls
map.npc[1] = airshipEvents!.BlackjackManual

map.start=||do
	if eventFlagGet(582) then
		playSong(53)

		--_0b2a07
		setMapAnimationSpeed{tile=0, speed=32}
		setMapAnimationSpeed{tile=1, speed=32}
		setMapAnimationSpeed{tile=2, speed=32}
		setMapAnimationSpeed{tile=3, speed=32}
		setMapAnimationSpeed{tile=4, speed=32}
		setLayerVel(2, -8, 0, true)
		changeBackgroundPalette{func=7, color=7, intensity=3, 96, 111}

	else
		--_0b2a1e
		setMapAnimationSpeed{tile=0, speed=0}
		setMapAnimationSpeed{tile=1, speed=0}
		setMapAnimationSpeed{tile=2, speed=0}
		setMapAnimationSpeed{tile=3, speed=0}
		setMapAnimationSpeed{tile=4, speed=0}
		setLayerVel(2, 0, 0, true)
		for i=1,31 do
			changeBackgroundPalette{func=4, color=7, intensity=3, 96, 111}
		end
		for i=1,4 do
			changeBackgroundPalette{func=1, color=2, intensity=3, 96, 99}
		end
		for i=1,3 do
			changeBackgroundPalette{func=1, color=2, intensity=3, 100, 102}
		end
		for i=1,2 do
			changeBackgroundPalette{func=1, color=2, intensity=3, 103, 105}
		end
		for i=1,2 do
			changeBackgroundPalette{func=1, color=2, intensity=3, 106, 108}
		end
		for i=1,3 do
			changeBackgroundPalette{func=1, color=2, intensity=3, 109, 111}
		end

		playSong(0)
	end
end

return map
