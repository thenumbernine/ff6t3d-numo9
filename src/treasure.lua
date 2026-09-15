local fork = require 'util'.fork
local anims = require 'anims'
local Entity = require 'entity'


local Treasure = Entity:subclass()
Treasure.name = 'Treasure'
Treasure.solid = false
Treasure.canBattle = false

-- TODO just use spriteIndex spriteWidth spriteHeight
Treasure.anim = anims!.treasure

-- TODO ... Unit is for battles ... Entity is for general ...
-- what kind of ents have gold and items only?  Treasure ... and what else? meh?
Treasure.gold = 0

Treasure.init=|:,args|do
	Treasure.super.init(self, args)

	-- show the 'empty' message
	self.treasureEmpty = args.treasureEmpty

	if args.gold then
		self.gold += tonumber(args.gold)
	end
	self.items = table(args.items)

	-- in ff6 script, determines the monsterEventBattles[] entry for choosing 50/50 possible battle-formations
	self.eventBattleOptionsIndex = args.eventBattleOptionsIndex

	-- ff6-script-specific
	self.treasureFlagIndex = args.treasureFlagIndex

	-- if we already got the treasure chest then delete it
	if self.treasureFlagIndex then
		local gameState = require 'ff6.gamestate'
		if gameState.treasureFlagGet(self.treasureFlagIndex) then
			self:delete()
		end
	end
end


-- [[ TODO behavior for army and treasure...
Treasure.addItems = |:, items|do
	for _,item in ipairs(items) do
		self:addItem(item)
	end
end
Treasure.addItem = |:,item|do
	self.items:insert(item)
end
Treasure.removeItem = |:,item|do
	self.items:removeObject(item)
end
--]]

Treasure.onAct=|:,who|do
	who:resetSeq()

	if self.treasureEmpty then
		if who.army.client then
			fork(|| who.army.client:dialog'Empty!')
		end
	end

	local gottext = table()
	if #self.items > 0 then
		gottext:insert(self.items:map(|item|item.name):concat', ')
	end
	if self.gold > 0 then
		gottext:insert(self.gold..' gold')
	end
	if #gottext > 0 then
		if who.army.client then
			fork(||
				who.army.client:dialog(who.name..' got '..gottext:concat', ')
			)
		end
	end
	for _,item in ipairs(self.items) do
		who.army.client:addItem(item)
	end
	who.army.client.gold += self.gold

	-- does the treasure have a monster?
	if self.eventBattleOptionsIndex then
		-- this needs to be called from another thread, in order to work with the battle push/pop thread stuff ... or else at end-of-battle the script freezes.
		local stageEnv = require 'ff6.stage-env'
		stageEnv.npcAct(||do
			local eventEnv = require 'ff6.event-env'
			eventEnv.eventBattle{
				eventBattleOptionsIndex = self.eventBattleOptionsIndex,
			}
		end)
	end

	-- record the treasure's flag ...
	if self.treasureFlagIndex then
		local gameState = require 'ff6.gamestate'
		gameState.treasureFlagSet(self.treasureFlagIndex, true)
	end

	self:delete()
end

return Treasure
