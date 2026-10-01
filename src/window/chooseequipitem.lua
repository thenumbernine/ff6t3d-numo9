local Window = require 'window'

local ChooseEquipItemWindow = Window:subclass()

ChooseEquipItemWindow.init = |:, args| do
	ChooseEquipItemWindow.super.init(self, args)
	local client = self.client
	local ent = self.ent
	local equipField = args!.equipField
	self.equipFieldWindow = args.equipFieldWindow
	self.statWin = args.statWin
	local nullItem = {name='-None-'}
	self:setLines(
		table{{item=nullItem, count=1}}
		:append(self.army.client.backpack)
		:mapi(|entry,i,t| do
			local item = entry.item
			local text = item.name..(entry.count == 1 and '' or ' x'..entry.count)
			if item == nullItem then item = nil end
			-- filter out unequippable?
			if item and not ent:canEquip(equipField, item) then return end
			return {
				text = text,
				onMove = || self.statWin:refresh(equipField, item),
				-- grey out unequippable?
				--disabled = || item and not ent:canEquip(equipField, item),
				onSelect = ||do
					self.army.client:addItem(ent[equipField])
					ent:setEquip(equipField, nil)

					self.army.client:removeItem(item)
					ent:setEquip(equipField, item)

					self:close()
				end,
			}, #t+1
		end)
	)
	self.statWin:refresh(equipField, nil)	-- assume "None" is highlighted first...
end

ChooseEquipItemWindow.close = |:, ...|do
	self.statWin:refresh()
	self.equipFieldWindow:refresh()
	ChooseEquipItemWindow.super.close(self, ...)
end

return ChooseEquipItemWindow
