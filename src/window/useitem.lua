local Window = require 'window'

local padleft = |s,n,ch| ((ch or ' '):rep(n-#s)..s)

local UseItemWindow = Window:subclass()

UseItemWindow.init = |:, args|do
	self.onUse = args.onUse	-- for battle Use Item
	UseItemWindow.super.init(self, args)
	self:refresh()
end

UseItemWindow.refresh = |:|do
	local ent = self!.ent
	local client = self.army.client
	local backpack = client.backpack
	self:setLines(backpack:mapi(|entry,i,t| do
		local item = entry.item
		if not item.useInMenu then return end
		return {
			text = padleft('x'..entry.count, 4)..' '..item.name,
			--disabled = || not item.useInMenu,
			onSelect = || do
				-- TODO action or something
				if item?:use(ent) then
					-- TODO backpack:removeItem
					client:removeItem(item)
					self:refresh()
					self?.onUse()
				end
			end,
		},#t+1
	end))
end

return UseItemWindow
