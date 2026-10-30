local vec2 = require 'vec.vec2'
local Window = require 'window'
local UI = require 'ui'

local equipFieldIcons = Window.equipFieldIcons

local EquipFieldWindow = Window:subclass()

EquipFieldWindow.init = |:, args| do
	EquipFieldWindow.super.init(self, args)
	self.statWin = args.statWin
	self:refresh()	-- TODO always on init
end

EquipFieldWindow.refresh = |:|do
	local client = self.client
	local ent = self.ent
	local lines = table()
	local width = 0
	for _,equipField in ipairs(ent.equipFields) do
		local fieldName = equipFieldIcons[equipField] or equipField
		width = math.max(width, #fieldName)
	end
	for _,equipField in ipairs(ent.equipFields) do
		local fieldName = equipFieldIcons[equipField] or equipField
		local s = (' '):rep(width - #fieldName)..fieldName..': '
		local equip = ent[equipField]
		if equip then
			s ..= equip.displayName
		else
			s ..= '[Empty]'
		end
		lines:insert{
			text = s,
			onSelect = || do
--print('opening ChooseEquipItemWindow with ent', ent and ent.name)
				local ChooseEquipItemWindow = require 'window.chooseequipitem'
				ChooseEquipItemWindow{
					client = client,
					ent = ent,
					equipField = equipField,
					equipFieldWindow = self,
					statWin = self.statWin,
					pos = vec2(math.floor(UI.size.x / 2), 1),
				}
			end,
		}
	end
	self:setLines(lines)
end

return EquipFieldWindow
