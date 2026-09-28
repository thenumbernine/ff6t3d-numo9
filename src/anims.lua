local class = require 'ext.class'
local range = require 'ext.range'
local vec2 = require 'vec.vec2'
local applyNamedFields = require 'util'.applyNamedFields
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName

local setindex = |t,...|do
	for i=1,select('#', ...) do
		t[i] = select(i, ...)
	end
end
local numAngles = 8
local SeqFrame = class()
SeqFrame.init=|:,f|do
	if type(f) == 'string' then
		for j=1,numAngles do
			self[j] = {frame=f}
		end
	elseif type(f) == 'table' then
		-- convert frames from meta to info
		for k,v in pairs(f) do
			if not ({n=1,ne=1,e=1,se=1,s=1,sw=1,w=1,nw=1})[k] then error("got an unknown key: "..tostring(k)) end
			assert.type(v, 'string')
			f[k] = {frame=v}
		end

		-- see how we should fill in the gaps ...
		if f.nw and f.sw then
			if f.n and f.w and f.s then
				-- n nw w sw s

				-- hmm, we want our 8-sided sprites 1/16th shifted ...
				-- this might mean angle ranges ...
				local ne = {hflip=true, frame=f.nw.frame}
				local e = {hflip=true, frame=f.w.frame}
				local se = {hflip=true, frame=f.sw.frame}
				setindex(self, f.s, se, e, ne, f.n, f.nw, f.w, f.sw)
			else
				-- nw sw

				local se = {hflip=true, frame=f.sw.frame}
				local ne = {hflip=true, frame=f.nw.frame}
				setindex(self, se, se, ne, ne, f.nw, f.nw, f.sw, f.sw)
			end
		elseif f.w and not f.e and not f.n and not f.s then
			-- w

			local east = {hflip=true, frame=f.w.frame}
			setindex(self, east, east, east, east, f.w, f.w, f.w, f.w)
		elseif f.e and not f.w and not f.n and not f.s then
			-- e

			local west = {hflip=true, frame=f.e.frame}
			setindex(self, f.e, f.e, f.e, f.e, west, west, west, west)
		elseif f.w and not f.e and f.n and f.s then
			-- n w s

			local east = {hflip=true, frame=f.w.frame}
			setindex(self, f.s, east, east, f.n, f.n, f.w, f.w, f.s)
		elseif not f.w and not f.e and f.n and f.s then
			-- n s
			setindex(self, f.s, f.s, f.n, f.n, f.n, f.n, f.s, f.s)
		else
			error("can't handle that configuration")
		end
	else
		error("don't know how to handle frame type "..type(f))
	end

	for i=1,8 do
		assert.type(self[i], 'table')
		assert.type(self[i].frame, 'string')
	end
end
SeqFrame.forAngle=|:,deg|do
	deg %= 360
	deg /= 360
	deg *= 8
	deg = math.floor(deg)
	return self[deg+1]
end

-- table for each animation-class, list of animation-sequences (list of frame-names per direction)
local charSeqs = {
	stand = {
		SeqFrame{n='standu', s='standd', w='standl'},
	},
	walk = {
		SeqFrame{n='walku1', s='walkd1', w='walkl1'},
		SeqFrame{n='standu', s='standd', w='standl'},
		SeqFrame{n='walku2', s='walkd2', w='walkl2'},
		SeqFrame{n='standu', s='standd', w='standl'},
	},
	waitForCast = {
		SeqFrame{w='cast1'},
		SeqFrame{w='cast2'},
	},
	cast = {
		SeqFrame{w='handsupl1'},
		SeqFrame{w='handsupl2'},
	},
	pain = {
		SeqFrame{w='pain'},
	},
	waitForAttack = {
		SeqFrame{w='ready'},
	},
	attack = {
		SeqFrame{w='swing'},
		SeqFrame{w='walkl1'},
	},
	handsup = {
		SeqFrame{n='handsupu', s='handsupd', w='handsupl1'},
	},
	hurt = {
		SeqFrame'wound',
	},
	dead = {
		SeqFrame'dead',
	},
	cheer = {
		SeqFrame{n='standu', s='standd', w='standl'},
		SeqFrame{n='handsupu', s='handsupd', w='handsupl1'},
	},
	blink = {
		SeqFrame{n='standu', s='eyesclosed', w='eyesclosedl'},
		SeqFrame{n='standu', s='standd', w='standl'},
	},
	wave = {
		SeqFrame{n='waveu1', s='waved1'},
		SeqFrame{n='waveu2', s='waved2'},
	},
}

