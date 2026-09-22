return |env|do setfenv(1, env)
-- Darill's Tomb common

_0a433f=||do
	changeBackgroundPalette{func=6, color=7, intensity=3, 40, 40}
	changeBackgroundPalette{func=6, color=7, intensity=3, 4, 31}
	changeBackgroundPalette{func=6, color=7, intensity=3, 48, 119}
	sleep(2/60)
end

_0a434e=||do
	changeBackgroundPalette{func=4, color=7, intensity=3, 40, 40}
	changeBackgroundPalette{func=4, color=7, intensity=3, 4, 31}
	changeBackgroundPalette{func=4, color=7, intensity=3, 48, 119}
	sleep(1/60)
end

end	-- setfenv
