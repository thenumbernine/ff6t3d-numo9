local fork = require 'util'.fork
local anims = require 'anims'
local Entity = require 'entity'
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName


local Treasure = Entity:subclass()
Treasure.name = 'Treasure'
Treasure.solid = false
Treasure.canBattle = false

-- TODO just use spriteIndex spriteWidth spriteHeight
Treasure.anim = anims!.treasure_chest

-- require 'ff6.charstats'.characterPaletteIndexes[1+84],
-- where 84 is the treasure_chest sprite
-- and that might be in the require 'charstats'.spritesForChars, but I haven't filled it out all the way
local ff6PalIndex = 17
Treasure.palette = paletteBlobIndexForName!['Characters #1'] + (ff6PalIndex >> 4)
Treasure.paletteOffset = (ff6PalIndex & 0xf) << 4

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

Treasure.onAct=|:, playerEnt, client|do
	playerEnt:resetSeq()

	if self.treasureEmpty then
		fork(|| client:dialog'Empty!')
	end

	local gottext = table()
	if #self.items > 0 then
		gottext:insert(self.items:map(|item|item.name):concat', ')
	end
	if self.gold > 0 then
		gottext:insert(self.gold..' gold')
	end
	if #gottext > 0 then
		fork(||
			client:dialog(playerEnt.name..' got '..gottext:concat', ')
		)
	end
	for _,item in ipairs(self.items) do
		client:addItem(item)
	end
	client.gold += self.gold

	-- does the treasure have a monster?
	if self.eventBattleOptionsIndex then
		-- this needs to be called from another thread, in order to work with the battle push/pop thread stuff ... or else at end-of-battle the script freezes.
		local stageEnv = require 'ff6.stage-env'
		stageEnv.npcAct(||do
			local eventEnv = require 'ff6.event-env'
			eventEnv.eventBattle{
				eventBattleOptionsIndex = self.eventBattleOptionsIndex,
			}
		end, self, playerEnt, client)
	end

	-- record the treasure's flag ...
	if self.treasureFlagIndex then
		local gameState = require 'ff6.gamestate'
		gameState.treasureFlagSet(self.treasureFlagIndex, true)
	end

	self:delete()
end

return Treasure
