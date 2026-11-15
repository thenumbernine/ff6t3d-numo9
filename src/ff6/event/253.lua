local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map253_ ----------------
-- Vector: Town Exterior (On Fire)

map.npc[0]=||do
	dialog"[SABIN]: Can we really trust the Empire?! I have an awful feeling about this…"
	deleteObj(5)
	sortObjects()
	objSetVisible(5, false)
end

map.npc[1]=||do
	if eventFlagGet(568) then
		dialog"BANON: Could Gestahl have meant such a thing? Team up with the Empire to track down an Esper… [PAUSE] Hmm…"
	else
		dialog"BANON: What ARE you talking about…?![CLEAR]……!!\nTalking with…Espers…?"
	end
end

map.npc[2]=||do
	if eventFlagGet(568) then
		dialog"ARVIS: Makes sense.\nCan't just forget about Espers…"
	else
		dialog"ARVIS: It was like this when we got here."
	end
end
map.npc[3]=map.npc[4]:=map.npc[5]:=map.npc[6]:=map.npc[7]:=map.npc[8]:=||do
	if eventFlagGet(568) then
		dialog"RETURNER: The war…\nIt's over…right?"
	else
		dialog"RETURNER: What on earth…"
	end
end
map.npc[9]=map.npc[10]:=map.npc[11]:=map.npc[12]:=map.npc[13]:=map.npc[14]:=||do
	if eventFlagGet(568) then
		dialog"NARSHE GUARD: We didn't have to do a thing!\nThe Empire's troops just ran away in terror!"
	else
		dialog"NARSHE GUARD: What's going on?"
	end
end
map.start=||do
	for i=1,3 do
		changeBackgroundPalette{func=4, color=3, intensity=3}
		changeSpritePalette{func=4, color=3, intensity=3}
	end
end

return map
