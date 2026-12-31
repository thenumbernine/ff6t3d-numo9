local fork = require 'util'.fork
local anims = require 'anims'
local Entity = require 'entity'
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName


local Treasure = Entity:subclass()
Treasure.name = 'Treasure'
Treasure.solid = false
Treasure.canBattle = false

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

	if self.stage.getTile then
		local tile = self.stage:getTile(1, self.standPos:unpack())
		-- if its tile is not a treasure chest then hide it
		if tile ~= 68 and tile ~= 70 then
			self.invisible = true
		end
	end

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
			self:openChest()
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
		gottext:insert(self.items:map(|item| item.displayName):concat', ')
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

	self:openChest()
end

Treasure.openChest=|:|do
	-- if it's a vanilla stage then change the tilemap
	-- now for all treasures, modify the tile if it's picked up?
	-- it looks like changing treasure tiles from shut to open is purely by tile detection
	-- I would've thought there would be a flag in the treasure object on if its a hidden versus chest item, and set to open-chest if its not hidden...
	-- ... this way at least you could have dif tilesheets with dif treasure chest tiles at dif locs in them.
	-- but nah, i guess all tile sheets must have chest and open-chest in the same place.
	local stage = self.stage
	-- if it's a vanilla stage
	if stage and stage.getTile and stage.setTile then
		local x, y = self.standPos:unpack()
		-- self pos y is flipped for FC coords
		-- but tilemap locations are vanilla coords
		local tile = stage:getTile(1, x, y)
		-- any stage that has self chests also always has sheet 19 == closed chest and 18 == open chest
		if tile == 70 then -- 19 in 16x16 == 70 in 8x8
			stage:setTile(1, x, y, 68)	-- 18 in 16x16 == 68 in 8x8
		end
	end

	self:delete()
end

return Treasure
