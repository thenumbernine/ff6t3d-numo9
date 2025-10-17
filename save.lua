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

- player:
	- gold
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
	
		local pushbyte = |x| do
			poke(addr, x)
			addr += 1
		end
		local pushword = |x| do
			pokew(addr, x)
			addr += 2
		end
		local pushlong = |x| do
			pokel(addr, x)
			addr += 4
		end
		local pushitem = |item| do
			local i = (table.find(items, item) or 0) - 1
			-- how many max items? 64k?
			pushword(i)
		end

		pushword(currentSaveVer)

		-- then save units
		local allEnts = table():append(self.armies:mapi(|army| army.ents):unpack())
		if #allEnts > Client.maxTeamSize then
			trace'!!! how did you get so many units in your team? !!!'
			allEnts = allEnts:sub(1, Client.maxTeamSize)
		end
		for _,ent in ipairs(allEnts) do
			-- name
			-- TODO strcpy(addr, str) for copying from string to mem
			for i=0,BattleEnt.maxNameLen-1 do
				pushbyte(ent.name:byte(i+1) or 0)
			end
			pushbyte((BattleEnt.genders:find(ent.gender) or 0) - 1)
			pushbyte(ent.level)
			pushword(ent.hp)
			pushword(ent.hpMax)
			pushword(ent.mp)
			pushword(ent.mpMax)
			pushlong(ent.exp)
			-- current attributes or nah?
			pushbyte(ent.speed)
			pushbyte(ent.move)
			pushbyte(ent.jump)
			pushbyte(ent.hitChance)
			pushbyte(ent.vigor)
			pushbyte(ent.speed)
			pushbyte(ent.stamina)
			pushbyte(ent.physPower)
			pushbyte(ent.magicPower)
			pushbyte(ent.physDefense)
			pushbyte(ent.magicDefense)
			pushbyte(ent.physEvade)
			pushbyte(ent.magicEvade)
			-- equip
			for _,field in ipairs(BattleEnt.equipFields) do
				pushitem(ent[field])
			end
			-- job
			-- max jobs? 64k?
			-- does table.find work for non-integer keys?
			local jobIndex = table.find(jobs, self.job)
			pushword(jobIndex)
			-- skills
			for _,field in ipairs(BattleEnt.skillFields) do
				local i = (table.find(skills, ent[field]) or 0) - 1
				-- max skills 64k
				pushword(i)
			end
			-- TODO job skills learn stuff, which ones youve learned so far
		end

		-- then save armies - which units, in what order
		for i=1,Client.maxTeamSize do
			local army = self.armies[i]
			if not army then
				for j=1,Client.maxArmySize do
					pushbyte(-1)
				end
				pushbyte(-1)
			else
				-- army unit indexes in player ent list
				for j=1,Client.maxArmySize do
					local ent = army.ents[j]
					local index = (allEnts:find(ent) or 0) - 1
					pushbyte(index)
				end
				-- leader index in army
				local index = (army.ents:find(army.leader) or 0) - 1
				pushbyte(index)
			end
		end

		local player = self.player
		pushlong(player.gold)
		-- ok no hate but ... max # unique items ....
		for i=1,256 do
			local entry = player.backpack[i]
			if entry then
				pushitem(entry.item)
				pushword(entry.count)
			else
				pushword(0)	-- push a 0 of the type of item
				pushword(0)	-- and 0 for count
			end
		end
		-- then save items ...
		-- TODO move items from army to ... new Player class
		-- make Player have client or be AI flagged
	end
end, |err| do
	trace(err..'\n'..traceback())
end)
