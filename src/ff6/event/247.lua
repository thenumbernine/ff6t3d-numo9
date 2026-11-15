local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map247_ ----------------
-- Vector: Cafe

map.npc[4]=||do
	dialog"[GAU]: Smells like parents' house here.why so familiar?"
	deleteObj(11)
	sortObjects()
	objSetVisible(11, false)
end

map.npc[5]=||do
	dialog"[MOG]: Kupo!"
	deleteObj(10)
	sortObjects()
	objSetVisible(10, false)
end

map.touch[0]=||do
	if eventFlagGet(123) then
		setMap{mapIndex=253, dir=2, pos={0x0a, 0x1a}, useStartEvent=true}
	else
		setMap{mapIndex=242, dir=2, pos={0x0a, 0x1a}, useStartEvent=true}
	end
end

map.npc[0]=||do
	dialog"Is it true they extract magic from monsters inside the facility?"
end
map.npc[2]=||do
	dialog"General Leo's a good man.\nCompared to him, Kefka's a… [PAUSE]\nOh! What am I saying?!"
end
map.npc[3]=||do
	dialog"Tzen…Maranda…Albrook…\nThey're all controlled by the Empire. It's all because of the Returners…"
end

map.npc[1]=||do
	dialog"You're Returners?"
	sleep(1/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"Not a problem by me. Shall I tell you something neat?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			dialog"All the soldiers in the Magitek Research Facility can use magic! That Prof. Cid is truly a genius!"
			sleep(3/4)
			dialog"Here's one for you… [PAUSE]\nThat guy Kefka? He was Cid's first experimental Magitek Knight.[CLEAR]But the process wasn't perfected yet. Something in Kefka's mind snapped that day…!"
		end,
		||dialog"Phew!"
	)
end

return map
