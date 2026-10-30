local Window = require 'window'

local DropItemWindow = Window:subclass()

DropItemWindow.init = |:, args|do
	DropItemWindow.super.init(self, args)
	self:refresh()
end

DropItemWindow.refresh = |:|do
	local ent = self!.ent
	self:setLines(self.army.client.backpack:mapi(|entry,i,t| {
			text = entry.item.displayName..' x'..entry.count,
			onSelect = || do
				ent.army.client:removeItem(item)
				self:refresh()
			end,
		}
	))
end

return DropItemWindow
