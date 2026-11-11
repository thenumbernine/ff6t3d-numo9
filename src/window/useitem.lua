local Window = require 'window'

local padleft = |s,n,ch| ((ch or ' '):rep(n-#s)..s)

local UseItemWindow = Window:subclass()

UseItemWindow.init = |:, args|do
	UseItemWindow.super.init(self, args)
	self.statWin = args.statWin
	self.armyWin = args.armyWin
	self:refresh()
end

UseItemWindow.refresh = |:|do
	local ent = self!.ent
	local client = ent.client
	local backpack = client.backpack
	self:setLines(backpack:mapi(|entry,i,t| do
		local item = entry.item
		if not item.useInMenu then return end
		return {
			text = padleft('x'..entry.count, 4)..' '..item.displayName,
			--disabled = || not item.useInMenu,	-- disable not needed if we're filtering them anyways
			onSelect = || do
				if item.onUseInMenu then
					if client:countItem(item) > 0
					and item:onUseInMenu(ent) ~= false
					then
						client:removeItem(item)
					end
				else
					if client:removeItem(item) then
						local calc = require 'calc'
						calc:useItemOnUnit(ent, item, ent)
					end
				end
				self:refresh()
				self.statWin?:refresh()
				self.armyWin?:refresh()
			end,
		},#t+1
	end))
end

return UseItemWindow
