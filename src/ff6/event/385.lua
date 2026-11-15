local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map385_ ----------------
-- Cave to the Sealed Gate: Lava Puzzle

local commonEvents = require 'ff6.event.common'
local _0b2dfa = commonEvents!._0b2dfa
local _0b2caa = commonEvents!._0b2caa
local _0b0e1c = commonEvents!._0b0e1c

-- only called by map.start
local _0b2bc9=||do
	setMapLayer{layer=1, x=4, y=2, w=6, h=4, data={28, 28, 28, 115, 28, 132, 17, 28, 17, 28, 28, 28, 85, 28, 17, 28, 164, 98, 102, 17, 17, 28, 28, 98}}
	setMapLayer{layer=2, x=4, y=2, w=6, h=4, data={171, 172, 173, 242, 110, 243, 192, 110, 192, 171, 172, 173, 214, 126, 208, 6, 143, 241, 183, 127, 192, 20, 21, 209}}
	setMapLayer{layer=1, x=3, y=6, w=5, h=2, data={116, 118, 17, 17, 110, 28, 28, 17, 171, 126}}
	setMapLayer{layer=2, x=3, y=6, w=5, h=2, data={245, 246, 143, 208, 208, 171, 172, 127, 192, 192}}
	setMapLayer{layer=1, x=4, y=8, w=4, h=3, data={17, 17, 17, 110, 17, 17, 171, 171, 164, 110, 17, 17}}
	setMapLayer{layer=2, x=4, y=8, w=4, h=3, data={208, 143, 208, 143, 192, 127, 192, 127, 208, 143, 208, 143}}
	setMapLayer{layer=1, x=7, y=11, w=4, h=1, data={49, 171, 171, 17}}
	setMapLayer{layer=2, x=7, y=11, w=4, h=1, data={178, 180, 127, 192}}
	refreshMapLayerChanges()
end

-- only called by map385
local _0b2b24=||do
	setMapLayer{layer=1, x=4, y=2, w=6, h=4, data={17, 17, 17, 174, 174, 174, 17, 17, 17, 17, 17, 17, 85, 126, 17, 28, 164, 126, 102, 172, 171, 28, 28, 174}}
	setMapLayer{layer=2, x=4, y=2, w=6, h=4, data={208, 143, 208, 192, 208, 1, 192, 127, 192, 127, 192, 127, 214, 143, 208, 6, 143, 143, 183, 127, 192, 20, 203, 174}}
	setMapLayer{layer=1, x=3, y=6, w=5, h=2, data={116, 118, 17, 17, 83, 17, 28, 28, 171, 110}}
	setMapLayer{layer=2, x=3, y=6, w=5, h=2, data={245, 246, 143, 208, 208, 127, 173, 173, 192, 192}}
	setMapLayer{layer=1, x=4, y=8, w=4, h=3, data={17, 110, 17, 126, 17, 17, 110, 17, 164, 110, 171, 17}}
	setMapLayer{layer=2, x=4, y=8, w=4, h=3, data={208, 143, 208, 1, 192, 127, 192, 127, 208, 143, 208, 143}}
	setMapLayer{layer=1, x=7, y=11, w=4, h=1, data={178, 180, 17, 174}}
	setMapLayer{layer=2, x=7, y=11, w=4, h=1, data={127, 192, 127, 192}}
	refreshMapLayerChanges()
end

-- functions are the same
local _0b2b06=||do
	_0b2caa()
	_0b2dfa()
end
local _0b2cb3=||do
	_0b2caa()
	_0b2dfa()
end

timerAddrs[0x0b2c57]=||do
	if not eventFlagGet(496) then return _0b2b06() end
	_0b2bc9()
	eventFlagSet(502, false)
	eventFlagSet(501, true)
	playSound(152)
	startTimer{duration=144, timerIndex=2, cb=0x0b2bb2}
end

-- only called by map385
timerAddrs[0x0b2bb2]=||do
	if not eventFlagGet(496) then return _0b2b06() end
	_0b2b24()
	eventFlagSet(501, false)
	eventFlagSet(502, true)
	playSound(152)
	startTimer{duration=144, timerIndex=1, cb=0x0b2c57}
end

local _0b2cbc=||do
	setMapLayer{layer=1, x=10, y=4, w=4, h=6, data={83, 84, 85, 28, 99, 100, 101, 110, 115, 110, 132, 110, 28, 28, 17, 110, 17, 17, 17, 17, 17, 17, 110, 17}}
	setMapLayer{layer=2, x=10, y=4, w=4, h=6, data={143, 208, 143, 20, 127, 192, 127, 192, 243, 1, 245, 192, 171, 171, 192, 1, 208, 143, 208, 143, 192, 127, 192, 127}}
	setMapLayer{layer=1, x=14, y=7, w=1, h=4, data={171, 17, 126, 110}}
	setMapLayer{layer=2, x=14, y=7, w=1, h=4, data={1, 208, 192, 208}}
	setMapLayer{layer=1, x=6, y=11, w=5, h=1, data={164, 178, 180, 17, 174}}
	setMapLayer{layer=2, x=6, y=11, w=5, h=1, data={208, 127, 192, 127, 192}}
	refreshMapLayerChanges()
