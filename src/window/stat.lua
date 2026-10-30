local Window = require 'window'
local UI = require 'ui'
local colors = require 'util'.colors


local shorthandStat = {
	level = 'Lv. ',
	exp = 'Exp.',
	expForLevelUp = 'next',
	hpMax = 'HP  ',
	mpMax = 'MP  ',
	speed = 'Spd.',
	hitChance = 'Hit%',
	vigor = 'Vig.',
	stamina = 'Sta.',
	physPower = 'Atk.',
	magicPower = '-mag',
	physDefense = 'Def.',
	magicDefense = '-mag',
	physEvade = 'Ev.%',
	magicEvade = '-mag',
}


local StatWindow = Window:subclass()

StatWindow.init = |:, args| do
	StatWindow.super.init(self, args)
	self:refresh()
end

StatWindow.noInteraction = true

StatWindow.refresh = |:, field, equip|do
	local ent = self.ent
	if not ent then return end
	local recordStats = |dest|do
		local stats = {}
		if ent.statFields then
			for _,field in ipairs(ent.statFields) do
				stats[field] = ent:stat(field)
			end
		end
		return stats
	end
	local currentStats = recordStats()
--print()
--print('StatWindow ent', ent and ent.name)
--print'StatWindow recordStats'
--print(getfenv(0).require 'ext.tolua'(currentStats))
	local equipStats
	if field then
		local lastEquip = ent[field]
		ent[field] = equip
		equipStats = recordStats()
		ent[field] = lastEquip
--print('StatWindow recordStats', field, equip?.displayName, '(previously was', lastEquip?.displayName)
--print(getfenv(0).require 'ext.tolua'(equipStats))
	end

	local lines = table()

	lines:insert(table{ent.name, equip?.displayName, equip?.desc}:concat'|')

	if ent.statFields then
		for _,field in ipairs(ent.statFields) do
			if field ~= 'hp'
			and field ~= 'mp'
			then
				local fieldName = shorthandStat[field] or field
				local value = currentStats[field]
				local color
				if equipStats and equipStats[field] then
					local dif = equipStats[field] - currentStats[field]
					if dif ~= 0 then
						local sign = dif>0 and'+'or''
						value = '('..sign..dif..') '..value
						if dif < 0 then
							color = ||colors.red
						elseif dif > 0 then
							color = ||colors.green
						end
					end
				end
				--if self.client.army.battle then
					if field == 'hpMax' then
						value = ent.hp..'/'..value
					elseif field == 'mpMax' then
						value = ent.mp..'/'..value
					end
				--end
				lines:insert{
					text = fieldName..' - '..value,
					color = color,
				}
			end
		end
	end

	-- TODO symbol per attr, symbol per elem
	if ent.attributes and #ent.attributes > 0 then
		lines:insert('attributes: '..ent.attributes:mapi(|v| v.name):concat', ')
	end

--[[ don't put it here. where to put it though?
	local gold = ent.client?.gold
	if gold then
		lines:insert(tostring(gold)..' - gold')
	end
--]]

	self:setLines(lines)

	self.pos.x = 2
	self.pos.y = UI.size.y / 2
	self.size.x = UI.size.x / 2
	self:refreshBorder()
end

return StatWindow
