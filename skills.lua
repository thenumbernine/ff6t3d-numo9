--[[
local assert = require 'ext.assert'
local table = require 'ext.table'
local range = require 'ext.range'
local Skill = require 'base.skill'
local createAll = require 'util'.createAll
local entsAtTilePos = require 'battlecommon'.entsAtTilePos
local items = require 'mod.ff6.db.itemdb'.items
local spells = require 'mod.ff6.db.spelldb'
local calc = require 'mod.ff6.calc'
local attributeClasses = require 'mod.ff6.attributes'
--]]

spells = {
	{name="Fire", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, elements = {"fire",  }, cost=4, power=21, range={3,99}, area={1,1}, };
	{name="Ice", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, elements = {"ice",  }, cost=5, power=22, range={3,99}, area={1,1}, };
	{name="Bolt", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, elements = {"thunder",  }, cost=6, power=20, range={3,99}, area={1,1}, };
	{name="Poison", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, elements = {"poison",  }, oppositeToUndead=true, cost=3, power=25, attributes={"Poison"}, range={3,99}, area={0,1}, };
	{name="Drain", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, oppositeToUndead=true, cannotReflect=true, drains=true, cost=15, power=38, range={3,99}, area={0,1}, };
	{name="Fire 2", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, elements = {"fire",  }, cost=20, power=60, range={3,99}, area={1,1}, };
	{name="Ice 2", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, elements = {"ice",  }, cost=21, power=62, range={3,99}, area={1,1}, };
	{name="Bolt 2", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, elements = {"thunder",  }, cost=22, power=61, range={3,99}, area={1,1}, };
	{name="Bio", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, elements = {"poison",  }, oppositeToUndead=true, cost=26, power=53, attributes={"Poison"}, range={3,99}, area={1,1}, };
	{name="Fire 3", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, elements = {"fire",  }, cost=51, power=121, range={3,99}, area={1,1}, };
	{name="Ice 3", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, elements = {"ice",  }, cost=52, power=122, range={3,99}, area={1,1}, };
	{name="Bolt 3", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, elements = {"thunder",  }, cost=53, power=120, range={3,99}, area={1,1}, };
	{name="Break", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, mortalAttack=true, cost=25, power=0, attributes={"Petrify"}, range={3,99}, area={0,1}, };
	{name="Doom", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, mortalAttack=true, cost=35, power=0, specialAbility=54, takesLife=true, range={3,99}, area={0,1}, };
	{name="Pearl", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, elements = {"pearl",  }, cost=40, power=108, range={3,99}, area={0,1}, };
	{name="Flare", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, undefendable=true, cost=45, power=60, range={3,99}, area={0,1}, };
	{name="Demi", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, mortalAttack=true, noPenaltyForMultiple=true, cannotReflect=true, oneSixteenthOfMax=true, cost=33, power=8, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Quartr", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, mortalAttack=true, noPenaltyForMultiple=true, cannotReflect=true, oneSixteenthOfMax=true, cost=48, power=12, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="X-Zone", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, cost=53, power=0, specialAbility=36, takesLife=true, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Meteor", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, undefendable=true, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=62, power=36, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Ultima", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, undefendable=true, cannotReflect=true, alwaysHit=true, cost=80, power=150, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Quake", targetting = {"targetAll",  }, elements = {"earth",  }, targetsAll=true, undefendable=true, cannotReflect=true, alwaysHit=true, cost=50, power=111, specialAbility=38, range={0,0}, area={10,99}, };
	{name="W Wind", targetting = {"targetAll",  }, mortalAttack=true, targetsAll=true, noPenaltyForMultiple=true, cannotReflect=true, oneSixteenthOfMax=true, cost=75, power=15, range={0,0}, area={10,99}, };
	{name="Merton", targetting = {"targetAll",  }, elements = {"fire", "wind",  }, targetsAll=true, undefendable=true, cannotReflect=true, alwaysHit=true, cost=85, power=138, range={0,0}, area={10,99}, };
	{name="Scan", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, cost=3, power=0, specialAbility=17, range={3,99}, area={0,1}, };
	{name="Slow", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, cost=5, power=0, attributes={"Slow"}, range={3,99}, area={0,1}, };
	{name="Rasp", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, oppositeToUndead=true, affectsMP=true, cost=12, power=10, range={3,99}, area={0,1}, };
	{name="Mute", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, cost=8, power=0, attributes={"Mute"}, range={3,99}, area={0,1}, };
	{name="Safe", targetting = {"chooseTarget", "targetUnit",  }, alwaysHit=true, cost=12, power=0, attributes={"Safe"}, range={3,99}, area={0,1}, };
	{name="Sleep", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, cost=5, power=0, attributes={"Sleep"}, range={3,99}, area={0,1}, };
	{name="Muddle", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, cost=8, power=0, attributes={"Confuse"}, range={3,99}, area={0,1}, };
	{name="Haste", targetting = {"chooseTarget", "targetUnit",  }, alwaysHit=true, cost=10, power=0, attributes={"Haste"}, range={3,99}, area={0,1}, };
	{name="Stop", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, cost=10, power=0, attributes={"Stop"}, range={3,99}, area={0,1}, };
	{name="Bserk", targetting = {"chooseTarget", "targetUnit",  }, cost=16, power=0, attributes={"Berzerk"}, range={3,99}, area={0,1}, };
	{name="Float", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple",  }, useInMenu=true, cannotReflect=true, alwaysHit=true, cost=17, power=0, attributes={"Float"}, range={3,99}, area={1,1}, };
	{name="Imp", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, useInMenu=true, cost=10, power=0, attributes={"Imp"}, range={3,99}, area={0,1}, };
	{name="Rflect", targetting = {"chooseTarget", "targetUnit",  }, alwaysHit=true, cost=22, power=0, attributes={"Reflect"}, range={3,99}, area={0,1}, };
	{name="Shell", targetting = {"chooseTarget", "targetUnit",  }, alwaysHit=true, cost=15, power=0, attributes={"Shell"}, range={3,99}, area={0,1}, };
	{name="Vanish", targetting = {"chooseTarget", "targetUnit",  }, cannotReflect=true, alwaysHit=true, cost=18, power=0, attributes={"Clear"}, range={3,99}, area={0,1}, };
	{name="Haste2", targetting = {"chooseTarget", "targetGroup", "canToggleMultiple",  }, alwaysHit=true, cost=38, power=0, attributes={"Haste"}, range={4,99}, area={2,1}, };
	{name="Slow 2", targetting = {"chooseTarget", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, cost=26, power=0, attributes={"Slow"}, range={4,99}, area={2,1}, };
	{name="Osmose", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, oppositeToUndead=true, cannotReflect=true, affectsMP=true, drains=true, cost=1, power=26, range={3,99}, area={0,1}, };
	{name="Warp", targetting = {"targetUnit",  }, targetsAll=true, useInMenu=true, cannotReflect=true, alwaysHit=true, cost=20, power=0, specialAbility=25, range={1,99}, area={0,1}, };
	{name="Quick", targetting = {"cantChangeParty", "targetUnit",  }, cannotReflect=true, alwaysHit=true, cost=99, power=0, specialAbility=68, range={1,99}, area={0,1}, alliesOnly=true, };
	{name="Dispel", targetting = {"chooseTarget", "targetUnit", "startOnEnemy",  }, useInMenu=true, cannotReflect=true, alwaysHit=true, cost=25, power=0, attributesRemoved={"Clear", "Image", "Berzerk", "Regen", "Slow", "Haste", "Stop", "Shell", "Safe", "Reflect", "Reraise", "Float"}, range={3,99}, area={0,1}, };
	{name="Cure", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple",  }, oppositeToUndead=true, undefendable=true, useInMenu=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=5, power=10, range={3,99}, area={1,1}, };
	{name="Cure 2", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple",  }, oppositeToUndead=true, undefendable=true, useInMenu=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=25, power=28, range={3,99}, area={1,1}, };
	{name="Cure 3", targetting = {"chooseTarget", "targetUnit", "canToggleMultiple",  }, oppositeToUndead=true, undefendable=true, useInMenu=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=40, power=66, range={3,99}, area={1,1}, };
	{name="Life", targetting = {"chooseTarget", "targetUnit",  }, targetDead=true, oppositeToUndead=true, undefendable=true, useInMenu=true, cannotReflect=true, cures=true, evadeByStamina=true, alwaysHit=true, oneSixteenthOfMax=true, cost=30, power=2, givesLife=true, returnsToBattle=true, range={3,99}, area={0,1}, };
	{name="Life 2", targetting = {"chooseTarget", "targetUnit",  }, targetDead=true, oppositeToUndead=true, undefendable=true, useInMenu=true, cannotReflect=true, cures=true, evadeByStamina=true, alwaysHit=true, oneSixteenthOfMax=true, cost=60, power=16, givesLife=true, returnsToBattle=true, range={3,99}, area={0,1}, };
	{name="Antdot", targetting = {"chooseTarget", "cantChangeParty", "targetUnit",  }, useInMenu=true, cannotReflect=true, alwaysHit=true, cost=3, power=0, attributesRemoved={"Poison", "Seizure"}, range={3,99}, area={0,1}, alliesOnly=true, };
	{name="Remedy", targetting = {"chooseTarget", "cantChangeParty", "targetUnit",  }, useInMenu=true, cannotReflect=true, alwaysHit=true, cost=15, power=0, attributesRemoved={"Dark", "Poison", "Petrify", "Mute", "Confuse", "Seizure", "Sleep", "Slow", "Stop"}, range={3,99}, area={0,1}, alliesOnly=true, };
	{name="Regen", targetting = {"chooseTarget", "cantChangeParty", "targetUnit",  }, oppositeToUndead=true, alwaysHit=true, cost=10, power=0, attributes={"Regen"}, range={3,99}, area={0,1}, alliesOnly=true, };
	{name="Life 3", targetting = {"chooseTarget", "cantChangeParty", "targetUnit",  }, cannotReflect=true, alwaysHit=true, cost=50, power=0, attributes={"Reraise"}, range={3,99}, area={0,1}, alliesOnly=true, };
	{name="Bolt Fist", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"thunder",  }, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=25, power=50, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Inferno", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"fire",  }, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=26, power=51, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Gem Dust", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"ice",  }, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=27, power=52, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Hope Song", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, onlyTargetEnemies=true, cannotReflect=true, cost=16, power=0, attributes={"Mute"}, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Earth Aura", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"earth",  }, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=40, power=93, specialAbility=38, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Demon Eye", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, mortalAttack=true, onlyTargetEnemies=true, cannotReflect=true, cost=45, power=0, attributes={"Petrify"}, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Chaos Wing", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=44, power=55, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Sea Song", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"water",  }, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=50, power=58, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Cat Rain", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, onlyTargetEnemies=true, cannotReflect=true, cost=28, power=0, attributes={"Confuse"}, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Sonic Dive", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple",  }, targetsAll=true, undefendable=true, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=61, power=0, specialAbility=20, removesFromBattle=true, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Tri-Dazer", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"fire", "ice", "thunder",  }, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=68, power=110, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Atom Edge", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, mortalAttack=true, onlyTargetEnemies=true, cannotReflect=true, cost=70, power=0, specialAbility=36, takesLife=true, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="True Edge", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, mortalAttack=true, onlyTargetEnemies=true, cannotReflect=true, cost=80, power=0, specialAbility=36, takesLife=true, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Sun Flare", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, undefendable=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=86, power=92, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Justice", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"pearl",  }, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=90, power=114, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Purifier", targetting = {"targetAll",  }, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=96, power=190, specialAbility=37, range={0,0}, area={10,99}, };
	{name="Metamorph", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=6, power=0, specialAbility=19, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Life Guard", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple",  }, oppositeToUndead=true, cannotReflect=true, alwaysHit=true, cost=18, power=0, attributes={"Regen"}, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Wall", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple",  }, cannotReflect=true, alwaysHit=true, cost=30, power=0, attributes={"Shell"}, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Ruby Power", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple",  }, cannotReflect=true, alwaysHit=true, cost=36, power=0, attributes={"Reflect"}, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Fader", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple",  }, cannotReflect=true, alwaysHit=true, cost=38, power=0, attributes={"Clear"}, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Reviver", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple",  }, oppositeToUndead=true, undefendable=true, cannotReflect=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=40, power=18, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Earth Wall", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple",  }, cannotReflect=true, alwaysHit=true, cost=33, power=0, specialAbility=18, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Heal Horn", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple",  }, cannotReflect=true, alwaysHit=true, cost=30, power=0, attributesRemoved={"Dark", "Poison", "Petrify", "Mute", "Confuse", "Seizure", "Sleep", "Slow", "Stop"}, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Moon Song", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple",  }, cannotReflect=true, alwaysHit=true, cost=70, power=0, attributes={"Image"}, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Group Hug", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple",  }, oppositeToUndead=true, undefendable=true, cannotReflect=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=74, power=34, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Rebirth", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple",  }, targetDead=true, oppositeToUndead=true, cannotReflect=true, cures=true, evadeByStamina=true, alwaysHit=true, oneSixteenthOfMax=true, cost=110, power=4, givesLife=true, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Fire Skean", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"fire",  }, cannotReflect=true, alwaysHit=true, cost=0, power=100, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Water Edge", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"water",  }, cannotReflect=true, alwaysHit=true, cost=0, power=100, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Bolt Edge", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"thunder",  }, cannotReflect=true, alwaysHit=true, cost=0, power=100, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Storm", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, elements = {"ice",  }, targetsAll=true, cannotReflect=true, alwaysHit=true, cost=0, power=100, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Joker Doom", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, physical=true, undefendable=true, cannotReflect=true, alwaysHit=true, cost=0, power=120, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Dispatch", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, undefendable=true, cannotReflect=true, alwaysHit=true, cost=0, power=56, specialAbility=61, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Retort", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, physical=true, mortalAttack=true, undefendable=true, cannotReflect=true, alwaysHit=true, oneSixteenthOfMax=true, cost=0, power=8, attributes={"Seizure"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Slash", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, physical=true, cannotReflect=true, alwaysHit=true, cost=0, power=72, specialAbility=51, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Quadra Slam", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, oppositeToUndead=true, undefendable=true, cannotReflect=true, affectsMP=true, drains=true, alwaysHit=true, cost=0, power=49, specialAbility=55, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Empowerer", targetting = {"cantChangeParty", "targetGroup", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, targetsAll=true, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=0, power=97, specialAbility=64, attributes={"Stop"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Stunner", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, physical=true, undefendable=true, cannotReflect=true, alwaysHit=true, cost=0, power=70, specialAbility=51, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Quadra Slice", targetting = {"cantChangeParty", "targetGroup", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, mortalAttack=true, targetsAll=true, undefendable=true, cannotReflect=true, cost=0, power=0, specialAbility=36, takesLife=true, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Cleave", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, physical=true, undefendable=true, cannotReflect=true, alwaysHit=true, cost=0, power=110, specialAbility=1, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="AuraBolt", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, elements = {"pearl",  }, cannotReflect=true, alwaysHit=true, cost=0, power=68, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Suplex", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, physical=true, undefendable=true, cannotReflect=true, alwaysHit=true, cost=0, power=180, specialAbility=49, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Fire Dance", targetting = {"cantChangeParty", "targetGroup", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, elements = {"fire",  }, targetsAll=true, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=0, power=42, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Mantra", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple",  }, oppositeToUndead=true, targetsAll=true, undefendable=true, cannotReflect=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=0, power=1, specialAbility=22, attributesRemoved={"Dark", "Poison", "Mute", "Seizure"}, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Air Blade", targetting = {"cantChangeParty", "targetGroup", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, elements = {"wind",  }, targetsAll=true, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=0, power=78, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Spiraler", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple",  }, oppositeToUndead=true, targetsAll=true, undefendable=true, cannotReflect=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=0, power=200, specialAbility=23, attributesRemoved={"Dark", "Zombie", "Poison", "Imp", "Petrify", "Condemned", "Mute", "Berzerk", "Confuse", "Seizure", "Sleep", "Slow", "Stop", "Freeze"}, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Bum Rush", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, undefendable=true, cannotReflect=true, alwaysHit=true, cost=0, power=128, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Wind Slash", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, elements = {"wind",  }, targetsAll=true, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=0, power=48, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Sun Bath", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple",  }, oppositeToUndead=true, targetsAll=true, undefendable=true, cannotReflect=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=0, power=50, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Rage", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, targetsAll=true, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=0, power=50, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Harvester", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple",  }, targetsAll=true, cannotReflect=true, alwaysHit=true, cost=0, power=0, attributesRemoved={"Dark", "Poison", "Petrify", "Mute", "Confuse", "Seizure", "Sleep", "Slow", "Stop"}, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Sand Storm", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, elements = {"wind",  }, targetsAll=true, noPenaltyForMultiple=true, cannotReflect=true, cost=0, power=45, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Antlion", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, cost=0, power=0, takesLife=true, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Elf Fire", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, elements = {"fire",  }, cannotReflect=true, alwaysHit=true, cost=0, power=72, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Specter", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, cannotReflect=true, cost=0, power=0, attributes={"Confuse"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Land Slide", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, undefendable=true, cannotReflect=true, alwaysHit=true, cost=0, power=65, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Sonic Boom", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, alwaysHit=true, oneSixteenthOfMax=true, cost=0, power=10, attributes={"Seizure"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="El Nino", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, elements = {"water",  }, targetsAll=true, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=0, power=61, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Plasma", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, elements = {"thunder",  }, cannotReflect=true, alwaysHit=true, cost=0, power=70, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Snare", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, cost=0, power=0, specialAbility=36, takesLife=true, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Cave In", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, alwaysHit=true, oneSixteenthOfMax=true, cost=0, power=12, attributes={"Seizure"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Snowball", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, alwaysHit=true, oneSixteenthOfMax=true, cost=0, power=8, attributes={"Seizure"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Surge", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, elements = {"ice",  }, targetsAll=true, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=0, power=55, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Cokatrice", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, mortalAttack=true, undefendable=true, cannotReflect=true, cost=0, power=50, attributes={"Petrify"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Wombat", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, undefendable=true, cannotReflect=true, alwaysHit=true, cost=0, power=88, specialAbility=38, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Kitty", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple",  }, targetsAll=true, cannotReflect=true, alwaysHit=true, cost=0, power=0, attributes={"Haste"}, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Tapir", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple",  }, targetsAll=true, cannotReflect=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=0, power=0, specialAbility=24, attributesRemoved={"Dark", "Zombie", "Poison", "Imp", "Petrify", "Condemned", "Mute", "Berzerk", "Confuse", "Seizure", "Sleep", "Slow", "Stop"}, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Whump", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, undefendable=true, cannotReflect=true, alwaysHit=true, cost=0, power=53, specialAbility=38, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Wild Bear", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple",  }, oppositeToUndead=true, targetsAll=true, undefendable=true, cannotReflect=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=0, power=100, attributesRemoved={"Dark", "Zombie", "Poison", "Petrify", "Condemned", "Mute", "Berzerk", "Confuse", "Seizure", "Sleep", "Slow", "Stop", "Freeze"}, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Pois. Frog", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, elements = {"poison",  }, cannotReflect=true, alwaysHit=true, cost=0, power=56, attributes={"Poison"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Ice Rabbit", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple",  }, oppositeToUndead=true, targetsAll=true, undefendable=true, cannotReflect=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=0, power=60, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Bio Blast", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"poison",  }, noPenaltyForMultiple=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=20, attributes={"Poison"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Flash", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, noPenaltyForMultiple=true, onlyTargetEnemies=true, cannotReflect=true, cost=0, power=42, attributes={"Dark"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Chocobop", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, targetsAll=true, undefendable=true, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=0, power=36, specialAbility=38, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="H-Bomb", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, targetsAll=true, cannotReflect=true, alwaysHit=true, cost=0, power=130, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="7-Flush", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple", "startOnEnemy",  }, targetsAll=true, cannotReflect=true, alwaysHit=true, cost=0, power=84, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Megahit", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=0, power=128, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Fire Beam", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, elements = {"fire",  }, alwaysHit=true, cost=0, power=60, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Bolt Beam", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, elements = {"thunder",  }, alwaysHit=true, cost=0, power=62, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Ice Beam", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, elements = {"ice",  }, alwaysHit=true, cost=0, power=61, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Bio Blast #2", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"poison",  }, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=0, power=60, attributes={"Poison", "Seizure"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Heal Force", targetting = {"chooseTarget", "cantChangeParty", "targetUnit",  }, oppositeToUndead=true, undefendable=true, cannotReflect=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=0, power=50, range={3,99}, area={0,1}, alliesOnly=true, };
	{name="Confuser", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, cost=0, power=0, attributes={"Confuse"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="X-fer", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, cost=0, power=0, specialAbility=36, takesLife=true, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="TekMissile", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, cannotReflect=true, alwaysHit=true, cost=0, power=58, attributes={"Seizure"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Condemned", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, lore=true, alwaysHit=true, cost=20, power=0, attributes={"Condemned"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Roulette", targetting = {"targetUnit", "startOnEnemy", "roulette",  }, mortalAttack=true, cannotReflect=true, lore=true, alwaysHit=true, cost=10, power=0, takesLife=true, range={3,99}, area={0,1}, };
	{name="CleanSweep", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"water",  }, noPenaltyForMultiple=true, cannotReflect=true, lore=true, cost=30, power=50, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Aqua Rake", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"wind", "water",  }, cannotReflect=true, lore=true, cost=22, power=71, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Aero", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"wind",  }, cannotReflect=true, lore=true, cost=41, power=125, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Blow Fish", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, noPenaltyForMultiple=true, cannotReflect=true, lore=true, alwaysHit=true, cost=50, power=1, specialAbility=27, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Big Guard", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple",  }, cannotReflect=true, lore=true, alwaysHit=true, cost=80, power=0, attributes={"Shell", "Safe"}, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="Revenge", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, noPenaltyForMultiple=true, cannotReflect=true, lore=true, alwaysHit=true, cost=31, power=1, specialAbility=62, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Pearl Wind", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple",  }, oppositeToUndead=true, undefendable=true, noPenaltyForMultiple=true, cannotReflect=true, lore=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=45, power=1, specialAbility=28, range={1,99}, area={3,1}, alliesOnly=true, };
	{name="L.5 Doom", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, lore=true, hitsIfLevelDivides=true, cost=22, power=0, takesLife=true, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="L.4 Flare", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, undefendable=true, noPenaltyForMultiple=true, cannotReflect=true, lore=true, hitsIfLevelDivides=true, cost=42, power=66, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="L.3 Muddle", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, lore=true, hitsIfLevelDivides=true, cost=28, power=0, attributes={"Confuse"}, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Reflect???", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, lore=true, alwaysHit=true, cost=0, power=0, specialAbility=29, attributes={"Dark", "Mute", "Slow"}, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="L? Pearl", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"pearl",  }, cannotReflect=true, lore=true, hitsIfLevelDivides=true, cost=50, power=120, specialAbility=30, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Step Mine", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, cannotReflect=true, lore=true, alwaysHit=true, cost=1, power=32, specialAbility=31, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="ForceField", targetting = {"targetAll",  }, cannotReflect=true, lore=true, alwaysHit=true, cost=24, power=0, specialAbility=50, range={0,0}, area={10,99}, };
	{name="Dischord", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, lore=true, cost=68, power=0, specialAbility=32, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Sour Mouth", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, lore=true, cost=32, power=0, attributes={"Dark", "Poison", "Imp", "Mute", "Confuse", "Sleep"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Pep Up", targetting = {"chooseTarget", "cantChangeParty", "targetUnit",  }, cannotReflect=true, lore=true, killsCaster=true, cures=true, evadeByStamina=true, alwaysHit=true, oneSixteenthOfMax=true, cost=1, power=16, specialAbility=33, attributesRemoved={"Dark", "Zombie", "Poison", "Petrify", "Condemned", "Mute", "Berzerk", "Confuse", "Seizure", "Sleep", "Slow", "Stop"}, range={3,99}, area={0,1}, alliesOnly=true, };
	{name="Rippler", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, lore=true, cost=66, power=0, specialAbility=34, attributes={"Dark", "Zombie", "Poison", "Clear", "Imp", "Condemned", "Image", "Mute", "Berzerk", "Confuse", "Seizure", "Sleep", "Regen", "Slow", "Haste", "Stop", "Shell", "Safe", "Reflect", "Reraise", "Float"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Stone", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, lore=true, cost=22, power=40, specialAbility=35, attributes={"Confuse"}, range={3,99}, area={1,1}, enemiesOnly=true, };
	{name="Quasar", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, undefendable=true, cannotReflect=true, lore=true, alwaysHit=true, cost=50, power=57, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="GrandTrain", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, undefendable=true, cannotReflect=true, lore=true, alwaysHit=true, cost=64, power=84, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Exploder", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, cannotReflect=true, lore=true, killsCaster=true, alwaysHit=true, cost=1, power=1, specialAbility=26, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Imp Song", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, cost=20, power=0, attributes={"Imp"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Clear", targetting = {"cantChangeParty", "targetUnit",  }, cannotReflect=true, alwaysHit=true, cost=20, power=0, specialAbility=70, attributes={"Dark", "Poison", "Imp", "Condemned", "Mute", "Confuse", "Seizure", "Sleep", "Stop"}, range={1,99}, area={0,1}, alliesOnly=true, };
	{name="Virite", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"poison",  }, oppositeToUndead=true, cannotReflect=true, cost=20, power=20, attributes={"Poison"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="ChokeSmoke", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, targetDead=true, cannotReflect=true, alwaysHit=true, cost=20, power=0, attributes={"Zombie"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Schiller", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, cost=20, power=0, attributes={"Dark"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Lullaby", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, cost=20, power=0, attributes={"Sleep"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Acid Rain", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"poison", "water",  }, oppositeToUndead=true, noPenaltyForMultiple=true, cannotReflect=true, cost=20, power=25, attributes={"Seizure"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Confusion", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, cost=20, power=0, attributes={"Confuse"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Megazerk", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=20, power=0, attributes={"Berzerk"}, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Mute #2", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, cost=20, power=0, attributes={"Mute"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Net", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, cost=20, power=0, attributes={"Stop"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Slimer", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, cost=20, power=0, attributes={"Slow"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Delta Hit", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=20, power=0, attributes={"Petrify"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Entwine", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=20, power=0, attributes={"Slow"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Blaster", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, cost=20, power=0, takesLife=true, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Cyclonic", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, mortalAttack=true, noPenaltyForMultiple=true, cannotReflect=true, oneSixteenthOfMax=true, cost=20, power=15, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Fire Ball", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"fire",  }, cannotReflect=true, cost=20, power=50, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Atomic Ray", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"fire",  }, cannotReflect=true, cost=20, power=80, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Tek Laser", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, elements = {"thunder",  }, cannotReflect=true, cost=20, power=20, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Diffuser", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"thunder",  }, cannotReflect=true, cost=20, power=62, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="WaveCannon", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"thunder",  }, cannotReflect=true, cost=20, power=110, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Mega Volt", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, elements = {"thunder",  }, cannotReflect=true, cost=20, power=20, range={3,99}, area={1,1}, enemiesOnly=true, };
	{name="Giga Volt", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, elements = {"thunder",  }, cannotReflect=true, cost=20, power=110, range={3,99}, area={1,1}, enemiesOnly=true, };
	{name="Blizzard", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"ice",  }, cannotReflect=true, cost=20, power=25, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Absolute 0", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"ice",  }, cannotReflect=true, cost=20, power=110, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Magnitude8", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"earth",  }, cannotReflect=true, cost=20, power=100, specialAbility=38, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Raid", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, oppositeToUndead=true, cannotReflect=true, drains=true, cost=20, power=40, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Flash Rain", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"ice", "water",  }, cannotReflect=true, cost=20, power=60, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="TekBarrier", targetting = {"chooseTarget", "cantChangeParty", "targetUnit",  }, alwaysHit=true, cost=20, power=0, attributes={"Safe", "Reflect"}, range={3,99}, area={0,1}, alliesOnly=true, };
	{name="Fallen One", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=20, power=0, specialAbility=65, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="WallChange", targetting = {"cantChangeParty", "targetUnit", "autoConfirm",  }, cannotReflect=true, alwaysHit=true, cost=0, power=0, specialAbility=39, range={1,99}, area={0,1}, alliesOnly=true, };
	{name="Escape", targetting = {"cantChangeParty", "targetUnit",  }, cannotReflect=true, alwaysHit=true, cost=0, power=0, specialAbility=40, removesFromBattle=true, range={1,99}, area={0,1}, alliesOnly=true, };
	{name="50 Gs", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=20, power=0, attributesRemoved={"Float"}, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Mind Blast", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, cost=20, power=0, specialAbility=41, attributes={"Dark", "Zombie", "Poison", "Imp", "Petrify", "Condemned", "Mute", "Berzerk", "Confuse", "Seizure", "Sleep", "Slow", "Stop"}, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="N. Cross", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"ice",  }, cannotReflect=true, cost=20, power=0, specialAbility=42, attributes={"Freeze"}, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Flare Star", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"fire",  }, undefendable=true, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=20, power=80, specialAbility=43, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Love Token", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=20, power=0, specialAbility=46, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Seize", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=0, power=0, specialAbility=47, attributesRemoved={"Slow"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="R.Polarity", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=20, power=0, specialAbility=44, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Targetting", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=0, power=0, specialAbility=48, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Sneeze", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=0, power=0, specialAbility=57, removesFromBattle=true, range={3,99}, area={1,1}, enemiesOnly=true, };
	{name="S. Cross", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, elements = {"fire",  }, noPenaltyForMultiple=true, cannotReflect=true, cost=20, power=120, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Launcher", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, mortalAttack=true, targetsAll=true, undefendable=true, noPenaltyForMultiple=true, cannotReflect=true, oneSixteenthOfMax=true, cost=20, power=8, specialAbility=45, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Charm", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, cost=20, power=0, specialAbility=53, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Cold Dust", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, elements = {"ice",  }, cannotReflect=true, alwaysHit=true, cost=20, power=0, attributes={"Freeze"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Tentacle", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, physical=true, cannotReflect=true, alwaysHit=true, cost=0, power=146, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="HyperDrive", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, cannotReflect=true, alwaysHit=true, cost=0, power=118, attributes={"Seizure"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Train", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=0, power=0, attributes={"Dark", "Mute"}, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Evil Toot", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, cost=20, power=0, specialAbility=60, attributes={"Dark", "Poison", "Imp", "Condemned", "Berzerk", "Confuse", "Seizure", "Slow"}, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Grav Bomb", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, mortalAttack=true, targetsAll=true, cannotReflect=true, oneSixteenthOfMax=true, cost=20, power=8, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Engulf", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, targetsAll=true, cannotReflect=true, alwaysHit=true, cost=0, power=0, specialAbility=58, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Disaster", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, cost=20, power=0, attributes={"Dark", "Imp", "Condemned", "Mute", "Confuse", "Float"}, range={3,99}, area={1,1}, enemiesOnly=true, };
	{name="Shrapnel", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, cost=20, power=120, range={3,99}, area={1,1}, enemiesOnly=true, };
	{name="Bomblet", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=0, power=0, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Heart Burn", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, cost=20, power=30, range={3,99}, area={1,1}, enemiesOnly=true, };
	{name="Zinger", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=0, power=0, specialAbility=59, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Discard", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=0, power=0, specialAbility=69, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Overcast", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, alwaysHit=true, cost=20, power=0, specialAbility=56, attributes={"Condemned"}, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Missile", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, oneSixteenthOfMax=true, cost=20, power=4, attributes={"Seizure"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Goner", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=20, power=220, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Meteo", targetting = {"chooseTarget", "cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, undefendable=true, noPenaltyForMultiple=true, cannotReflect=true, cost=20, power=60, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Revenger", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=0, power=0, attributesRemoved={"Clear", "Image", "Regen", "Haste", "Shell", "Safe", "Reflect", "Reraise", "Float"}, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Phantasm", targetting = {"cantChangeParty", "targetGroup", "canToggleMultiple", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=20, power=0, specialAbility=63, range={4,99}, area={2,1}, enemiesOnly=true, };
	{name="Dread", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, cost=20, power=0, attributes={"Petrify"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Shock Wave", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, cost=20, power=25, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Blaze", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "canToggleMultiple", "startOnEnemy",  }, elements = {"fire",  }, cannotReflect=true, cost=20, power=68, range={3,99}, area={1,1}, enemiesOnly=true, };
	{name="Soul Out", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=20, power=0, attributes={"Zombie"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Gale Cut", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"wind",  }, cannotReflect=true, alwaysHit=true, cost=0, power=15, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Shimsham", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, alwaysHit=true, oneSixteenthOfMax=true, cost=20, power=8, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Lode Stone", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, mortalAttack=true, cannotReflect=true, alwaysHit=true, oneSixteenthOfMax=true, cost=20, power=12, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Scar Beam", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"pearl",  }, noPenaltyForMultiple=true, cannotReflect=true, alwaysHit=true, cost=20, power=28, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="BabaBreath", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, cannotReflect=true, alwaysHit=true, cost=0, power=0, specialAbility=52, removesFromBattle=true, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Lifeshaver", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, elements = {"earth",  }, oppositeToUndead=true, cannotReflect=true, drains=true, alwaysHit=true, cost=20, power=84, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Fire Wall", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, elements = {"fire",  }, cannotReflect=true, alwaysHit=true, cost=20, power=50, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Slide", targetting = {"cantChangeParty", "targetParty", "canToggleMultiple", "startOnEnemy",  }, elements = {"earth",  }, cannotReflect=true, alwaysHit=true, cost=20, power=75, specialAbility=38, range={5,99}, area={3,1}, enemiesOnly=true, };
	{name="Battle", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, physical=true, cannotReflect=true, cost=0, power=0, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Special", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, physical=true, cannotReflect=true, cost=0, power=0, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Riot Blade", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=142, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Mirager", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=139, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Back Blade", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=140, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="ShadowFang", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=140, attributes={"Seizure"}, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="RoyalShock", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=143, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="TigerBreak", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=140, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Spin Edge", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=143, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="SabreSoul", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, mortalAttack=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=0, takesLife=true, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Star Prism", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, mortalAttack=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=0, takesLife=true, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Red Card", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=147, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="MoogleRush", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=150, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="X-Meteo", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "startOnEnemy",  }, undefendable=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=146, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Takedown", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, undefendable=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=55, specialAbility=38, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Wild Fang", targetting = {"chooseTarget", "cantChangeParty", "targetUnit", "autoConfirm", "startOnEnemy",  }, undefendable=true, onlyTargetEnemies=true, cannotReflect=true, alwaysHit=true, cost=0, power=66, specialAbility=38, range={3,99}, area={0,1}, enemiesOnly=true, };
	{name="Lagomorph", targetting = {"cantChangeParty", "targetParty", "autoConfirm", "canToggleMultiple",  }, cannotReflect=true, cures=true, evadeByStamina=true, alwaysHit=true, cost=0, power=10, attributesRemoved={"Dark", "Poison", "Sleep"}, range={1,99}, area={3,1}, alliesOnly=true, };
}

for _,spell in ipairs(spells) do
	spells[spell!.name] = spell
end


local function buildChooseListEntries(skill, ent, job)
	local entries = table()
	if job then
		local jobInfo = ent.jobInfo[job.name]
		if jobInfo then
			for _,subskill in ipairs(skill.subskills) do
				if jobInfo.skills[skill.name..'/'..subskill.name] then
					local canUse = true
					if skill.canUseSubSkill then
						canUse = skill:canUseSubSkill(subskill, ent)
					end
					entries:insert{
						text = subskill.name,
						subskill = subskill,
						canUse = canUse,
					}
				end
			end
		end
	end
	return entries
end

--[[
skill:
	name = skill name;
	type = 'passive' | 'active';
	job = the name of the job this skill is associated with.  required for subskills.  used to select which job skills table to refer to off of each ent.

	subskills (optional) = table{
		{
			name = subskill name;
			jp = subskill jp;
			etc...
		},
		...
	};

	canUseSubSkill(self, subskill) returns true|false whether the subskill can be used (optional, dependant on subskills);

	onClick = what to do when the client clicks on this skill.
		typically calculates targetting info and passes it to the server

	getAreaGenerator(args) = called externally by client for getting highlightable tiles

	performSkill = what to do when the server performs the skill on a specific tile.

	canAct = set this to true if this skill is performable via the "Act" menu

	-- internal --

	onChooseSubSkill(self, subskill, args) called when a subskill is chosen.  optional, required for subskills
--]]
Skill = class()

function createSkillClass(c)
	c = Skill:subclass(c)
	if c.subskills then
		for i=1,#c.subskills do
			c.subskills[i] = Skill:subclass(c.subskills[i])
		end
		applyNamedFields(c.subskills)
	end
	return c
end

function Skill:__tostring()
	return '[Skill:'..tostring(self.name)..']'
end

-- seems simple enough.  I don't see why this isn't the default
Skill.__concat = string.concat

function Skill:getName(args)
	return self.name
end

--[[
 clientside callback from battleactionwindow's BattleSkillWindow:handleClick (clicking on the skill)
 default tells the battle to perform the skill with matching name,
 or for subskills to popup a list of learned subskills for the user to choose.

 this in turn calls (client) BattleSkillWindow:doSkill
  which in turn calls (client) BattleClient:clientBattleCurrentUnitCalcSkillRangeTiles
  which in turn calls (server) Battle:currentUnitCalcSkillRangeTiles
  which in turn calls (server) Skill:getEntTargettingInfo
  which in turn calls Skill:getTargetTiles, Skill:getAreaGenerator, Skill:getTargetColor

	which, deferred, calls Skill.performSkill
TODO rename this to 'onClientUse' or something like that?

args:
	client = client object
	ent = acting ent
	battle = the client battle object
	actionWin = the window with the list of skills that is opening this window
	cancel = on-cancel callback
	doSkill(args) = client battle doSkill callback.
		args = {skill = skill name, cancel() = on cancel}
		currently forwards to BattleSkillWindow:doSkill
--]]
function Skill:onClick(args)
	local client = args!.client
	local army = client.army
	local battle = army.battle
	local ent = args!.ent
	if self.subskills then
		
		local entries = buildChooseListEntries(self, ent, self!.job)
		local chooseWin
		chooseWin = Window{
			client = client,
			lines = entries:mapi(|entry, entryIndex| {
				text = entry.text,
				disabled = || not entry.canUse,
				onSelect = ||do
					local entry = entries[entryIndex]
					
					-- we can assert this if disabled blocks it
					if not entry.canUse then return end

					-- does .cancel even ever exist?
					local cancel = args.cancel
					args.cancel = |...| do
						chooseWin:remove()
					end
					self:onChooseSubSkill(entry.subskill, args)
					chooseWin:remove()
				end,
			}),
			onCancel = ||do
				local _ = args?.cancel?()
				chooseWin:remove()
			end,
		}

		local chooseWin
		chooseWin = Window{
			client = client,
			lines = entries:mapi(|entry, entryIndex| {
				text = entry.text,
				disabled = || not entry.canUse,
				onSelect = || do
					if not entry.canUse then return end

					local cancel = args.cancel
					args.cancel = |...|do
						-- ???
						local _ = cancel?()
						chooseWin:remove()
					end
					self:onChooseSubSkill(entry.subskill, args)
					chooseWin:remove()
				end,
			}),
			onCancel = ||do
				local _ = args?.cancel?()
				chooseWin:remove()
			end,
		}
	else
		args.doSkill{
			ent = ent,
			battle = battle,
			skill = self.name,
			cancel = args.cancel,
		}
	end
end

-- onClick calls this when it has subskills to choose from
-- args is passed from onClick
function Skill:onChooseSubSkill(subskill, args)
	if self.subskills then
		args.doSkill{
			skill = self.name,
			subskill = subskill.name,
			cancel = args.cancel,
		}
	else
		error("onChooseSubSkill not implemented for skill "..self.name)
	end
end

--[[
args:
	ent
	battle
--]]
Skill.getEntTargettingInfo = |:, args|do
	local rangeTiles = self:getTargetTiles(args)
	local areaGenerator = self:getAreaGenerator(args)
	local color = self:getTargetColor(args)

-- [[ debug validate
assert.type(rangeTiles, 'table')
local numTiles = #rangeTiles
for k,v in pairs(rangeTiles) do
	assert.type(k, 'number')
	assert.le(k, numTiles)
	assert.is(v, vec3, "tile entry is not vec3!")
end
if color ~= nil then
	assert.is(color, vec3)
end
--]]

	return rangeTiles, areaGenerator, color
end

--[[
calculated tiles that the user can select / a function that returns the range of the spell
returns the tiles that the user can target. refers to getTargetRange
returns a table of vec3 {x,y,z}'s

args:
	battle = battle client/server
	ent = ent
--]]
function Skill:getTargetTiles(args)
	local ent = args!.ent
	local battle = args!.battle

	if self.subskills then
		local subskill = assert.index(self.subskills, args.subskill)
		if not subskill.getTargetTiles then
			-- hmm, ex. Throw, subskills don't have a getTargetTiles but the main skill does ...
			--error("skill "..tostring(self.name).." subskill "..tostring(args.subskill).." has no getTargetTiles")
		else
			local tiles = subskill:getTargetTiles(args)

assert.type(tiles, 'table')
local numTiles = #tiles
for k,v in pairs(tiles) do
	assert.type(k, 'number')
	assert.le(k, numTiles)
	assert.is(v, vec3, "tile entry is not vec3")
end
			return tiles
		end
	end

	local range = self:getTargetRange(args)
	local tiles = battle:calcTargettingTiles{
		start = ent.standPos,
		horz = range[1],
		vert = range[2],
	}
	if self.rangeCasterImmune then
		tiles = tiles:filter(function(tile)
			return tile ~= ent.standPos
		end)
	end

assert.type(tiles, 'table')
local numTiles = #tiles
for k,v in pairs(tiles) do
	assert.type(k, 'number')
	assert.le(k, numTiles)
	assert.is(v, vec3, "tile entry is not vec3")
end

	return tiles
end

-- returns {horz, vert} the range of the spell
function Skill:getTargetRange(args)
	if self.range then return table(self.range) end
	return {0,0}
end

--[[
returns {horz, vert} - the area of the spell
--]]
function Skill:getAreaInfo(args)
	if self.area then return self.area end
	return {0,0}
end

--[[
assumes args.battle is the battleclient or battleserver ... so long as it has :calcTargettingTiles available

args:
	battle = battle client/server
	ent = ent

self:
	areaCasterImmune (optional) = remove the tile that the acting ent is on
	areaEnemiesOnly (optional) = only target tiles that have enemies on them
	areaAlliesOnly (optional) = only target tiles that have allies on them

returns a function that accepts a center {x,y,z} and returns a table of {x,y,z}'s
calls Skill:getAreaInfo
--]]
function Skill:getAreaGenerator(args)
	local battle = args!.battle
	local ent = args!.ent

	if self.subskills then
		local subskill = assert.index(self.subskills, args.subskill)
		if subskill.getAreaGenerator then	-- if a subskill doesn't have then use its skill's?
			return subskill:getAreaGenerator(args)
		end
	end

	return function(pos)
		local areainfo = self:getAreaInfo(args)
		local tiles = battle:calcTargettingTiles{
			start = pos,
			horz = areainfo[1],
			vert = areainfo[2],
		}
		if self.areaCasterImmune then
			tiles = tiles:filter(function(tile)
				return tile ~= ent.standPos
			end)
		end
		if self.areaEnemiesOnly then
			tiles = tiles:filter(function(tile)
				return unitsAtTilePos(tile):find(nil, function(ent2)
					return ent2.army ~= ent.army
				end)
			end)
		end
		if self.areaAlliesOnly then
			tiles = tiles:filter(function(tile)
				return unitsAtTilePos(tile):find(nil, function(ent2)
					return ent2.army == ent.army
				end)
			end)
		end
		return tiles
	end
end

--[[
args:
	battle = battle client/server
	ent = ent

returns {r,g,b} the color of the highlight tiles
--]]
function Skill:getTargetColor(args)
	if self.subskills then
		local subskill = assert.index(self.subskills, args.subskill)
		if subskill.getTargetColor then
			return subskill:getTargetColor(args)
		end
	end

	return vec3(1,0,0)
end

--[[
performSkill(self, args)
	performs the skill
	by default this performs the subskill if provided
	otherwise this calls actOnTile for each of the targetting tiles.
	calls 'prePerformSkill' before running through the tiles.

args:
	ent			-- ent performing the skill
	subskill	-- (optional) name of the subskill of the skill that the ent is performing
	tile		-- tile position at the center of the area effect
--]]
function Skill:performSkill(args)
	if self.subskills then
		local subskill = assert.index(self.subskills, args.subskill)
		subskill:performSkill(args)
	end

	--[[
	this makes use of:
	Skill.mp
	Skill.chargeSkill
	Skill.chargeSkillTime
	--]]

	args = table(args)
	local skill = ||do
		-- bail if we can't pay for the MP
		if not self:actSubtractMP(args) then return end

		self?:prePerformSkill(args)
		self:actPostCharge(args)
	end
	if self.chargeTime and self.chargeTime > 0 then
		args.ent.chargeSkillTime = self.chargeTime
		args.ent.chargeSkill = skill
	else
		skill()
	end
end

--[[
performs the part of the skill after the charge has expired and the mp has been subtracted (if it was required)
args:
	battle
	ent
--]]
function Skill:actPostCharge(args)
	args.targetTile = args.tile
	local area = self:getAreaGenerator(args)
	local tiles = area(args.tile)
	for _,tile in ipairs(tiles) do
		args.tile = tile
		self:actOnTile(args)
	end
end

--[[
if self.mp exists then subtracts self.mp from args.ent.mp
returns false if the skill fails
if there is no self.mp then returns true
if there isn't enough mp in args.ent then returns false
--]]
function Skill:actSubtractMP(args)
	if not self.mp then return true end
	local cost = args.ent:modifySpellCost(self.mp)
	if args.ent.mp < cost then return false end
	args.ent.mp = args.ent.mp - cost
	return true
end

--[[
args matches performSkill except:
	args.targetTile is the originally targetted tile
	args.tile is iterated through the Skill.getTargettingArea centered about the performSkill's args.tile
called by performSkill / calls actOnTarget
--]]
function Skill:actOnTile(args)
	local ents = unitsAtTilePos(args.battle, args.tile)
	for _,ent in ipairs(ents) do
		args.target = ent
		self:actOnTarget(args)
	end
end

--[[
args matches actOnTile except:
	args.target is iterate through the units on args.tile

called by actOnTile
reads hit chance % (100-based) from Skill:getHitChance
upon hit, calls Skill:actHitTarget
--]]
function Skill:actOnTarget(args)
	local hitChance = self:getHitChance(args)
	if math.floor(hitChance) < math.random(100) then
		-- show a miss or something
		return
	end

	self:actHitTarget(args)
end

--[[
args match & called by Skill:actOnTarget
used for gui reporting of the hit%
and by default the true hit% value
--]]
function Skill:getHitChance(args)
	return 100
end

--[[
args match & called by Skill:actOnTarget
used for gui reporting of the damage
and by default the true damage value
--]]
function Skill:getDamage(args)
	return 0
end

--[[
returns a table of all units on all tiles in the target area centered at the specified tile
targetting area is calculated from the skill's getAreaGenerator
this is a helper function called by Skill:performSkill
args:
	battle = current battle server
	ent = ent performing the skill
	subskill = (optional) the name of the subskill
	tile = position of the tile that is being targetted
--]]
function Skill:getTargettedUnits(args)
	local areaGenerator = self:getAreaGenerator(args)
	local tiles = areaGenerator(args.tile)
	local units = unitsAtTilesPos(args.battle, tiles)	-- battlecommon
	return units
end



-- item-centric subskills

local createSubSkillForItem = |item| {
	name = item.name,
	jp = 100,
	item = item,
}

local canUseSubSkillItem = |self, subskill, ent|
	ent.army.items:find(nil, |backpackItem|
		backpackItem == subskill.item)

-- spell-centric subskills

local createSubSkillForSpell = |spell| {
	name = spell.name,
	jp = 100,
	spell = spell,
}

-- createSpellSkill needs a job name for what job it looks up to see if its spells exist
local function createSpellSkill(actionName, jobName, spellIndexes)
	return {
		name = actionName;
		job = jobName;
		type = 'active';
		subskills = table.mapi(table.filter(spells, function(spell, spellIndex)
			return not spellIndexes or table.find(spellIndexes, spellIndex)
		end), createSubSkillForSpell);
		canUseSubSkill = function(self, subskill, ent)
			return ent:canUseSpell(subskill.spell)
		end;
		getTargetRange = function(self, args) return spells[args.subskill].range end;
		getTargetArea = function(self, args) return spells[args.subskill].area end;
		performSkill = |:, args| do
			args.battle:castSpell(
				args.ent,
				args.tile,
				spells[args.subskill]
			)
		end;
	}
end

local function createJumpSkill(name, numJumps, area)
	area = area or {0,1}
	return {
		name = name,
		type = 'active',
		getTargetRange = function(self, args) return {8,8} end;
		getTargetArea = function(self, args) return area end;
		performSkill = |:, args| do
			-- show jump anim
			-- flag the ent as removed-from-battle (i.e. invincible and invisible)
			args.ent:setAttribute(attributeClasses.Jumping)
			args.ent.chargeSkillTime = 5000
			args.ent.chargeSkill = ||do
				-- TODO where is calcRangeTiles?
				local tiles = args.battle:calcRangeTiles(args.tile, area[1], area[2])
				local targetEnts = args.battle:entsOnTile(tiles)
				if #targetEnts > 0 then
					-- TODO as part of the counter revamp, only run counters if we're standing next to them after the skill resolves
					for i=1,numJumps do
						local targetEnt = table.pickRandom(targetEnts)
						args.battle:attackTile(args.ent, {pos = targetEnt.standPos})
					end
				end

				-- land back where we were standing
				args.ent:removeAttribute(attributeClasses.Jumping)
			end
		end;
	}
end

--[[
note that the parent class is first.
this way we can overwrite it with whatever comes next (ie the child class)
--]]
skills = table{
	{
		name = 'Fight',
		type = 'active',
		range = {1,3};
		performSkill = |:, args| do
			args.battle:attackTile(args.ent, args.tile)
		end,
	},

	{
		name = 'X-Fight',
		type = 'active',
		getTargetRange = function(self, args) return {1,3} end;
		performSkill = |:, args| do
			-- hmm ... we want to attack 4x before running any counterattack scripts ...
			-- TODO consolidate counterattacks and run them post-skill
			for i=1,4 do
				args.battle:attackTile(args.ent, args.tile)
			end
		end;
	},
	createJumpSkill('Jump', 1),
	createJumpSkill('X-Jump', 4, {2,99}),
	{
		name = 'Item',
		job = 'Chemist';
		type = 'active',
		subskills = 
			table.filteri(items, |item| item.useInBattle)
			:mapi(createSubSkillForItem),
		canUseSubSkill = canUseSubSkillItem;
		getTargetRange = function(self, args) return {1,99} end;
		performSkill = |:, args| do
			args.battle:runAnimation(args.ent, 'handsup')

			-- assert the item is there?
			local item = items![args.subskill]
			
			if args.ent.army:removeItem(item) then
				args.battle:useItemOnTile(args.ent, item, args.tile)
			else
				print("in battle tried to remove an item we didn't have: "..tostring(args.subskill))
			end
		end;
	},
	{
		name='Steal',
		type = 'active',

		getTargetTiles = function(self, args)
			return args.battle:calcNeighborTiles(args.ent.standPos)
				:mapi(function(tileInfo) return tileInfo.pos end)
		end;

		performSkill = |:, args| do
			args.battle:runAnimation(args.ent, 'waitForAttack')
			args.battle:runAnimation(args.ent, 'hurt')

			for _,targetEnt in ipairs(unitsAtTilePos(args.battle, args.tile)) do
				args.battle:stealFrom(targetEnt, args.ent)
			end
		end,

	},
	{
		name='Capture',
		type = 'active',

		getTargetTiles = function(self, args)
			return args.battle:calcNeighborTiles(args.ent.standPos)
				:mapi(function(tileInfo) return tileInfo.pos end)
		end,

		performSkill = |:, args| do
			-- TODO fix this up.  don't call unitPerformSkill so we don't end up running reactions twice.  same with x-magic.
			args.battle:unitPerformSkill(table(args, {skill='Steal'}))
			args.battle:unitPerformSkill(table(args, {skill='Fight'}))
		end,
	},
	createSpellSkill('Black Magic', 'BlackMage', range(1,24)),
	createSpellSkill('Grey Magic', 'Oracle', {26, 30, 31, 32, 33, 35, 37, 39, 40, 41, 42, 45}),
	createSpellSkill('Time Magic', 'Time Mage', {27, 28, 34, 36, 43, 44}),
	createSpellSkill('White Magic', 'WhiteMage', {25, 29, 38, 46, 47, 48, 49, 50, 51, 52, 53, 54}),
	createSpellSkill('SwdTech', 'Samurai', range(87, 93)),-- TODO - missing the last swdtech, "Cleave"
	createSpellSkill('Blitz', 'Monk', range(94, 101)),
	createSpellSkill('Blue Magic', 'BlueMage', range(140, 165)),
	createSpellSkill('Luck', 'Gambler', {126, 127, 128, 129, 130, 131, 255}),
	createSpellSkill('Dance', 'Dancer', range(102, 125)),
	createSpellSkill('Summon', 'Summoner', range(55, 81)),
	createSpellSkill('MagiTech', 'MagiTech', {132, 133, 134, 135, 136, 137, 138, 139}),

	{
		-- er ... need more callbacks: "Morph" goes to "Revert" when you have the attribute set
		name='Morph';
		type='active';
		getName = function(self, args)
			if args.ent:hasAttribute(attributeClasses.Morph) then
				return 'Revert'
			end
			return self.name
		end;
		performSkill = |:, args| do
			if args.ent:hasAttribute(attributeClasses.Morph) then
				args.ent:removeAttribute(attributeClasses.Morph)
			else
				args.ent:setAttribute(attributeClasses.Morph)
			end
		end;
	},
	{
		name = 'Throw';
		job = 'Ninja';
		type = 'active';
		subskills = 
			table.filteri(items, |item| item.throwable)
			:mapi(createSubSkillForItem),
		canUseSubSkill = canUseSubSkillItem;
		getTargetRange = function(self, args)
			return {args.ent:stat'move', args.ent:stat'jump'}
		end;
		getTargetArea = function(self, args) return items[args.subskill].area or {0,1} end;
		performSkill = |:, args| do
			args.battle:runAnimation(args.ent, 'handsup')
			for _,defender in ipairs(unitsAtTilePos(args.battle, args.tile)) do
				calc:physAttackWithWeapon(defender, args.ent, items[args.subskill])
			end
		end;
	},

	{
		name = 'Tools';
		job = 'Engineer';
		type = 'active';
		subskills = 
			table.filteri(items, |item| item.type == 'Tool')
			:mapi(createSubSkillForItem),
		canUseSubSkill = canUseSubSkillItem;
		getTargetRange = function(self, args) return items[args.subskill].range end;
		getTargetArea = function(self, args) return items[args.subskill].area or {3,2} end;
		performSkill = |:, args| do
			args.battle:runAnimation(args.ent, 'attack')
			for _,defender in ipairs(unitsAtTilePos(args.battle, args.tile)) do
				calc:physAttackWithWeapon(defender, args.ent, items[args.subskill])
			end
		end
	},
	{
		name = 'GP Rain';
		type = 'active';
		getTargetRange = function(self, args) return {3,3} end;
		getTargetArea = function(self, args) return {2,2} end;
		performSkill = |:, args| do
			local area = self:getTargetArea()
			-- TODO where is calcRangeTiles?
			local tiles = args.battle:calcRangeTiles(args.tile, area[1], area[2])
			local targetEnts = args.battle:entsOnTile(tiles)
			for _,targetEnt in ipairs(targetEnts) do
				-- TODO prompt user to choose
				local gp = 0
				if args.ent.army.gold > 0 then
					gp = math.random(math.floor(args.ent.army.gold * .1))
				end
				args.ent.army.gold -= gp
				calc:adjustPoints(targetEnt, gp)
			end
		end;
	},
	{
		name = 'Runic';
		type = 'active';
		-- make sure the horz range here lines up with the horz range in Attributes.Runic
		getTargetArea = function(self, args) return {2,99} end;
		performSkill = |:, args| do
			args.ent:setAttribute(attributeClasses.Runic)
		end;
	},
	{
		name = 'Possess';	-- TODO charm target .. and dont kill the ghost (like that one other monster skill)
		type = 'active';
	},

	-- passive skills

	{
		name = 'Two Swords';
		type = 'passive';
		attributes = {'TwoSwords'};
	},
	{
		name = 'Spells Cost Half';
		type = 'passive';
		attributes = {'SpellsCostHalf'};
	},
	{
		name = 'Spells Cost One';
		type = 'passive';
		attributes = {'SpellsCostOne'};
	},
	{
		name = 'Raise Steal Rate';
		type = 'passive';
		attributes = {'RaiseStealRate'};
	},
	{
		name = 'Raise Magic Damage';
		type = 'passive';
		attributes = {'RaiseMagicDamage'};
	},
	{
		name = 'Raise Phys Damage';
		type = 'passive';
		attributes = {'RaisePhysDamage'};
	},
	{
		name = 'Sniper Sight';
		type = 'passive';
		attributes = {'SniperSight'};
	},
	{
		name = 'Raise Vigor';
		type = 'passive';
		attributes = {'RaiseVigor'};
	},
	{
		name = 'Counter';	-- Black Belt
		type = 'passive';
		attributes = {'Counter'};
	},
	{
		name = 'Knight Rider';
		type = 'passive';
		attributes = {'KnightRider'};
	},

-- TODO:

	{name='Sketch', type='active',
	},{name='Control', type='active',
	},{name='Rage', type='active',
	},{name='Mimic', type='active',
	},{name='Defend', type='active',
	},{name='X Magic', type='active',
	},{name='Health', type='active',
	},{name='Shock', type='active',
	},

	--[[
	artifact skills turned fft...

	true knight : magic knight	(protect party members low on hp)

	evade-up / beads / abandon : ninja or monk
	x-magic : magicknight or black mage ... or summoner
	control : painter   (versus sketch ... one time charm vs perma charm)
	merit award / equip-anything : mime
	equip-shield, sword, etc : ... soldier
	exp egg : squire / calculator / idk
	cat hood / double gp : gambler
	relic ring / makes body cold : ghost

	barrier ring / shell-on-low : magic user of some sort
	mithril glove / safe-on-low : tank of some sort
	(czarina ring is safe and shell on low hp)

	blizzard orb	\_ modifiers to berzerker's skill : berzerker
	rage ring		/

	--]]
}:mapi(|cl| Skill:subclass(cl))
	:setmetatable(nil)

for _,skill in ipairs(skills) do
	skills[skill!.name] = skill
end