end

local _0b2d35=||do
	setMapLayer{layer=1, x=10, y=4, w=4, h=6, data={83, 110, 85, 28, 99, 110, 101, 83, 115, 110, 117, 83, 28, 17, 17, 99, 28, 173, 28, 28, 17, 17, 17, 17}}
	setMapLayer{layer=2, x=10, y=4, w=4, h=6, data={143, 208, 143, 20, 127, 192, 127, 20, 243, 1, 245, 192, 110, 127, 192, 243, 126, 143, 173, 172, 192, 127, 192, 127}}
	setMapLayer{layer=1, x=14, y=7, w=1, h=4, data={116, 28, 28, 17}}
	setMapLayer{layer=2, x=14, y=7, w=1, h=4, data={243, 126, 110, 208}}
	setMapLayer{layer=1, x=6, y=11, w=5, h=1, data={163, 49, 171, 17, 17}}
	setMapLayer{layer=2, x=6, y=11, w=5, h=1, data={208, 178, 180, 127, 192}}
	refreshMapLayerChanges()
end

timerAddrs[0x0b2d97]=||do
	if not eventFlagGet(497) then return _0b2cb3() end
	_0b2d35()
	eventFlagSet(502, false)
	eventFlagSet(501, true)
	playSound(152)
	startTimer{duration=144, timerIndex=2, cb=0x0b2d1e}
end

-- only called by map385
timerAddrs[0x0b2d1e]=||do
	if not eventFlagGet(497) then return _0b2cb3() end
	_0b2cbc()
	eventFlagSet(501, false)
	eventFlagSet(502, true)
	playSound(152)
	startTimer{duration=144, timerIndex=1, cb=0x0b2d97}
end

-- only called by map385
local _0b2dae=||do
	objIncHP(49, -8)
	objIncHP(50, -8)
	objIncHP(51, -8)
	objIncHP(52, -8)
end

-- only called by map385
local _0b2e1b=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 2, 6)
		objAction(objIndex, 40, false)
	end}
	_0b0e1c()
	_0b2dfa()
end

map.touch[0]=||do
	if eventFlagGet(496) then return end
	_0b2cb3()
	setUserControl(true)
	startTimer{duration=1, timerIndex=0, cb=0x0b2bb2}
	eventFlagSet(496, true)
	eventFlagSet(498, true)
	eventFlagSet(499, false)
	eventFlagSet(500, false)
	sleep(144/60)
	eventFlagSet(501, true)
end
map.touch[1]=||do
	if eventFlagGet(496) then return end
	_0b2cb3()
	setUserControl(true)
	startTimer{duration=1, timerIndex=0, cb=0x0b2bb2}
	eventFlagSet(496, true)
	eventFlagSet(499, true)
	eventFlagSet(498, false)
	eventFlagSet(500, false)
	sleep(144/60)
	eventFlagSet(501, true)
end

map.start=||do
	if not eventFlagGet(496) then return _0b2bc9() end
	_0b2b24()
	if not eventFlagGet(497) then return _0b2d35() end
	_0b2cbc()
end

map.touch[2]=||do
	if eventFlagGet(497) then return end
	_0b2b06()
	setUserControl(true)
	startTimer{duration=1, timerIndex=0, cb=0x0b2d1e}
	eventFlagSet(497, true)
	eventFlagSet(499, true)
	eventFlagSet(498, false)
	eventFlagSet(500, false)
	sleep(144/60)
	eventFlagSet(501, true)
end

map.touch[3]=||do
	if eventFlagGet(497) then return end
	_0b2b06()
	setUserControl(true)
	startTimer{duration=1, timerIndex=0, cb=0x0b2d1e}
	eventFlagSet(497, true)
	eventFlagSet(500, true)
	eventFlagSet(498, false)
	eventFlagSet(499, false)
	sleep(144/60)
	eventFlagSet(501, true)
end

map.touch[4]=map.touch[5]:=map.touch[6]:=map.touch[7]:=map.touch[8]:=map.touch[9]:=map.touch[10]:=map.touch[11]:=map.touch[12]:=map.touch[13]:=map.touch[14]:=map.touch[15]:=map.touch[16]:=map.touch[17]:=map.touch[18]:=map.touch[19]:=map.touch[20]:=||do
	if not eventFlagGet(501) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	playSound(80)
	flashScreenColor(32)
	_0b2dae()
	_0b2e1b()
end
map.touch[21]=map.touch[22]:=map.touch[23]:=map.touch[24]:=map.touch[25]:=map.touch[26]:=map.touch[27]:=map.touch[28]:=map.touch[29]:=map.touch[30]:=map.touch[31]:=map.touch[32]:=map.touch[33]:=map.touch[34]:=map.touch[35]:=map.touch[36]:=map.touch[37]:=map.touch[38]:=||do
	if not eventFlagGet(502) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	playSound(80)
	flashScreenColor(32)
	_0b2dae()
	_0b2e1b()
end
map.touch[39]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	playSound(80)
	flashScreenColor(32)
	_0b2dae()
	_0b2e1b()
end

return map
