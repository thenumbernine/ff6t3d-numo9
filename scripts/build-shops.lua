#!/usr/bin/env rua
--[[
generates src/ff6/shops.lua
--]]

local gamepath = arg[1]
local game = gamepath and require 'ff6'((assert(path(gamepath):read())))

path(arg[0]):getdir():cd()	-- chdir to the script's location

game ??= require 'ff6'((assert(path'../../../ff6/ff3usa.sfc':read())))
	or error("couldn't load game")

local f = assert(path'../src/ff6/shops.lua':open'w')
local fprint = |...|do
	for i=1,select('#', ...) do
		if i > 1 then f:write'\t' end
		f:write(tostring((select(i, ...))))
	end
	f:write'\n'
	f:flush()
end

fprint'-- generated from scripts/build-shops.rua'
fprint()

local shopStrs = table()
for i=0,game.countof(game.shops)-1 do
	local shop = game.shops + i
	local s = '{'
	local sep = ''

	local shopType = shop.shopinfo.shopType
	local shopTypeDesc = shopType > 0 and game.shopTypes[1+shopType] or nil
	if shopTypeDesc then
		s ..= sep..'shopType='..tolua(shopTypeDesc)
		sep = ', '
	end

	local priceType = shop.shopinfo.priceType
	if priceType == 1 then
		s ..= sep..'modifier=2'
		sep = ', '
	elseif priceType == 2 then
		s ..= sep..'modifier=.5'
		sep = ', '
	elseif priceType == 3 then
		s ..= sep..'modifier=.5, modRoyalsOnly=true'
		sep = ', '
	end
	for i=0,shop.items.dim-1 do
		local item = shop.items.s[i].i
		if item < 0xff then
			s ..= sep..tolua(tostring(game.itemNames[item]))
			sep = ', '
		end
	end
	s ..= '}'
	shopStrs[1+i] = s
end
while shopStrs:last() == '{}' do
	shopStrs:remove()
end
fprint'local shops = {'
for i,s in ipairs(shopStrs) do
	fprint('\t'..s..',')
end
fprint'}'
fprint()

fprint'return shops'

f:close()
