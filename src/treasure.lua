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
	if args.gold then
		self.gold += tonumber(args.gold)
	end
	self.items = table(args.items)
	-- in ff6 script, determines the monsterEventBattles[] entry for choosing 50/50 possible battle-formations
	self.eventBattleOptionsIndex = args.eventBattleOptionsIndex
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
		who.army.player:addItem(item)
	end
	who.army.player.gold += self.gold
	if self.eventBattleOptionsIndex then
		-- this needs to be called from another thread, in order to work with the battle push/pop thread stuff ... or else at end-of-battle the script freezes.
		require 'ff6.stage-env'.npcAct(||do
			require 'ff6.event-env'.eventBattle{
				eventBattleOptionsIndex = self.eventBattleOptionsIndex,
			}
		end)
	end
	self:delete()
end

return Treasure
