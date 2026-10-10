return |env|do setfenv(1, env)
---------------- map6_ ----------------
-- Blackjack: Exterior

map6_touch0 = assert(_0af532)

map6_npc1 = assert(BlackjackManual)

map6_start=||do
	if mapFlagGet(582) then
		playSong(53)

		--_0b2a07
		setMapAnimationSpeed{tile=0, speed=32}
		setMapAnimationSpeed{tile=1, speed=32}
		setMapAnimationSpeed{tile=2, speed=32}
		setMapAnimationSpeed{tile=3, speed=32}
		setMapAnimationSpeed{tile=4, speed=32}
		scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=-8, vscroll=0}
		changeBackgroundPalette{func=7, color=7, intensity=3, 96, 111}

	else
		--_0b2a1e
		setMapAnimationSpeed{tile=0, speed=0}
		setMapAnimationSpeed{tile=1, speed=0}
		setMapAnimationSpeed{tile=2, speed=0}
		setMapAnimationSpeed{tile=3, speed=0}
		setMapAnimationSpeed{tile=4, speed=0}
		scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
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

end	-- setfenv
