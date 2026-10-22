local fork = require 'util'.fork
local Window = require 'window'
local UI = require 'ui'
local items = require 'items'
local shops = require 'ff6.shops'

return |shopIndex|do
	-- TODO this better
	local shop = shops[1+shopIndex]
	if not shop then
		return print("!!! WARNING !!! couldn't find shop "..tostring(shopIndex))
	end

	local client = gameState.client

	local modifier = 1
	if shop.modifier then
		-- either not a royal shop
		if not shop.modRoyalsOnly
		-- or if we have sabin or edgar
		or client.army.ents:findi(client.ents[5])
		or client.army.ents:findi(client.ents[6])
		then
			modifier = shop.modifier
		end
	end


	local moneyWin = Window{client=client, lines={''}}
	local refreshMoneyWin = ||do
		moneyWin:setLines{'$'..tostring(client.gold)}
		moneyWin.pos.x = UI.size.x - moneyWin.size.x - 1
		moneyWin:refreshBorder()
	end
	refreshMoneyWin()

	local buySellWin = Window{
		client = client,
		-- on-close, close the moneyWin also
		close = |:|do
			moneyWin:close()
			Window.close(self)
		end,
		lines = {
			{
				text = 'Buy',
				onSelect = ||do
					local win = Window{
						client = client,
					}
					local refresh
					refresh = ||
						win:setLines(
							table{
								{
									text = shop.shopType..' shop',
									cantSelect = true,
								},
								{
									text = '',
									cantSelect = true,
								},
							}:append(table.mapi(shop, |itemName| items![itemName])
							:mapi(|item| do
								local count = select(2, client.backpack:findi(nil, |entry| entry.item == item))?.count ?? 0
								local itemPrice = math.ceil(item.price * modifier)
								return {
									text = 'x'..count..' $'..itemPrice..' '..item.name,
									onSelect = |win|do
										if client.gold < itemPrice then
											client:dialog'Not enough GP!'
										else
											client.gold -= itemPrice
											refreshMoneyWin()
											client:addItem(item)
											refresh()
										end
									end,
								}
							end))
						)
					refresh()
					fork(|| win:doModal())
				end,
			},
			{
				text = 'Sell',
				onSelect = ||do
					local win = Window{
						client = client,
					}
					local refresh
					refresh = ||do
						win:setLines(client.backpack:mapi(|entry|do
							return {
								text = 'x'..entry.count..' $'..entry.item.price..' '..entry.item.name,
								onSelect = ||do
									client.gold += entry.item.price
									refreshMoneyWin()
									client:removeItem(entry.item)
									refresh()
								end,
							}
						end))
					end
					refresh()
					fork(|| win:doModal())
				end,
			},
			{
				text = 'Fit',
				onSelect = ||do
					-- 0) create stat window
					-- 1) pick army member
					-- 2) pick equip slot
					-- 3) bring up the store purchase list
					-- (how to un-equip?)
				end,
			},
			{
				text = 'Done',
				onSelect = |win| win:close(),
			}
		}
	}:doModal()

	yield()
end
