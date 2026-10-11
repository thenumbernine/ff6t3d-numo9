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

-- this lines up with the named frames in the game, which are 0-based
local charFrameNames = {
					--everything8215's:
	'walkd1', 		--'walking_down_1', == 0
	'standd',		--'walking_down_2',
	'walkd2',		--'walking_down_3',
	'walku1',		--'walking_up_1',
	'standu',		--'walking_up_2',
	'walku2',		--'walking_up_3',
	'walkl1',		--'walking_left_1',
	'standl',		--'walking_left_2',
	'walkl2',		--'walking_left_3',
	'wound',		--'near_fatal',
	'ready',		--					= 10
	'pain',			--'hit',
	'stand',		--'attacking_1',
	'swing',		--'attacking_2',
	'handsupl1',	--'attacking_3',
	'handsupl2',	--'jumping',
	'cast1',		--'casting_1',
	'cast2',		--'casting_2',
	'dead',			--'dead_vert',
	'eyesclosed',	--'eyes_closed_down',
	'winkd',		--'winking_down',	= 20
	'eyesclosedl',	--'eyes_closed_left',
	'handsupd',		--'arms_up_down',
	'handsupu',		--'arms_up_up',
	'growl',		--'angry',
	'waved1',		--'waving_1_down',
	'waved2',		--'waving_2_down',
	'waveu1',		--'waving_1_up',
	'waveu2',		--'waving_2_up',
	'laugh1',		--'laughing_1',
	'laugh2',		--'laughing_2',	= 30
	'startled',		--'surprised',
	'sadd',			--'head_down_down',
	'sadu',			--'head_down_up',
	'sadl',			--'head_down_left',
	'peeved',		--'head_turned',
	'finger1',		--'wagging_finger_1',
	'finger2',		--'wagging_finger_2',
	'special',
	'tent',
	'dead2',		--'dead_horz', = 40
	'npc_special_1',
	'npc_waving_1',
	'npc_waving_2',
	'npc_head_down_down',
	'npc_special_2',
	'riding_left_1',
	'riding_left_2',
	'ramuh_staff_raised',
	'ramuh_eyes_closed',
	'special_anim_1',
	'special_anim_2',
	'special_anim_3',
	'special_anim_4',
	'opera_singer_mouth_open',
	'opera_singer_mouth_closed',
	'opera_singer_unused',
	'map_sprite_frame_57',	-- == 57
}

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

	stand_ride = {
		SeqFrame{n='standu', s='standd', w='riding_left_1'},
	},
	walk_ride = {
		SeqFrame{n='walku2', s='walkd2', w='riding_left_2'},
		SeqFrame{n='walku1', s='walkd1', w='riding_left_1'},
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


local anims = {}

-- ===========================================================================================
-- == BEGIN AUTO-GENERATED CODE IN ff6/npc_sprites/anims.lua FROM ff6/run-vehicle-sheet.lua ==
-- ===========================================================================================
local charSpriteAnimDesc = [[
terra walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 special tent riding_left_1 riding_left_2
locke walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
cyan walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
_new_sheet_
shadow walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
edgar walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
sabin walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
_new_sheet_
celes walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
strago walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
relm walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
_new_sheet_
setzer walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
mog walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
gau walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
_new_sheet_
gogo walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
umaro walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
soldier walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
_new_sheet_
imp walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent riding_left_1 riding_left_2
leo walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent
banon walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent
morphed_terra walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent
_new_sheet_
merchant walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent
ghost walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent
kefka walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 wound ready pain stand swing handsupl1 handsupl2 cast1 cast2 dead eyesclosed winkd eyesclosedl handsupd handsupu growl waved1 waved2 waveu1 waveu2 laugh1 laugh2 startled sadd sadu sadl peeved finger1 finger2 tent
gestahl walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_1 npc_waving_1 npc_waving_2 npc_head_down_down
elder walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_1 npc_waving_1 npc_waving_2 npc_head_down_down
man walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_waving_1 npc_waving_2 npc_head_down_down
_new_sheet_
dog walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 handsupl1 npc_head_down_down
celes_in_dress walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2 opera_singer_mouth_open opera_singer_mouth_closed opera_singer_unused
scholar walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2 opera_singer_mouth_open opera_singer_mouth_closed opera_singer_unused
draco walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2 opera_singer_mouth_open opera_singer_mouth_closed opera_singer_unused
arvis walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
returner walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
ultros walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
gau_dressed_up walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
hooker walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
figaro_chancellor walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
clyde walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
matron walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
woman walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
boy walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
girl walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
_new_sheet_
bird walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
rachel walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
katarin walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
opera_impresario walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
elder_esper walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
yura walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
siegfried walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
cid walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
maduin walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 npc_special_2
bandit walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
vargas walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
monster walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
narshe_guard walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
train_conductor walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
shopkeeper walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
faerie walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
_new_sheet_
wolf walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
dragon walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
fish walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
figaro_guard walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2 riding_left_1 riding_left_2
darill walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
chupon walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
emperor_servant walkd1 standd walkd2 walku1 standu walku2 walkl1 standl walkl2
ramuh stand1 stand2 stand3
figaro_guard_riding stand1
celes_chains stand1
gau_kung_fu stand1
gau_bandana stand1
king_doma stand1
number_128 stand1
magi_warrior_1 stand1
skull_statue stand1
ifrit stand1
phantom stand1
shiva stand1
unicorn stand1
bismark stand1
carbunkl stand1
shoat stand1
owzer_1 stand1
owzer_2 stand1
mini_blackjack stand1
figaro_guard_dead stand1
number_024 stand1
treasure_chest +stand1
magi_warrior_2 stand1
atma stand1
small_statue stand1
flowers stand1
envelope stand1
plant stand1
magicite stand1
book stand1
baby stand1
question_mark stand1
exclamation_point stand1
slave_crown stand1
weight stand1
bird_bandana stand1
eyes stand1
bandana stand1
nothing stand1
flying_bird_1 stand1 stand2
flying_bird_2 stand1 stand2
big_sparkle stand1 stand2
multi_sparkles stand1 stand2
small_sparkle stand1 stand2
coin stand1 stand2
rat stand1 stand2
turtle stand1 stand2
small_bird_up stand1 stand2
save_point stand1 stand2 stand3 stand4
flame stand1 stand2 stand3 stand4
explosion stand1 stand2 stand3 stand4
tentacle_1 stand1 stand2 stand3 stand4
tentacle_2 stand1 stand2 stand3 stand4
big_switch +stand1
floor_switch +stand1
rock +stand1
crane_hook_3 +stand1
elevator *stand1
flying_terra_1 +stand1 +stand2
flying_terra_2 +stand1 +stand2
ending_terra_3 +stand1
diving_helmet +stand1
guardian_1 +stand1
guardian_2 +stand1
guardian_3 +stand1
_new_sheet_
crane_hook_2 +stand1
guardian_4 +stand1
guardian_5 +stand1
guardian_6 +stand1
crane_hook_1 +stand1
magitek_machine *stand1
gate_1 *stand1
gate_2 +stand1
gate_3 +stand1
air_force +stand1
leo_sword +stand1
magitek_train_1 +stand1
magitek_train_2 +stand1
magitek_train_3 +stand1
magitek_train_4 +stand1
crane_1 +stand1
crane_2 +stand1
crane_3 +stand1
chadarnook_1 +stand1
chadarnook_2 +stand1
chadarnook_3 *stand1
falcon_1 *stand1
falcon_2 +stand1
falcon_3 +stand1
flying_terra_3 +stand1 +stand2
tritoch *stand1
odin *stand1
goddess_1 *stand1
doom_1 *stand1
poltergeist_1 *stand1
goddess_2 +stand1
goddess_3 +stand1
doom_2 +stand1
doom_3 +stand1
ending_terra_1 +stand1 +stand2
ending_terra_2 +stand1 +stand2
small_bird_left +stand1 +stand2
_new_sheet_
]]
-- ===========================================================================================
-- ==  END AUTO-GENERATED CODE IN ff6/npc_sprites/anims.lua FROM ff6/run-vehicle-sheet.lua  ==
-- ===========================================================================================

-- note to self, I manually changed treasure_chest to + i.e. 16x16
do
	local u, v = 0, 0
	local sheetIndex = 0
--print('reading sheet', sheetIndex)
	local maxth = 0
	for line in charSpriteAnimDesc:gmatch'[^\n]+' do
		if line == '_new_sheet_' then
--print('reading sheet', sheetIndex)
			u, v = 0, 0
			sheetIndex += 1
			maxth = 0
		else
			local frameNames = table()
			local anim = {}
			anim.frames = {}
			local firstFrame, firstSeq
			for w in line:gmatch'%S+' do
				if not anim.name then
					anim.name = w
--print('reading anim', anim.name)
				else
					local tw, th = 2, 3
					if w:sub(1,1) == '+' then
						tw, th = 2, 2
						w = w:sub(2)
					elseif w:sub(1,1) == '*' then
						tw, th = 4, 4
						w = w:sub(2)
					end

					frameNames:insert(w)

					local frame = {
						spriteIndex = u | (v << 5) | ((sheetIndex + sheetBlobIndexForName['Characters #1']) << 10),
						spriteWidth = tw,
						spriteHeight = th,
					}
					anim.frames[w] = frame
					if not firstFrame then firstFrame = frame end
					maxth = math.max(maxth, th)
--print('reading frame', w, 'at', u, v, 'size', tw, th, 'maxth', maxth)
					u += tw
					if u >= 32 then
						u = 0
						v += maxth
						maxth = 0
					end
				end
			end

			-- all the 40-frame sprites have dead and dead2/dead_horz, but i didn't save any dead2 cuz it's duplicated,
			-- so just duplicate it here
			anim.frames.dead2 ??= anim.frames.dead

			anim.seqs = table.union({}, charSeqs)
			-- while I'm here, how about some sequences for single-frames
			-- how else should I specify to use these?
			for frameIndexPlus1,frameName in ipairs(charFrameNames) do
				if anim.frames[frameName] then
					local frameIndex = frameIndexPlus1 - 1
					local seq = {
						range(numAngles):mapi(|| {frame=frameName}):setmetatable(SeqFrame),
					}
					anim.seqs['frame'..frameIndex] = seq
					if not firstSeq then firstSeq = seq end
				end
			end
			-- if it's just a simple animated sprite then add the animated sequence
			-- I think valid for everything except maybe the ramuh sprite, which fits the animated bill but is just 3 distinct frames
			if anim.name ~= 'ramuh' and frameNames[1] == 'stand1' and #frameNames > 0 then
				anim.seqs.stand = frameNames:mapi(|frameName|
					range(numAngles):mapi(|| {frame=frameName}):setmetatable(SeqFrame)
				)
			end
			anim.frame0 = anim.frames.standd or firstFrame
			anim.seq0 = anim.seqs.stand or firstSeq
			table.insert(anims, anim)
		end
	end
--print('done reading sheets')
end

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
			walk_l_1 = {
				spriteIndex = 0 | (8 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			walk_l_2 = {
				spriteIndex = 4 | (8 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			walk_l_3 = {
				spriteIndex = 8 | (8 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},
			stand_l = {
				spriteIndex = 0 | (12 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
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
				spriteIndex = 4 | (12 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
				spriteWidth = 4,
				spriteHeight = 4,
			},

			stand_l = {
				spriteIndex = 8 | (12 << 5) | (sheetBlobIndexForName!['Vehicles'] << 10),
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

do
	local anim = {
		name = 'blackjack',
		frames = {
			side1 = {spriteIndex = 0 | (24 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 5, spriteHeight = 3},
			side2 = {spriteIndex = 5 | (24 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 5, spriteHeight = 3},
			back1 = {spriteIndex = 12 | (0 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			back2 = {spriteIndex = 15 | (0 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			l1 = {spriteIndex = 18 | (0 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			l2 = {spriteIndex = 21 | (0 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			r1 = {spriteIndex = 24 | (0 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			r2 = {spriteIndex = 27 | (0 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			u1 = {spriteIndex = 12 | (4 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			u2 = {spriteIndex = 15 | (4 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			ul1 = {spriteIndex = 18 | (4 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			ul2 = {spriteIndex = 21 | (4 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			ur1 = {spriteIndex = 24 | (4 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			ur2 = {spriteIndex = 27 | (4 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			d1 = {spriteIndex = 12 | (8 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			d2 = {spriteIndex = 15 | (8 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			dl1 = {spriteIndex = 18 | (8 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			dl2 = {spriteIndex = 21 | (8 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			dr1 = {spriteIndex = 24 | (8 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			dr2 = {spriteIndex = 27 | (8 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},	
		},
		seqs = {
			stand = {SeqFrame'side1'},
			side = {SeqFrame'side1', SeqFrame'side2'},
			back = {SeqFrame'back1', SeqFrame'back2'},
			l = {SeqFrame'l1', SeqFrame'l2'},
			r = {SeqFrame'r1', SeqFrame'r2'},
			u = {SeqFrame'u1', SeqFrame'u2'},
			ul = {SeqFrame'ul1', SeqFrame'ul2'},
			ur = {SeqFrame'ur1', SeqFrame'ur2'},
			d = {SeqFrame'd1', SeqFrame'd2'},
			dl = {SeqFrame'dl1', SeqFrame'dl2'},
			dr = {SeqFrame'dr1', SeqFrame'dr2'},
		},
	}
	anim.frame0 = anim.frames!.side1
	anim.seq0 = anim.seqs!.stand
	table.insert(anims, anim)
end

do
	local anim = {
		name = 'falcon',
		frames = {
			side1 = {spriteIndex = 0 | (27 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 5, spriteHeight = 3},
			side2 = {spriteIndex = 5 | (27 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 5, spriteHeight = 3},
			back1 = {spriteIndex = 12 | (12 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			back2 = {spriteIndex = 15 | (12 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			l1 = {spriteIndex = 18 | (12 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			l2 = {spriteIndex = 21 | (12 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			r1 = {spriteIndex = 24 | (12 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			r2 = {spriteIndex = 27 | (12 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			u1 = {spriteIndex = 12 | (16 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			u2 = {spriteIndex = 15 | (16 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			ul1 = {spriteIndex = 18 | (16 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			ul2 = {spriteIndex = 21 | (16 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			ur1 = {spriteIndex = 24 | (16 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			ur2 = {spriteIndex = 27 | (16 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			d1 = {spriteIndex = 12 | (20 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			d2 = {spriteIndex = 15 | (20 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			dl1 = {spriteIndex = 18 | (20 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			dl2 = {spriteIndex = 21 | (20 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			dr1 = {spriteIndex = 24 | (20 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},
			dr2 = {spriteIndex = 27 | (20 << 5) | (sheetBlobIndexForName!.Vehicles << 10), spriteWidth = 3, spriteHeight = 4},	
		},
		seqs = {
			stand = {SeqFrame'side1'},
			side = {SeqFrame'side1', SeqFrame'side2'},
			back = {SeqFrame'back1', SeqFrame'back2'},
			l = {SeqFrame'l1', SeqFrame'l2'},
			r = {SeqFrame'r1', SeqFrame'r2'},
			u = {SeqFrame'u1', SeqFrame'u2'},
			ul = {SeqFrame'ul1', SeqFrame'ul2'},
			ur = {SeqFrame'ur1', SeqFrame'ur2'},
			d = {SeqFrame'd1', SeqFrame'd2'},
			dl = {SeqFrame'dl1', SeqFrame'dl2'},
			dr = {SeqFrame'dr1', SeqFrame'dr2'},
		},
	}
	anim.frame0 = anim.frames!.side1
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
