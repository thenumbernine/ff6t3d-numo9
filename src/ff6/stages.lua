return |stageArgs|do
	--[[ me trying to add them one at a time ...
	stageArgs:insert(require 'ff6.stage.0')		-- WoB map
	stageArgs:insert(require 'ff6.stage.5')		-- game over / black generic stage
	stageArgs:insert(require 'ff6.stage.14')	-- chocobo stable WoB outside
	stageArgs:insert(require 'ff6.stage.15')	-- chocobo stable inside
	stageArgs:insert(require 'ff6.stage.18')	-- intro cliff
	stageArgs:insert(require 'ff6.stage.19')	-- intro narshe
	stageArgs:insert(require 'ff6.stage.20')	-- narshe cliff?
	stageArgs:insert(require 'ff6.stage.23')	-- narshe?
	stageArgs:insert(require 'ff6.stage.30')	-- narshe indoors?
	stageArgs:insert(require 'ff6.stage.39')	-- intro north narshe
	stageArgs:insert(require 'ff6.stage.41')	-- narshe mines & west narshe cave to south exit
	stageArgs:insert(require 'ff6.stage.42')	-- intro narshe tritoch mines
	stageArgs:insert(require 'ff6.stage.50')	-- narshe west caves
	stageArgs:insert(require 'ff6.stage.51')	-- narshe west caves - locke+moogle battle
	stageArgs:insert(require 'ff6.stage.55')	-- figaro castle outside
	stageArgs:insert(require 'ff6.stage.56')	-- figaro castle sand
	stageArgs:insert(require 'ff6.stage.57')	-- figaro castle left tower
	stageArgs:insert(require 'ff6.stage.58')	-- figaro castle throneroom
	stageArgs:insert(require 'ff6.stage.59')	-- figaro castle interior
	stageArgs:insert(require 'ff6.stage.60')	-- figaro castle library
	stageArgs:insert(require 'ff6.stage.61')	-- figaro castle engine room
	stageArgs:insert(require 'ff6.stage.71')	-- cave to south figaro
	stageArgs:insert(require 'ff6.stage.104')	-- tutorial house entrance hall
	stageArgs:insert(require 'ff6.stage.105')	-- tutorial house left room
	stageArgs:insert(require 'ff6.stage.106')	-- tutorial house middle room
	stageArgs:insert(require 'ff6.stage.107')	-- tutorial house right room
	stageArgs:insert(require 'ff6.stage.244')	-- vector top of ziggurat
	stageArgs:insert(require 'ff6.stage.250')	-- vector indoor of top of ziggurat
	--]]
	-- [[ me just adding them all ...
	for i=0,414 do
		stageArgs:insert(require('ff6.stage.'..i))
	end
	--]]
end
