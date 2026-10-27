local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map107_ ----------------
-- Tutorial House Right Room

local commonEvents = require 'ff6.event.common'
map.touch[0] = commonEvents!.SavePoint

map.npc[1]=||do
	dialog"This is a Save Point."
	dialog"At Save Points you can use a “Sleeping Bag” or “Tent”, and also save a game.[CLEAR]If you should perish, you'll automatically be able to play from your last save.[CLEAR]Though any GP, treasures, etc. you found will have to be found again, your Level and Exp. data will be retained.[CLEAR]You can save a game anywhere on the world map."
end
map.npc[2]=||do
	dialog"Valuables are often hidden in pots such as this one."
end
map.npc[3]=||do
	dialog"Use curative items to restore your HP. Staying at an Inn will revive your party in full."
end
map.npc[4]=||do
	dialog"Ha!\nSometimes monsters lurk inside of treasure chests!"
end
map.npc[5]=||do
	dialog"Heard about Relics?"
	dialog"Relics give your party members a variety of abilities.\nFor example.[CLEAR]“Sprint Shoes” double your speed.\n“True Knight” lets you shield others during battle.[CLEAR]“Dragoon Boots” add the “Jump” command to your battle list.[CLEAR]“Gauntlet” allows you to hold a sword with both hands.\nUse the Main Menu to equip up to 2 relics per person."
end
map.npc[6]=||do
	dialog"Choose with the A Button. Cancel a choice with the B Button. View the Main Menu with the X Button."
end
map.npc[7]=||do
	dialog"When buying armor and weapons you'll see some symbols next to your characters:[CLEAR]Triangles pointing up indicate increasing battle power.[CLEAR]Triangles pointing down indicate decreasing battle power.[CLEAR]“=” indicates no change in battle power.[CLEAR]“E” means the item is already equipped on that character.[CLEAR]A symbol under a character means that person is now in your party."
end
map.npc[8]=||do
	dialog"Wanna know how to ride a chocobo?"
	sleep(1/2)
	dialog"Press the A Button, or up on the Control Pad, to go forward.\nSteer with the Control Pad.[CLEAR]Press the B Button to dismount. Careful! Once you get off, the bird'll return to its pen!"
end

return map
