local vec2 = require 'vec.vec2'
local colors = require 'util'.colors
local Window = require 'window'
local UI = require 'ui'
local items = require 'items'
local shops = require 'ff6.shops'

return |shopIndex, client|do
	-- TODO this better
	local shop = shops[1+shopIndex]
	if not shop then
		return print("!!! WARNING !!! couldn't find shop "..tostring(shopIndex))
	end

	local army = client.army
	local winstack = army.winstack

	local modifier = 1
	if shop.modifier then
		-- either not a royal shop
		if not shop.modRoyalsOnly
		-- or if we have sabin or edgar
		or army.ents:findi(client.ents[5])
		or army.ents:findi(client.ents[6])
		then
			modifier = shop.modifier
		end
	end

	-- used by fitting window and moneyWin:refresh
	-- fittingEquipped[ent][equipField] = item, if it was equipped from the shop
	local fittingEquipped = {}

	-- returns nil for no fitting, or cost of fitting clothes
	local getFittingCost = ||do
		local fittingCost
		for fitEnt,fitPerEnt in pairs(fittingEquipped) do
			for equipField, item in pairs(fitPerEnt) do
				fittingCost ??= 0
				fittingCost += (item.price or 0) * modifier
			end
		end
		return fittingCost
	end

	local moneyWin = Window{
		client = client,
		refresh = |:|do
			local lines = table()

			lines:insert('$'..tostring(client.gold))

			local fittingCost = getFittingCost()
			if fittingCost then
				lines:insert{
					text = '($'..fittingCost..')',
					color = || colors.green,
				}
			end

			self:setLines(lines)
			self.pos.x = UI.size.x - self.size.x - 1
			self.pos.y = #lines
			self:refreshBorder()
			return self
		end,
	}:refresh()

	local buySellWin = Window{
		client = client,
		pos = {1,1},
		-- on-close, close the moneyWin also
		close = |:|do
			moneyWin:close()
			Window.close(self)
		end,
		lines = {
			{
				text = 'Buy',
				onSelect = ||do
					local buyWin
					buyWin = Window{
						client = client,
						refresh= |:| do
							self:setLines(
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
									local itemPrice = math.ceil(item.price * modifier)
									return {
										-- show backpack/equipped?
										--text = 'x'..client:getItemCountStr(item)..' $'..itemPrice..' '..item.displayName,
										-- buy shop? just show total
										text = 'x'..client:countItem(item)..' $'..itemPrice..' '..item.displayName,
										onSelect = ||do
											if client.gold < itemPrice then
												client:dialog'Not enough GP!'
											else
												client.gold -= itemPrice
												moneyWin:refresh()
												client:addItem(item)
												buyWin:refresh()
											end
										end,
									}
								end))
							)
							return self
						end,
					}
					buyWin:refresh()	-- separate statement so assignment can finish and I can use 'buyWin' var scope within :refresh
					-- which,... I could use 'self' ...but then for readability's sake I'd have to always remmber which block which 'self' belongs to, which gets tough with nesting of windows callbacks ...
					-- and these are all singletons wrt the openShopMenu() function, so I'll just refer to them as their singleton names
					-- necessary or just return?
					--fork(|| buyWin:doModal())
				end,
			},
			{
				text = 'Sell',
				onSelect = ||do
					local sellWin
					sellWin = Window{
						client = client,
						refresh = |:|do
							sellWin:setLines(client.backpack:mapi(|entry,_,t|do
								local price = entry.item.price
								-- don't sell "items" with no price (i made espers items to lump everything into one giant bureaucracy)
								if type(price) ~= 'number' then return end
								return {
									-- show backpack/equipped?
									--text = 'x'..client:getItemCountStr(entry.item)..' $'..price..' '..entry.item.displayName,
									-- sell shop? just show backpack (i.e. sellable)
									text = 'x'..select(2, client:countItem(entry.item))..' $'..price..' '..entry.item.displayName,
									onSelect = ||do
										client.gold += price
										moneyWin:refresh()
										client:removeItem(entry.item)
										sellWin:refresh()
									end,
								}, #t+1
							end))
							return self
						end
					}
					sellWin:refresh()
					-- what's the dif between this fork to wait for close, and ... nothing?
					--fork(|| sellWin:doModal())
				end,
			},
			{
				text = 'Fitting Room',
				onSelect = |:|do
					-- 0) create stat window
					-- 1) pick army member
					-- 2) pick equip slot
					-- 3) bring up the store purchase list
					-- (how to un-equip?)
					-- tempting to use ArmyWindow but too many differences...

					-- similar to ArmyWindow

					local statWin
					local equipEnt = army.ents[1]

					-- call when army win opens or cursor moves
					local refreshStatWin = |:|do
						local ent = equipEnt
						if ent then
							if statWin then
								statWin.ent = ent
								statWin:refresh()
							else
								local StatWindow = require 'window.stat'
								statWin = StatWindow{
									client = client,
									ent = ent,
								}
								winstack:removeObject(statWin)
								winstack:insert(#winstack, statWin)
							end
						else
							if statWin then
								statWin:close()
								statWin = nil
							end
						end
					end

					local armyWin
					armyWin = Window{
						client = client,
						close = |:|do
							local promptWin
							local closeWins = ||do
								promptWin?:close()
								moneyWin:refresh()
								statWin?:close()
								Window.close(self)
							end

							-- prompt to pay
							local fittingCost = getFittingCost()

							if not fittingCost then
								closeWins()
								return
							end

							promptWin = Window{
								client = client,
								lines = {
									{
										text = "That'll be $"..fittingCost,
										cantSelect = true,
									},
									{
										text = 'Ok',
										onSelect = ||do
											if client.gold < fittingCost then
												Window{client=client, lines={'Not enough GP!'}}
												-- and don't close this prompt, i.e. don't use client:prompt ...
											else
												-- pay for it
												client.gold -= fittingCost

												-- clear fittingEquipped so you don't have to buy it again
												fittingEquipped = {}
												for _,ent in ipairs(army.ents) do
													if ent then fittingEquipped[ent] = {} end
												end

												closeWins()
											end
										end,
									},
									{
										text = "Nevermind, put it back, I don't want it",
										onSelect = ||do
											-- remove fit equipment
											for fitEnt,fitPerEnt in pairs(fittingEquipped) do
												for equipField,item in pairs(fitPerEnt) do
													fitEnt:setEquip(equipField, nil)
												end
											end
											fittingEquipped = {}
											for _,ent in ipairs(army.ents) do
												if ent then fittingEquipped[ent] = {} end
											end
											-- TODO put the old equipment back on again
											closeWins()
										end,
									},
									{
										text = 'Let me keep trying on items...',
										onSelect = ||do
											promptWin:close()
										end,
									},
								},
							}
						end,
						refresh = |:|do
							local lines = table()
							for indexInArmy,ent in ipairs(army.ents) do
								lines:insert{
									text = ' ' .. (ent and ent.name or ''),
									onMove = ||do
										equipEnt = ent
										refreshStatWin()
									end,
									onSelect = ||do
										if not ent then return end

										-- assert equals equipEnt?
										-- assign equipEnt here?
										-- use equipEnt vs ent?
										fittingEquipped[ent] ??= {}

										-- similar to EquipFieldWindow:
										local equipFieldWin
										local equipFieldIcons = Window.equipFieldIcons
										equipFieldWin = Window{
											client = client,
											refresh = |:|do
												local lines = table()
												local width = 0
												for _,equipField in ipairs(equipEnt.equipFields) do
													local fieldName = equipFieldIcons[equipField] or equipField
													width = math.max(width, #fieldName)
												end
												for _,equipField in ipairs(equipEnt.equipFields) do
													local fieldName = equipFieldIcons[equipField] or equipField
													local s = (' '):rep(width - #fieldName)..fieldName..': '
													local equip = equipEnt[equipField]
													if equip then
														s ..= equip.displayName
													else
														s ..= '[Empty]'
													end
													lines:insert{
														text = s,
														color = || fittingEquipped[equipEnt][equipField] and colors.green or colors.white,
														onSelect = || do
															local chooseBackpackItemWin, chooseShopItemWin

															local refreshTopWinLine = ||do
																local top = winstack:last()
																-- refresh based on whatever we're selected on
																top.selectableLines[top.currentLine]?.onMove?()
															end
															local shopAndBackpackWinUpdate = |:|do
																-- have to re-test...
																if self.hidden then return end
																if self.noInteraction then return end

																Window.update(self)

																if client:btnp'left'
																or client:btnp'right'
																then
																	if winstack:last() == chooseBackpackItemWin then
																		winstack:removeObject(chooseShopItemWin)
																		winstack:insert(chooseShopItemWin)
																	elseif winstack:last() == chooseShopItemWin then
																		winstack:removeObject(chooseBackpackItemWin)
																		winstack:insert(chooseBackpackItemWin)
																	else
																		error'how did you get here?'
																	end
																	refreshTopWinLine()
																end
															end
															local shopAndBackpackWinClose = |:|do
																statWin:refresh()
																equipFieldWin:refresh()	-- to update items and maybe colors ...
																moneyWin:refresh()		-- in case fit changed
																Window.close(chooseBackpackItemWin)
																Window.close(chooseShopItemWin)
															end
															local setEquipEntItem = |item, fromShop| do
																if not fittingEquipped[equipEnt][equipField] then
																	-- we removed an item that belonged to us
																	client:addItem(equipEnt[equipField])
																end
																equipEnt:setEquip(equipField, nil)
																fittingEquipped[equipEnt][equipField] = nil

																if fromShop then
																	fittingEquipped[equipEnt][equipField] = item
																else
																	client:removeItem(item)
																end
																equipEnt:setEquip(equipField, item)

																shopAndBackpackWinClose()
															end


															local ChooseEquipItemWindow = require 'window.chooseequipitem'
															chooseBackpackItemWin = Window{
																client = client,

																-- position this one down a bit so we don't overlap the $$$ menu
																-- (should I just inline this whole equipfield file?)
																pos = vec2(math.floor(UI.size.x / 2), 3),

																-- let left/right switch
																update = shopAndBackpackWinUpdate,
																close = shopAndBackpackWinClose,

																-- necessary? or it never refreshes beyond the first
																refresh = |:|do
																	local nullItem = {displayName='-None-'}
																	self:setLines(
																		table{
																			{
																				text = ' \207 Backpack Items \206',
																				cantSelect = true,
																			},
																		}:append(
																			table{{item=nullItem, count=1}}
																			:append(client.backpack)
																			:mapi(|entry,i,t| do
																				local item = entry.item
																				local text = item.displayName..' x'..client:getItemCountStr(entry.item)
																				if item == nullItem then item = nil end
																				-- filter out unequippable?
																				if item and not equipEnt:canEquip(equipField, item) then return end
																				return {
																					text = text,
																					onMove = || statWin:refresh(equipField, item),
																					-- grey out unequippable?
																					--disabled = || item and not equipEnt:canEquip(equipField, item),
																					onSelect = || setEquipEntItem(item),
																				}, #t+1
																			end)
																		)
																	)
																	return self
																end,
															}

															-- now also, open the shop buy window here ...
															-- (this is similar to the buyWin above...)
															chooseShopItemWin = Window{
																client = client,
																pos = vec2(math.floor(UI.size.x / 2) - 1, chooseBackpackItemWin.pos.y + 2),
																update = shopAndBackpackWinUpdate,
																close = shopAndBackpackWinClose,
																refresh = |:|do
																	-- get shop items that equipEnt can equip
																	local items = table.mapi(shop, |itemName| items![itemName])
																		:filteri(|item| equipEnt:canEquip(equipField, item))

																	self:setLines(
																		table{
																			{
																				text = ' \207 '..shop.shopType..' Shop Items \206',
																				cantSelect = true,
																			},
																		}:append(items:mapi(|item,_,t| do
																			local itemPrice = math.ceil(item.price * modifier)
																			return {
																				text = 'x'..client:getItemCountStr(item)..' $'..itemPrice..' '..item.displayName,

																				-- same as ChooseEquipItemWindow
																				-- except keep track of how much we're charging so far

																				onMove = || statWin:refresh(equipField, item),
																				onSelect = || setEquipEntItem(item, true),
																			}, #t+1
																		end))
																	)
																	return self
																end,
															}

															chooseBackpackItemWin:refresh()
															chooseShopItemWin:refresh()
															refreshTopWinLine()
															-- TODO and make left/right swap between them

														end,
													}
												end
												self:setLines(lines)
												return self
											end,
										}
										equipFieldWin :refresh()
									end,
									onDraw = ent and |line, x, y, sel|do
										client.drawJob(
											ent,
											ent.job,
											self.border.min.x << 3,
											y + 8,
											sel and 'cheer' or 'stand',
											ent.palette,
											ent.paletteOffset
										)
									end,
								}
								lines:insert{
									text = ent and (' Level: '..tostring(ent.level)) or '',
									cantSelect = true,
								}
								lines:insert{
									text = ent and (' HP: '..tostring(ent.hp)..'/'..tostring(ent.hpMax)) or '',
									cantSelect = true,
								}
								lines:insert{
									text = ent and (' MP: '..tostring(ent.mp)..'/'..tostring(ent.mpMax)) or '',
									cantSelect = true,
								}
							end
							self:setLines(lines)
							refreshStatWin()
							return self
						end,
					}
					armyWin:refresh()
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
