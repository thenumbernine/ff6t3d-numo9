-- not sure how to do save load so here this is

--[[
what to save?

- save file version

- characters
	- stats
	- equipment
	- skills

	(in the original srm file:)
	00        1       ID image ptr
	01        1       ID image ptr
	02        6       character name (0x80 = 'A')
	08        1       level
	09        2       current HP
	0b        2       maximum HP
	0d        2       current MP
	0f        2       maximum MP
	11        3       experience
	14        2       attribute (see above)
	16        1       first menu \
	17        1        second     \
	18        1        third        (see *menu)
	19        1        fourth   __/
	1a        1       vigor
	1b        1       speed
	1c        1       stamina
	1d        1       magic power
	1e        1       equipped esper (see *esper)
	1f        1       weapon   \
	20        1       shield    \
	21        1       helmet        (see *item)
	22        1       armor
	23        1       relic 1   /
	24        1       relic 2  /

- armies:
	- which chars in each army

- team overall:
	- items	- 256 bytes total
		- id # (0-255)
		- count (0-255)
--]]
xpcall(||do
	local currentSaveVer = 1

	local persistBlobAddr = blobaddr'persist'
	local persistBlobSize = blobsize'persist'

	assert.ge(persistBlobSize, 2, "Where's the save file version info? Save files disasbled.")

	Client.load = |:|do
		local addr = persistBlobAddr
		local saveVer = peekw(addr)
		assert.eq(saveVer, 1, "incompatible save file version")
		-- TODO mapping per field from dif save file versions / version-ranges
		addr += 2

	end

	Client.save = |:|do
		if self.battle then
			-- or how about dialog popup? or assertion, this shouldnt happen
			trace("you can't save mid-battle")
			return
		end

		local addr = persistBlobAddr
		poke(addr, currentSaveVer)
		addr += 2

		-- then save units
		local allEnts = table():append(self.armies:mapi(|army| army.ents):unpack())
		if #allEnts > Client.maxTeamSize then
			trace'!!! how did you get so many units in your team? !!!'
			allEnts = allEnts:sub(1, Client.maxTeamSize)
		end
		for i,ent in ipairs(allEnts) do
			-- name
			-- TODO strcpy(addr, str) for copying from string to mem
			for i=0,BattleEnt.maxNameLen-1 do
				poke(addr, ent.name:byte(i+1) or 0)
				addr += 1
			end
			poke(addr, BattleEnt.genders:find(ent.gender))
			poke(addr, ent.level) addr += 1
			pokew(addr, ent.hp) addr += 2
			pokew(addr, ent.hpMax) addr += 2
			pokew(addr, ent.mp) addr += 2
			pokew(addr, ent.mpMax) addr += 2
			pokel(addr, ent.exp) addr += 4
			-- current attributes or nah?
			poke(addr, ent.speed) addr += 1
			poke(addr, ent.move) addr += 1
			poke(addr, ent.jump) addr += 1
			poke(addr, ent.hitChance) addr += 1
			poke(addr, ent.vigor) addr += 1
			poke(addr, ent.speed) addr += 1
			poke(addr, ent.stamina) addr += 1
			poke(addr, ent.physPower) addr += 1
			poke(addr, ent.magicPower) addr += 1
			poke(addr, ent.physDefense) addr += 1
			poke(addr, ent.magicDefense) addr += 1
			poke(addr, ent.physEvade) addr += 1
			poke(addr, ent.magicEvade) addr += 1
			-- equip
			for _,field in ipairs(BattleEnt.equipFields) do
				local i = (items:find(ent[field]) or 0) - 1
				-- how many max items? 64k?
				pokew(addr, i)	addr += 2
			end
			-- job
			-- max jobs? 64k?
			-- does table.find work for non-integer keys?
			local jobIndex = table.find(jobs, self.job)
			pokew(addr, jobIndex) addr += 2
			-- skills
			for _,field in ipairs(BattleEnt.skillFields) do
				local i = (skills:find(ent[field]) or 0) - 1
				-- max skills 64k
				pokew(addr, i) i += 2
			end
			-- TODO job skills learn stuff, which ones youve learned so far
		end

		-- then save armies - which units, in what order

		-- then save items ...
		-- TODO move items from army to ... new Player class
		-- make Player have client or be AI flagged
	end
end, |err| do
	trace(err..'\n'..traceback())
end)
