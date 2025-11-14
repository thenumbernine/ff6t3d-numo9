Treasure = Entity:subclass()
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

-- TODO
-- should this be walk-to-pickup
-- or should this be act-to-pickup?
-- atm it is walk-to-pickup, but that is un-FF for outside of battle ... 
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
	self:delete()
end
