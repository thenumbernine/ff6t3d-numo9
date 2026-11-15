local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map163_ ----------------
-- Mobliz: Mail House

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local Return = commonEvents!.Return

map.touch[0]=||do
	if eventFlagGet(164) then
		--_0c50a7::
		setMap{mapIndex=158, dir=2, pos={0x10, 0x12}, useStartEvent=true}
		spcInterrupt(0xff0181)
	else
		setMap{mapIndex=157, dir=2, pos={0x10, 0x12}, useStartEvent=true}
	end
end

map.start = require 'ff6.event.162'!.start

map.npc[0]=||do
	if eventFlagGet(639) and not eventFlagGet(644) then
		dialog"Postage to Maranda is 500 GP.[CLEAR]Gonna send a letter for that soldier, right?\n[PROMPT] (Send it)\n[PROMPT] (Forget it)"
		return callForDialogResult(
			||do
				takeGP(500)
				if eventFlagGet(446) then return NotEnoughGP() end
				eventFlagSet(644, true)
				eventFlagSet(638, false)	-- letter not read
			end,
			assert(Return)
		)
	--_0c67f0
	elseif eventFlagGet(640) and not eventFlagGet(645) then
		dialog"For 500 GP you can send a record.\n[PROMPT] (Send it)\n[PROMPT] (Forget it)"
		return callForDialogResult(
			||do
				takeGP(500)
				if eventFlagGet(446) then return NotEnoughGP() end
				eventFlagSet(645, true)
				eventFlagSet(638, false)	-- letter not read
			end,
			assert(Return)
		)
	--_0c6811
	elseif eventFlagGet(641) and not eventFlagGet(646) then
		dialog"For 500 GP you can send Tonic.\n[PROMPT] (Send it)\n[PROMPT] (Forget it)"
		return callForDialogResult(
			||do
				takeGP(500)
				if eventFlagGet(446) then return NotEnoughGP() end
				eventFlagSet(646, true)
				eventFlagSet(638, false)	-- letter not read
			end,
			assert(Return)
		)
	--_0c6832
	elseif eventFlagGet(642) and not eventFlagGet(647) then
		dialog"For 500 GP you can send a letter.\n[PROMPT] (Send it)\n[PROMPT] (Forget it)"
		return callForDialogResult(
			||do
				takeGP(500)
				if eventFlagGet(446) then return NotEnoughGP() end
				eventFlagSet(647, true)
				eventFlagSet(638, false)	-- letter not read
			end,
			assert(Return)
		)
	--_0c6853
	elseif eventFlagGet(643) and not eventFlagGet(648) then
		dialog"For 500 GP you can send a book.\n[PROMPT] (Send it)\n[PROMPT] (Forget it)"
		return callForDialogResult(
			||do
				takeGP(500)
				if eventFlagGet(446) then return NotEnoughGP() end
				eventFlagSet(648, true)
				eventFlagSet(638, false)	-- letter not read
			end,
			assert(Return)
		)
	--_0c6874
	else
		dialog"I am at your service.\nI send things all over the world."
	end
end

return map
