#!/usr/bin/env rua

local gamepath = arg[1]
local game = gamepath and require 'ff6'((assert(path(gamepath):read())))

-- chdir to the script's location
path(arg[0]):getdir():cd()

game ??= require 'ff6'((assert(path'../../../ff6/ff3usa.sfc':read())))
	or error("couldn't load game")

local esperfn = path'../src/ff6/espers.lua'
local f = assert(esperfn:open'w')
local fprint = |...|do
	for i=1,select('#', ...) do
		if i > 1 then f:write'\t' end
		f:write(tostring((select(i, ...))))
	end
	f:write'\n'
	f:flush()
end

local esperCharModifier = {
	{onLevelUp='|char| do char.hpMax *= 1.1 end'},
	{onLevelUp='|char| do char.hpMax *= 1.3 end'},
	{onLevelUp='|char| do char.hpMax *= 1.5 end'},
	{onLevelUp='|char| do char.mpMax *= 1.1 end'},
	{onLevelUp='|char| do char.mpMax *= 1.3 end'},
	{onLevelUp='|char| do char.mpMax *= 1.5 end'},
	{onLevelUp='|char| do char.hpMax *= 2 end'},
	{onExpGain='|exp| math.floor(exp * 1.3)'},			-- TODO - onLevelUp = function(exp) return math.floor(exp * 1.3) end
	{onExpGain='|exp| math.floor(exp * 1.5)'},			-- TODO - onLevelUp = function(exp) return math.floor(exp * 1.5) end
	{onLevelUp='|char| do char.physPower += 1 end'},
	{onLevelUp='|char| do char.physPower += 2 end'},
	{onLevelUp='|char| do char.speed += 1 end'},
	{onLevelUp='|char| do char.speed += 2 end'},
	{onLevelUp='|char| do char.stamina += 1 end'},
	{onLevelUp='|char| do char.stamina += 2 end'},
	{onLevelUp='|char| do char.magicPower += 1 end'},
	{onLevelUp='|char| do char.magicPower += 2 end'},
}

fprint'return {'
for i=0,game.numEspers-1 do
	local esper = game.espers + i
	fprint('\t{')
	fprint('\t\tname = '..('%q'):format(game.getEsperName(i))..',')
	fprint('\t\tdesc = '..('%q'):format(game.gamezstr(game.esperDescBase + game.esperDescOffsets[i]))..',')
	fprint('\t\ttype = "Accessory",')
	fprint('\t\tjobsCanUse = "any",')
	fprint('\t\tspells = {')
	for j=0,4 do
		local learn = esper.spellLearn.s + j
		if learn.spell.i < 0xff then
			fprint('\t\t\t{rate='..learn.rate..', spell="'..game.getSpellName(learn.spell.i)..'"},')
		end
	end
	fprint('\t\t},')
	local bonus = esperCharModifier[esper.bonus.i+1]
	if bonus then
		for k,v in pairs(bonus) do
			fprint('\t\t'..k..' = '..v..',')
		end
	end
	fprint'\t},'
end
fprint'}'

f:close()
