return |env|do setfenv(1, env)
-- jidoor

-- called from maps 198, 200, 201, 207, 209
_0b441d=||do
	if mapFlagGet(164) then
		playSong(55)
	else
		playSong(42)
	end
end

end	-- setfenv
