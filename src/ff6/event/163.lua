local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map163_ ----------------
-- Mobliz: Mail House

local commentEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local Return = commentEvents!.Return

map.touch[0]=||do
	if mapFlagGet(164) then
		--_0c50a7::
		setMap{mapIndex=158, dir=2, pos={0x10, 0x12}, useStartEvent=true}
		spcInterrupt(0xff0181)
	else
		setMap{mapIndex=157, dir=2, pos={0x10, 0x12}, useStartEvent=true}
	end
end

map.start = require 'ff6.event.162'!.start

map.npc[0]=||do
	if mapFlagGet(639) and not mapFlagGet(644) then
		dialog"Postage to Maranda is 500 GP.[CLEAR]Gonna send a letter for that soldier, right?\n[PROMPT] (Send it)\n[PROMPT] (Forget it)"
		return callForDialogResult(
			||do
				takeGP(500)
				if mapFlagGet(446) then return NotEnoughGP() end
				mapFlagSet(644, true)
				mapFlagSet(638, false)	-- letter not read
			end,
			assert(Return)
		)
	--_0c67f0
	elseif mapFlagGet(640) and not mapFlagGet(645) then
		dialog"For 500 GP you can send a record.\n[PROMPT] (Send it)\n[PROMPT] (Forget it)"
		return callForDialogResult(
			||do
				takeGP(500)
				if mapFlagGet(446) then return NotEnoughGP() end
				mapFlagSet(645, true)
				mapFlagSet(638, false)	-- letter not read
			end,
			assert(Return)
		)
	--_0c6811
	elseif mapFlagGet(641) and not mapFlagGet(646) then
		dialog"For 500 GP you can send Tonic.\n[PROMPT] (Send it)\n[PROMPT] (Forget it)"
		return callForDialogResult(
			||do
				takeGP(500)
				if mapFlagGet(446) then return NotEnoughGP() end
				mapFlagSet(646, true)
				mapFlagSet(638, false)	-- letter not read
			end,
			assert(Return)
		)
	--_0c6832
	elseif mapFlagGet(642) and not mapFlagGet(647) then
		dialog"For 500 GP you can send a letter.\n[PROMPT] (Send it)\n[PROMPT] (Forget it)"
		return callForDialogResult(
			||do
				takeGP(500)
				if mapFlagGet(446) then return NotEnoughGP() end
				mapFlagSet(647, true)
				mapFlagSet(638, false)	-- letter not read
			end,
			assert(Return)
		)
	--_0c6853
	elseif mapFlagGet(643) and not mapFlagGet(648) then
		dialog"For 500 GP you can send a book.\n[PROMPT] (Send it)\n[PROMPT] (Forget it)"
		return callForDialogResult(
			||do
				takeGP(500)
				if mapFlagGet(446) then return NotEnoughGP() end
				mapFlagSet(648, true)
				mapFlagSet(638, false)	-- letter not read
			end,
			assert(Return)
		)
	--_0c6874
	else
		dialog"I am at your service.\nI send things all over the world."
	end
end

return map