--[[
args:
	name
	sprite
	size = vec2
--]]
local buildStillAnim=|args|do
	local anim = {
		name = args!.name,
		frames = {
			stand = {
				spriteIndex = args!.sprite,
				spriteWidth = args!.size.x,
				spriteHeight = args!.size.y,
			},
		},
		seqs = {
			stand = {
				SeqFrame'stand',
			},
		},
	}
	anim.frame0 = anim.frames!.stand
	anim.seq0 = anim.seqs!.stand
	return anim
end

local charFrameNamesForSize = {
	[40] = table{
		'walkd1',
		'standd',
		'walkd2',
		'walku1',
		'standu',
		'walku2',
		'walkl1',
		'standl',
		'walkl2',

		'wound',

		'ready',
		'pain',
		'stand',
		'swing',
		'handsupl1',
		'handsupl2',
		'cast1',
		'cast2',
		'dead',
		'eyesclosed',

		'winkd',
		'eyesclosedl',
		'handsupd',
		'handsupu',
		'growl',
		'waved1',
		'waved2',
		'waveu1',
		'waveu2',
		'laugh1',

		'laugh2',
		'startled',
		'sadd',
		'sadu',
		'sadl',
		'peeved',
		'finger1',
		'finger2',
		--'jikuu',	-- wait does "jikuu" mean "joke" ?
		'tent',

		'dead2',
	},
	[9] = {
		'walkd1',
		'standd',
		'walkd2',
		'walku1',
		'standu',
		'walku2',
		'walkl1',
		'standl',
		'walkl2',
	},
	[1] = {
		'standd',
	},
}


