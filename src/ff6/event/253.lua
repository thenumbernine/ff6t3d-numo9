return |env|do setfenv(1, env)
---------------- map253_ ----------------
-- Vector: Town Exterior (On Fire)

map253_npc0=||do
	dialog"[SABIN]: Can we really trust the Empire?! I have an awful feeling about this…"
	deleteObj(5)
	sortObjects()
	objSetVisible(5, false)
end

map253_npc1=||do
	if mapFlagGet(568) then
		dialog"BANON: Could Gestahl have meant such a thing? Team up with the Empire to track down an Esper… [PAUSE] Hmm…"
	else
		dialog"BANON: What ARE you talking about…?![CLEAR]……!!\nTalking with…Espers…?"
	end
end

map253_npc2=||do
	if mapFlagGet(568) then
		dialog"ARVIS: Makes sense.\nCan't just forget about Espers…"
	else
		dialog"ARVIS: It was like this when we got here."
	end
end
map253_npc3=map253_npc4:=map253_npc5:=map253_npc6:=map253_npc7:=map253_npc8:=||do
	if mapFlagGet(568) then
		dialog"RETURNER: The war…\nIt's over…right?"
	else
		dialog"RETURNER: What on earth…"
	end
end
map253_npc9=map253_npc10:=map253_npc11:=map253_npc12:=map253_npc13:=map253_npc14:=||do
	if mapFlagGet(568) then
		dialog"NARSHE GUARD: We didn't have to do a thing!\nThe Empire's troops just ran away in terror!"
	else
		dialog"NARSHE GUARD: What's going on?"
	end
end
map253_start=||do
	for i=1,3 do
		changeBackgroundPalette{func=4, color=3, intensity=3}
		changeSpritePalette{func=4, color=3, intensity=3}
	end
end

end	-- setfenv
