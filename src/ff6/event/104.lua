return |env|do setfenv(1, env)
---------------- map104_ ----------------
-- Tutorial House Entrance Hall

map104_npc0=||do
	if not mapFlagGet(164) then
		dialog"This is a classroom for the beginner. Here we answer your questions about the world.\nThink of us as your advisors…"
	else
		dialog"Welcome to this classroom.\nWe'll be here for you even if the world should crumble."
	end
end -- return
map104_npc1=||do
	dialog"This is water from a recovery spring. It'll restore your HP and MP. Such springs are located throughout the world."
end
map104_npc2=||do
	flashScreenColor(128)
	playSound(233)
	RestoreParty()
	setUserControl(true)
end
map104_npc3=||do
	dialog"Might want to go out and get some experience in the world before coming in here!"
end
map104_npc4 = assert(MagiciteGhost)
map104_npc5=||do
	dialog"If you select the “Wait” Battle Mode from the Config Menu…[CLEAR]You can take all the time you need to select spells or items without being attacked."
end
map104_touch0=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x21, 0x38}, useStartEvent=true}
end

end	-- setfenv