local buildCharAnim=|name,sheetFrameIndex,frameCount|do
	frameCount = frameCount or 40
	local charFrameNames = charFrameNamesForSize![frameCount]
	assert.le(frameCount, #charFrameNames)
	local sheetIndex = math.floor(sheetFrameIndex / 160)
	local offsetInSheet = sheetFrameIndex % 160
	-- frames
	-- key = frame name
	-- value = spriteIndex, spriteWidth, spriteHeight
	local frames = table.mapi(charFrameNames, |name,frameIndexPlus1|do
		local frameIndex = frameIndexPlus1 - 1
		frameIndex += offsetInSheet
		local tx = frameIndex & 0xf
		local ty = frameIndex >> 4
		local u = tx << 1
		local v = ty * 3
		local spriteIndex = u | v << 5 | sheetIndex << 10
		return {
			spriteIndex = spriteIndex,
			spriteWidth = 2,
			spriteHeight = 3,
		}, name
	end):setmetatable(nil)

	local seqs = table.union({}, charSeqs)
	-- while I'm here, how about some sequences for single-frames
	-- how else should I specify to use these?
	for frameIndexPlus1,frameName in ipairs(charFrameNames) do
		local frameIndex = frameIndexPlus1 - 1
		seqs['frame'..frameIndex]  = {
			range(numAngles):mapi(|| {frame=frameName}):setmetatable(SeqFrame),
		}
	end

	local anim = {
		name = name,
		frames = frames,
		seqs = seqs,
	}
	anim.frame0 = anim.frames!.standd
	anim.seq0 = anim.seqs!.stand
	return anim
end

local anims
do
	local i = 0
	-- +:= returns the value *after* increment
	-- do I need to introduce ++i and i++ operators?
	local inc = |d| do
		local oldi = i
		i += d
		return oldi, d
	end
	anims = {
		-- sheet 0
		buildCharAnim('terra', inc(40)),
		buildCharAnim('locke', inc(40)),	-- in 8x8 tiles, 16 tiles right, 6 tiles down
		buildCharAnim('cyan', inc(40)),
		buildCharAnim('shadow', inc(40)),
		-- sheet 1
		buildCharAnim('edgar', inc(40)),
		buildCharAnim('sabin', inc(40)),
		buildCharAnim('celes', inc(40)),
		buildCharAnim('strago', inc(40)),
		-- sheet 2
		buildCharAnim('relm', inc(40)),
		buildCharAnim('setzer', inc(40)),
		buildCharAnim('mog', inc(40)),
		buildCharAnim('gau', inc(40)),
		-- sheet 3
		buildCharAnim('gogo', inc(40)),
		buildCharAnim('umaro', inc(40)),
		buildCharAnim('soldier', inc(40)),
		buildCharAnim('imp', inc(40)),
		-- sheet 4
		buildCharAnim('leo', inc(40)),
		buildCharAnim('banon', inc(40)),
		buildCharAnim('morphed_terra', inc(40)),
		buildCharAnim('merchant', inc(40)),
		-- sheet 5
		buildCharAnim('ghost', inc(40)),
		buildCharAnim('kefka', inc(40)),
		buildCharAnim('gestahl', inc(9)),
		buildCharAnim('elder', inc(9)),
		buildCharAnim('man', inc(9)),
		buildCharAnim('dog', inc(9)),
		buildCharAnim('celes_in_dress', inc(9)),
		buildCharAnim('scholar', inc(9)),
		buildCharAnim('draco', inc(9)),
		buildCharAnim('arvis', inc(9)),
	}
	i = 6 * 160	-- sheet 6
	table.append(anims, {
		buildCharAnim('returner', inc(9)),
		buildCharAnim('ultros', inc(9)),
		buildCharAnim('gau_dressed_up', inc(9)),
		buildCharAnim('hooker', inc(9)),
		buildCharAnim('figaro_chancellor', inc(9)),
		buildCharAnim('clyde', inc(9)),
		buildCharAnim('matron', inc(9)),
		buildCharAnim('blonde', inc(9)),
		buildCharAnim('boy', inc(9)),
		buildCharAnim('girl', inc(9)),
		buildCharAnim('bird', inc(9)),
		buildCharAnim('brunette', inc(9)),
		buildCharAnim('woman', inc(9)),
		buildCharAnim('opera_impressario', inc(9)),
		buildCharAnim('elder_esper', inc(9)),
		buildCharAnim('madiun', inc(9)),
		buildCharAnim('seigfreid', inc(9)),
	})
	i = 7 * 160	-- sheet 7
	table.append(anims, {
		buildCharAnim('cid', inc(9)),
		buildCharAnim('maduin_or_idk', inc(9)),
		buildCharAnim('zozo_thief', inc(9)),
		buildCharAnim('another_madiun_or_idk', inc(9)),
		buildCharAnim('lone_wolf_or_esper', inc(9)),
		buildCharAnim('narshe_guard', inc(9)),
		buildCharAnim('phantom_train_conductor', inc(9)),
		buildCharAnim('sailor', inc(9)),
		buildCharAnim('bubbles_the_esper', inc(9)),
		buildCharAnim('another_lone_wolf', inc(9)),
		buildCharAnim('dragon', inc(9)),
		buildCharAnim('fish', inc(9)),
		buildCharAnim('some_guard', inc(9)),
		buildCharAnim('daryl', inc(9)),
		buildCharAnim('hidon_or_chupon', inc(9)),
		buildCharAnim('emperial_elite_guard', inc(9)),
		-- 1x animations:
		buildCharAnim('ramuh', inc(1)),
		buildCharAnim('riding_returner', inc(1)),
		buildCharAnim('celes_in_chains', inc(1)),
		buildCharAnim('gau_dressed_1', inc(1)),
		buildCharAnim('gau_dressed_2', inc(1)),
		buildCharAnim('king_doma', inc(1)),
		buildCharAnim('number_128', inc(1)),
		buildCharAnim('magi_warrior_1', inc(1)),
		buildCharAnim('skull_statue', inc(1)),
		buildCharAnim('ifrit', inc(1)),
		buildCharAnim('phantom', inc(1)),
		buildCharAnim('shiva', inc(1)),
		buildCharAnim('unicorn', inc(1)),
		buildCharAnim('bismark', inc(1)),
		buildCharAnim('carbuncl', inc(1)),
		buildCharAnim('shoat', inc(1)),
	})
	i = 8 * 160	-- sheet 8
	table.append(anims, {
		buildCharAnim('owzer_1', inc(1)),
		buildCharAnim('owzer_2', inc(1)),
		buildCharAnim('blackjack', inc(1)),
		buildCharAnim('dead_figaro_guard', inc(1)),
		buildCharAnim('number_024', inc(1)),
		buildCharAnim('treasure_chest', inc(1)),
		buildCharAnim('magi_warrior_2', inc(1)),
		buildCharAnim('atma', inc(1)),
		buildCharAnim('small_statue', inc(1)),
		buildCharAnim('flowers', inc(1)),
		buildCharAnim('envelope', inc(1)),
		buildCharAnim('plant', inc(1)),
		buildCharAnim('magicite', inc(1)),
		buildCharAnim('book', inc(1)),
		buildCharAnim('baby', inc(1)),
		buildCharAnim('question_mark', inc(1)),
		buildCharAnim('exclamation_point', inc(1)),
		buildCharAnim('slave_crown', inc(1)),
		buildCharAnim('opera_4t_weight', inc(1)),
		buildCharAnim('bird_w_bandana', inc(1)),
		buildCharAnim('eyes_in_dark', inc(1)),
		buildCharAnim('banadana', inc(1)),
		buildCharAnim('empty', inc(1)),
		buildCharAnim('bird_fly_left', inc(1)),
		buildCharAnim('bird_fly_up', inc(1)),
		buildCharAnim('big_sparkle', inc(1)),
		buildCharAnim('multiple_sparkles', inc(1)),
		buildCharAnim('small_sparkles', inc(1)),
		buildCharAnim('coin', inc(1)),
		buildCharAnim('rat', inc(1)),
		buildCharAnim('turtle', inc(1)),
		buildCharAnim('small_bird_flying_up', inc(1)),
		buildCharAnim('save_point', inc(1)),
		buildCharAnim('flame', inc(1)),
		buildCharAnim('explosion', inc(1)),
		buildCharAnim('tentacle_1', inc(1)),
		buildCharAnim('tentacle_2', inc(1)),
		buildCharAnim('big_switch', inc(1)),
		buildCharAnim('floor_switch', inc(1)),
		buildCharAnim('rock', inc(1)),
		buildCharAnim('crane_hook_c', inc(1)),
		buildCharAnim('elevator', inc(1)),
		buildCharAnim('flying_esper_terra_a1', inc(1)),
		buildCharAnim('flying_esper_terra_a2', inc(1)),
		buildCharAnim('ending_terra_c', inc(1)),
		buildCharAnim('diving_helmet', inc(1)),
		buildCharAnim("guardian_a", inc(1)),
		buildCharAnim("guardian_b", inc(1)),
		buildCharAnim("guardian_c", inc(1)),
		buildCharAnim("crane_hook_b", inc(1)),
		buildCharAnim("guardian_d", inc(1)),
		buildCharAnim("guardian_e", inc(1)),
		buildCharAnim("guardian_f", inc(1)),
		buildCharAnim("crane_hook_a", inc(1)),
		buildCharAnim("magitek_factory_machine", inc(1)),
		buildCharAnim("gate_a", inc(1)),
		buildCharAnim("gate_b", inc(1)),
		buildCharAnim("gate_c", inc(1)),
		buildCharAnim("air_force", inc(1)),
		buildCharAnim("leo's_sword", inc(1)),
		buildCharAnim("magitek_train_car_a", inc(1)),
		buildCharAnim("magitek_train_car_b", inc(1)),
		buildCharAnim("magitek_train_car_c", inc(1)),
		buildCharAnim("magitek_train_car_d", inc(1)),
		buildCharAnim("crane_a", inc(1)),
		buildCharAnim("crane_b", inc(1)),
		buildCharAnim("crane_c", inc(1)),
		buildCharAnim("chadarnook_a", inc(1)),
		buildCharAnim("chadarnook_b", inc(1)),
		buildCharAnim("chadarnook_c", inc(1)),
		buildCharAnim("falcon_a", inc(1)),
		buildCharAnim("falcon_b", inc(1)),
		buildCharAnim("falcon_c", inc(1)),
		buildCharAnim("flying_esper_terra_b", inc(1)),
		buildCharAnim("tritoch", inc(1)),
		buildCharAnim("odin", inc(1)),
		buildCharAnim("goddess_a", inc(1)),
		buildCharAnim("doom_a", inc(1)),
		buildCharAnim("poltergeist_a", inc(1)),
		buildCharAnim("goddess_b", inc(1)),
		buildCharAnim("goddess_c", inc(1)),
		buildCharAnim("doom/poltergeist_b", inc(1)),
		buildCharAnim("doom/poltergeist_c", inc(1)),
		buildCharAnim("ending_terra_a", inc(1)),
		buildCharAnim("ending_terra_b", inc(1)),
		buildCharAnim("small_bird_flying_left", inc(1)),
	})
end

--[[
I used the vanilla game's sprite sheet isntead.
treasure chest sprite is no longer used on generic sheet.
table.insert(anims, buildStillAnim{
	name = 'treasure',
	sprite = (sheetBlobIndexForName!['generic'] << 10) | 2,
	size = vec2(2,2),
})
--]]

do
	local anim = {
		name = 'magitek',
		frames = {
			stand_d = {
				spriteIndex = 0 | (0 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			walk_d_1 = {
				spriteIndex = 4 | (0 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			walk_d_2 = {
				spriteIndex = 8 | (0 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			stand_u = {
				spriteIndex = 0 | (4 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			walk_u_1 = {
				spriteIndex = 4 | (4 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			walk_u_2 = {
				spriteIndex = 8 | (4 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			stand_l = {
				spriteIndex = 0 | (8 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			walk_l_1 = {
				spriteIndex = 4 | (8 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			walk_l_2 = {
				spriteIndex = 8 | (8 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			walk_l_3 = {
				spriteIndex = 12 | (8 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
		},
		seqs = {
			stand = {
				SeqFrame{n='stand_u', s='stand_d', w='stand_l'},
			},
			walk = {
				SeqFrame{n='walk_u_1', s='walk_d_1', w='walk_l_1'},
				SeqFrame{n='stand_u', s='stand_d', w='walk_l_2'},
				SeqFrame{n='walk_u_2', s='walk_d_2', w='walk_l_3'},
				SeqFrame{n='stand_u', s='stand_d', w='walk_l_2'},
			},
		},
	}
	anim.frame0 = anim.frames!.stand_d
	anim.seq0 = anim.seqs!.stand
	table.insert(anims, anim)
end

do
	local anim = {
		name = 'chocobo',
		frames = {
			stand_d = {
				spriteIndex = 0 | (12 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 2,
				spriteHeight = 4,
			},
			walk_d = {
				spriteIndex = 2 | (12 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 2,
				spriteHeight = 4,
			},

			stand_u = {
				spriteIndex = 4 | (12 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 2,
				spriteHeight = 4,
			},
			walk_u = {
				spriteIndex = 6 | (12 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 2,
				spriteHeight = 4,
			},

			stand_l = {
				spriteIndex = 0 | (16 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			walk_l_1 = {
				spriteIndex = 4 | (16 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			walk_l_2 = {
				spriteIndex = 8 | (16 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},

			-- TODO put in another anim or nah?
			head_d = {
				spriteIndex = 10 | (12 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 2,
				spriteHeight = 2,
			},
			head_wark_d = {
				spriteIndex = 8 | (12 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 2,
				spriteHeight = 2,
			},
			head_eyes_closed_d = {
				spriteIndex = 8 | (14 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 2,
				spriteHeight = 2,
			},
			tail_u = {
				spriteIndex = 10 | (14 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 2,
				spriteHeight = 2,
			},
		},
		seqs = {
			stand = {
				SeqFrame{n='stand_u', s='stand_d', w='stand_l'},
			},
			walk = {
				SeqFrame{n='walk_u', s='walk_d', w='walk_l_1'},
				SeqFrame{n='stand_u', s='stand_d', w='stand_l'},

				-- TODO on this frame hflip walk_u and walk_d only
				SeqFrame{n='walk_u', s='walk_d', w='walk_l_2'},

				SeqFrame{n='stand_u', s='stand_d', w='stand_l'},
			},
			head_d = {SeqFrame'head_d'},
			head_wark_d = {SeqFrame'head_wark_d'},
			head_eyes_closed_d = {SeqFrame'head_eyes_closed_d'},
			tail_u = {SeqFrame'tail_u'},
		},
	}
	anim.frame0 = anim.frames!.stand_d
	anim.seq0 = anim.seqs!.stand
	table.insert(anims, anim)
end

do
	local anim = {
		name = 'raft',
		frames = {
			stand_d = {
				spriteIndex = 12 | (0 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},

			stand_l = {
				spriteIndex = 12 | (4 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
		},
		seqs = {
			stand = {
				SeqFrame{n='stand_d', s='stand_d', w='stand_l'},
			},
		},
	}
	anim.frame0 = anim.frames!.stand_d
	anim.seq0 = anim.seqs!.stand
	table.insert(anims, anim)
end

do	-- narshe chimney smoke, palette "Narshe Animations"
	local anim = {
		name = 'ChimneySmoke',
		frames = {
			stand1 = {
				spriteIndex = 0 | (0 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 12,
				spriteHeight = 4,
			},
			stand2 = {
				spriteIndex = 0 | (4 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 12,
				spriteHeight = 4,
			},
			stand3 = {
				spriteIndex = 0 | (8 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 12,
				spriteHeight = 4,
			},
			stand4 = {
				spriteIndex = 0 | (12 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 12,
				spriteHeight = 4,
			},
		},
		seqs = {
			stand = {
				SeqFrame'stand1',
				SeqFrame'stand2',
				SeqFrame'stand3',
				SeqFrame'stand4',
			},
		},
	}
	anim.frame0 = anim.frames!.stand1
	anim.seq0 = anim.seqs!.stand
	table.insert(anims, anim)
end

do	-- narshe pipe steam, palette "Narshe Animations"
	local anim = {
		name = 'PipeSteam',
		frames = {
			stand1 = {
				spriteIndex = 12 | (0 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 2,
				spriteHeight = 2,
			},
			stand2 = {
				spriteIndex = 14 | (0 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 2,
				spriteHeight = 2,
			},
			stand3 = {
				spriteIndex = 12 | (0 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 2,
				spriteHeight = 2,
			},
			stand4 = {
				spriteIndex = 16 | (0 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 2,
				spriteHeight = 2,
			},
		},
		seqs = {
			stand = {
				SeqFrame'stand1',
				SeqFrame'stand2',
				SeqFrame'stand3',
				SeqFrame'stand4',
			},
		},
	}
	anim.frame0 = anim.frames!.stand1
	anim.seq0 = anim.seqs!.stand
	table.insert(anims, anim)
end

do	-- narshe chimney smoke, palette "Narshe Animations"
	local anim = {
		name = 'MineGears',
		frames = {
			stand1 = {
				spriteIndex = 0 | (16 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 6,
				spriteHeight = 6,
			},
			stand2 = {
				spriteIndex = 6 | (16 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 6,
				spriteHeight = 6,
			},
			stand3 = {
				spriteIndex = 12 | (16 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 6,
				spriteHeight = 6,
			},
			stand4 = {
				spriteIndex = 18 | (16 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 6,
				spriteHeight = 6,
			},
		},
		seqs = {
			stand = {
				SeqFrame'stand1',
				SeqFrame'stand2',
				SeqFrame'stand3',
				SeqFrame'stand4',
			},
		},
	}
	anim.frame0 = anim.frames!.stand1
	anim.seq0 = anim.seqs!.stand
	table.insert(anims, anim)
end

do	-- narshe windmill, palette "Narshe Animations"
	local anim = {
		name = 'NarsheWindmill',
		frames = {
			stand1 = {
				spriteIndex = 0 | (22 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 6,
				spriteHeight = 4,
			},
			stand2 = {
				spriteIndex = 6 | (22 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 6,
				spriteHeight = 4,
			},
			stand3 = {
				spriteIndex = 12 | (22 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 6,
				spriteHeight = 4,
			},
			stand4 = {
				spriteIndex = 18 | (22 << 5) | (sheetBlobIndexForName!['Narshe Animations'] << 10),
				spriteWidth = 6,
				spriteHeight = 4,
			},
		},
		seqs = {
			stand = {
				SeqFrame'stand1',
				SeqFrame'stand2',
				SeqFrame'stand3',
				SeqFrame'stand4',
			},
		},
	}
	anim.frame0 = anim.frames!.stand1
	anim.seq0 = anim.seqs!.stand
	table.insert(anims, anim)
end

do	-- narshe mines torch, palette "Narshe Mines"
	local anim = {
		name = 'NarsheMinesTorch',
		frames = {
			stand1 = {
				spriteIndex = 0 | (0 << 5) | (sheetBlobIndexForName!['Narshe Mines'] << 10),
				spriteWidth = 2,
				spriteHeight = 3,
			},
			stand2 = {
				spriteIndex = 2 | (0 << 5) | (sheetBlobIndexForName!['Narshe Mines'] << 10),
				spriteWidth = 2,
				spriteHeight = 3,
			},
			stand3 = {
				spriteIndex = 4 | (0 << 5) | (sheetBlobIndexForName!['Narshe Mines'] << 10),
				spriteWidth = 2,
				spriteHeight = 3,
			},
			stand4 = {
				spriteIndex = 6 | (0 << 5) | (sheetBlobIndexForName!['Narshe Mines'] << 10),
				spriteWidth = 2,
				spriteHeight = 3,
			},
		},
		seqs = {
			stand = {
				SeqFrame'stand1',
				SeqFrame'stand2',
				SeqFrame'stand3',
				SeqFrame'stand4',
			},
		},
	}
	anim.frame0 = anim.frames!.stand1
	anim.seq0 = anim.seqs!.stand
	table.insert(anims, anim)
end

do	-- narshe mines lamp, palette "Narshe Mines"
	local anim = {
		name = 'NarsheMinesLamp',
		frames = {
			stand1 = {
				spriteIndex = 0 | (4 << 5) | (sheetBlobIndexForName!['Narshe Mines'] << 10),
				spriteWidth = 2,
				spriteHeight = 2,
			},
			stand2 = {
				spriteIndex = 2 | (4 << 5) | (sheetBlobIndexForName!['Narshe Mines'] << 10),
				spriteWidth = 2,
				spriteHeight = 2,
			},
			stand3 = {
				spriteIndex = 4 | (4 << 5) | (sheetBlobIndexForName!['Narshe Mines'] << 10),
				spriteWidth = 2,
				spriteHeight = 2,
			},
			stand4 = {
				spriteIndex = 6 | (4 << 5) | (sheetBlobIndexForName!['Narshe Mines'] << 10),
				spriteWidth = 2,
				spriteHeight = 2,
			},
		},
		seqs = {
			stand = {
				SeqFrame'stand1',
				SeqFrame'stand2',
				SeqFrame'stand3',
				SeqFrame'stand4',
			},
		},
	}
	anim.frame0 = anim.frames!.stand1
	anim.seq0 = anim.seqs!.stand
	table.insert(anims, anim)
end

applyNamedFields(anims)

return anims
