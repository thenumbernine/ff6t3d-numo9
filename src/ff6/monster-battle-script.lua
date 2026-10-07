----------------------------------------------------------------
-- THE GENERATED GAME SCRIPT                                  --
-- generated from scripts/build-monster-battle-script.lua     --
----------------------------------------------------------------
setfenv(1, require 'ff6.monster-battle-script-env')
return {

	[0] = {	--  0x0f8700-0x0f8706 Guard
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[25] = {	--  0x0f8706-0x0f8716 Lobo
		act=|:|do
			if randomTargetsLevelGt(7)
			then
				pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
			doAttack(238)	-- Battle
		end,
	},
	[27] = {	--  0x0f8716-0x0f872a Vomammoth
		act=|:|do
			if randomTargetsLevelGt(5)
			then
				setTargets("all characters")
				doAttack(186)	-- Blizzard
				passTurn()
				pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
			doAttack(238)	-- Battle
		end,
	},
	[19] = {	--  0x0f872a-0x0f8735 Were-Rat
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
	},
	[70] = {	--  0x0f8735-0x0f8745 Vaporite
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
	},
	[77] = {	--  0x0f8745-0x0f8756 Repo Man
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
		end,
		react=|:|do
			if wasTargeted()
			then
				setTargets(self)
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[100] = {	--  0x0f8756-0x0f8770 Marshal
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 239, 239)	-- options: Battle, Special, Special
			return end--if
			setTargets("random character")
			pickAttack(238, 173, 238)	-- options: Battle, Net, Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(173, 173, 238)	-- options: Net, Net, Battle
			passTurn()
			doAttack(238)	-- Battle
		end,
	},
	[23] = {	--  0x0f8770-0x0f877b Leafer
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[40] = {	--  0x0f877b-0x0f8786 Dark Wind
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[92] = {	--  0x0f8786-0x0f878c Sand Ray
		act=|:|do
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
	},
	[93] = {	--  0x0f878c-0x0f879a Areneid
		act=|:|do
			if getObj(0).level > 7
			then
				pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
				passTurn()
				doAttack(238)	-- Battle
			return end--if
			doAttack(238)	-- Battle
		end,
	},
	[46] = {	--  0x0f879a-0x0f87a5 Hornet
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[98] = {	--  0x0f87a5-0x0f87b0 Crawly
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(239, 238, 254)	-- options: Special, Battle, nothing
		end,
	},
	[99] = {	--  0x0f87b0-0x0f87bb Bleary
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[18] = {	--  0x0f87bb-0x0f87c1 Rhodox
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[21] = {	--  0x0f87c1-0x0f87d4 Rhinotaur
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if wasTargetedWithAction("Magic")
			then
				pickAttack(184, 254, 254)	-- options: Mega Volt, nothing, nothing
			return end--if
		end,
	},
	[168] = {	--  0x0f87d4-0x0f87e3 GreaseMonk
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 239, 239)	-- options: Battle, Special, Special
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[11] = {	--  0x0f87e3-0x0f87ee Brawler
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[50] = {	--  0x0f87ee-0x0f87fe Trilium
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[122] = {	--  0x0f87fe-0x0f880e Tusker
		act=|:|do
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[134] = {	--  0x0f880e-0x0f8824 Cirpius
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				doAttack(238)	-- Battle
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[34] = {	--  0x0f8824-0x0f8848 Pterodon
		act=|:|do
			if battleVarGet(0) > 3
			then
				battleVarSet(0, 0)
				setTargets(getObj(14))
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			return end--if
			doAttack(238)	-- Battle
			battleVarInc(0, 1)
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			battleVarInc(0, 1)
			passTurn()
			pickAttack(238, 238, 179)	-- options: Battle, Battle, Fire Ball
			battleVarInc(0, 1)
		end,
	},
	[56] = {	--  0x0f8848-0x0f885c Nautiloid
		act=|:|do
			if battleVarGet(0) > 3
			then
				battleVarSet(0, 0)
				setTargets(getObj(14))
				doAttack(238)	-- Battle
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			battleVarInc(0, 1)
		end,
	},
	[57] = {	--  0x0f885c-0x0f8875 Exocite
		act=|:|do
			if battleVarGet(0) > 3
			then
				battleVarSet(0, 0)
				setTargets(getObj(14))
				doAttack(238)	-- Battle
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			battleVarInc(0, 1)
		end,
	},
	[159] = {	--  0x0f8875-0x0f889b HeavyArmor
		act=|:|do
			if not battleFlagGet(0)
			and targetIsValid(6)
			then
				battleFlagSet(0, true)
				setTargets(self)
				doAttack(191)	-- TekBarrier
			return end--if
			if numPartyAlive() >= 4
			then
				pickAttack(238, 181, 239)	-- options: Battle, Tek Laser, Special
				passTurn()
				pickAttack(238, 238, 221)	-- options: Battle, Battle, Missile
			return end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 181, 239)	-- options: Battle, Tek Laser, Special
		end,
	},
	[17] = {	--  0x0f889b-0x0f88a8 Commander
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				doAttack(239)	-- Special
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			return end--if
			doAttack(238)	-- Battle
		end,
	},
	[113] = {	--  0x0f88a8-0x0f88c0 Vector Pup
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				setTargets(self)
				doAttack(194)	-- Escape
			return end--if
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[54] = {	--  0x0f88c0-0x0f88d0 Trilobiter
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[148] = {	--  0x0f88d0-0x0f88dc Primordite
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
		end,
	},
	[245] = {	--  0x0f88dc-0x0f88ec Gold Bear
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[96] = {	--  0x0f88ec-0x0f88f7 Dark Side
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[182] = {	--  0x0f88f7-0x0f8904 Spectre
		act=|:|do
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			passTurn()
			pickAttack(0, 1, 2)	-- options: 🔴Fire, 🔴Ice, 🔴Bolt
			passTurn()
			doAttack(239)	-- Special
		end,
	},
	[207] = {	--  0x0f8904-0x0f890f Rinn
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[239] = {	--  0x0f890f-0x0f891a 1st Class
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[244] = {	--  0x0f891a-0x0f8925 Wild Rat
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[24] = {	--  0x0f8925-0x0f8935 Stray Cat
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[41] = {	--  0x0f8935-0x0f894e Beakor
		act=|:|do
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
			if wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[47] = {	--  0x0f894e-0x0f8959 CrassHoppr
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[118] = {	--  0x0f8959-0x0f8964 Rhobite
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[1] = {	--  0x0f8964-0x0f896f Soldier
		act=|:|do
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[2] = {	--  0x0f896f-0x0f897a Templar
		act=|:|do
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[26] = {	--  0x0f897a-0x0f8992 Doberman
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				setTargets(self)
				doAttack(194)	-- Escape
			return end--if
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			return end--if
		end,
	},
	[66] = {	--  0x0f8992-0x0f89aa M-TekArmor
		act=|:|do
			pickAttack(239, 239, 181)	-- options: Special, Special, Tek Laser
		end,
		react=|:|do
			if battleFlagGet(97)
			and wasTargetedWithAction("Magic")
			and not battleFlagGet(73)
			then
				battleFlagSet(73, not battleFlagGet(73))
				doBattleEvent(6)
			return end--if
		end,
	},
	[68] = {	--  0x0f89aa-0x0f8a17 Telstar
		act=|:|do
			if monsterTimer(self) > 400
			and not battleFlagGet(0)
			then
				battleFlagSet(0, true)
				playSound(241, 48)
				dialog("Alarm's ringing![PAUSE]")	-- 68
				setVis{visible=true, restoreHP=true, anim=3, targets={enemyFormationSlot[2], enemyFormationSlot[3], enemyFormationSlot[4], enemyFormationSlot[5]}}
				resetMonsterTimer(self)
			return end--if
			if monsterTimer(self) > 160
			and not battleFlagGet(1)
			then
				battleFlagSet(1, true)
				playSound(241, 48)
				dialog("Alarm's ringing![PAUSE]")	-- 68
				setVis{visible=true, restoreHP=true, anim=3, targets={enemyFormationSlot[2], enemyFormationSlot[3], enemyFormationSlot[4]}}
			return end--if
			if monsterTimer(self) > 50
			and not battleFlagGet(2)
			then
				battleFlagSet(2, true)
				playSound(241, 48)
				dialog("Alarm's ringing![PAUSE]")	-- 68
				setVis{visible=true, restoreHP=true, anim=3, targets={enemyFormationSlot[2], enemyFormationSlot[3]}}
			return end--if
			if battleVarGet(3) > 3
			then
				doAttack(155)	-- Dischord
				battleVarSet(3, 0)
			return end--if
			pickAttack(238, 238, 167)	-- options: Battle, Battle, Schiller
			passTurn()
			pickAttack(238, 239, 181)	-- options: Battle, Special, Tek Laser
			passTurn()
			pickAttack(238, 238, 221)	-- options: Battle, Battle, Missile
			passTurn()
			battleVarInc(3, 1)
		end,
		react=|:|do
			if wasTargetedWithAction("Blitz")
			then
				doAttack(171)	-- Megazerk
			return end--if
		end,
	},
	[90] = {	--  0x0f8a17-0x0f8a22 Ghost
		act=|:|do
			pickAttack(0, 0, 254)	-- options: 🔴Fire, 🔴Fire, nothing
			passTurn()
			pickAttack(238, 239, 236)	-- options: Battle, Special, Fire Wall
		end,
	},
	[162] = {	--  0x0f8a22-0x0f8a2d Poplium
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[8] = {	--  0x0f8a2d-0x0f8a38 Hazer
		act=|:|do
			pickAttack(4, 254, 254)	-- options: 🔴Drain, nothing, nothing
			passTurn()
			pickAttack(239, 4, 254)	-- options: Special, 🔴Drain, nothing
		end,
	},
	[14] = {	--  0x0f8a38-0x0f8a45 Whisper
		act=|:|do
			setTargets("random character")
			pickAttack(16, 238, 254)	-- options: 🔴Demi, Battle, nothing
			passTurn()
			pickAttack(238, 16, 254)	-- options: Battle, 🔴Demi, nothing
		end,
	},
	[15] = {	--  0x0f8a45-0x0f8a56 Over-Mind
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(226, 238, 254)	-- options: Dread, Battle, nothing
		end,
	},
	[79] = {	--  0x0f8a56-0x0f8a69 Bomb
		act=|:|do
			pickAttack(228, 254, 254)	-- options: Blaze, nothing, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(162, 254, 254)	-- options: Exploder, nothing, nothing
			return end--if
		end,
	},
	[186] = {	--  0x0f8a69-0x0f8a74 StillGoing
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[58] = {	--  0x0f8a74-0x0f8a8d Anguiform
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 142)	-- options: Battle, Battle, Aqua Rake
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[89] = {	--  0x0f8a8d-0x0f8aa9 Aspik
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if wasTargetedWithAction("Fight")
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
			if wasTargeted()
			then
				pickAttack(185, 254, 254)	-- options: Giga Volt, nothing, nothing
			return end--if
		end,
	},
	[94] = {	--  0x0f8aa9-0x0f8ab4 Actaneon
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[28] = {	--  0x0f8ab4-0x0f8ac1 Fidor
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				doAttack(239)	-- Special
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
		end,
	},
	[63] = {	--  0x0f8ac1-0x0f8ae6 Rider
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 165)	-- options: Battle, Battle, Virite
		end,
		react=|:|do
			if wasTargetedWithAction("Steal", "Capture")
			then
				setTargets("attacker")
				doAttack(239)	-- Special
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(201, 254, 254)	-- options: R.Polarity, nothing, nothing
			return end--if
		end,
	},
	[101] = {	--  0x0f8ae6-0x0f8af6 Trooper
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		react=|:|do
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[121] = {	--  0x0f8af6-0x0f8b09 Bounty Man
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				setTargets(self)
				doAttack(194)	-- Escape
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[120] = {	--  0x0f8b09-0x0f8b18 Red Fang
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(239, 238, 238)	-- options: Special, Battle, Battle
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[42] = {	--  0x0f8b18-0x0f8b2c Vulture
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(239, 231, 231)	-- options: Special, Shimsham, Shimsham
			return end--if
			pickAttack(238, 231, 238)	-- options: Battle, Shimsham, Battle
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[108] = {	--  0x0f8b2c-0x0f8b40 Iron Fist
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 159, 159)	-- options: Battle, Stone, Stone
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[140] = {	--  0x0f8b40-0x0f8b57 Mind Candy
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if numEnemiesAlive() <= 1
			and wasTargetedWithAction("Steal", "Capture")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[144] = {	--  0x0f8b57-0x0f8b68 Over Grunk
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				doAttack(238)	-- Battle
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[35] = {	--  0x0f8b68-0x0f8b76 FossilFang
		act=|:|do
			pickAttack(238, 105, 239)	-- options: Battle, Sand Storm, Special
		end,
		react=|:|do
			if wasTargetedWithAction("Fight")
			then
				pickAttack(105, 254, 254)	-- options: Sand Storm, nothing, nothing
			return end--if
		end,
	},
	[78] = {	--  0x0f8b76-0x0f8b93 Harvester
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			useItem("Potion", "Potion")
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			throwItem("🔪MithrilKnife", "🔪MithrilKnife")
		end,
		react=|:|do
			if wasTargetedWithAction("Steal", "Capture")
			then
				cmd(5, 5, 6)
			return end--if
		end,
	},
	[82] = {	--  0x0f8b93-0x0f8ba7 SlamDancer
		act=|:|do
			if onlyOneTypeOfEnemyAlive()
			then
				pickAttack(5, 6, 7)	-- options: 🔴Fire 2, 🔴Ice 2, 🔴Bolt 2
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[83] = {	--  0x0f8ba7-0x0f8bc1 HadesGigas
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		react=|:|do
			if isDead(self)
			then
				setTargets("all characters")
				pickAttack(188, 254, 254)	-- options: Magnitude8, nothing, nothing
			return end--if
		end,
	},
	[223] = {	--  0x0f8bc1-0x0f8bcc Gabbldegak
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 38)	-- options: Battle, Battle, 🔵Vanish
		end,
	},
	[115] = {	--  0x0f8bcc-0x0f8be2 Sewer Rat
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if onlyOneTypeOfEnemyAlive()
			and wasTargetedWithAction("Magic")
			then
				setTargets(self)
				doAttack(194)	-- Escape
			return end--if
		end,
	},
	[209] = {	--  0x0f8be2-0x0f8c0b Vermin
		act=|:|do
			if onlyOneTypeOfEnemyAlive()
			and battleIndex[28699]
			and onlyOneTypeOfEnemyAlive()
			then
				setVis{visible=true, restoreHP=true, anim=3, targets={enemyFormationSlot[3], enemyFormationSlot[4]}}
			return end--if
			if battleIndex[28955]
			and onlyOneTypeOfEnemyAlive()
			then
				setVis{visible=true, restoreHP=true, anim=3, targets={enemyFormationSlot[1], enemyFormationSlot[3], enemyFormationSlot[4]}}
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[170] = {	--  0x0f8c0b-0x0f8c28 Grenade
		act=|:|do
			pickAttack(228, 254, 239)	-- options: Blaze, nothing, Special
			passTurn()
			pickAttack(228, 179, 254)	-- options: Blaze, Fire Ball, nothing
			passTurn()
			pickAttack(228, 179, 254)	-- options: Blaze, Fire Ball, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(162, 254, 254)	-- options: Exploder, nothing, nothing
			return end--if
		end,
	},
	[129] = {	--  0x0f8c28-0x0f8c41 Wyvern
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 178)	-- options: Battle, Battle, Cyclonic
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[107] = {	--  0x0f8c41-0x0f8c5a Joker
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 7, 7)	-- options: Battle, 🔴Bolt 2, 🔴Bolt 2
			return end--if
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 169, 254)	-- options: Battle, Acid Rain, nothing
			passTurn()
			pickAttack(238, 169, 169)	-- options: Battle, Acid Rain, Acid Rain
		end,
	},
	[123] = {	--  0x0f8c5a-0x0f8c65 Ralph
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[61] = {	--  0x0f8c65-0x0f8c7e ChickenLip
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 21)	-- options: Battle, Battle, 🔴Quake
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[141] = {	--  0x0f8c7e-0x0f8c8e WeedFeeder
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[232] = {	--  0x0f8c8e-0x0f8c9d Bug
		act=|:|do
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if numEnemiesAlive() <= 1
			and wasTargetedWithAction("Fight")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[65] = {	--  0x0f8c9d-0x0f8cb5 Pipsqueak
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(162, 254, 254)	-- options: Exploder, nothing, nothing
			return end--if
		end,
	},
	[199] = {	--  0x0f8cb5-0x0f8cc1 Commando
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
			doAttack(238)	-- Battle
		end,
	},
	[203] = {	--  0x0f8cc1-0x0f8ccd Garm
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
			doAttack(238)	-- Battle
		end,
	},
	[357] = {	--  0x0f8ccd-0x0f8ce9 ProtoArmor
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(205, 167, 181)	-- options: Launcher, Schiller, Tek Laser
			return end--if
			pickAttack(181, 181, 239)	-- options: Tek Laser, Tek Laser, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(205, 167, 254)	-- options: Launcher, Schiller, nothing
			return end--if
		end,
	},
	[71] = {	--  0x0f8ce9-0x0f8d46 Flan
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 174)	-- options: Battle, Battle, Slimer
		end,
		react=|:|do
			if isDead(self)
			and battleIndex[25627]
			and battlePlaceAvailable(0)
			then
				setVis{visible=false, allowTargeting=true, anim=8, targets={enemyFormationSlot[0]}}
				setVis{visible=true, restoreHP=true, anim=2, targets={enemyFormationSlot[1], enemyFormationSlot[5]}}
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[0]}}
			return end--if
			if isDead(self)
			and battleIndex[25627]
			and battlePlaceAvailable(1)
			and numEnemiesAlive() <= 0
			then
				setVis{visible=false, allowTargeting=true, anim=8, targets={enemyFormationSlot[1]}}
				setVis{visible=true, restoreHP=true, anim=2, targets={enemyFormationSlot[2], enemyFormationSlot[3], enemyFormationSlot[4]}}
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[1]}}
			return end--if
			if isDead(self)
			and battleIndex[25627]
			and battlePlaceAvailable(31)
			and numEnemiesAlive() <= 0
			then
				setVis{visible=false, allowTargeting=true, anim=8, targets={enemyFormationSlot[5]}}
				setVis{visible=true, restoreHP=true, anim=2, targets={enemyFormationSlot[2], enemyFormationSlot[3], enemyFormationSlot[4]}}
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[5]}}
			return end--if
		end,
	},
	[102] = {	--  0x0f8d46-0x0f8d51 General
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 46)	-- options: Battle, Battle, ⚪Cure 2
		end,
	},
	[117] = {	--  0x0f8d51-0x0f8d65 Rhinox
		act=|:|do
			if onlyOneTypeOfEnemyAlive()
			then
				pickAttack(238, 238, 53)	-- options: Battle, Battle, ⚪Life 3
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[136] = {	--  0x0f8d65-0x0f8d71 Gobbler
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				doAttack(231)	-- Shimsham
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[160] = {	--  0x0f8d71-0x0f8dcd Chaser
		act=|:|do
			if battleIndex[31515]
			and numEnemiesAlive() <= 1
			then
				battleVarSet(0, 0)
				playSound(241, 48)
				setVis{visible=true, restoreHP=true, anim=2, targets={enemyFormationSlot[2]}}
				setVis{visible=true, restoreHP=true, anim=2, targets={enemyFormationSlot[3]}}
				setVis{visible=true, restoreHP=true, anim=2, targets={enemyFormationSlot[4]}}
			return end--if
			setTargets(self)
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(238, 238, 112)	-- options: Battle, Battle, Plasma
			passTurn()
			pickAttack(238, 238, 155)	-- options: Battle, Battle, Dischord
			passTurn()
			pickAttack(238, 238, 181)	-- options: Battle, Battle, Tek Laser
		end,
		react=|:|do
			if battleIndex[31259]
			and isDead(self)
			then
				setVis{visible=false, dontEndBattle=true, anim=11, targets={enemyFormationSlot[0]}}
				playSound(241, 48)
				setVis{visible=true, restoreHP=true, anim=2, targets={enemyFormationSlot[4]}}
				setVis{visible=true, restoreHP=true, anim=2, targets={enemyFormationSlot[3]}}
				setVis{visible=true, restoreHP=true, anim=2, targets={enemyFormationSlot[2]}}
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[0]}}
			return end--if
			if wasTargetedWithAction("SwdTech", "Blitz")
			then
				battleFlagSet(0, true)
			return end--if
		end,
	},
	[45] = {	--  0x0f8dcd-0x0f8ddd Trapper
		act=|:|do
			pickAttack(239, 148, 254)	-- options: Special, L.5 Doom, nothing
			passTurn()
			pickAttack(239, 149, 254)	-- options: Special, L.4 Flare, nothing
			passTurn()
			pickAttack(239, 150, 254)	-- options: Special, L.3 Muddle, nothing
		end,
	},
	[6] = {	--  0x0f8ddd-0x0f8de8 Mag Roader
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(0, 5, 5)	-- options: 🔴Fire, 🔴Fire 2, 🔴Fire 2
		end,
	},
	[175] = {	--  0x0f8de8-0x0f8df3 Mag Roader
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(1, 6, 6)	-- options: 🔴Ice, 🔴Ice 2, 🔴Ice 2
		end,
	},
	[258] = {	--  0x0f8df3-0x0f8e0f Mega Armor
		act=|:|do
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(181, 181, 254)	-- options: Tek Laser, Tek Laser, nothing
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(221, 221, 254)	-- options: Missile, Missile, nothing
			return end--if
		end,
	},
	[194] = {	--  0x0f8e0f-0x0f8e1f Sp Forces
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[150] = {	--  0x0f8e1f-0x0f8e2c Cephaler
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(208, 254, 254)	-- options: Tentacle, nothing, nothing
		end,
	},
	[29] = {	--  0x0f8e2c-0x0f8e45 Baskervor
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(203, 254, 254)	-- options: Sneeze, nothing, nothing
			return end--if
		end,
	},
	[31] = {	--  0x0f8e45-0x0f8e65 Chimera
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 186)	-- options: Battle, Battle, Blizzard
				passTurn()
				pickAttack(238, 238, 179)	-- options: Battle, Battle, Fire Ball
				passTurn()
				pickAttack(238, 238, 178)	-- options: Battle, Battle, Cyclonic
			return end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 142)	-- options: Battle, Battle, Aqua Rake
		end,
	},
	[222] = {	--  0x0f8e65-0x0f8e82 Balloon
		act=|:|do
			pickAttack(254, 238, 238)	-- options: nothing, Battle, Battle
			passTurn()
			pickAttack(254, 238, 238)	-- options: nothing, Battle, Battle
			passTurn()
			pickAttack(254, 254, 162)	-- options: nothing, nothing, Exploder
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasHitByElement(1)
			then
				pickAttack(162, 239, 254)	-- options: Exploder, Special, nothing
			return end--if
		end,
	},
	[184] = {	--  0x0f8e82-0x0f8e8d Slurm
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
	},
	[208] = {	--  0x0f8e8d-0x0f8e95 Insecare
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			doAttack(238)	-- Battle
		end,
	},
	[214] = {	--  0x0f8e95-0x0f8ea5 Adamanchyt
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if wasTargetedWithAction("Fight")
			then
				pickAttack(203, 254, 254)	-- options: Sneeze, nothing, nothing
			return end--if
		end,
	},
	[235] = {	--  0x0f8ea5-0x0f8eb5 Abolisher
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(147)	-- Pearl Wind
		end,
	},
	[238] = {	--  0x0f8eb5-0x0f8ecd Mandrake
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if wasTargeted()
			then
				pickAttack(189, 254, 254)	-- options: Raid, nothing, nothing
			return end--if
		end,
	},
	[179] = {	--  0x0f8ecd-0x0f8ee7 Coelecite
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				doAttack(238)	-- Battle
			return end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if numEnemiesAlive() <= 1
			and isDead(self)
			then
				pickAttack(188, 254, 254)	-- options: Magnitude8, nothing, nothing
			return end--if
		end,
	},
	[72] = {	--  0x0f8ee7-0x0f8f03 Ing
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 235)	-- options: Battle, Battle, Lifeshaver
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			and numEnemiesAlive() <= 1
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[110] = {	--  0x0f8f03-0x0f8f1a Apparite
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(163, 254, 254)	-- options: Imp Song, nothing, nothing
			return end--if
		end,
	},
	[130] = {	--  0x0f8f1a-0x0f8f2f Zombone
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[229] = {	--  0x0f8f2f-0x0f8f52 Lich
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(9, 9, 254)	-- options: 🔴Fire 3, 🔴Fire 3, nothing
			return end--if
			pickAttack(0, 0, 239)	-- options: 🔴Fire, 🔴Fire, Special
			passTurn()
			pickAttack(0, 5, 5)	-- options: 🔴Fire, 🔴Fire 2, 🔴Fire 2
			passTurn()
			pickAttack(0, 5, 5)	-- options: 🔴Fire, 🔴Fire 2, 🔴Fire 2
			passTurn()
			pickAttack(0, 0, 239)	-- options: 🔴Fire, 🔴Fire, Special
			passTurn()
			pickAttack(0, 5, 9)	-- options: 🔴Fire, 🔴Fire 2, 🔴Fire 3
		end,
	},
	[67] = {	--  0x0f8f52-0x0f8f66 Sky Armor
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(239, 181, 221)	-- options: Special, Tek Laser, Missile
			return end--if
			pickAttack(181, 181, 254)	-- options: Tek Laser, Tek Laser, nothing
			passTurn()
			pickAttack(181, 239, 254)	-- options: Tek Laser, Special, nothing
		end,
	},
	[227] = {	--  0x0f8f66-0x0f8f75 Spit Fire
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(182, 254, 254)	-- options: Diffuser, nothing, nothing
			return end--if
			pickAttack(187, 239, 254)	-- options: Absolute 0, Special, nothing
		end,
	},
	[32] = {	--  0x0f8f75-0x0f8f90 Behemoth
		act=|:|do
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
		react=|:|do
			if wasTargetedWithAction("Summon")
			then
				pickAttack(223, 223, 254)	-- options: Meteo, Meteo, nothing
			return end--if
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			return end--if
		end,
	},
	[12] = {	--  0x0f8f90-0x0f8fa7 Apokryphos
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(148, 149, 150)	-- options: L.5 Doom, L.4 Flare, L.3 Muddle
			return end--if
		end,
	},
	[3] = {	--  0x0f8fa7-0x0f8fc6 Ninja
		act=|:|do
			pickAttack(81, 82, 238)	-- options: Fire Skean, Water Edge, Battle
			passTurn()
			pickAttack(81, 238, 83)	-- options: Fire Skean, Battle, Bolt Edge
			passTurn()
			pickAttack(238, 82, 83)	-- options: Battle, Water Edge, Bolt Edge
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				setTargets(self)
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[74] = {	--  0x0f8fc6-0x0f8fd5 Brainpan
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 144)	-- options: Battle, Battle, Blow Fish
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[164] = {	--  0x0f8fd5-0x0f8fe5 Misfit
		act=|:|do
			pickAttack(238, 238, 235)	-- options: Battle, Battle, Lifeshaver
			passTurn()
			pickAttack(238, 235, 235)	-- options: Battle, Lifeshaver, Lifeshaver
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
	},
	[216] = {	--  0x0f8fe5-0x0f8ff4 Wirey Drgn
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 178)	-- options: Battle, Battle, Cyclonic
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[131] = {	--  0x0f8ff4-0x0f9016 Dragon
		act=|:|do
			pickAttack(238, 238, 146)	-- options: Battle, Battle, Revenge
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 186)	-- options: Battle, Battle, Blizzard
			passTurn()
			pickAttack(238, 238, 207)	-- options: Battle, Battle, Cold Dust
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(203, 254, 254)	-- options: Sneeze, nothing, nothing
			return end--if
		end,
	},
	[174] = {	--  0x0f9016-0x0f9029 Gigantos
		act=|:|do
			doAttack(239)	-- Special
			doAttack(239)	-- Special
			doAttack(239)	-- Special
			passTurn()
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(239)	-- Special
			return end--if
		end,
	},
	[114] = {	--  0x0f9029-0x0f902f Peepers
		act=|:|do
			pickAttack(238, 147, 239)	-- options: Battle, Pearl Wind, Special
		end,
	},
	[178] = {	--  0x0f902f-0x0f9032 EarthGuard
		act=|:|do
			doAttack(239)	-- Special
		end,
	},
	[213] = {	--  0x0f9032-0x0f903d Black Drgn
		act=|:|do
			pickAttack(238, 238, 105)	-- options: Battle, Battle, Sand Storm
			passTurn()
			pickAttack(238, 239, 105)	-- options: Battle, Special, Sand Storm
		end,
	},
	[33] = {	--  0x0f903d-0x0f905b Mesosaur
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 239, 239)	-- options: Battle, Special, Special
			return end--if
			setTargets(self)
			pickAttack(194, 194, 254)	-- options: Escape, Escape, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[49] = {	--  0x0f905b-0x0f906e Gilomantis
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[124] = {	--  0x0f906e-0x0f9080 Chitonid
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(203, 254, 254)	-- options: Sneeze, nothing, nothing
			return end--if
		end,
	},
	[152] = {	--  0x0f9080-0x0f9095 Gigan Toad
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 174)	-- options: Battle, Battle, Slimer
			passTurn()
			pickAttack(238, 238, 158)	-- options: Battle, Battle, Rippler
		end,
	},
	[202] = {	--  0x0f9095-0x0f909d Lunaris
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[230] = {	--  0x0f909d-0x0f90b4 Osprey
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(231, 254, 254)	-- options: Shimsham, nothing, nothing
			return end--if
		end,
	},
	[44] = {	--  0x0f90b4-0x0f90ca HermitCrab
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 173)	-- options: Battle, Battle, Net
		end,
		react=|:|do
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[163] = {	--  0x0f90ca-0x0f90ef Intangir
		act=|:|do
			if self.hp < 1280
			then
				setTargets(self)
				doAttack(194)	-- Escape
			return end--if
			if battleFlagGet(288)
			then
				doAttack(223)	-- Meteo
				setTargets(self)
				doAttack(239)	-- Special
				battleFlagSet(288, false)
			return end--if
		end,
		react=|:|do
			if isDead(self)
			then
				doAttack(223)	-- Meteo
			return end--if
			if wasTargeted()
			then
				battleFlagSet(288, true)
			return end--if
		end,
	},
	[225] = {	--  0x0f90ef-0x0f9101 Scorpion
		act=|:|do
			doAttack(239)	-- Special
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
		end,
	},
	[192] = {	--  0x0f9101-0x0f9119 Pm Stalker
		act=|:|do
			pickAttack(238, 238, 4)	-- options: Battle, Battle, 🔴Drain
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(4, 254, 254)	-- options: 🔴Drain, nothing, nothing
			return end--if
		end,
	},
	[48] = {	--  0x0f9119-0x0f9126 Delta Bug
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 184)	-- options: Battle, Battle, Mega Volt
		end,
	},
	[60] = {	--  0x0f9126-0x0f9130 Lizard
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
		end,
	},
	[53] = {	--  0x0f9130-0x0f913d Bloompire
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(8, 8, 238)	-- options: 🔴Bio, 🔴Bio, Battle
		end,
	},
	[88] = {	--  0x0f913d-0x0f9152 Buffalax
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(239)	-- Special
			doAttack(238)	-- Battle
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if wasTargetedWithAction("Magic")
			then
				pickAttack(102, 254, 254)	-- options: Sun Bath, nothing, nothing
			return end--if
		end,
	},
	[76] = {	--  0x0f9152-0x0f9174 Cactrot
		act=|:|do
			dialog("Bundling up something[PAUSE]")	-- 134
			passTurn()
			doAttack(144)	-- Blow Fish
			passTurn()
			dialog("Bundling up something[PAUSE]")	-- 134
			passTurn()
			doAttack(144)	-- Blow Fish
			passTurn()
			dialog("Bundling up something[PAUSE]")	-- 134
			passTurn()
			doAttack(144)	-- Blow Fish
			passTurn()
			dialog("Work load up 10 times![PAUSE]")	-- 135
			passTurn()
			doAttack(144)	-- Blow Fish
			doAttack(144)	-- Blow Fish
			doAttack(144)	-- Blow Fish
			doAttack(144)	-- Blow Fish
			doAttack(144)	-- Blow Fish
			doAttack(144)	-- Blow Fish
			doAttack(144)	-- Blow Fish
			doAttack(144)	-- Blow Fish
			doAttack(144)	-- Blow Fish
			doAttack(144)	-- Blow Fish
		end,
	},
	[195] = {	--  0x0f9174-0x0f9186 Nohrabbit
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if wasTargetedWithAction("Fight")
			then
				setTargets("random character")
				pickAttack(45, 46, 51)	-- options: ⚪Cure, ⚪Cure 2, ⚪Remedy
			return end--if
		end,
	},
	[185] = {	--  0x0f9186-0x0f9191 Latimeria
		act=|:|do
			pickAttack(188, 254, 254)	-- options: Magnitude8, nothing, nothing
			passTurn()
			pickAttack(239, 188, 188)	-- options: Special, Magnitude8, Magnitude8
		end,
	},
	[151] = {	--  0x0f9191-0x0f91a6 Maliga
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			return end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[95] = {	--  0x0f91a6-0x0f91ba Sand Horse
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
			pickAttack(105, 105, 254)	-- options: Sand Storm, Sand Storm, nothing
			passTurn()
			pickAttack(239, 105, 105)	-- options: Special, Sand Storm, Sand Storm
		end,
	},
	[73] = {	--  0x0f91ba-0x0f91c7 Humpty
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			doAttack(238)	-- Battle
		end,
	},
	[75] = {	--  0x0f91c7-0x0f91d7 Cruller
		act=|:|do
			pickAttack(5, 238, 254)	-- options: 🔴Fire 2, Battle, nothing
			passTurn()
			pickAttack(238, 238, 174)	-- options: Battle, Battle, Slimer
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[215] = {	--  0x0f91d7-0x0f91ec Dante
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(150, 254, 254)	-- options: L.3 Muddle, nothing, nothing
			return end--if
		end,
	},
	[139] = {	--  0x0f91ec-0x0f91fc Drop
		act=|:|do
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				doAttack(238)	-- Battle
			return end--if
		end,
	},
	[169] = {	--  0x0f91fc-0x0f9208 NeckHunter
		act=|:|do
			pickAttack(239, 238, 254)	-- options: Special, Battle, nothing
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
		end,
	},
	[137] = {	--  0x0f9208-0x0f921d Harpiai
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 143)	-- options: Battle, Battle, Aero
			passTurn()
			pickAttack(238, 238, 147)	-- options: Battle, Battle, Pearl Wind
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[219] = {	--  0x0f921d-0x0f9246 Muus
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
			pickAttack(238, 239, 157)	-- options: Battle, Special, Pep Up
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if numEnemiesAlive() <= 1
			and wasTargetedWithAction("Magic")
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(157, 254, 254)	-- options: Pep Up, nothing, nothing
			return end--if
		end,
	},
	[211] = {	--  0x0f9246-0x0f9251 Bogy
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[167] = {	--  0x0f9251-0x0f925e Deep Eye
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			setTargets(self)
			pickAttack(254, 254, 194)	-- options: nothing, nothing, Escape
		end,
	},
	[62] = {	--  0x0f925e-0x0f927f Hoover
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 203)	-- options: Battle, Battle, Sneeze
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(105, 105, 254)	-- options: Sand Storm, Sand Storm, nothing
				pickAttack(105, 254, 254)	-- options: Sand Storm, nothing, nothing
			return end--if
		end,
	},
	[5] = {	--  0x0f927f-0x0f92a3 Orog
		act=|:|do
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(8, 254, 254)	-- options: 🔴Bio, nothing, nothing
			return end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
		end,
	},
	[16] = {	--  0x0f92a3-0x0f92b3 Osteosaur
		act=|:|do
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 238, 166)	-- options: Battle, Battle, ChokeSmoke
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[97] = {	--  0x0f92b3-0x0f92c0 Mad Oscar
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 156)	-- options: Battle, Battle, Sour Mouth
			passTurn()
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
	},
	[111] = {	--  0x0f92c0-0x0f92cb PowerDemon
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 229)	-- options: Battle, Battle, Soul Out
		end,
	},
	[145] = {	--  0x0f92cb-0x0f92da Exoray
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 165)	-- options: Battle, Battle, Virite
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[55] = {	--  0x0f92da-0x0f92e0 Siegfried
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[64] = {	--  0x0f92e0-0x0f92e3 Chupon
		act=|:|do
			doAttack(203)	-- Sneeze
		end,
	},
	[84] = {	--  0x0f92e3-0x0f92ec Pug
		act=|:|do
			doAttack(153)	-- Step Mine
		end,
		react=|:|do
			if wasTargeted()
			then
				doAttack(239)	-- Special
				doAttack(153)	-- Step Mine
			return end--if
		end,
	},
	[205] = {	--  0x0f92ec-0x0f92f4 Kiwok
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[201] = {	--  0x0f92f4-0x0f92ff Poppers
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 159)	-- options: Battle, Battle, Stone
		end,
	},
	[158] = {	--  0x0f92ff-0x0f9311 Tomb Thumb
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				doAttack(163)	-- Imp Song
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			setTargets(self)
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
	},
	[198] = {	--  0x0f9311-0x0f9317 Ceritops
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[180] = {	--  0x0f9317-0x0f932f Anemone
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				doAttack(185)	-- Giga Volt
			return end--if
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				setTargets(self)
				doAttack(184)	-- Mega Volt
			return end--if
		end,
	},
	[221] = {	--  0x0f932f-0x0f9351 Punisher
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			doAttack(239)	-- Special
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Steal")
			then
				cmd(5, 5, 254)
			return end--if
		end,
	},
	[20] = {	--  0x0f9351-0x0f9368 Ursus
		act=|:|do
			cmd(5, 5, 254)
			passTurn()
			setTargets(self)
			doAttack(194)	-- Escape
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				cmd(5, 254, 254)
			return end--if
		end,
	},
	[142] = {	--  0x0f9368-0x0f937f Luridan
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 104)	-- options: Battle, Battle, Harvester
			passTurn()
			pickAttack(238, 238, 119)	-- options: Battle, Battle, Kitty
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[242] = {	--  0x0f937f-0x0f939b Borras
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			passTurn()
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
	},
	[197] = {	--  0x0f939b-0x0f93b0 Scrapper
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			return end--if
		end,
	},
	[143] = {	--  0x0f93b0-0x0f93c3 Toe Cutter
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[126] = {	--  0x0f93c3-0x0f93ee Rhyos
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			doAttack(239)	-- Special
			pickAttack(186, 179, 185)	-- options: Blizzard, Fire Ball, Giga Volt
			pickAttack(188, 142, 185)	-- options: Magnitude8, Aqua Rake, Giga Volt
			pickAttack(188, 186, 179)	-- options: Magnitude8, Blizzard, Fire Ball
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
		end,
	},
	[248] = {	--  0x0f93ee-0x0f93f9 Red Wolf
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[156] = {	--  0x0f93f9-0x0f940f Test Rider
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if wasTargetedWithAction("Steal", "Capture")
			then
				setTargets("attacker")
				doAttack(239)	-- Special
			return end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
		end,
	},
	[196] = {	--  0x0f940f-0x0f9427 Wizard
		act=|:|do
			pickAttack(27, 41, 254)	-- options: 🔵Mute, 🔵Osmose, nothing
			passTurn()
			pickAttack(26, 32, 254)	-- options: 🔵Rasp, 🔵Stop, nothing
			passTurn()
			pickAttack(30, 29, 254)	-- options: 🔵Muddle, 🔵Sleep, nothing
		end,
		react=|:|do
			if wasTargetedWithAction("Magic")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[206] = {	--  0x0f9427-0x0f9432 Nastidon
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[218] = {	--  0x0f9432-0x0f943d Psychot
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[231] = {	--  0x0f943d-0x0f9448 Mag Roader
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(1, 6, 6)	-- options: 🔴Ice, 🔴Ice 2, 🔴Ice 2
		end,
	},
	[243] = {	--  0x0f9448-0x0f9452 Mag Roader
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(0, 5, 5)	-- options: 🔴Fire, 🔴Fire 2, 🔴Fire 2
		end,
		react=|:|do
-- !!! battle script at 0f9448 only has 1 returns, expected 2
		end,
	},
	[119] = {	--  0x0f9452-0x0f9466 Wild Cat
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(179, 254, 254)	-- options: Fire Ball, nothing, nothing
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[146] = {	--  0x0f9466-0x0f9482 Crusher
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(235, 254, 254)	-- options: Lifeshaver, nothing, nothing
			return end--if
		end,
	},
	[204] = {	--  0x0f9482-0x0f9493 Vindr
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[173] = {	--  0x0f9493-0x0f94b0 SoulDancer
		act=|:|do
			throwItem("🔪Dirk", "🔪MithrilKnife")
			passTurn()
			throwItem("🔪MithrilKnife", "🔪Guardian")
			passTurn()
			throwItem("🔪Air Lancet", "🔪ThiefKnife")
			passTurn()
			throwItem("🔪ThiefKnife", "🔪Assassin")
		end,
		react=|:|do
			if wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[9] = {	--  0x0f94b0-0x0f94c8 Dahling
		act=|:|do
			pickAttack(239, 27, 254)	-- options: Special, 🔵Mute, nothing
			passTurn()
			pickAttack(6, 7, 254)	-- options: 🔴Ice 2, 🔴Bolt 2, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(46, 254, 254)	-- options: ⚪Cure 2, nothing, nothing
			return end--if
		end,
	},
	[51] = {	--  0x0f94c8-0x0f94d3 Nightshade
		act=|:|do
			pickAttack(238, 238, 206)	-- options: Battle, Battle, Charm
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[80] = {	--  0x0f94d3-0x0f94ea Still Life
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 168)	-- options: Battle, Battle, Lullaby
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				setTargets("nothing")
				doAttack(139)	-- Condemned
			return end--if
		end,
	},
	[116] = {	--  0x0f94ea-0x0f94fa Slatter
		act=|:|do
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[181] = {	--  0x0f94fa-0x0f951b Hipocampus
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(169, 254, 254)	-- options: Acid Rain, nothing, nothing
			return end--if
			if wasTargeted()
			then
				pickAttack(190, 254, 254)	-- options: Flash Rain, nothing, nothing
			return end--if
		end,
	},
	[105] = {	--  0x0f951b-0x0f952c Warlock
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				doAttack(14)	-- 🔴Pearl
			return end--if
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			passTurn()
			pickAttack(239, 239, 14)	-- options: Special, Special, 🔴Pearl
		end,
	},
	[112] = {	--  0x0f952c-0x0f953c Displayer
		act=|:|do
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 238, 166)	-- options: Battle, Battle, ChokeSmoke
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[154] = {	--  0x0f953c-0x0f9550 Cluck
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 21)	-- options: Battle, Battle, 🔴Quake
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[165] = {	--  0x0f9550-0x0f955b Eland
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[200] = {	--  0x0f955b-0x0f9575 Opinicus
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(239)	-- Special
			doAttack(238)	-- Battle
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(101, 254, 254)	-- options: Wind Slash, nothing, nothing
			return end--if
		end,
	},
	[109] = {	--  0x0f9575-0x0f9589 Goblin
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(148, 149, 150)	-- options: L.5 Doom, L.4 Flare, L.3 Muddle
				passTurn()
				pickAttack(228, 254, 254)	-- options: Blaze, nothing, nothing
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[69] = {	--  0x0f9589-0x0f9598 Lethal Wpn
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(182, 205, 221)	-- options: Diffuser, Launcher, Missile
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[81] = {	--  0x0f9598-0x0f95a7 Boxed Set
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 223, 207)	-- options: Battle, Meteo, Cold Dust
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[166] = {	--  0x0f95a7-0x0f95b6 Enuo
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(141, 142, 239)	-- options: CleanSweep, Aqua Rake, Special
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[87] = {	--  0x0f95b6-0x0f95c5 Figaliz
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(155, 189, 239)	-- options: Dischord, Raid, Special
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[4] = {	--  0x0f95c5-0x0f95d0 Samurai
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[10] = {	--  0x0f95d0-0x0f95e4 Rain Man
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 11, 11)	-- options: Battle, 🔴Bolt 3, 🔴Bolt 3
			return end--if
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 190, 190)	-- options: Battle, Flash Rain, Flash Rain
		end,
	},
	[30] = {	--  0x0f95e4-0x0f9601 Suriander
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(203, 254, 254)	-- options: Sneeze, nothing, nothing
			return end--if
		end,
	},
	[133] = {	--  0x0f9601-0x0f9607 Allosaurus
		act=|:|do
			pickAttack(239, 254, 165)	-- options: Special, nothing, Virite
		end,
	},
	[177] = {	--  0x0f9607-0x0f9624 Parasite
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(185, 185, 254)	-- options: Giga Volt, Giga Volt, nothing
			return end--if
		end,
	},
	[172] = {	--  0x0f9624-0x0f9641 Pan Dora
		act=|:|do
			pickAttack(146, 211, 254)	-- options: Revenge, Evil Toot, nothing
			passTurn()
			pickAttack(146, 187, 254)	-- options: Revenge, Absolute 0, nothing
			passTurn()
			pickAttack(211, 187, 254)	-- options: Evil Toot, Absolute 0, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[190] = {	--  0x0f9641-0x0f9658 Barb-e
		act=|:|do
			setTargets("random character")
			doAttack(35)	-- 🔵Imp
			passTurn()
			pickAttack(4, 199, 254)	-- options: 🔴Drain, Love Token, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			return end--if
		end,
	},
	[171] = {	--  0x0f9658-0x0f9668 Critic
		act=|:|do
			pickAttack(238, 140, 239)	-- options: Battle, Roulette, Special
			passTurn()
			pickAttack(238, 152, 168)	-- options: Battle, L? Pearl, Lullaby
			passTurn()
			pickAttack(238, 238, 139)	-- options: Battle, Battle, Condemned
		end,
	},
	[149] = {	--  0x0f9668-0x0f967c Sky Cap
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(239, 181, 221)	-- options: Special, Tek Laser, Missile
			return end--if
			pickAttack(181, 181, 201)	-- options: Tek Laser, Tek Laser, R.Polarity
			passTurn()
			pickAttack(181, 201, 254)	-- options: Tek Laser, R.Polarity, nothing
		end,
	},
	[157] = {	--  0x0f967c-0x0f9698 PlutoArmor
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(205, 215, 181)	-- options: Launcher, Shrapnel, Tek Laser
			return end--if
			pickAttack(181, 238, 239)	-- options: Tek Laser, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(205, 215, 254)	-- options: Launcher, Shrapnel, nothing
			return end--if
		end,
	},
	[254] = {	--  0x0f9698-0x0f96ad Io
		act=|:|do
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(183, 183, 182)	-- options: WaveCannon, WaveCannon, Diffuser
		end,
	},
	[39] = {	--  0x0f96ad-0x0f96bd Tyranosaur
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 19)	-- options: Battle, Battle, 🔴Meteor
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[38] = {	--  0x0f96bd-0x0f96e0 Brachosaur
		act=|:|do
			pickAttack(238, 238, 214)	-- options: Battle, Battle, Disaster
			passTurn()
			pickAttack(238, 238, 19)	-- options: Battle, Battle, 🔴Meteor
			passTurn()
			pickAttack(238, 238, 203)	-- options: Battle, Battle, Sneeze
			passTurn()
			pickAttack(238, 238, 20)	-- options: Battle, Battle, 🔴Ultima
			passTurn()
			doAttack(239)	-- Special
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[59] = {	--  0x0f96e0-0x0f96f0 Reach Frog
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			cmd(22, 22, 22)
			passTurn()
			pickAttack(238, 238, 158)	-- options: Battle, Battle, Rippler
		end,
	},
	[91] = {	--  0x0f96f0-0x0f96ff Crawler
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(155, 189, 239)	-- options: Dischord, Raid, Special
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[52] = {	--  0x0f96ff-0x0f971b TumbleWeed
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(235, 254, 254)	-- options: Lifeshaver, nothing, nothing
			return end--if
		end,
	},
	[210] = {	--  0x0f971b-0x0f9726 Mantodea
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(239, 238, 238)	-- options: Special, Battle, Battle
		end,
	},
	[153] = {	--  0x0f9726-0x0f9736 Geckorex
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[135] = {	--  0x0f9736-0x0f9743 Sprinter
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 147)	-- options: Battle, Battle, Pearl Wind
		end,
	},
	[176] = {	--  0x0f9743-0x0f974e Spek Tor
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[43] = {	--  0x0f974e-0x0f976b Harpy
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 239, 143)	-- options: Battle, Special, Aero
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(238, 178, 254)	-- options: Battle, Cyclonic, nothing
			return end--if
		end,
	},
	[212] = {	--  0x0f976b-0x0f9776 Prussian
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
	},
	[138] = {	--  0x0f9776-0x0f978f GloomShell
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 173)	-- options: Battle, Battle, Net
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[188] = {	--  0x0f978f-0x0f97ab Phase
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 144)	-- options: Battle, Battle, Blow Fish
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(144, 254, 254)	-- options: Blow Fish, nothing, nothing
			return end--if
		end,
	},
	[191] = {	--  0x0f97ab-0x0f97bf Parasoul
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 111, 111)	-- options: Battle, El Nino, El Nino
			return end--if
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 190, 190)	-- options: Battle, Flash Rain, Flash Rain
		end,
	},
	[226] = {	--  0x0f97bf-0x0f97d3 Chaos Drgn
		act=|:|do
			passTurn()
			pickAttack(214, 254, 254)	-- options: Disaster, nothing, nothing
			passTurn()
			passTurn()
			passTurn()
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			passTurn()
			passTurn()
			passTurn()
			passTurn()
		end,
	},
	[233] = {	--  0x0f97d3-0x0f97e3 Sea Flower
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
	},
	[236] = {	--  0x0f97e3-0x0f9805 Aquila
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 178)	-- options: Battle, Battle, Cyclonic
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(231, 254, 254)	-- options: Shimsham, nothing, nothing
			return end--if
		end,
	},
	[241] = {	--  0x0f9805-0x0f9826 Necromancr
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(13, 18, 15)	-- options: 🔴Doom, 🔴X-Zone, 🔴Flare
			return end--if
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		react=|:|do
			if wasTargetedWithAction("Fight")
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(16, 17, 254)	-- options: 🔴Demi, 🔴Quartr, nothing
			return end--if
		end,
	},
	[247] = {	--  0x0f9826-0x0f983e Trixter
		act=|:|do
			if 0 ~= targetStatus("all enemies") & (1 << 0x0217)
			then
				pickAttack(0, 5, 9)	-- options: 🔴Fire, 🔴Fire 2, 🔴Fire 3
			return end--if
			if 0 ~= targetStatus("all characters") & (1 << 0x0217)
			then
				pickAttack(46, 36, 31)	-- options: ⚪Cure 2, 🔵Rflect, 🔵Haste
			return end--if
			pickAttack(5, 254, 254)	-- options: 🔴Fire 2, nothing, nothing
		end,
	},
	[36] = {	--  0x0f983e-0x0f9860 White Drgn
		act=|:|do
			pickAttack(14, 14, 254)	-- options: 🔴Pearl, 🔴Pearl, nothing
			pickAttack(14, 14, 254)	-- options: 🔴Pearl, 🔴Pearl, nothing
			pickAttack(14, 254, 254)	-- options: 🔴Pearl, nothing, nothing
			passTurn()
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargetedWithAction("Magic")
			then
				setTargets("all characters")
				pickAttack(44, 44, 254)	-- options: 🔵Dispel, 🔵Dispel, nothing
			return end--if
		end,
	},
	[147] = {	--  0x0f9860-0x0f9875 Uroburos
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(8, 8, 238)	-- options: 🔴Bio, 🔴Bio, Battle
			passTurn()
			pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
	},
	[103] = {	--  0x0f9875-0x0f9893 Covert
		act=|:|do
			pickAttack(238, 238, 101)	-- options: Battle, Battle, Wind Slash
			passTurn()
			pickAttack(81, 82, 83)	-- options: Fire Skean, Water Edge, Bolt Edge
		end,
		react=|:|do
			if wasTargetedWithAction("Throw")
			then
				throwItem("𖣘Shuriken", "𖣘Ninja Star")
			return end--if
			if wasTargetedWithAction("Fight")
			then
				setTargets(self)
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[125] = {	--  0x0f9893-0x0f98a6 Wart Puck
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(203, 254, 254)	-- options: Sneeze, nothing, nothing
			return end--if
		end,
	},
	[250] = {	--  0x0f98a6-0x0f98b1 Woolly
		act=|:|do
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		react=|:|do
			if wasTargetedWithAction("Fight")
			then
				doAttack(238)	-- Battle
			return end--if
		end,
	},
	[220] = {	--  0x0f98b1-0x0f98d3 Karkass
		act=|:|do
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(11, 12, 15)	-- options: 🔴Bolt 3, 🔴Break, 🔴Flare
			return end--if
			if wasTargeted()
			then
				doAttack(235)	-- Lifeshaver
			return end--if
		end,
	},
	[240] = {	--  0x0f98d3-0x0f98e1 Tap Dancer
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if wasTargetedWithAction("Throw")
			then
				throwItem("🗡️Enhancer", "🗡️Crystal")
			return end--if
		end,
	},
	[104] = {	--  0x0f98e1-0x0f9900 Ogor
		act=|:|do
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		react=|:|do
			if wasTargetedWithAction("Magic")
			then
				pickAttack(8, 254, 254)	-- options: 🔴Bio, nothing, nothing
			return end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
		end,
	},
	[85] = {	--  0x0f9900-0x0f9950 Magic Urn
		act=|:|do
			if 0 ~= targetStatus("all characters") & (1 << 0x027)
			then
				pickAttack(48, 48, 49)	-- options: ⚪Life, ⚪Life, ⚪Life 2
				setTargets(self)
				pickAttack(194, 254, 254)	-- options: Escape, nothing, nothing
			return end--if
			if 0 ~= targetStatus("all characters") & (1 << 0x026)
			then
				useItem("Soft", "Soft")
				setTargets(self)
				pickAttack(194, 254, 254)	-- options: Escape, nothing, nothing
			return end--if
			setTargets("random character")
			useItem("Remedy", "Tincture")
			setTargets(self)
			pickAttack(194, 254, 254)	-- options: Escape, nothing, nothing
			passTurn()
			setTargets("random character")
			useItem("Potion", "Elixir")
			setTargets(self)
			pickAttack(194, 254, 254)	-- options: Escape, nothing, nothing
			passTurn()
			setTargets("random character")
			useItem("Tincture", "Ether")
			setTargets(self)
			pickAttack(194, 254, 254)	-- options: Escape, nothing, nothing
		end,
		react=|:|do
			if wasTargeted()
			then
				setTargets(self)
				pickAttack(194, 254, 254)	-- options: Escape, nothing, nothing
			return end--if
		end,
	},
	[306] = {	--  0x0f9950-0x0f9963 L.10 Magic
		act=|:|do
			pickAttack(0, 1, 2)	-- options: 🔴Fire, 🔴Ice, 🔴Bolt
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(25, 32, 31)	-- options: 🔵Slow, 🔵Stop, 🔵Haste
			return end--if
		end,
	},
	[304] = {	--  0x0f9963-0x0f997b L.20 Magic
		act=|:|do
			pickAttack(16, 17, 12)	-- options: 🔴Demi, 🔴Quartr, 🔴Break
			passTurn()
			pickAttack(16, 17, 18)	-- options: 🔴Demi, 🔴Quartr, 🔴X-Zone
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(26, 30, 28)	-- options: 🔵Rasp, 🔵Muddle, 🔵Safe
			return end--if
		end,
	},
	[293] = {	--  0x0f997b-0x0f998e L.30 Magic
		act=|:|do
			pickAttack(5, 6, 7)	-- options: 🔴Fire 2, 🔴Ice 2, 🔴Bolt 2
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(35, 41, 36)	-- options: 🔵Imp, 🔵Osmose, 🔵Rflect
			return end--if
		end,
	},
	[299] = {	--  0x0f998e-0x0f99a1 L.40 Magic
		act=|:|do
			pickAttack(4, 12, 38)	-- options: 🔴Drain, 🔴Break, 🔵Vanish
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(27, 29, 254)	-- options: 🔵Mute, 🔵Sleep, nothing
			return end--if
		end,
	},
	[307] = {	--  0x0f99a1-0x0f99bb L.50 Magic
		act=|:|do
			pickAttack(3, 8, 13)	-- options: 🔴Poison, 🔴Bio, 🔴Doom
			passTurn()
			setTargets("all enemies")
			pickAttack(51, 44, 44)	-- options: ⚪Remedy, 🔵Dispel, 🔵Dispel
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(33, 25, 39)	-- options: 🔵Bserk, 🔵Slow, 🔵Haste2
			return end--if
		end,
	},
	[313] = {	--  0x0f99bb-0x0f99ce L.60 Magic
		act=|:|do
			pickAttack(21, 22, 14)	-- options: 🔴Quake, 🔴W Wind, 🔴Pearl
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(41, 40, 52)	-- options: 🔵Osmose, 🔵Slow 2, ⚪Regen
			return end--if
		end,
	},
	[323] = {	--  0x0f99ce-0x0f99e1 L.70 Magic
		act=|:|do
			pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(29, 26, 37)	-- options: 🔵Sleep, 🔵Rasp, 🔵Shell
			return end--if
		end,
	},
	[355] = {	--  0x0f99e1-0x0f9a17 L.80 Magic
		act=|:|do
			if 0 ~= targetStatus("all characters") & (1 << 0x0217)
			then
				pickAttack(46, 51, 31)	-- options: ⚪Cure 2, ⚪Remedy, 🔵Haste
			return end--if
			if 0 ~= targetStatus("all enemies") & (1 << 0x0217)
			then
				pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
			return end--if
			pickAttack(8, 8, 3)	-- options: 🔴Bio, 🔴Bio, 🔴Poison
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			and 0 ~= targetStatus("all characters") & (1 << 0x0217)
			then
				pickAttack(47, 45, 53)	-- options: ⚪Cure 3, ⚪Cure, ⚪Life 3
			return end--if
			if wasTargeted()
			and 0 ~= targetStatus("all enemies") & (1 << 0x0217)
			then
				pickAttack(32, 44, 14)	-- options: 🔵Stop, 🔵Dispel, 🔴Pearl
			return end--if
		end,
	},
	[356] = {	--  0x0f9a17-0x0f9a44 L.90 Magic
		act=|:|do
			pickAttack(19, 23, 15)	-- options: 🔴Meteor, 🔴Merton, 🔴Flare
			passTurn()
			pickAttack(19, 23, 15)	-- options: 🔴Meteor, 🔴Merton, 🔴Flare
			passTurn()
			pickAttack(19, 23, 15)	-- options: 🔴Meteor, 🔴Merton, 🔴Flare
			passTurn()
			setTargets("nothing")
			doAttack(44)	-- 🔵Dispel
			pickAttack(15, 15, 254)	-- options: 🔴Flare, 🔴Flare, nothing
			pickAttack(15, 15, 254)	-- options: 🔴Flare, 🔴Flare, nothing
			pickAttack(15, 15, 254)	-- options: 🔴Flare, 🔴Flare, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(32, 11, 53)	-- options: 🔵Stop, 🔴Bolt 3, ⚪Life 3
			return end--if
		end,
	},
	[358] = {	--  0x0f9a44-0x0f9a87 MagiMaster
		act=|:|do
			if 0 ~= targetStatus("all enemies") & (1 << 0x0217)
			then
				pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
			return end--if
			pickAttack(5, 6, 7)	-- options: 🔴Fire 2, 🔴Ice 2, 🔴Bolt 2
			passTurn()
			pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
			passTurn()
			pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
			pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
			passTurn()
			pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
			pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
			passTurn()
			pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
			passTurn()
			pickAttack(13, 27, 8)	-- options: 🔴Doom, 🔵Mute, 🔴Bio
			pickAttack(13, 27, 8)	-- options: 🔴Doom, 🔵Mute, 🔴Bio
		end,
		react=|:|do
			if isDead(self)
			then
				setTargets("nothing")
				doAttack(20)	-- 🔴Ultima
			return end--if
			if wasTargeted()
			then
				setTargets(self)
				doAttack(193)	-- WallChange
			return end--if
		end,
	},
	[253] = {	--  0x0f9a87-0x0f9a8d IronHitman
		act=|:|do
			pickAttack(239, 155, 238)	-- options: Special, Dischord, Battle
		end,
	},
	[237] = {	--  0x0f9a8d-0x0f9aa0 Junk
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				doAttack(162)	-- Exploder
			return end--if
			pickAttack(157, 162, 254)	-- options: Pep Up, Exploder, nothing
			passTurn()
			setTargets(self)
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
	},
	[234] = {	--  0x0f9aa0-0x0f9ab0 Fortis
		act=|:|do
			pickAttack(115, 179, 221)	-- options: Snowball, Fire Ball, Missile
		end,
		react=|:|do
			if wasHitByElement(4)
			and wasTargeted()
			then
				doAttack(239)	-- Special
				doAttack(238)	-- Battle
			return end--if
		end,
	},
	[217] = {	--  0x0f9ab0-0x0f9ac3 Dueller
		act=|:|do
			pickAttack(148, 149, 239)	-- options: L.5 Doom, L.4 Flare, Special
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(215, 254, 254)	-- options: Shrapnel, nothing, nothing
			return end--if
		end,
	},
	[246] = {	--  0x0f9ac3-0x0f9ada Innoc
		act=|:|do
			doAttack(239)	-- Special
			passTurn()
			pickAttack(207, 112, 254)	-- options: Cold Dust, Plasma, nothing
			passTurn()
			pickAttack(207, 112, 254)	-- options: Cold Dust, Plasma, nothing
			passTurn()
			pickAttack(207, 112, 254)	-- options: Cold Dust, Plasma, nothing
			passTurn()
			pickAttack(207, 112, 152)	-- options: Cold Dust, Plasma, L? Pearl
		end,
	},
	[252] = {	--  0x0f9ada-0x0f9b0a Sky Base
		act=|:|do
			doAttack(148)	-- L.5 Doom
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(13, 254, 254)	-- options: 🔴Doom, nothing, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
			return end--if
			if wasTargeted()
			then
				pickAttack(177, 254, 254)	-- options: Blaster, nothing, nothing
				pickAttack(177, 254, 254)	-- options: Blaster, nothing, nothing
				pickAttack(177, 254, 254)	-- options: Blaster, nothing, nothing
				pickAttack(177, 254, 254)	-- options: Blaster, nothing, nothing
			return end--if
		end,
	},
	[274] = {	--  0x0f9b0a-0x0f9c2c Guardian
		act=|:|do
			if battleFlagGet(289)
			then
				dialog("Included battle program![PAUSE]")	-- 130
				dialog("Ran Ultros's battle program![PAUSE]")	-- 126
				pickAttack(238, 208, 208)	-- options: Battle, Tentacle, Tentacle
				passTurn()
				pickAttack(238, 176, 239)	-- options: Battle, Entwine, Special
				passTurn()
				pickAttack(238, 159, 239)	-- options: Battle, Stone, Special
				passTurn()
				doAttack(176)	-- Entwine
				battleFlagSet(289, false)
				battleFlagSet(0, false)
			return end--if
			if battleFlagGet(290)
			then
				dialog("Included battle program![PAUSE]")	-- 130
				dialog("Ran battle program![PAUSE]")	-- 127
				pickAttack(238, 227, 227)	-- options: Battle, Shock Wave, Shock Wave
				passTurn()
				pickAttack(238, 227, 227)	-- options: Battle, Shock Wave, Shock Wave
				passTurn()
				throwItem("🔪MithrilKnife", "🔱Ashura")
				useItem("Tonic", "Potion")
				useItem("Tonic", "Potion")
				useItem("Tonic", "Potion")
				setTargets(self)
				doAttack(191)	-- TekBarrier
				battleFlagSet(290, false)
				battleFlagSet(0, false)
			return end--if
			if battleFlagGet(291)
			then
				dialog("Included battle program![PAUSE]")	-- 130
				dialog("Ran Air Force's battle program![PAUSE]")	-- 128
				pickAttack(181, 182, 182)	-- options: Tek Laser, Diffuser, Diffuser
				passTurn()
				pickAttack(181, 182, 182)	-- options: Tek Laser, Diffuser, Diffuser
				passTurn()
				pickAttack(181, 205, 205)	-- options: Tek Laser, Launcher, Launcher
				passTurn()
				dialog("Wave Cannon! Count down!![PAUSE]\nCount 3![PAUSE]")	-- 103
				dialog("Count 2![PAUSE]")	-- 60
				dialog("Count 1![PAUSE]")	-- 69
				doAttack(183)	-- WaveCannon
				battleFlagSet(291, false)
				battleFlagSet(0, false)
			return end--if
			if battleFlagGet(292)
			then
				dialog("Included battle program![PAUSE]")	-- 130
				dialog("Ran Atma's battle program![PAUSE]")	-- 129
				pickAttack(15, 223, 223)	-- options: 🔴Flare, Meteo, Meteo
				passTurn()
				pickAttack(238, 15, 15)	-- options: Battle, 🔴Flare, 🔴Flare
				passTurn()
				pickAttack(238, 223, 238)	-- options: Battle, Meteo, Battle
				passTurn()
				dialog("Vast energy focused[PAUSE]")	-- 101
				anim(12, 1, 0)
				anim(12, 1, 0)
				anim(12, 1, 0)
				setTargets("nothing")
				doAttack(198)	-- Flare Star
				battleFlagSet(292, false)
				battleFlagSet(0, false)
			return end--if
			if battleFlagGet(0)
			and battleVarGet(3) > 3
			then
				battleVarSet(3, 0)
				battleVarSet(36, 0)
				battleFlagSet(292, true)
			return end--if
			if battleFlagGet(0)
			and battleVarGet(3) > 2
			then
				battleVarInc(3, 1)
				battleVarSet(36, 0)
				battleFlagSet(291, true)
			return end--if
			if battleFlagGet(0)
			and battleVarGet(3) > 1
			then
				battleVarInc(3, 1)
				battleVarSet(36, 0)
				battleFlagSet(290, true)
			return end--if
			if battleFlagGet(0)
			and battleVarGet(3) > 0
			then
				battleVarInc(3, 1)
				battleVarSet(36, 0)
				battleFlagSet(289, true)
			return end--if
			dialog("Ran basic program![PAUSE]")	-- 104
			pickAttack(238, 181, 221)	-- options: Battle, Tek Laser, Missile
			passTurn()
			pickAttack(180, 221, 181)	-- options: Atomic Ray, Missile, Tek Laser
			battleFlagSet(0, true)
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
		end,
	},
	[261] = {	--  0x0f9c2c-0x0f9c48 Prometheus
		act=|:|do
			pickAttack(239, 215, 254)	-- options: Special, Shrapnel, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(204, 254, 254)	-- options: S. Cross, nothing, nothing
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(197, 254, 254)	-- options: N. Cross, nothing, nothing
			return end--if
		end,
	},
	[161] = {	--  0x0f9c48-0x0f9c64 Scullion
		act=|:|do
			doAttack(239)	-- Special
			passTurn()
			pickAttack(183, 212, 205)	-- options: WaveCannon, Grav Bomb, Launcher
			passTurn()
			pickAttack(212, 212, 180)	-- options: Grav Bomb, Grav Bomb, Atomic Ray
			passTurn()
			pickAttack(239, 205, 183)	-- options: Special, Launcher, WaveCannon
			passTurn()
			pickAttack(239, 183, 205)	-- options: Special, WaveCannon, Launcher
		end,
		react=|:|do
			if isDead(self)
			then
				doAttack(180)	-- Atomic Ray
			return end--if
		end,
	},
	[251] = {	--  0x0f9c64-0x0f9c81 Veteran
		act=|:|do
			pickAttack(238, 139, 139)	-- options: Battle, Condemned, Condemned
			passTurn()
			pickAttack(238, 139, 238)	-- options: Battle, Condemned, Battle
			passTurn()
			pickAttack(238, 226, 226)	-- options: Battle, Dread, Dread
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(254, 254, 140)	-- options: nothing, nothing, Roulette
			return end--if
		end,
	},
	[249] = {	--  0x0f9c81-0x0f9cb0 Didalos
		act=|:|do
			if not battleFlagGet(288)
			and 0 ~= targetStatus("all characters") & (1 << 0x0217)
			then
				doAttack(151)	-- Reflect???
				battleFlagSet(288, true)
			return end--if
			pickAttack(238, 148, 8)	-- options: Battle, L.5 Doom, 🔴Bio
			passTurn()
			pickAttack(16, 16, 165)	-- options: 🔴Demi, 🔴Demi, Virite
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			battleFlagSet(288, false)
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(236, 254, 254)	-- options: Fire Wall, nothing, nothing
			return end--if
		end,
	},
	[86] = {	--  0x0f9cb0-0x0f9cbf Mover
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(145, 144, 144)	-- options: Big Guard, Blow Fish, Blow Fish
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
	},
	[7] = {	--  0x0f9cbf-0x0f9ce9 Retainer
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(101, 238, 254)	-- options: Wind Slash, Battle, nothing
			pickAttack(101, 238, 254)	-- options: Wind Slash, Battle, nothing
		end,
		react=|:|do
			if isDead(self)
			then
				doAttack(239)	-- Special
			return end--if
		end,
	},
	[13] = {	--  0x0f9ce9-0x0f9d0d Dark Force
		act=|:|do
			pickAttack(139, 140, 142)	-- options: Condemned, Roulette, Aqua Rake
			passTurn()
			pickAttack(146, 147, 148)	-- options: Revenge, Pearl Wind, L.5 Doom
			passTurn()
			pickAttack(149, 150, 151)	-- options: L.4 Flare, L.3 Muddle, Reflect???
			passTurn()
			pickAttack(152, 153, 205)	-- options: L? Pearl, Step Mine, Launcher
			passTurn()
			pickAttack(155, 156, 163)	-- options: Dischord, Sour Mouth, Imp Song
			passTurn()
			pickAttack(143, 144, 162)	-- options: Aero, Blow Fish, Exploder
			passTurn()
			pickAttack(158, 159, 160)	-- options: Rippler, Stone, Quasar
		end,
	},
	[22] = {	--  0x0f9d0d-0x0f9d27 Steroidite
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(185, 186, 207)	-- options: Giga Volt, Blizzard, Cold Dust
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(185, 186, 207)	-- options: Giga Volt, Blizzard, Cold Dust
			passTurn()
			pickAttack(197, 254, 254)	-- options: N. Cross, nothing, nothing
		end,
	},
	[189] = {	--  0x0f9d27-0x0f9d5e Outsider
		act=|:|do
			throwItem("🔪Imperial", "🔱Ashura")
			passTurn()
			throwItem("🔪Kodachi", "🔱Kotetsu")
			passTurn()
			throwItem("🔪Blossom", "🔱Forged")
			passTurn()
			throwItem("🔪Hardened", "🔱Tempest")
			passTurn()
			throwItem("🔪Striker", "🔱Murasame")
			passTurn()
			setTargets(self)
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				throwItem("𖣘Shuriken", "𖣘Shuriken")
			return end--if
			if wasTargeted()
			then
				throwItem("𖣘Ninja Star", "𖣘Tack Star")
			return end--if
		end,
	},
	[193] = {	--  0x0f9d5e-0x0f9d82 Hemophyte
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				pickAttack(227, 227, 254)	-- options: Shock Wave, Shock Wave, nothing
				pickAttack(227, 227, 254)	-- options: Shock Wave, Shock Wave, nothing
				pickAttack(227, 227, 254)	-- options: Shock Wave, Shock Wave, nothing
			return end--if
			pickAttack(238, 238, 166)	-- options: Battle, Battle, ChokeSmoke
		end,
		react=|:|do
			if wasTargeted()
			and isDead(self)
			then
			return end--if
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
		end,
	},
	[106] = {	--  0x0f9d82-0x0f9dc5 Madam
		act=|:|do
			if 0 ~= targetStatus("all enemies") & (1 << 0x0217)
			then
				doAttack(47)	-- ⚪Cure 3
			return end--if
			pickAttack(14, 15, 35)	-- options: 🔴Pearl, 🔴Flare, 🔵Imp
			passTurn()
			pickAttack(46, 53, 28)	-- options: ⚪Cure 2, ⚪Life 3, 🔵Safe
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			passTurn()
			pickAttack(46, 53, 28)	-- options: ⚪Cure 2, ⚪Life 3, 🔵Safe
			pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
			passTurn()
			pickAttack(51, 46, 37)	-- options: ⚪Remedy, ⚪Cure 2, 🔵Shell
			pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
			passTurn()
			pickAttack(52, 51, 31)	-- options: ⚪Regen, ⚪Remedy, 🔵Haste
			pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				setTargets("nothing")
				pickAttack(46, 254, 254)	-- options: ⚪Cure 2, nothing, nothing
				pickAttack(19, 254, 254)	-- options: 🔴Meteor, nothing, nothing
			return end--if
		end,
	},
	[128] = {	--  0x0f9dc5-0x0f9dcd Vectaur
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 179, 239)	-- options: Battle, Fire Ball, Special
		end,
	},
	[183] = {	--  0x0f9dcd-0x0f9de6 Evil Oscar
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				doAttack(156)	-- Sour Mouth
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[155] = {	--  0x0f9de6-0x0f9df6 Land Worm
		act=|:|do
			pickAttack(188, 188, 232)	-- options: Magnitude8, Magnitude8, Lode Stone
			passTurn()
			pickAttack(188, 188, 232)	-- options: Magnitude8, Magnitude8, Lode Stone
			passTurn()
			pickAttack(188, 239, 232)	-- options: Magnitude8, Special, Lode Stone
		end,
	},
	[228] = {	--  0x0f9df6-0x0f9e18 Vectagoyle
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(185, 186, 228)	-- options: Giga Volt, Blizzard, Blaze
			passTurn()
			pickAttack(142, 186, 238)	-- options: Aqua Rake, Blizzard, Battle
			passTurn()
			pickAttack(142, 185, 228)	-- options: Aqua Rake, Giga Volt, Blaze
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			return end--if
		end,
	},
	[132] = {	--  0x0f9e18-0x0f9e36 Brontaur
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(235, 235, 254)	-- options: Lifeshaver, Lifeshaver, nothing
			pickAttack(235, 235, 254)	-- options: Lifeshaver, Lifeshaver, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(180, 235, 239)	-- options: Atomic Ray, Lifeshaver, Special
			passTurn()
			pickAttack(180, 235, 239)	-- options: Atomic Ray, Lifeshaver, Special
		end,
	},
	[224] = {	--  0x0f9e36-0x0f9e4b GtBehemoth
		act=|:|do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 19)	-- options: Battle, Battle, 🔴Meteor
		end,
		react=|:|do
			if wasTargeted()
			then
				setTargets("nothing")
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[37] = {	--  0x0f9e4b-0x0f9e7a Doom Drgn
		act=|:|do
			pickAttack(204, 238, 238)	-- options: S. Cross, Battle, Battle
			passTurn()
			pickAttack(204, 238, 238)	-- options: S. Cross, Battle, Battle
			passTurn()
			pickAttack(204, 238, 238)	-- options: S. Cross, Battle, Battle
			passTurn()
			pickAttack(204, 238, 238)	-- options: S. Cross, Battle, Battle
			passTurn()
			pickAttack(197, 198, 238)	-- options: N. Cross, Flare Star, Battle
			setTargets(self)
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
		end,
		react=|:|do
			if isDead(self)
			then
			return end--if
			if wasTargeted()
			then
				setTargets("all characters")
				pickAttack(192, 254, 254)	-- options: Fallen One, nothing, nothing
			return end--if
		end,
	},
	[187] = {	--  0x0f9e7a-0x0f9ea8 Allo Ver
		act=|:|do
			if monsterTimer(self) > 120
			then
				setTargets("all characters")
				doAttack(180)	-- Atomic Ray
				setTargets("all characters")
				doAttack(180)	-- Atomic Ray
				setTargets("all characters")
				doAttack(180)	-- Atomic Ray
				setTargets("all characters")
				doAttack(180)	-- Atomic Ray
				setTargets("all characters")
				doAttack(180)	-- Atomic Ray
				setTargets("all characters")
				doAttack(180)	-- Atomic Ray
				setTargets("all characters")
				doAttack(180)	-- Atomic Ray
				setTargets("all characters")
				doAttack(180)	-- Atomic Ray
				resetMonsterTimer(self)
			return end--if
			pickAttack(13, 139, 254)	-- options: 🔴Doom, Condemned, nothing
		end,
		react=|:|do
			if wasTargeted()
			then
				pickAttack(254, 254, 13)	-- options: nothing, nothing, 🔴Doom
			return end--if
		end,
	},
	[127] = {	--  0x0f9ea8-0x0f9f11 SrBehemoth
		act=|:|do
			if 0 ~= targetStatus(characterFormationSlot[0]) & (1 << 0x02f)
			and 0 == targetStatus(characterFormationSlot[0]) & (1 << 0x07)
			then
				dialog("4 attacks!!")	-- 138
				setTargets(characterFormationSlot[0])
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[1]) & (1 << 0x02f)
			and 0 == targetStatus(characterFormationSlot[1]) & (1 << 0x07)
			then
				dialog("4 attacks!!")	-- 138
				setTargets(characterFormationSlot[1])
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[2]) & (1 << 0x02f)
			and 0 == targetStatus(characterFormationSlot[2]) & (1 << 0x07)
			then
				dialog("4 attacks!!")	-- 138
				setTargets(characterFormationSlot[2])
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[3]) & (1 << 0x02f)
			and 0 == targetStatus(characterFormationSlot[3]) & (1 << 0x07)
			then
				dialog("4 attacks!!")	-- 138
				setTargets(characterFormationSlot[3])
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
			return end--if
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
			passTurn()
			pickAttack(238, 13, 238)	-- options: Battle, 🔴Doom, Battle
			passTurn()
			pickAttack(254, 223, 239)	-- options: nothing, Meteo, Special
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=11, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
		end,
	},
	[255] = {	--  0x0f9f11-0x0f9fef Pugs
		act=|:|do
			if battlePlaceAvailable(3)
			and battleVarGet(36) > 8
			then
				doAttack(239)	-- Special
				battleVarSet(36, 0)
				setVis{visible=false, dontEndBattle=true, anim=10, targets={enemyFormationSlot[2]}}
				anim(7, 4, 0)
				setVis{visible=true, anim=10, targets={enemyFormationSlot[2]}}
			return end--if
			if battlePlaceAvailable(3)
			then
				anim(4, 4, 0)
				doAttack(238)	-- Battle
				battleVarInc(36, 1)
			return end--if
			if battlePlaceAvailable(7)
			and battleVarGet(36) > 8
			then
				doAttack(239)	-- Special
				battleVarSet(36, 0)
				setVis{visible=false, dontEndBattle=true, anim=10, targets={enemyFormationSlot[3]}}
				anim(7, 8, 0)
				setVis{visible=true, anim=10, targets={enemyFormationSlot[3]}}
			return end--if
			if battlePlaceAvailable(7)
			then
				anim(4, 8, 0)
				doAttack(238)	-- Battle
				battleVarInc(36, 1)
			return end--if
			if battlePlaceAvailable(15)
			and battleVarGet(36) > 8
			then
				doAttack(239)	-- Special
				battleVarSet(36, 0)
				setVis{visible=false, dontEndBattle=true, anim=10, targets={enemyFormationSlot[4]}}
				anim(7, 16, 0)
				setVis{visible=true, anim=10, targets={enemyFormationSlot[4]}}
			return end--if
			if battlePlaceAvailable(15)
			then
				anim(4, 16, 0)
				doAttack(238)	-- Battle
				battleVarInc(36, 1)
			return end--if
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=11, targets={self}}
			return end--if
			if battlePlaceAvailable(3)
			and wasTargetedWithAction("Fight")
			then
				battleVarInc(0, 1)
			return end--if
			if battleVarGet(36) > 2
			and battleVarGet(0) > 3
			then
				battleVarSet(0, 0)
				anim(3, 4, 0)
				battleVarDec(36, 1)
			return end--if
			if battlePlaceAvailable(7)
			and wasTargetedWithAction("Fight")
			then
				battleVarInc(1, 1)
			return end--if
			if battleVarGet(36) > 2
			and battleVarGet(1) > 3
			then
				battleVarSet(1, 0)
				anim(3, 8, 0)
				battleVarDec(36, 1)
			return end--if
			if battlePlaceAvailable(15)
			and wasTargetedWithAction("Fight")
			then
				battleVarInc(2, 1)
			return end--if
			if battleVarGet(36) > 2
			and battleVarGet(2) > 3
			then
				battleVarSet(2, 0)
				anim(3, 16, 0)
				battleVarDec(36, 1)
			return end--if
			if wasTargetedWithAction("Magic")
			then
				setTargets("attacker")
				doAttack(14)	-- 🔴Pearl
			return end--if
		end,
	},
	[256] = {	--  0x0f9fef-0x0fa032 Whelk
		act=|:|do
			if not battleFlagGet(24)
			then
				battleFlagSet(24, not battleFlagGet(24))
				doBattleEvent(5)
			return end--if
			if monsterTimer(self) > 20
			and isDead(enemyFormationSlot[1])
			then
				dialog("Gruuu……[PAUSE]")	-- 5
				setVis{visible=true, anim=9, targets={enemyFormationSlot[1]}}
				resetMonsterTimer(self)
			return end--if
			if monsterTimer(self) > 20
			and isAlive(enemyFormationSlot[1])
			then
				dialog("Gruuu……[PAUSE]")	-- 5
				setVis{visible=false, allowTargeting=false, anim=8, targets={enemyFormationSlot[1]}}
				resetMonsterTimer(self)
			return end--if
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				setTargets("nothing")
				doAttack(184)	-- Mega Volt
			return end--if
		end,
	},
	[257] = {	--  0x0fa032-0x0fa05f Presenter
		act=|:|do
			if battleFlagGet(0)
			then
				pickAttack(254, 188, 188)	-- options: nothing, Magnitude8, Magnitude8
			return end--if
			pickAttack(254, 238, 238)	-- options: nothing, Battle, Battle
			passTurn()
			pickAttack(254, 184, 144)	-- options: nothing, Mega Volt, Blow Fish
		end,
		react=|:|do
			if not battleFlagGet(24)
			and isDead(self)
			then
				battleFlagSet(24, true)
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 185)	-- options: nothing, nothing, Giga Volt
			return end--if
		end,
	},
	[259] = {	--  0x0fa05f-0x0fa0e0 Vargas
		act=|:|do
			if battleFlagGet(0)
			and not battleFlagGet(4)
			and 0 == targetStatus(getObj(5)) & (1 << 0x08)
			then
				doAttack(239)	-- Special
				dialog("Phew…[PAUSE]\nI tire of this![PAUSE]")	-- 18
				battleFlagSet(4, true)
			return end--if
			if battleFlagGet(4)
			and not battleFlagGet(2)
			and 0 ~= targetStatus(getObj(5)) & (1 << 0x028)
			then
				battleFlagSet(2, true)
				dialog("Come on, [SLEEP 5]![PAUSE]\nThere's no going back![PAUSE][END]")	-- 67
			return end--if
			if monsterTimer(self) > 100
			then
				resetMonsterTimer(self)
				dialog("Come on.[PAUSE] What's the matter?[PAUSE]")	-- 10
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
			return end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(230, 230, 230)	-- options: Gale Cut, Gale Cut, Gale Cut
			passTurn()
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargetedWithSpell(93)
			then
				doBattleEvent(9)
				setVis{visible=false, allowTargeting=false, anim=11, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			and self.hp < 10880
			and not battleFlagGet(0)
			then
				battleFlagSet(0, true)
				dialog("Enough!![PAUSE]\nOff with ya now![PAUSE]")	-- 66
				doBattleEvent(7)
			return end--if
			if wasTargeted()
			and battleFlagGet(0)
			and not battleFlagGet(1)
			and self.hp < 10368
			then
				doBattleEvent(8)
				battleFlagSet(1, true)
			return end--if
		end,
	},
	[260] = {	--  0x0fa0e0-0x0fa119 TunnelArmr
		act=|:|do
			if not battleFlagGet(0)
			then
				doBattleEvent(16)
				battleFlagSet(0, not battleFlagGet(0))
			return end--if
			if self.hp < 384
			then
				setTargets("nothing")
				pickAttack(238, 0, 238)	-- options: Battle, 🔴Fire, Battle
				passTurn()
				setTargets("nothing")
				pickAttack(181, 239, 2)	-- options: Tek Laser, Special, 🔴Bolt
			return end--if
			pickAttack(238, 2, 0)	-- options: Battle, 🔴Bolt, 🔴Fire
			passTurn()
			pickAttack(3, 239, 0)	-- options: 🔴Poison, Special, 🔴Fire
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
		end,
	},
	[262] = {	--  0x0fa119-0x0fa15d GhostTrain
		act=|:|do
			if not battleFlagGet(0)
			then
				battleFlagSet(0, not battleFlagGet(0))
				pickAttack(238, 239, 211)	-- options: Battle, Special, Evil Toot
			return end--if
			if battleVarGet(3) > 2
			and numPartyAlive() >= 2
			then
				battleVarSet(3, 0)
				doAttack(211)	-- Evil Toot
			return end--if
			if monsterTimer(self) > 30
			then
				resetMonsterTimer(self)
				pickAttack(169, 169, 233)	-- options: Acid Rain, Acid Rain, Scar Beam
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			battleVarInc(3, 1)
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 239)	-- options: nothing, nothing, Special
			return end--if
		end,
	},
	[263] = {	--  0x0fa15d-0x0fa1f2 Dadaluma
		act=|:|do
			if 0 == targetStatus(self) & (1 << 0x0b)
			and monsterTimer(self) > 60
			then
				resetMonsterTimer(self)
			return end--if
			if isDead(enemyFormationSlot[1], enemyFormationSlot[2])
			then
				playSound(64, 184)
				setVis{visible=true, restoreHP=true, anim=3, targets={enemyFormationSlot[1], enemyFormationSlot[2]}}
			return end--if
			if not battleFlagGet(0)
			and self.hp < 1920
			then
				setTargets(self)
				useItem("Potion", "Tonic")
				useItem("Potion", "Tonic")
				useItem("Potion", "Tonic")
				doAttack(28)	-- 🔵Safe
				battleFlagSet(0, true)
			return end--if
			if battleVarGet(3) > 4
			then
				setTargets("random character")
				throwItem("🔪Dirk", "🔪MithrilKnife")
				setTargets("random character")
				throwItem("🔪Dirk", "🔪MithrilKnife")
				battleVarSet(3, 0)
			return end--if
			if battleVarGet(2) > 2
			and 0 == targetStatus(self) & (1 << 0x12)
			then
				setTargets("all characters")
				throwItem("🔪Dirk", "🔪MithrilKnife")
				passTurn()
				setTargets("random character")
				cmd(22, 22, 22)
				battleVarSet(2, 0)
			return end--if
			setTargets("nothing")
			pickAttack(238, 238, 227)	-- options: Battle, Battle, Shock Wave
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargetedWithAction("Fight")
			then
				battleVarInc(3, 1)
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
			if wasTargetedWithAction("Magic")
			then
				battleVarInc(2, 1)
				setTargets("random character")
			return end--if
			if wasTargetedWithAction("Steal")
			then
				cmd(5, 5, 5)
			return end--if
		end,
	},
	[264] = {	--  0x0fa1f2-0x0fa261 Shiva
		act=|:|do
			if battleVarGet(3) > 5
			then
				battleVarSet(3, 0)
				setVis{visible=false, dontEndBattle=true, anim=10, targets={enemyFormationSlot[1]}}
				setVis{visible=true, anim=10, targets={enemyFormationSlot[0]}}
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[1]}}
			return end--if
			if battleVarGet(36) > 3
			then
				battleVarSet(36, 0)
				setVis{visible=false, dontEndBattle=true, anim=10, targets={enemyFormationSlot[1]}}
				setVis{visible=true, anim=10, targets={enemyFormationSlot[3]}}
				setTargets("random character")
				doAttack(36)	-- 🔵Rflect
				setVis{visible=false, dontEndBattle=true, anim=10, targets={enemyFormationSlot[3]}}
				setVis{visible=true, anim=10, targets={enemyFormationSlot[1]}}
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[3]}}
			return end--if
			setTargets("nothing")
			pickAttack(1, 1, 6)	-- options: 🔴Ice, 🔴Ice, 🔴Ice 2
			passTurn()
			pickAttack(1, 6, 186)	-- options: 🔴Ice, 🔴Ice 2, Blizzard
		end,
		react=|:|do
			if isDead(self)
			then
				dialog("Who're you…?[PAUSE]")	-- 27
				setVis{visible=true, restoreHP=true, anim=0, targets={enemyFormationSlot[0], enemyFormationSlot[1]}}
				dialog("I sensed a kindred spirit…[PAUSE]")	-- 28
				dialog("You have Ramuh's power…?[PAUSE]\nWait![PAUSE]\nWe're…[PAUSE]\nEspers…[PAUSE]")	-- 29
				endBattle()
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(254, 254, 1)	-- options: nothing, nothing, 🔴Ice
				battleVarInc(36, 1)
				battleVarInc(3, 1)
			return end--if
			if wasTargeted()
			then
				battleVarInc(3, 1)
				pickAttack(254, 254, 1)	-- options: nothing, nothing, 🔴Ice
			return end--if
		end,
	},
	[265] = {	--  0x0fa261-0x0fa2d1 Ifrit
		act=|:|do
			if battleVarGet(3) > 5
			then
				battleVarSet(3, 0)
				setVis{visible=false, dontEndBattle=true, anim=10, targets={enemyFormationSlot[0]}}
				setVis{visible=true, anim=10, targets={enemyFormationSlot[1]}}
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[0]}}
			return end--if
			if battleVarGet(36) > 3
			then
				battleVarSet(36, 0)
				setVis{visible=false, dontEndBattle=true, anim=10, targets={enemyFormationSlot[0]}}
				setVis{visible=true, anim=10, targets={enemyFormationSlot[2]}}
				setTargets("random character")
				doAttack(9)	-- 🔴Fire 3
				setVis{visible=false, dontEndBattle=true, anim=10, targets={enemyFormationSlot[2]}}
				setVis{visible=true, anim=10, targets={enemyFormationSlot[0]}}
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[2]}}
			return end--if
			pickAttack(238, 0, 0)	-- options: Battle, 🔴Fire, 🔴Fire
			passTurn()
			pickAttack(238, 228, 5)	-- options: Battle, Blaze, 🔴Fire 2
			battleVarInc(2, 1)
		end,
		react=|:|do
			if isDead(self)
			then
				dialog("I sensed a kindred spirit…[PAUSE]")	-- 28
				setVis{visible=true, restoreHP=true, anim=0, targets={enemyFormationSlot[0], enemyFormationSlot[1]}}
				dialog("Who're you…?[PAUSE]")	-- 27
				dialog("You have Ramuh's power…?[PAUSE]\nWait![PAUSE]\nWe're…[PAUSE]\nEspers…[PAUSE]")	-- 29
				endBattle()
			return end--if
			if wasTargetedWithAction("Magic")
			then
				battleVarInc(36, 1)
				battleVarInc(3, 1)
				pickAttack(254, 254, 0)	-- options: nothing, nothing, 🔴Fire
			return end--if
			if wasTargeted()
			then
				battleVarInc(3, 1)
				pickAttack(254, 254, 0)	-- options: nothing, nothing, 🔴Fire
			return end--if
		end,
	},
	[266] = {	--  0x0fa2d1-0x0fa3d3 Number 024
		act=|:|do
			if monsterTimer(self) > 60
			then
				resetMonsterTimer(self)
				doAttack(193)	-- WallChange
				battleVarInc(3, 1)
			return end--if
			if battleVarGet(3) > 3
			then
				dialog("System error![PAUSE]")	-- 0
				setTargets(self)
				pickAttack(102, 124, 24)	-- options: Sun Bath, Ice Rabbit, 🔵Scan
				passTurn()
				setTargets(self)
				pickAttack(102, 124, 24)	-- options: Sun Bath, Ice Rabbit, 🔵Scan
				passTurn()
				setTargets(self)
				pickAttack(102, 124, 24)	-- options: Sun Bath, Ice Rabbit, 🔵Scan
				battleVarSet(3, 0)
			return end--if
			if wasHitWithElement(54, 1)
			then
				setTargets("nothing")
				pickAttack(1, 1, 6)	-- options: 🔴Ice, 🔴Ice, 🔴Ice 2
			return end--if
			if wasHitWithElement(54, 2)
			then
				setTargets("nothing")
				pickAttack(0, 5, 179)	-- options: 🔴Fire, 🔴Fire 2, Fire Ball
			return end--if
			if wasHitWithElement(54, 4)
			then
				setTargets("nothing")
				pickAttack(142, 169, 169)	-- options: Aqua Rake, Acid Rain, Acid Rain
			return end--if
			if wasHitWithElement(54, 8)
			then
				setTargets("nothing")
				pickAttack(45, 45, 46)	-- options: ⚪Cure, ⚪Cure, ⚪Cure 2
			return end--if
			if wasHitWithElement(54, 16)
			then
				setTargets("nothing")
				pickAttack(188, 188, 114)	-- options: Magnitude8, Magnitude8, Cave In
			return end--if
			if wasHitWithElement(54, 32)
			then
				setTargets("nothing")
				pickAttack(238, 238, 201)	-- options: Battle, Battle, R.Polarity
			return end--if
			if wasHitWithElement(54, 64)
			then
				setTargets("nothing")
				pickAttack(110, 230, 230)	-- options: Sonic Boom, Gale Cut, Gale Cut
			return end--if
			if wasHitWithElement(54, 128)
			then
				setTargets("nothing")
				pickAttack(2, 2, 7)	-- options: 🔴Bolt, 🔴Bolt, 🔴Bolt 2
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasHitByElement(1)
			and wasHitWithElement(54, 1)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			return end--if
			if wasHitByElement(2)
			and wasHitWithElement(54, 2)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			return end--if
			if wasHitByElement(4)
			and wasHitWithElement(54, 4)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			return end--if
			if wasHitByElement(8)
			and wasHitWithElement(54, 8)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			return end--if
			if wasHitByElement(16)
			and wasHitWithElement(54, 16)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			return end--if
			if wasHitByElement(32)
			and wasHitWithElement(54, 32)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			return end--if
			if wasHitByElement(64)
			and wasHitWithElement(54, 64)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			return end--if
			if wasHitByElement(128)
			and wasHitWithElement(54, 128)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			return end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
		end,
	},
	[267] = {	--  0x0fa3d3-0x0fa411 Number 128
		act=|:|do
			if not battleFlagGet(288)
			and numEnemiesAlive() <= 1
			and 0 == targetStatus(self) & (1 << 0x13)
			then
				setTargets(self)
				doAttack(31)	-- 🔵Haste
				battleFlagSet(288, true)
			return end--if
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 230, 180)	-- options: Battle, Gale Cut, Atomic Ray
				passTurn()
				pickAttack(177, 180, 227)	-- options: Blaster, Atomic Ray, Shock Wave
			return end--if
			pickAttack(238, 238, 1)	-- options: Battle, Battle, 🔴Ice
			passTurn()
			pickAttack(238, 239, 173)	-- options: Battle, Special, Net
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 239)	-- options: nothing, nothing, Special
			return end--if
		end,
	},
	[268] = {	--  0x0fa411-0x0fa461 Inferno
		act=|:|do
			if battleTimer() < 30
			and isAlive(enemyFormationSlot[0], enemyFormationSlot[1], enemyFormationSlot[3])
			then
				doAttack(175)	-- Delta Hit
				resetBattleTimer()
			return end--if
			if not battleFlagGet(288)
			and numEnemiesAlive() <= 1
			and 0 == targetStatus(self) & (1 << 0x13)
			then
				setTargets(self)
				doAttack(191)	-- TekBarrier
				battleFlagSet(288, true)
			return end--if
			if numEnemiesAlive() <= 2
			then
				pickAttack(11, 11, 19)	-- options: 🔴Bolt 3, 🔴Bolt 3, 🔴Meteor
			return end--if
			pickAttack(7, 180, 180)	-- options: 🔴Bolt 2, Atomic Ray, Atomic Ray
			passTurn()
			pickAttack(185, 185, 180)	-- options: Giga Volt, Giga Volt, Atomic Ray
			passTurn()
			pickAttack(7, 180, 227)	-- options: 🔴Bolt 2, Atomic Ray, Shock Wave
			passTurn()
			pickAttack(7, 180, 227)	-- options: 🔴Bolt 2, Atomic Ray, Shock Wave
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 239)	-- options: nothing, nothing, Special
			return end--if
		end,
	},
	[269] = {	--  0x0fa461-0x0fa4d1 Crane
		act=|:|do
			if battleVarGet(1) > 3
			then
				battleVarSet(1, 0)
				setTargets(enemyFormationSlot[1])
				doAttack(5)	-- 🔴Fire 2
			return end--if
			if not battleFlagGet(288)
			and numEnemiesAlive() <= 1
			then
				setTargets(self)
				doAttack(191)	-- TekBarrier
				battleFlagSet(288, true)
			return end--if
			if battleTimer() < 60
			then
				resetBattleTimer()
				dialog("The crane shook the deck![PAUSE]")	-- 31
				doAttack(188)	-- Magnitude8
			return end--if
			pickAttack(238, 2, 2)	-- options: Battle, 🔴Bolt, 🔴Bolt
			passTurn()
			pickAttack(238, 7, 239)	-- options: Battle, 🔴Bolt 2, Special
		end,
		react=|:|do
			if wasHitByElement(4)
			and battleVarGet(3) > 2
			then
				dialog("Electrified LV 3")	-- 49
				dialog("Unleashed electric energy![PAUSE]")	-- 38
				battleVarSet(3, 0)
				setTargets("all characters")
				doAttack(185)	-- Giga Volt
			return end--if
			if wasHitByElement(4)
			and battleVarGet(3) > 1
			then
				battleVarInc(3, 1)
				dialog("Electrified LV 2")	-- 45
			return end--if
			if wasHitByElement(4)
			and battleVarGet(3) > 0
			then
				battleVarInc(3, 1)
				dialog("Electrified LV 1")	-- 44
			return end--if
			if wasTargeted()
			then
				battleVarInc(1, 1)
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
		end,
	},
	[270] = {	--  0x0fa4d1-0x0fa541 Crane
		act=|:|do
			if battleVarGet(0) > 3
			then
				battleVarSet(0, 0)
				setTargets(enemyFormationSlot[0])
				doAttack(7)	-- 🔴Bolt 2
			return end--if
			if not battleFlagGet(288)
			and numEnemiesAlive() <= 1
			then
				setTargets(self)
				doAttack(191)	-- TekBarrier
				battleFlagSet(288, true)
			return end--if
			if battleTimer() < 60
			then
				resetBattleTimer()
				dialog("The crane shook the deck![PAUSE]")	-- 31
				doAttack(188)	-- Magnitude8
			return end--if
			pickAttack(238, 0, 0)	-- options: Battle, 🔴Fire, 🔴Fire
			passTurn()
			pickAttack(238, 5, 239)	-- options: Battle, 🔴Fire 2, Special
		end,
		react=|:|do
			if wasHitByElement(1)
			and battleVarGet(2) > 2
			then
				dialog("Heat source LV 3")	-- 71
				dialog("Unleashed thermal energy![PAUSE]")	-- 50
				battleVarSet(2, 0)
				setTargets("all characters")
				doAttack(9)	-- 🔴Fire 3
			return end--if
			if wasHitByElement(1)
			and battleVarGet(2) > 1
			then
				battleVarInc(2, 1)
				dialog("Heat source LV 2")	-- 70
			return end--if
			if wasHitByElement(1)
			and battleVarGet(2) > 0
			then
				battleVarInc(2, 1)
				dialog("Heat source LV 1")	-- 51
			return end--if
			if wasTargeted()
			then
				battleVarInc(0, 1)
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
		end,
	},
	[271] = {	--  0x0fa541-0x0fa568 Umaro
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 186)	-- options: Battle, Battle, Blizzard
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasHitByElement(1)
			then
				setTargets("nothing")
				pickAttack(254, 239, 186)	-- options: nothing, Special, Blizzard
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
		end,
	},
	[272] = {	--  0x0fa568-0x0fa607 Umaro
		act=|:|do
			if not battleFlagGet(0)
			and not battleFlagGet(1)
			and self.hp < 10240
			then
				setTargets(self)
				useItem("Green Cherry", "Green Cherry")
				anim(0, 1, 0)
				dialog("Power 100 times up![PAUSE]\nDefense up[PAUSE]\nMag Def up[PAUSE]\nSpeed up[PAUSE]\nRecovery up[PAUSE]")	-- 73
				setStatus(self, 22)
				setStatus(self, 21)
				setStatus(self, 19)
				setStatus(self, 17)
				battleFlagSet(0, true)
			return end--if
			if battleVarGet(36) > 3
			then
				cmd(22, 22, 22)
				battleVarSet(36, 0)
			return end--if
			if numPartyAlive() >= 2
			and monsterTimer(self) > 80
			then
				resetMonsterTimer(self)
				pickAttack(115, 116, 232)	-- options: Snowball, Surge, Lode Stone
			return end--if
			if numPartyAlive() >= 2
			then
				pickAttack(238, 238, 186)	-- options: Battle, Battle, Blizzard
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if not battleFlagGet(0)
			and not battleFlagGet(1)
			and wasTargetedWithItem("Green Cherry")
			then
				anim(0, 1, 0)
				dialog("Power 100 times up![PAUSE]\nDefense up[PAUSE]\nMag Def up[PAUSE]\nSpeed up[PAUSE]\nRecovery up[PAUSE]")	-- 73
				setStatus(self, 22)
				setStatus(self, 21)
				setStatus(self, 19)
				setStatus(self, 17)
				battleFlagSet(1, true)
			return end--if
			if wasTargetedWithAction("Magic")
			then
				battleVarInc(36, 1)
			return end--if
			if wasHitByElement(1)
			then
				pickAttack(254, 239, 186)	-- options: nothing, Special, Blizzard
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 239)	-- options: nothing, nothing, Special
			return end--if
		end,
	},
	[273] = {	--  0x0fa607-0x0fa632 Guardian
		act=|:|do
			if not battleFlagGet(0)
			then
				makeInvisible(54)
				dialog("Won't let you pass!![PAUSE]")	-- 48
				battleFlagSet(0, true)
			return end--if
		end,
		react=|:|do
			if wasTargetedWithAction("Fight")
			and battleVarGet(1) > 2
			then
				battleVarSet(1, 0)
				dialog("No use![PAUSE]")	-- 47
			return end--if
			if wasTargetedWithAction("Fight")
			then
				battleVarInc(1, 1)
				dialog("No use![PAUSE]")	-- 46
				doAttack(238)	-- Battle
			return end--if
		end,
	},
	[275] = {	--  0x0fa632-0x0fa6bf Air Force
		act=|:|do
			if battleFlagGet(0)
			and battleVarGet(1) > 6
			then
				setVis{visible=false, allowTargeting=false, anim=2, targets={enemyFormationSlot[3]}}
				doAttack(183)	-- WaveCannon
				battleVarSet(1, 0)
			return end--if
			if battleFlagGet(0)
			and battleVarGet(1) > 5
			then
				dialog("Count 1![PAUSE]")	-- 69
				battleVarInc(1, 1)
			return end--if
			if battleFlagGet(0)
			and battleVarGet(1) > 4
			then
				dialog("Count 2![PAUSE]")	-- 60
				battleVarInc(1, 1)
			return end--if
			if battleFlagGet(0)
			and battleVarGet(1) > 3
			then
				dialog("Count 3![PAUSE]")	-- 59
				battleVarInc(1, 1)
			return end--if
			if battleFlagGet(0)
			and battleVarGet(1) > 2
			then
				dialog("Count 4![PAUSE]")	-- 58
				battleVarInc(1, 1)
			return end--if
			if battleFlagGet(0)
			and battleVarGet(1) > 1
			then
				dialog("Count 5![PAUSE]")	-- 57
				battleVarInc(1, 1)
			return end--if
			if battleFlagGet(0)
			and battleVarGet(1) > 0
			then
				setVis{visible=true, restoreHP=true, anim=3, targets={enemyFormationSlot[3]}}
				setStatus(self, 19)
				dialog("Air Force launched a Speck.[PAUSE]\nA Speck absorbs magic![PAUSE]")	-- 34
				dialog("Count 6![PAUSE]")	-- 56
				battleVarInc(1, 1)
			return end--if
			if numEnemiesAlive() <= 2
			then
				pickAttack(181, 182, 254)	-- options: Tek Laser, Diffuser, nothing
			return end--if
			pickAttack(181, 181, 254)	-- options: Tek Laser, Tek Laser, nothing
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
		end,
	},
	[276] = {	--  0x0fa6bf-0x0fa6c6 Tritoch
		act=|:|do
			doBattleEvent(4)
			endBattle()
		end,
	},
	[277] = {	--  0x0fa6c6-0x0fa6cd Tritoch
		act=|:|do
			doBattleEvent(18)
			endBattle()
		end,
	},
	[278] = {	--  0x0fa6cd-0x0fa7ae FlameEater
		act=|:|do
			if not battleFlagGet(288)
			then
				battleFlagSet(288, true)
				doAttack(216)	-- Bomblet
				setVis{visible=true, restoreHP=true, anim=1, targets={enemyFormationSlot[2], enemyFormationSlot[3], enemyFormationSlot[4], enemyFormationSlot[5]}}
			return end--if
			if monsterTimer(self) > 30
			then
				resetMonsterTimer(self)
				battleVarInc(3, 1)
			return end--if
			if battleVarGet(3) > 6
			then
				battleVarSet(3, 0)
			return end--if
			if battleVarGet(2) > 6
			and 0 == targetStatus(self) & (1 << 0x17)
			then
				setTargets(self)
				doAttack(28)	-- 🔵Safe
				doAttack(36)	-- 🔵Rflect
				battleVarSet(2, 0)
			return end--if
			if not battleFlagGet(289)
			and numEnemiesAlive() <= 1
			and battleVarGet(3) > 5
			then
				doAttack(216)	-- Bomblet
				setVis{visible=true, restoreHP=true, anim=1, targets={enemyFormationSlot[1]}}
				battleFlagSet(289, true)
			return end--if
			if not battleFlagGet(289)
			and numEnemiesAlive() <= 1
			and battleVarGet(3) > 4
			then
				doAttack(216)	-- Bomblet
				setVis{visible=true, restoreHP=true, anim=1, targets={enemyFormationSlot[2], enemyFormationSlot[5]}}
				battleFlagSet(289, true)
			return end--if
			if not battleFlagGet(289)
			and numEnemiesAlive() <= 1
			and battleVarGet(3) > 3
			then
				doAttack(216)	-- Bomblet
				setVis{visible=true, restoreHP=true, anim=1, targets={enemyFormationSlot[2], enemyFormationSlot[3], enemyFormationSlot[4], enemyFormationSlot[5]}}
				battleFlagSet(289, true)
			return end--if
			if not battleFlagGet(289)
			and numEnemiesAlive() <= 1
			and battleVarGet(3) > 2
			then
				doAttack(216)	-- Bomblet
				setVis{visible=true, restoreHP=true, anim=1, targets={enemyFormationSlot[2], enemyFormationSlot[4], enemyFormationSlot[5]}}
				battleFlagSet(289, true)
			return end--if
			if not battleFlagGet(289)
			and numEnemiesAlive() <= 1
			and battleVarGet(3) > 1
			then
				doAttack(216)	-- Bomblet
				setVis{visible=true, restoreHP=true, anim=1, targets={enemyFormationSlot[3], enemyFormationSlot[5]}}
				battleFlagSet(289, true)
			return end--if
			if 0 ~= targetStatus(self) & (1 << 0x0217)
			then
				pickAttack(5, 9, 5)	-- options: 🔴Fire 2, 🔴Fire 3, 🔴Fire 2
				battleVarInc(3, 1)
				battleFlagSet(289, false)
			return end--if
			pickAttack(0, 254, 0)	-- options: 🔴Fire, nothing, 🔴Fire
			passTurn()
			pickAttack(0, 179, 179)	-- options: 🔴Fire, Fire Ball, Fire Ball
			passTurn()
			pickAttack(0, 179, 254)	-- options: 🔴Fire, Fire Ball, nothing
			battleFlagSet(289, false)
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargetedWithSpell(16, 17)
			then
				setTargets("all characters")
				pickAttack(17, 15, 17)	-- options: 🔴Quartr, 🔴Flare, 🔴Quartr
			return end--if
			if wasTargeted()
			then
				battleVarInc(2, 1)
				pickAttack(254, 254, 5)	-- options: nothing, nothing, 🔴Fire 2
			return end--if
		end,
	},
	[279] = {	--  0x0fa7ae-0x0fa847 AtmaWeapon
		act=|:|do
			if not battleFlagGet(295)
			then
				dialog("My name is Atma……[PAUSE]\nI am pure energy…[PAUSE]\nand as ancient as the cosmos.[PAUSE]\nFeeble creatures,[PAUSE] GO![PAUSE]")	-- 133
				battleFlagSet(295, true)
			return end--if
			if battleFlagGet(288)
			then
				dialog("Vast energy focused[PAUSE]")	-- 101
				setStatus(self, 21)
				setStatus(self, 22)
				setStatus(self, 19)
				anim(12, 1, 0)
				pickAttack(254, 254, 254)	-- options: nothing, nothing, nothing
				passTurn()
				anim(12, 1, 0)
				pickAttack(254, 254, 254)	-- options: nothing, nothing, nothing
				passTurn()
				anim(11, 1, 0)
				setTargets("nothing")
				doAttack(198)	-- Flare Star
				battleFlagSet(288, false)
				battleFlagSet(289, false)
			return end--if
			if self.hp < 6144
			then
				setTargets("nothing")
				pickAttack(238, 17, 17)	-- options: Battle, 🔴Quartr, 🔴Quartr
				passTurn()
				setTargets("nothing")
				pickAttack(26, 22, 228)	-- options: 🔵Rasp, 🔴W Wind, Blaze
			return end--if
			if self.hp < 12800
			then
				setTargets("nothing")
				pickAttack(8, 21, 223)	-- options: 🔴Bio, 🔴Quake, Meteo
				passTurn()
				setTargets("nothing")
				pickAttack(238, 239, 239)	-- options: Battle, Special, Special
				passTurn()
				setTargets("all characters")
				doAttack(5)	-- 🔴Fire 2
				passTurn()
				setTargets("nothing")
				doAttack(196)	-- Mind Blast
				battleFlagSet(288, true)
				battleFlagSet(289, true)
			return end--if
			pickAttack(238, 15, 238)	-- options: Battle, 🔴Flare, Battle
			passTurn()
			pickAttack(15, 238, 228)	-- options: 🔴Flare, Battle, Blaze
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			and not battleFlagGet(289)
			and self.hp < 6144
			then
				setTargets("nothing")
				pickAttack(254, 15, 254)	-- options: nothing, 🔴Flare, nothing
			return end--if
		end,
	},
	[280] = {	--  0x0fa847-0x0fa883 Nerapa
		act=|:|do
			if not battleFlagGet(288)
			then
				dialog("Mwa ha ha……[PAUSE]You can't run![PAUSE]")	-- 102
				setTargets(characterFormationSlot[0])
				doAttack(139)	-- Condemned
				setTargets(characterFormationSlot[1])
				doAttack(139)	-- Condemned
				setTargets(characterFormationSlot[2])
				doAttack(139)	-- Condemned
				setTargets(characterFormationSlot[3])
				doAttack(139)	-- Condemned
				battleFlagSet(288, true)
			return end--if
			if battleVarGet(0) > 6
			then
				battleVarSet(0, 0)
				doAttack(140)	-- Roulette
			return end--if
			pickAttack(238, 238, 5)	-- options: Battle, Battle, 🔴Fire 2
			passTurn()
			pickAttack(238, 179, 9)	-- options: Battle, Fire Ball, 🔴Fire 3
			passTurn()
			pickAttack(238, 238, 5)	-- options: Battle, Battle, 🔴Fire 2
		end,
		react=|:|do
			if wasTargetedWithAction("Fight")
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
				battleVarInc(0, 1)
			return end--if
		end,
	},
	[281] = {	--  0x0fa883-0x0fa945 SrBehemoth
		act=|:|do
			if 0 ~= targetStatus(self) & (1 << 0x025)
			then
				setTargets("random character")
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				passTurn()
				setTargets("random character")
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				passTurn()
				setTargets("random character")
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				passTurn()
			return end--if
			if 0 == targetStatus(self) & (1 << 0x17)
			then
				setTargets(self)
				doAttack(35)	-- 🔵Imp
			return end--if
			if not battleFlagGet(288)
			and 0 ~= targetStatus(characterFormationSlot[0]) & (1 << 0x0217)
			then
				setTargets(characterFormationSlot[0])
				doAttack(239)	-- Special
				dialog("Effect of “Rflect” vanished")	-- 90
				battleFlagSet(288, true)
			return end--if
			if not battleFlagGet(288)
			and 0 ~= targetStatus(characterFormationSlot[1]) & (1 << 0x0217)
			then
				setTargets(characterFormationSlot[1])
				doAttack(239)	-- Special
				dialog("Effect of “Rflect” vanished")	-- 90
				battleFlagSet(288, true)
			return end--if
			if not battleFlagGet(288)
			and 0 ~= targetStatus(characterFormationSlot[2]) & (1 << 0x0217)
			then
				setTargets(characterFormationSlot[2])
				doAttack(239)	-- Special
				dialog("Effect of “Rflect” vanished")	-- 90
				battleFlagSet(288, true)
			return end--if
			if not battleFlagGet(288)
			and 0 ~= targetStatus(characterFormationSlot[3]) & (1 << 0x0217)
			then
				setTargets(characterFormationSlot[3])
				doAttack(239)	-- Special
				dialog("Effect of “Rflect” vanished")	-- 90
				battleFlagSet(288, true)
			return end--if
			if self.hp < 10240
			then
				setTargets("nothing")
				pickAttack(238, 10, 10)	-- options: Battle, 🔴Ice 3, 🔴Ice 3
				passTurn()
				setTargets("nothing")
				pickAttack(238, 223, 14)	-- options: Battle, Meteo, 🔴Pearl
				passTurn()
				setTargets("nothing")
				pickAttack(238, 6, 223)	-- options: Battle, 🔴Ice 2, Meteo
				battleFlagSet(288, false)
			return end--if
			pickAttack(14, 6, 254)	-- options: 🔴Pearl, 🔴Ice 2, nothing
			passTurn()
			pickAttack(238, 10, 254)	-- options: Battle, 🔴Ice 3, nothing
			battleFlagSet(288, false)
		end,
		react=|:|do
			if isDead(enemyFormationSlot[0])
			then
				battleFlagSet(80, true)
				setVis{visible=false, allowTargeting=true, anim=11, targets={self}}
				dialog("Enemy's coming from behind![PAUSE]")	-- 124
				anim(6, 0, 0)
				dialog("Another monster appeared![PAUSE]")	-- 125
				changeBattle{exitEffect=0, scrollBG=false, battleIndex=424, restoreMonsters=true}
				battleFlagSet(0, true)
			return end--if
			if wasTargetedWithSpell(14, 15)
			then
				setTargets("nothing")
				doAttack(223)	-- Meteo
			return end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
		end,
	},
	[282] = {	--  0x0fa945-0x0fa97a Kefka
		act=|:|do
			if not battleFlagGet(288)
			then
				makeUntargetable(54)
				battleFlagSet(288, true)
			return end--if
			if battleIndex[55067]
			and numEnemiesAlive() <= 1
			then
				changeBattle{exitEffect=16, scrollBG=true, battleIndex=512, restoreMonsters=true}
			return end--if
			if battleIndex[27]
			and numEnemiesAlive() <= 1
			then
				changeBattle{exitEffect=16, scrollBG=true, battleIndex=513, restoreMonsters=true}
			return end--if
			if battleIndex[283]
			and numEnemiesAlive() <= 1
			then
				changeBattle{exitEffect=15, scrollBG=true, battleIndex=514, restoreMonsters=true}
			return end--if
		end,
	},
	[283] = {	--  0x0fa97a-0x0fa9e7 Tentacle
		act=|:|do
			if battleFlagGet(295)
			and monsterTimer(self) > 60
			then
				doAttack(219)	-- Discard
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[0]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[1]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[2]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[3]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			then
				resetMonsterTimer(self)
				pickAttack(239, 3, 239)	-- options: Special, 🔴Poison, Special
				passTurn()
				resetMonsterTimer(self)
				pickAttack(176, 176, 239)	-- options: Entwine, Entwine, Special
				passTurn()
				resetMonsterTimer(self)
				pickAttack(238, 8, 239)	-- options: Battle, 🔴Bio, Special
				passTurn()
				resetMonsterTimer(self)
				pickAttack(3, 239, 176)	-- options: 🔴Poison, Special, Entwine
			return end--if
		end,
		react=|:|do
			if isDead(self)
			and battleFlagGet(295)
			then
				doAttack(219)	-- Discard
			return end--if
			if not battleFlagGet(295)
			and wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
		end,
	},
	[284] = {	--  0x0fa9e7-0x0faa5c Dullahan
		act=|:|do
			if not battleFlagGet(288)
			then
				doAttack(152)	-- L? Pearl
				battleFlagSet(288, true)
			return end--if
			if not battleFlagGet(290)
			and self.hp < 10240
			then
				setTargets(self)
				doAttack(46)	-- ⚪Cure 2
				battleFlagSet(290, true)
			return end--if
			if battleVarGet(1) > 8
			then
				pickAttack(197, 239, 254)	-- options: N. Cross, Special, nothing
				passTurn()
				pickAttack(6, 239, 254)	-- options: 🔴Ice 2, Special, nothing
				passTurn()
				pickAttack(152, 254, 187)	-- options: L? Pearl, nothing, Absolute 0
				passTurn()
				pickAttack(6, 187, 254)	-- options: 🔴Ice 2, Absolute 0, nothing
				battleVarSet(1, 0)
			return end--if
			if not battleFlagGet(289)
			and 0 ~= targetStatus("all characters") & (1 << 0x0217)
			then
				doAttack(151)	-- Reflect???
				battleFlagSet(289, true)
			return end--if
			pickAttack(10, 6, 254)	-- options: 🔴Ice 3, 🔴Ice 2, nothing
			passTurn()
			pickAttack(10, 254, 14)	-- options: 🔴Ice 3, nothing, 🔴Pearl
			passTurn()
			pickAttack(14, 6, 254)	-- options: 🔴Pearl, 🔴Ice 2, nothing
			passTurn()
			pickAttack(254, 6, 14)	-- options: nothing, 🔴Ice 2, 🔴Pearl
			battleFlagSet(289, false)
			battleFlagSet(290, false)
			--return end--if
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
				battleVarInc(1, 1)
			return end--if
		end,
	},
	[285] = {	--  0x0faa5c-0x0faa8f Doom Gaze
		act=|:|do
			if not battleFlagGet(288)
			then
				doAttack(148)	-- L.5 Doom
				battleFlagSet(288, true)
			return end--if
			setTargets("nothing")
			pickAttack(238, 13, 10)	-- options: Battle, 🔴Doom, 🔴Ice 3
			passTurn()
			pickAttack(13, 143, 143)	-- options: 🔴Doom, Aero, Aero
			passTurn()
			setTargets(self)
			pickAttack(254, 194, 194)	-- options: nothing, Escape, Escape
		end,
		react=|:|do
			if isDead(self)
			then
				battleFlagSet(104, true)
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 238, 254)	-- options: nothing, Battle, nothing
			return end--if
		end,
	},
	[286] = {	--  0x0faa8f-0x0faae6 Chadarnook
		act=|:|do
			if not battleFlagGet(288)
			then
				dialog("DEMON:[PAUSE]\nThe girl in the picture is mine![PAUSE]\nYou can't have her![PAUSE]")	-- 95
				battleFlagSet(288, true)
			return end--if
			if battleVarGet(3) > 1
			then
				pickAttack(238, 238, 206)	-- options: Battle, Battle, Charm
				passTurn()
				pickAttack(238, 239, 168)	-- options: Battle, Special, Lullaby
				passTurn()
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
				battleVarSet(3, 0)
				setVis{visible=true, anim=14, targets={enemyFormationSlot[1]}}
				setVis{visible=false, allowTargeting=false, anim=14, targets={enemyFormationSlot[0]}}
			return end--if
			if battleVarGet(3) > 0
			then
				pickAttack(238, 206, 238)	-- options: Battle, Charm, Battle
				battleVarSet(3, 0)
				setVis{visible=true, anim=14, targets={enemyFormationSlot[1]}}
				setVis{visible=false, allowTargeting=false, anim=14, targets={enemyFormationSlot[0]}}
			return end--if
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=true, anim=8, targets={enemyFormationSlot[0]}}
				setVis{visible=true, restoreHP=true, anim=9, targets={enemyFormationSlot[0]}}
			return end--if
			if wasTargeted()
			then
				setTargets("nothing")
				pickAttack(254, 238, 225)	-- options: nothing, Battle, Phantasm
			return end--if
		end,
	},
	[287] = {	--  0x0faae6-0x0fab50 Curley
		act=|:|do
			if isAlive(enemyFormationSlot[0], enemyFormationSlot[1], enemyFormationSlot[2])
			and battleTimer() < 30
			then
				resetBattleTimer()
				setTargets("random character")
				doAttack(175)	-- Delta Hit
			return end--if
			if battleVarGet(3) > 4
			and 0 == targetStatus(self) & (1 << 0x17)
			then
				battleVarSet(3, 0)
				setTargets(self)
				doAttack(36)	-- 🔵Rflect
			return end--if
			if 0 ~= targetStatus(self) & (1 << 0x0217)
			then
				setTargets(self)
				pickAttack(5, 9, 9)	-- options: 🔴Fire 2, 🔴Fire 3, 🔴Fire 3
			return end--if
			if isDead(enemyFormationSlot[1])
			then
				setTargets(enemyFormationSlot[1])
				doAttack(49)	-- ⚪Life 2
			return end--if
			if isDead(enemyFormationSlot[2])
			then
				setTargets(enemyFormationSlot[2])
				doAttack(49)	-- ⚪Life 2
			return end--if
			if numEnemiesAlive() <= 2
			then
				pickAttack(5, 9, 9)	-- options: 🔴Fire 2, 🔴Fire 3, 🔴Fire 3
			return end--if
			pickAttack(25, 254, 147)	-- options: 🔵Slow, nothing, Pearl Wind
			passTurn()
			pickAttack(27, 25, 254)	-- options: 🔵Mute, 🔵Slow, nothing
			passTurn()
			pickAttack(32, 27, 254)	-- options: 🔵Stop, 🔵Mute, nothing
		end,
		react=|:|do
			if wasTargetedWithAction("Magic")
			then
				battleVarInc(3, 1)
				setTargets(17)
				pickAttack(254, 254, 5)	-- options: nothing, nothing, 🔴Fire 2
			return end--if
			if wasTargeted()
			then
				setTargets(17)
				pickAttack(254, 5, 254)	-- options: nothing, 🔴Fire 2, nothing
			return end--if
		end,
	},
	[288] = {	--  0x0fab50-0x0fabf5 Larry
		act=|:|do
			if isAlive(enemyFormationSlot[0], enemyFormationSlot[1], enemyFormationSlot[2])
			and battleTimer() < 30
			then
				resetBattleTimer()
				setTargets("random character")
				doAttack(175)	-- Delta Hit
			return end--if
			if battleVarGet(3) > 4
			and 0 == targetStatus(self) & (1 << 0x17)
			then
				battleVarSet(3, 0)
				setTargets(self)
				doAttack(36)	-- 🔵Rflect
			return end--if
			if 0 ~= targetStatus(self) & (1 << 0x0217)
			then
				setTargets(self)
				pickAttack(6, 10, 10)	-- options: 🔴Ice 2, 🔴Ice 3, 🔴Ice 3
			return end--if
			if battleFlagGet(288)
			and not battleFlagGet(289)
			and monsterTimer(self) > 60
			then
				battleFlagSet(289, true)
				battleFlagSet(290, true)
				battleFlagSet(288, false)
				dialog("Larry came back[PAUSE]")	-- 100
				setVis{visible=true, restoreHP=true, anim=2, targets={enemyFormationSlot[1]}}
			return end--if
			if not battleFlagGet(288)
			and not battleFlagGet(290)
			and numEnemiesAlive() <= 2
			and battleVarGet(2) > 4
			then
				battleVarSet(2, 0)
				dialog("Larry ran away[PAUSE]")	-- 91
				battleFlagSet(288, true)
				resetMonsterTimer(self)
				setVis{visible=false, allowTargeting=true, anim=2, targets={enemyFormationSlot[1]}}
			return end--if
			if not battleFlagGet(288)
			and numEnemiesAlive() <= 2
			then
				pickAttack(6, 254, 10)	-- options: 🔴Ice 2, nothing, 🔴Ice 3
				passTurn()
				pickAttack(6, 254, 10)	-- options: 🔴Ice 2, nothing, 🔴Ice 3
				passTurn()
				pickAttack(254, 6, 6)	-- options: nothing, 🔴Ice 2, 🔴Ice 2
			return end--if
			if not battleFlagGet(288)
			then
				doAttack(238)	-- Battle
			return end--if
		end,
		react=|:|do
			if numEnemiesAlive() <= 2
			and wasTargeted()
			then
				setTargets(17)
				pickAttack(254, 6, 254)	-- options: nothing, 🔴Ice 2, nothing
				battleVarInc(2, 1)
			return end--if
			if wasTargeted()
			then
				setTargets(17)
				pickAttack(254, 6, 254)	-- options: nothing, 🔴Ice 2, nothing
			return end--if
		end,
	},
	[289] = {	--  0x0fabf5-0x0fac54 Moe
		act=|:|do
			if isAlive(enemyFormationSlot[0], enemyFormationSlot[1], enemyFormationSlot[2])
			and battleTimer() < 30
			then
				resetBattleTimer()
				setTargets("random character")
				doAttack(175)	-- Delta Hit
			return end--if
			if battleVarGet(3) > 4
			and 0 == targetStatus(self) & (1 << 0x17)
			then
				battleVarSet(3, 0)
				setTargets(self)
				doAttack(36)	-- 🔵Rflect
			return end--if
			if 0 ~= targetStatus(self) & (1 << 0x0217)
			then
				setTargets(self)
				pickAttack(7, 11, 11)	-- options: 🔴Bolt 2, 🔴Bolt 3, 🔴Bolt 3
			return end--if
			if numEnemiesAlive() <= 2
			then
				pickAttack(7, 254, 254)	-- options: 🔴Bolt 2, nothing, nothing
				passTurn()
				pickAttack(7, 11, 254)	-- options: 🔴Bolt 2, 🔴Bolt 3, nothing
				passTurn()
				pickAttack(11, 11, 254)	-- options: 🔴Bolt 3, 🔴Bolt 3, nothing
			return end--if
			pickAttack(28, 31, 254)	-- options: 🔵Safe, 🔵Haste, nothing
			passTurn()
			pickAttack(37, 46, 254)	-- options: 🔵Shell, ⚪Cure 2, nothing
		end,
		react=|:|do
			if wasTargetedWithAction("Magic")
			then
				battleVarInc(3, 1)
				setTargets(17)
				pickAttack(254, 254, 7)	-- options: nothing, nothing, 🔴Bolt 2
			return end--if
			if wasTargeted()
			then
				setTargets(17)
				pickAttack(254, 7, 254)	-- options: nothing, 🔴Bolt 2, nothing
			return end--if
		end,
	},
	[290] = {	--  0x0fac54-0x0fac98 Wrexsoul
		act=|:|do
			if not battleFlagGet(1)
			then
				battleFlagSet(1, true)
				doBattleEvent(31)
				doAttack(218)	-- Zinger
			return end--if
			if battleFlagGet(0)
			then
				setTargets("all enemies with reflect")
				pickAttack(254, 11, 11)	-- options: nothing, 🔴Bolt 3, 🔴Bolt 3
				passTurn()
				setTargets("all enemies with reflect")
				pickAttack(254, 11, 11)	-- options: nothing, 🔴Bolt 3, 🔴Bolt 3
				passTurn()
				setTargets("random character")
				pickAttack(254, 218, 218)	-- options: nothing, Zinger, Zinger
			return end--if
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			battleFlagSet(0, true)
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if battleFlagGet(0)
			and wasTargetedWithAction("Fight")
			then
				pickAttack(254, 238, 254)	-- options: nothing, Battle, nothing
			return end--if
		end,
	},
	[291] = {	--  0x0fac98-0x0fad38 Hidon
		act=|:|do
			if isDead(enemyFormationSlot[2], enemyFormationSlot[3], enemyFormationSlot[4], enemyFormationSlot[5])
			and battleTimer() < 80
			then
				setVis{visible=true, restoreHP=true, anim=9, targets={enemyFormationSlot[2]}}
				setVis{visible=true, restoreHP=true, anim=9, targets={enemyFormationSlot[3]}}
				setVis{visible=true, restoreHP=true, anim=9, targets={enemyFormationSlot[4]}}
				setVis{visible=true, restoreHP=true, anim=9, targets={enemyFormationSlot[5]}}
				battleFlagSet(288, false)
			return end--if
			if battleVarGet(3) > 10
			then
				battleFlagSet(0, true)
				battleVarSet(3, 0)
			return end--if
			if not battleFlagGet(288)
			and numEnemiesAlive() <= 1
			then
				anim(12, 1, 0)
				setTargets("nothing")
				doAttack(161)	-- GrandTrain
				battleFlagSet(0, false)
				battleFlagSet(288, true)
			return end--if
			if numEnemiesAlive() <= 1
			then
				setTargets("nothing")
				pickAttack(165, 238, 189)	-- options: Virite, Battle, Raid
				passTurn()
				pickAttack(238, 189, 238)	-- options: Battle, Raid, Battle
				passTurn()
				pickAttack(165, 238, 189)	-- options: Virite, Battle, Raid
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[0]) & (1 << 0x027)
			and 0 == targetStatus(characterFormationSlot[0]) & (1 << 0x01)
			then
				setTargets(characterFormationSlot[0])
				doAttack(166)	-- ChokeSmoke
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[1]) & (1 << 0x027)
			and 0 == targetStatus(characterFormationSlot[1]) & (1 << 0x01)
			then
				setTargets(characterFormationSlot[1])
				doAttack(166)	-- ChokeSmoke
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[2]) & (1 << 0x027)
			and 0 == targetStatus(characterFormationSlot[2]) & (1 << 0x01)
			then
				setTargets(characterFormationSlot[2])
				doAttack(166)	-- ChokeSmoke
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[3]) & (1 << 0x027)
			and 0 == targetStatus(characterFormationSlot[3]) & (1 << 0x01)
			then
				setTargets(characterFormationSlot[3])
				doAttack(166)	-- ChokeSmoke
			return end--if
			pickAttack(238, 238, 8)	-- options: Battle, Battle, 🔴Bio
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 3)	-- options: nothing, nothing, 🔴Poison
				battleVarInc(3, 1)
			return end--if
		end,
	},
	[292] = {	--  0x0fad38-0x0fadab KatanaSoul
		act=|:|do
			if not battleFlagGet(288)
			and battleTimer() < 40
			then
				anim(12, 1, 0)
				dialog("KatanaSoul's power up![PAUSE]")	-- 99
				setTargets(self)
				setStatus(self, 10)
				setStatus(self, 23)
				setStatus(self, 19)
				battleFlagSet(288, true)
			return end--if
			if battleVarGet(3) > 3
			then
				throwItem("🔱Ashura", "🔪Imperial")
				passTurn()
				setTargets("all characters")
				cmd(24, 24, 24)
				battleVarSet(3, 0)
			return end--if
			if battleVarGet(1) > 6
			then
				battleVarSet(1, 0)
				setTargets("random character")
				doAttack(239)	-- Special
			return end--if
			pickAttack(82, 238, 230)	-- options: Water Edge, Battle, Gale Cut
			passTurn()
			pickAttack(238, 83, 227)	-- options: Battle, Bolt Edge, Shock Wave
			passTurn()
			pickAttack(83, 81, 82)	-- options: Bolt Edge, Fire Skean, Water Edge
			passTurn()
			pickAttack(238, 144, 81)	-- options: Battle, Blow Fish, Fire Skean
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
				battleVarInc(1, 1)
			return end--if
			if wasTargetedWithAction("Magic", "Lore")
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
				battleVarInc(3, 1)
			return end--if
		end,
	},
	[294] = {	--  0x0fadab-0x0fadcb Hidonite
		act=|:|do
			pickAttack(238, 254, 238)	-- options: Battle, nothing, Battle
			passTurn()
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
			passTurn()
			pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
		end,
		react=|:|do
			if isDead(self)
			then
				resetBattleTimer()
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
		end,
	},
	[295] = {	--  0x0fadcb-0x0fae57 Doom
		act=|:|do
			if targetIsValid(77)
			then
				doAttack(239)	-- Special
			return end--if
			if battleFlagGet(288)
			and monsterTimer(self) > 40
			and battleVarGet(2) < 8
			then
				doAttack(154)	-- ForceField
				battleVarInc(2, 1)
				resetMonsterTimer(self)
			return end--if
			if battleVarGet(3) > 8
			then
				battleVarSet(3, 0)
				setTargets("all characters")
				doAttack(201)	-- R.Polarity
			return end--if
			if battleFlagGet(288)
			then
				pickAttack(238, 202, 202)	-- options: Battle, Targetting, Targetting
				passTurn()
				pickAttack(238, 202, 202)	-- options: Battle, Targetting, Targetting
				passTurn()
				pickAttack(238, 238, 202)	-- options: Battle, Battle, Targetting
				passTurn()
				pickAttack(238, 202, 202)	-- options: Battle, Targetting, Targetting
			return end--if
			pickAttack(10, 197, 187)	-- options: 🔴Ice 3, N. Cross, Absolute 0
			passTurn()
			pickAttack(254, 10, 197)	-- options: nothing, 🔴Ice 3, N. Cross
			passTurn()
			pickAttack(10, 197, 10)	-- options: 🔴Ice 3, N. Cross, 🔴Ice 3
			passTurn()
			pickAttack(254, 10, 187)	-- options: nothing, 🔴Ice 3, Absolute 0
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
				battleVarInc(3, 1)
			return end--if
			if self.hp < 32640
			and not battleFlagGet(289)
			then
				anim(12, 1, 0)
				anim(12, 1, 0)
				dialog("Doom's aura is shaking![PAUSE]")	-- 136
				setTargets(self)
				setStatus(self, 10)
				setStatus(self, 23)
				setStatus(self, 19)
				battleFlagSet(288, true)
				battleFlagSet(289, true)
			return end--if
		end,
	},
	[296] = {	--  0x0fae57-0x0faeba Goddess
		act=|:|do
			if not battleFlagGet(0)
			and battleVarGet(3) > 8
			then
				battleVarSet(3, 0)
				setTargets("nothing")
				doAttack(220)	-- Overcast
				battleFlagSet(0, true)
			return end--if
			if self.hp < 32640
			then
				setTargets("nothing")
				pickAttack(11, 190, 254)	-- options: 🔴Bolt 3, Flash Rain, nothing
				passTurn()
				setTargets("nothing")
				pickAttack(11, 11, 190)	-- options: 🔴Bolt 3, 🔴Bolt 3, Flash Rain
				passTurn()
				setTargets("nothing")
				pickAttack(11, 160, 160)	-- options: 🔴Bolt 3, Quasar, Quasar
				passTurn()
				setTargets("nothing")
				pickAttack(11, 11, 190)	-- options: 🔴Bolt 3, 🔴Bolt 3, Flash Rain
			return end--if
			pickAttack(7, 238, 168)	-- options: 🔴Bolt 2, Battle, Lullaby
			passTurn()
			pickAttack(11, 206, 238)	-- options: 🔴Bolt 3, Charm, Battle
			passTurn()
			pickAttack(7, 238, 11)	-- options: 🔴Bolt 2, Battle, 🔴Bolt 3
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(254, 254, 199)	-- options: nothing, nothing, Love Token
				battleVarInc(3, 1)
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 7)	-- options: nothing, nothing, 🔴Bolt 2
				battleVarInc(3, 1)
			return end--if
		end,
	},
	[297] = {	--  0x0faeba-0x0faf14 Poltrgeist
		act=|:|do
			if battleVarGet(3) > 8
			then
				battleVarSet(3, 0)
				doAttack(183)	-- WaveCannon
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[0]) & (1 << 0x0214)
			then
				doAttack(177)	-- Blaster
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[1]) & (1 << 0x0214)
			then
				doAttack(177)	-- Blaster
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[2]) & (1 << 0x0214)
			then
				doAttack(177)	-- Blaster
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[3]) & (1 << 0x0214)
			then
				doAttack(177)	-- Blaster
			return end--if
			if self.hp < 32640
			then
				setTargets("nothing")
				pickAttack(198, 204, 254)	-- options: Flare Star, S. Cross, nothing
				passTurn()
				setTargets("nothing")
				pickAttack(223, 143, 254)	-- options: Meteo, Aero, nothing
				passTurn()
				setTargets("nothing")
				pickAttack(143, 198, 254)	-- options: Aero, Flare Star, nothing
			return end--if
			pickAttack(238, 215, 32)	-- options: Battle, Shrapnel, 🔵Stop
			passTurn()
			pickAttack(238, 215, 239)	-- options: Battle, Shrapnel, Special
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				battleVarInc(3, 1)
				pickAttack(254, 9, 254)	-- options: nothing, 🔴Fire 3, nothing
			return end--if
		end,
	},
	[298] = {	--  0x0faf14-0x0fafcc Kefka
		act=|:|do
			if not battleFlagGet(288)
			then
				doBattleEvent(32)
				battleFlagSet(288, true)
			return end--if
			if self.hp < 7680
			and not battleFlagGet(1)
			then
				dialog("The end comes…beyond chaos.[PAUSE]")	-- 140
				battleFlagSet(0, true)
				anim(10, 1, 0)
				passTurn()
				setTargets("nothing")
				doAttack(222)	-- Goner
				passTurn()
				setTargets("nothing")
				doAttack(19)	-- 🔴Meteor
				battleFlagSet(0, false)
			return end--if
			if self.hp < 32640
			then
				dialog("The end comes…beyond chaos.[PAUSE]")	-- 140
				battleFlagSet(0, true)
				battleFlagSet(1, true)
				anim(10, 1, 0)
				passTurn()
				setTargets("nothing")
				doAttack(222)	-- Goner
				passTurn()
				battleFlagSet(0, false)
				battleFlagSet(1, false)
				setTargets("nothing")
				pickAttack(239, 210, 224)	-- options: Special, Train, Revenger
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
				passTurn()
				setTargets("nothing")
				pickAttack(210, 239, 224)	-- options: Train, Special, Revenger
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			return end--if
			setTargets("all characters")
			doAttack(192)	-- Fallen One
			passTurn()
			setTargets("nothing")
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
			passTurn()
			pickAttack(9, 210, 239)	-- options: 🔴Fire 3, Train, Special
			passTurn()
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
			passTurn()
			pickAttack(10, 210, 239)	-- options: 🔴Ice 3, Train, Special
			passTurn()
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
			passTurn()
			pickAttack(11, 254, 239)	-- options: 🔴Bolt 3, nothing, Special
		end,
		react=|:|do
			if isDead(self)
			then
				anim(13, 1, 0)
				setVis{visible=false, allowTargeting=false, anim=17, targets={"all enemies"}}
			return end--if
			if self.hp < 10240
			and not battleFlagGet(0)
			and wasTargeted()
			then
				setTargets("nothing")
				pickAttack(254, 238, 20)	-- options: nothing, Battle, 🔴Ultima
			return end--if
			if self.hp < 30080
			and not battleFlagGet(0)
			and wasTargeted()
			then
				setTargets("nothing")
				pickAttack(254, 238, 209)	-- options: nothing, Battle, HyperDrive
			return end--if
		end,
	},
	[300] = {	--  0x0fafcc-0x0fb037 Ultros
		act=|:|do
			if not battleFlagGet(0)
			then
				dialog("Uwee hee hee…[PAUSE]\nGame over![PAUSE]\nDon't tease the octopus, kids![PAUSE]")	-- 12
				battleFlagSet(0, not battleFlagGet(0))
				doAttack(238)	-- Battle
			return end--if
			if not battleFlagGet(1)
			and monsterTimer(self) > 20
			and getObj(0).level > 0
			then
				dialog("Delicious morsel![PAUSE]\nLet me get my bib…![PAUSE]")	-- 13
				doAttack(208)	-- Tentacle
				battleFlagSet(1, not battleFlagGet(1))
				resetMonsterTimer(self)
			return end--if
			if not battleFlagGet(2)
			and monsterTimer(self) > 20
			and getObj(5).level > 0
			then
				dialog("Muscle-heads? Hate 'em![PAUSE]")	-- 14
				doAttack(208)	-- Tentacle
				battleFlagSet(2, not battleFlagGet(2))
				resetMonsterTimer(self)
			return end--if
			setTargets("all characters")
			doAttack(208)	-- Tentacle
			setTargets("random character")
			pickAttack(238, 239, 208)	-- options: Battle, Special, Tentacle
			passTurn()
			doAttack(238)	-- Battle
			pickAttack(238, 239, 208)	-- options: Battle, Special, Tentacle
			passTurn()
			dialog("Y…you frighten me![PAUSE]")	-- 77
			setTargets(getObj(14))
			doAttack(208)	-- Tentacle
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=true, anim=4, targets={self}}
				dialog("Th…that's all, friends![PAUSE]")	-- 9
				doBattleEvent(10)
			return end--if
			if wasHitByElement(1)
			then
				dialog("Yaaooouch![PAUSE]\nSeafood soup![PAUSE]")	-- 11
				doAttack(239)	-- Special
			return end--if
		end,
	},
	[301] = {	--  0x0fb037-0x0fb198 Ultros
		act=|:|do
			if not battleFlagGet(0)
			then
				dialog("Long time no see![PAUSE]\nYou've changed![PAUSE]\nDid ya miss me?[PAUSE]")	-- 19
				battleFlagSet(0, true)
			return end--if
			if battleTimer() < 60
			then
				resetBattleTimer()
				dialog("Imp! Pal! Buddy![PAUSE]")	-- 98
				pickAttack(163, 163, 163)	-- options: Imp Song, Imp Song, Imp Song
			return end--if
			if battlePlaceAvailable(0)
			then
				pickAttack(238, 239, 208)	-- options: Battle, Special, Tentacle
				battleVarInc(3, 1)
			return end--if
			if battlePlaceAvailable(1)
			then
				pickAttack(238, 0, 0)	-- options: Battle, 🔴Fire, 🔴Fire
				battleVarInc(3, 1)
			return end--if
			if battlePlaceAvailable(3)
			then
				pickAttack(238, 150, 150)	-- options: Battle, L.3 Muddle, L.3 Muddle
				battleVarInc(3, 1)
			return end--if
			if battlePlaceAvailable(7)
			then
				pickAttack(238, 184, 4)	-- options: Battle, Mega Volt, 🔴Drain
				battleVarInc(3, 1)
			return end--if
		end,
		react=|:|do
			if isDead(self)
			then
				dialog("What an unlucky day![PAUSE]\nAdios![PAUSE]")	-- 4
				setVis{visible=false, allowTargeting=false, anim=3, targets={"all enemies"}}
			return end--if
			if wasTargetedWithAction("SwdTech", "Blitz")
			then
				doAttack(169)	-- Acid Rain
			return end--if
			if battlePlaceAvailable(1)
			and battleVarGet(3) > 16
			and not battleFlagGet(23)
			then
				battleFlagSet(23, true)
				setVis{visible=false, allowTargeting=true, anim=6, targets={enemyFormationSlot[1]}}
				setVis{visible=true, anim=6, targets={enemyFormationSlot[2]}}
				dialog("I ain't ready ta go yet.[PAUSE]")	-- 30
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[1]}}
				battleVarSet(3, 0)
			return end--if
			if battlePlaceAvailable(7)
			and battleVarGet(3) > 14
			and not battleFlagGet(22)
			then
				battleFlagSet(22, true)
				setVis{visible=false, allowTargeting=true, anim=6, targets={enemyFormationSlot[3]}}
				setVis{visible=true, anim=6, targets={enemyFormationSlot[1]}}
				dialog("I ain't no…[PAUSE]\ngarden-variety octopus![PAUSE]")	-- 25
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[3]}}
			return end--if
			if battlePlaceAvailable(0)
			and battleVarGet(3) > 12
			and not battleFlagGet(21)
			then
				battleFlagSet(21, true)
				setVis{visible=false, allowTargeting=true, anim=6, targets={enemyFormationSlot[0]}}
				setVis{visible=true, anim=6, targets={enemyFormationSlot[3]}}
				dialog("Here! Over here![PAUSE]")	-- 22
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[0]}}
			return end--if
			if battlePlaceAvailable(1)
			and battleVarGet(3) > 10
			and not battleFlagGet(20)
			then
				battleFlagSet(20, true)
				setVis{visible=false, allowTargeting=true, anim=6, targets={enemyFormationSlot[1]}}
				setVis{visible=true, anim=6, targets={enemyFormationSlot[0]}}
				dialog("How sweet it is![PAUSE]")	-- 26
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[1]}}
			return end--if
			if battlePlaceAvailable(7)
			and battleVarGet(3) > 8
			and not battleFlagGet(19)
			then
				battleFlagSet(19, true)
				setVis{visible=false, allowTargeting=true, anim=6, targets={enemyFormationSlot[3]}}
				setVis{visible=true, anim=6, targets={enemyFormationSlot[1]}}
				dialog("Have ya read it?[PAUSE]")	-- 24
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[3]}}
			return end--if
			if battlePlaceAvailable(1)
			and battleVarGet(3) > 6
			and not battleFlagGet(18)
			then
				battleFlagSet(18, true)
				setVis{visible=false, allowTargeting=true, anim=6, targets={enemyFormationSlot[1]}}
				setVis{visible=true, anim=6, targets={enemyFormationSlot[3]}}
				dialog("Havin' fun?[PAUSE]")	-- 23
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[1]}}
			return end--if
			if battlePlaceAvailable(3)
			and battleVarGet(3) > 4
			and not battleFlagGet(17)
			then
				battleFlagSet(17, true)
				setVis{visible=false, allowTargeting=true, anim=6, targets={enemyFormationSlot[2]}}
				setVis{visible=true, anim=6, targets={enemyFormationSlot[1]}}
				dialog("I ain't no…[PAUSE]\ngarden-variety octopus![PAUSE]")	-- 25
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[2]}}
			return end--if
			if battlePlaceAvailable(0)
			and battleVarGet(3) > 2
			and not battleFlagGet(16)
			then
				battleFlagSet(16, true)
				setVis{visible=false, allowTargeting=true, anim=6, targets={enemyFormationSlot[0]}}
				setVis{visible=true, anim=6, targets={enemyFormationSlot[2]}}
				dialog("Here! Over here![PAUSE]")	-- 22
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[0]}}
			return end--if
		end,
	},
	[302] = {	--  0x0fb198-0x0fb286 Ultros
		act=|:|do
			if not battleFlagGet(6)
			then
				dialog("I was just thinking about you![PAUSE]\nI've more lives than I do arms![PAUSE]")	-- 79
				battleFlagSet(6, true)
			return end--if
			if not battleFlagGet(5)
			and self.hp < 15360
			then
				setTargets(self)
				doAttack(31)	-- 🔵Haste
				doAttack(28)	-- 🔵Safe
				battleFlagSet(5, true)
				dialog("Hope I'm not making a nuisance[PAUSE]\nof myself![PAUSE] So sorry![PAUSE]")	-- 78
			return end--if
			if monsterTimer(self) > 120
			then
				resetMonsterTimer(self)
				setTargets("random character")
				doAttack(232)	-- Lode Stone
			return end--if
			if battleVarGet(1) < 8
			then
				battleVarInc(1, 1)
				anim(2, 1, 0)
				pickAttack(238, 239, 208)	-- options: Battle, Special, Tentacle
				passTurn()
				setTargets("random character")
				pickAttack(238, 238, 159)	-- options: Battle, Battle, Stone
			return end--if
			if battleVarGet(1) > 8
			then
				pickAttack(188, 142, 188)	-- options: Magnitude8, Aqua Rake, Magnitude8
				setVis{visible=false, dontEndBattle=true, anim=6, targets={enemyFormationSlot[0]}}
				anim(7, 1, 0)
				setVis{visible=true, anim=6, targets={enemyFormationSlot[0]}}
				battleVarSet(1, 0)
				battleFlagSet(1, false)
			return end--if
		end,
		react=|:|do
			if wasTargeted()
			and not battleFlagGet(4)
			and self.hp < 10240
			then
				doBattleEvent(22)
				battleFlagSet(4, true)
			return end--if
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=6, targets={"all enemies"}}
			return end--if
			if wasTargetedWithSpell(208)
			then
				dialog("How can this be?[PAUSE]\nI…I'm nothing more than a[PAUSE]\nstupid octopus![PAUSE]")	-- 80
				setVis{visible=false, allowTargeting=false, anim=6, targets={"all enemies"}}
			return end--if
			if battleVarGet(3) > 8
			and battleVarGet(1) > 2
			then
				battleVarSet(3, 0)
				anim(1, 1, 0)
				battleVarDec(1, 1)
			return end--if
			if wasTargetedWithAction("Fight")
			then
				battleVarInc(3, 1)
			return end--if
			if battleFlagGet(3)
			and wasHitByElement(1)
			then
				doAttack(9)	-- 🔴Fire 3
			return end--if
			if battleFlagGet(3)
			and wasHitByElement(2)
			then
				doAttack(10)	-- 🔴Ice 3
			return end--if
			if battleFlagGet(3)
			and wasHitByElement(4)
			then
				doAttack(11)	-- 🔴Bolt 3
			return end--if
			if battleFlagGet(2)
			and wasTargetedWithAction("Magic")
			then
				battleVarInc(3, 4)
			return end--if
			if wasTargetedWithAction("Magic")
			then
				battleVarInc(2, 1)
				battleVarInc(3, 4)
			return end--if
			if not battleFlagGet(2)
			and battleVarGet(2) > 4
			then
				battleFlagSet(2, true)
				battleFlagSet(3, true)
				anim(0, 1, 0)
				dialog("Ultros's form has changed![PAUSE]\nBeware his tri-elemental attack![PAUSE]")	-- 1
			return end--if
		end,
	},
	[303] = {	--  0x0fb286-0x0fb298 Chupon
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 179)	-- options: Battle, Battle, Fire Ball
		end,
		react=|:|do
			if isDead(self)
			then
				setTargets("all characters")
				doAttack(203)	-- Sneeze
				endBattle()
			return end--if
		end,
	},
	[305] = {	--  0x0fb298-0x0fb2bb Siegfried
		act=|:|do
			if not battleFlagGet(0)
			then
				dialog("Go![PAUSE] Guys!![PAUSE]\nHa,[PAUSE] ha,[PAUSE] ha![PAUSE]\nGive up?[PAUSE]")	-- 93
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				dialog("Ha,[PAUSE] ha,[PAUSE] ha![PAUSE]\nGive up?[PAUSE]")	-- 94
				battleFlagSet(0, not battleFlagGet(0))
			return end--if
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=11, targets={"all enemies"}}
			return end--if
		end,
	},
	[308] = {	--  0x0fb2bb-0x0fb2c9 Head
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
		end,
	},
	[309] = {	--  0x0fb2c9-0x0fb314 Whelk Head
		act=|:|do
			if battleFlagGet(0)
			and monsterTimer(self) > 40
			then
				setVis{visible=true, anim=9, targets={enemyFormationSlot[1]}}
				battleFlagSet(0, false)
			return end--if
			if battleVarGet(36) > 2
			then
				battleVarSet(36, 0)
				setVis{visible=false, allowTargeting=true, anim=8, targets={enemyFormationSlot[1]}}
				resetMonsterTimer(self)
				battleFlagSet(0, true)
			return end--if
			if not battleFlagGet(0)
			then
				pickAttack(238, 238, 184)	-- options: Battle, Battle, Mega Volt
				passTurn()
				pickAttack(238, 111, 239)	-- options: Battle, El Nino, Special
			return end--if
		end,
		react=|:|do
			if not battleFlagGet(24)
			and isDead(self)
			then
				battleFlagSet(24, true)
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				battleVarInc(36, 1)
			return end--if
		end,
	},
	[310] = {	--  0x0fb314-0x0fb351 Colossus
		act=|:|do
			if wasTargetedWithAction("Blitz", "SwdTech")
			then
				setTargets("nothing")
				pickAttack(238, 239, 232)	-- options: Battle, Special, Lode Stone
				passTurn()
				pickAttack(236, 188, 232)	-- options: Fire Wall, Magnitude8, Lode Stone
			return end--if
			if targetIsValid(11)
			then
				setTargets("nothing")
				pickAttack(238, 236, 239)	-- options: Battle, Fire Wall, Special
				passTurn()
				setTargets("nothing")
				pickAttack(238, 188, 232)	-- options: Battle, Magnitude8, Lode Stone
				passTurn()
				setTargets("nothing")
				pickAttack(238, 238, 236)	-- options: Battle, Battle, Fire Wall
			return end--if
			pickAttack(238, 236, 239)	-- options: Battle, Fire Wall, Special
			passTurn()
			pickAttack(238, 238, 236)	-- options: Battle, Battle, Fire Wall
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
		end,
	},
	[311] = {	--  0x0fb351-0x0fb354 CzarDragon
		act=|:|do
			doAttack(238)	-- Battle
		end,
	},
	[312] = {	--  0x0fb354-0x0fb3e6 Master Pug
		act=|:|do
			if monsterTimer(self) > 30
			then
				resetMonsterTimer(self)
				doAttack(193)	-- WallChange
				anim(4, 4, 0)
				battleVarInc(3, 1)
			return end--if
			if battleVarGet(3) > 7
			then
				battleVarSet(3, 0)
				setTargets("random character")
				doAttack(239)	-- Special
				setVis{visible=false, dontEndBattle=true, anim=10, targets={enemyFormationSlot[2]}}
				anim(7, 4, 0)
				setVis{visible=true, anim=10, targets={enemyFormationSlot[2]}}
			return end--if
			if wasHitWithElement(54, 2)
			then
				setTargets("nothing")
				pickAttack(254, 9, 9)	-- options: nothing, 🔴Fire 3, 🔴Fire 3
			return end--if
			if wasHitWithElement(54, 1)
			then
				setTargets("nothing")
				pickAttack(254, 10, 10)	-- options: nothing, 🔴Ice 3, 🔴Ice 3
			return end--if
			if wasHitWithElement(54, 16)
			then
				setTargets("nothing")
				pickAttack(254, 11, 11)	-- options: nothing, 🔴Bolt 3, 🔴Bolt 3
			return end--if
			if wasHitWithElement(54, 32)
			then
				setTargets("all characters")
				pickAttack(254, 8, 8)	-- options: nothing, 🔴Bio, 🔴Bio
			return end--if
			if wasHitWithElement(54, 4)
			then
				setTargets("nothing")
				pickAttack(254, 22, 22)	-- options: nothing, 🔴W Wind, 🔴W Wind
			return end--if
			if wasHitWithElement(54, 8)
			then
				setTargets("nothing")
				pickAttack(254, 14, 14)	-- options: nothing, 🔴Pearl, 🔴Pearl
			return end--if
			if wasHitWithElement(54, 128)
			then
				setTargets("nothing")
				pickAttack(254, 21, 21)	-- options: nothing, 🔴Quake, 🔴Quake
			return end--if
			if wasHitWithElement(54, 64)
			then
				setTargets("nothing")
				pickAttack(254, 141, 141)	-- options: nothing, CleanSweep, CleanSweep
			return end--if
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(153, 254, 254)	-- options: Step Mine, nothing, nothing
			return end--if
		end,
	},
	[314] = {	--  0x0fb3e6-0x0fb403 Merchant
		act=|:|do
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if wasTargetedWithAction("Steal")
			then
				battleFlagSet(108, true)
				battleFlagSet(109, false)
				setVis{visible=false, allowTargeting=true, anim=0, targets={enemyFormationSlot[0]}}
				setVis{visible=true, restoreHP=true, anim=0, targets={enemyFormationSlot[1]}}
				doBattleEvent(15)
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[0]}}
			return end--if
		end,
	},
	[315] = {	--  0x0fb403-0x0fb40e B.Day Suit
		act=|:|do
			dialog("Wh…whew!![PAUSE]")	-- 8
			setTargets(self)
			pickAttack(194, 194, 194)	-- options: Escape, Escape, Escape
		end,
	},
	[316] = {	--  0x0fb40e-0x0fb47b Tentacle
		act=|:|do
			if battleFlagGet(295)
			and monsterTimer(self) > 60
			then
				doAttack(219)	-- Discard
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[0]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[1]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[2]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[3]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			then
				resetMonsterTimer(self)
				pickAttack(238, 8, 239)	-- options: Battle, 🔴Bio, Special
				passTurn()
				resetMonsterTimer(self)
				pickAttack(239, 176, 239)	-- options: Special, Entwine, Special
				passTurn()
				resetMonsterTimer(self)
				pickAttack(238, 8, 239)	-- options: Battle, 🔴Bio, Special
				passTurn()
				resetMonsterTimer(self)
				pickAttack(3, 239, 176)	-- options: 🔴Poison, Special, Entwine
			return end--if
		end,
		react=|:|do
			if isDead(self)
			and battleFlagGet(295)
			then
				doAttack(219)	-- Discard
			return end--if
			if not battleFlagGet(295)
			and wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
		end,
	},
	[317] = {	--  0x0fb47b-0x0fb4e8 Tentacle
		act=|:|do
			if battleFlagGet(295)
			and monsterTimer(self) > 60
			then
				doAttack(219)	-- Discard
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[0]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[1]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[2]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[3]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			then
				resetMonsterTimer(self)
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
				passTurn()
				resetMonsterTimer(self)
				pickAttack(238, 176, 239)	-- options: Battle, Entwine, Special
				passTurn()
				resetMonsterTimer(self)
				pickAttack(238, 8, 239)	-- options: Battle, 🔴Bio, Special
				passTurn()
				resetMonsterTimer(self)
				pickAttack(3, 239, 176)	-- options: 🔴Poison, Special, Entwine
			return end--if
		end,
		react=|:|do
			if isDead(self)
			and battleFlagGet(295)
			then
				doAttack(219)	-- Discard
			return end--if
			if not battleFlagGet(295)
			and wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[318] = {	--  0x0fb4e8-0x0fb555 Tentacle
		act=|:|do
			if battleFlagGet(295)
			and monsterTimer(self) > 60
			then
				doAttack(219)	-- Discard
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[0]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[1]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[2]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			and 0 ~= targetStatus(characterFormationSlot[3]) & (1 << 0x0212)
			then
				doAttack(200)	-- Seize
			return end--if
			if not battleFlagGet(295)
			then
				resetMonsterTimer(self)
				pickAttack(238, 8, 239)	-- options: Battle, 🔴Bio, Special
				passTurn()
				resetMonsterTimer(self)
				pickAttack(238, 176, 239)	-- options: Battle, Entwine, Special
				passTurn()
				resetMonsterTimer(self)
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
				passTurn()
				resetMonsterTimer(self)
				pickAttack(3, 239, 176)	-- options: 🔴Poison, Special, Entwine
			return end--if
		end,
		react=|:|do
			if isDead(self)
			and battleFlagGet(295)
			then
				doAttack(219)	-- Discard
			return end--if
			if not battleFlagGet(295)
			and wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[319] = {	--  0x0fb555-0x0fb57c RightBlade
		act=|:|do
			if isDead(enemyFormationSlot[3])
			and monsterTimer(self) > 30
			then
				setVis{visible=true, restoreHP=true, anim=8, targets={enemyFormationSlot[3]}}
			return end--if
			if isAlive(enemyFormationSlot[3])
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=true, restoreHP=true, anim=0, targets={enemyFormationSlot[3]}}
				setVis{visible=false, allowTargeting=true, anim=9, targets={enemyFormationSlot[3]}}
				resetMonsterTimer(self)
			return end--if
		end,
	},
	[320] = {	--  0x0fb57c-0x0fb5a8 Left Blade
		act=|:|do
			if isDead(enemyFormationSlot[1])
			and monsterTimer(self) > 60
			then
				setVis{visible=true, restoreHP=true, anim=8, targets={enemyFormationSlot[1]}}
			return end--if
			if isAlive(enemyFormationSlot[1])
			then
				pickAttack(238, 238, 231)	-- options: Battle, Battle, Shimsham
				passTurn()
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=true, restoreHP=true, anim=0, targets={enemyFormationSlot[1]}}
				setVis{visible=false, allowTargeting=true, anim=9, targets={enemyFormationSlot[1]}}
				resetMonsterTimer(self)
			return end--if
		end,
	},
	[321] = {	--  0x0fb5a8-0x0fb5cf Rough
		act=|:|do
			if isDead(enemyFormationSlot[3])
			and monsterTimer(self) > 40
			then
				setVis{visible=true, restoreHP=true, anim=8, targets={enemyFormationSlot[3]}}
			return end--if
			if isAlive(enemyFormationSlot[3])
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=true, restoreHP=true, anim=0, targets={enemyFormationSlot[3]}}
				setVis{visible=false, allowTargeting=true, anim=9, targets={enemyFormationSlot[3]}}
				resetMonsterTimer(self)
			return end--if
		end,
	},
	[322] = {	--  0x0fb5cf-0x0fb5f6 Striker
		act=|:|do
			if isDead(enemyFormationSlot[1])
			and monsterTimer(self) > 80
			then
				setVis{visible=true, restoreHP=true, anim=8, targets={enemyFormationSlot[1]}}
			return end--if
			if isAlive(enemyFormationSlot[1])
			then
				pickAttack(238, 238, 215)	-- options: Battle, Battle, Shrapnel
			return end--if
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=true, restoreHP=true, anim=0, targets={enemyFormationSlot[1]}}
				setVis{visible=false, allowTargeting=true, anim=9, targets={enemyFormationSlot[1]}}
				resetMonsterTimer(self)
			return end--if
		end,
	},
	[324] = {	--  0x0fb5f6-0x0fb638 Tritoch
		act=|:|do
			pickAttack(26, 26, 10)	-- options: 🔵Rasp, 🔵Rasp, 🔴Ice 3
			passTurn()
			pickAttack(10, 10, 26)	-- options: 🔴Ice 3, 🔴Ice 3, 🔵Rasp
			passTurn()
			pickAttack(26, 207, 10)	-- options: 🔵Rasp, Cold Dust, 🔴Ice 3
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasHitByElement(1)
			then
				pickAttack(254, 254, 26)	-- options: nothing, nothing, 🔵Rasp
			return end--if
			if wasTargetedWithAction("SwdTech", "Tools")
			then
				setTargets("attacker")
				pickAttack(254, 254, 207)	-- options: nothing, nothing, Cold Dust
			return end--if
			if wasTargetedWithAction("Blitz", "Lore")
			then
				setTargets("attacker")
				pickAttack(254, 254, 207)	-- options: nothing, nothing, Cold Dust
			return end--if
			if wasTargetedWithAction("Sketch", "Rage")
			then
				setTargets("attacker")
				pickAttack(254, 254, 207)	-- options: nothing, nothing, Cold Dust
			return end--if
		end,
	},
	[325] = {	--  0x0fb638-0x0fb660 Laser Gun
		act=|:|do
			if self.hp < 1536
			then
				setTargets("nothing")
				pickAttack(182, 182, 181)	-- options: Diffuser, Diffuser, Tek Laser
				passTurn()
				setTargets("nothing")
				pickAttack(182, 182, 181)	-- options: Diffuser, Diffuser, Tek Laser
			return end--if
			pickAttack(180, 181, 181)	-- options: Atomic Ray, Tek Laser, Tek Laser
		end,
		react=|:|do
			if isDead(self)
			and numEnemiesAlive() <= 2
			then
				battleFlagSet(0, true)
				setVis{visible=false, allowTargeting=false, anim=1, targets={enemyFormationSlot[2]}}
			return end--if
		end,
	},
	[326] = {	--  0x0fb660-0x0fb662 Speck
	},
	[327] = {	--  0x0fb662-0x0fb680 MissileBay
		act=|:|do
			if self.hp < 1536
			then
				setTargets("nothing")
				doAttack(221)	-- Missile
				passTurn()
				setTargets("nothing")
				pickAttack(205, 221, 221)	-- options: Launcher, Missile, Missile
				passTurn()
				setTargets("nothing")
				doAttack(205)	-- Launcher
			return end--if
			doAttack(221)	-- Missile
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=1, targets={enemyFormationSlot[4]}}
			return end--if
		end,
	},
	[328] = {	--  0x0fb680-0x0fb6f2 Chadarnook
		act=|:|do
			if monsterTimer(self) > 80
			then
				resetMonsterTimer(self)
				battleVarSet(3, 1)
				setVis{visible=true, anim=14, targets={enemyFormationSlot[0]}}
				setVis{visible=false, allowTargeting=false, anim=14, targets={enemyFormationSlot[1]}}
			return end--if
			if self.hp < 15360
			then
				setTargets("nothing")
				pickAttack(238, 190, 11)	-- options: Battle, Flash Rain, 🔴Bolt 3
				passTurn()
				setTargets("nothing")
				pickAttack(190, 11, 190)	-- options: Flash Rain, 🔴Bolt 3, Flash Rain
				passTurn()
				setTargets("nothing")
				pickAttack(190, 238, 11)	-- options: Flash Rain, Battle, 🔴Bolt 3
				passTurn()
				setTargets("nothing")
				pickAttack(190, 11, 238)	-- options: Flash Rain, 🔴Bolt 3, Battle
			return end--if
			pickAttack(238, 238, 11)	-- options: Battle, Battle, 🔴Bolt 3
			passTurn()
			pickAttack(238, 7, 254)	-- options: Battle, 🔴Bolt 2, nothing
			passTurn()
			pickAttack(238, 7, 11)	-- options: Battle, 🔴Bolt 2, 🔴Bolt 3
			passTurn()
			pickAttack(238, 7, 254)	-- options: Battle, 🔴Bolt 2, nothing
			--return end--if
		end,
		react=|:|do
			if isDead(self)
			then
				dialog("I…I'm…[PAUSE]\nThis can't be……[PAUSE]")	-- 122
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 7)	-- options: nothing, nothing, 🔴Bolt 2
				battleVarInc(0, 1)
			return end--if
			if battleVarGet(0) > 4
			then
				battleVarSet(0, 0)
				battleVarSet(3, 0)
				setVis{visible=true, anim=14, targets={enemyFormationSlot[0]}}
				setVis{visible=false, allowTargeting=false, anim=14, targets={enemyFormationSlot[1]}}
			return end--if
		end,
	},
	[329] = {	--  0x0fb6f2-0x0fb720 Ice Dragon
		act=|:|do
			pickAttack(238, 197, 197)	-- options: Battle, N. Cross, N. Cross
			passTurn()
			pickAttack(238, 187, 187)	-- options: Battle, Absolute 0, Absolute 0
			passTurn()
			pickAttack(238, 116, 187)	-- options: Battle, Surge, Absolute 0
			--return end--if
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if isDead(self)
			then
				resetBattleTimer()
				pickAttack(254, 254, 116)	-- options: nothing, nothing, Surge
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
		end,
	},
	[330] = {	--  0x0fb720-0x0fb73c Kefka
		act=|:|do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 3)	-- options: Battle, Battle, 🔴Poison
			passTurn()
			pickAttack(238, 6, 2)	-- options: Battle, 🔴Ice 2, 🔴Bolt
			passTurn()
			pickAttack(30, 4, 1)	-- options: 🔵Muddle, 🔴Drain, 🔴Ice
		end,
		react=|:|do
			if isDead(self)
			then
				dialog("Don't think you won.[PAUSE]\nI'll be back![PAUSE]")	-- 21
				setTargets(self)
				doAttack(194)	-- Escape
			return end--if
		end,
	},
	[331] = {	--  0x0fb73c-0x0fb76a Storm Drgn
		act=|:|do
			if self.hp < 15360
			then
				setTargets("nothing")
				pickAttack(238, 238, 143)	-- options: Battle, Battle, Aero
				passTurn()
				setTargets("nothing")
				pickAttack(238, 239, 178)	-- options: Battle, Special, Cyclonic
			return end--if
			pickAttack(238, 101, 103)	-- options: Battle, Wind Slash, Rage
			passTurn()
			pickAttack(238, 101, 238)	-- options: Battle, Wind Slash, Battle
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
		end,
	},
	[332] = {	--  0x0fb76a-0x0fb7a0 Dirt Drgn
		act=|:|do
			if monsterTimer(self) > 40
			then
				resetMonsterTimer(self)
			return end--if
			if 0 ~= targetStatus("random character") & (1 << 0x021f)
			then
				setTargets("all characters")
				doAttack(195)	-- 50 Gs
			return end--if
			pickAttack(238, 21, 21)	-- options: Battle, 🔴Quake, 🔴Quake
			passTurn()
			pickAttack(238, 188, 237)	-- options: Battle, Magnitude8, Slide
			passTurn()
			pickAttack(238, 188, 21)	-- options: Battle, Magnitude8, 🔴Quake
			passTurn()
			pickAttack(238, 238, 237)	-- options: Battle, Battle, Slide
			--return end--if
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 239)	-- options: nothing, nothing, Special
			return end--if
		end,
	},
	[333] = {	--  0x0fb7a0-0x0fb7ad Ipooh
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if isDead(enemyFormationSlot[1], enemyFormationSlot[2])
			then
				makeTargetable(48)
			return end--if
		end,
	},
	[334] = {	--  0x0fb7ad-0x0fb7bb Leader
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		react=|:|do
			if wasTargeted()
			then
				pickAttack(254, 254, 239)	-- options: nothing, nothing, Special
			return end--if
		end,
	},
	[335] = {	--  0x0fb7bb-0x0fb7be Grunt
		act=|:|do
			doAttack(238)	-- Battle
		end,
	},
	[336] = {	--  0x0fb7be-0x0fb87a Gold Drgn
		act=|:|do
			if battleFlagGet(0)
			and battleVarGet(3) > 2
			then
				battleFlagSet(0, false)
				battleVarSet(36, 0)
				battleVarSet(3, 0)
				setTargets("all characters")
				doAttack(11)	-- 🔴Bolt 3
			return end--if
			if battleFlagGet(0)
			then
				battleVarInc(3, 1)
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[0]) & (1 << 0x0217)
			and 0 == targetStatus(characterFormationSlot[0]) & (1 << 0x07)
			and 0 == targetStatus(self) & (1 << 0x17)
			then
				doAttack(36)	-- 🔵Rflect
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[1]) & (1 << 0x0217)
			and 0 == targetStatus(characterFormationSlot[1]) & (1 << 0x07)
			and 0 == targetStatus(self) & (1 << 0x17)
			then
				doAttack(36)	-- 🔵Rflect
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[2]) & (1 << 0x0217)
			and 0 == targetStatus(characterFormationSlot[2]) & (1 << 0x07)
			and 0 == targetStatus(self) & (1 << 0x17)
			then
				doAttack(36)	-- 🔵Rflect
			return end--if
			if 0 ~= targetStatus(characterFormationSlot[3]) & (1 << 0x0217)
			and 0 == targetStatus(characterFormationSlot[3]) & (1 << 0x07)
			and 0 == targetStatus(self) & (1 << 0x17)
			then
				doAttack(36)	-- 🔵Rflect
			return end--if
			if 0 ~= targetStatus(self) & (1 << 0x0217)
			then
				setTargets("nothing")
				doAttack(238)	-- Battle
				passTurn()
				setTargets(self)
				pickAttack(7, 7, 2)	-- options: 🔴Bolt 2, 🔴Bolt 2, 🔴Bolt
				passTurn()
				battleFlagSet(1, false)
				setTargets("nothing")
				doAttack(238)	-- Battle
				passTurn()
				setTargets(self)
				pickAttack(254, 7, 2)	-- options: nothing, 🔴Bolt 2, 🔴Bolt
				battleFlagSet(1, false)
			return end--if
			pickAttack(185, 2, 7)	-- options: Giga Volt, 🔴Bolt, 🔴Bolt 2
			passTurn()
			pickAttack(185, 2, 2)	-- options: Giga Volt, 🔴Bolt, 🔴Bolt
			passTurn()
			battleFlagSet(1, false)
			pickAttack(7, 2, 2)	-- options: 🔴Bolt 2, 🔴Bolt, 🔴Bolt
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargetedWithAction("Fight")
			and not battleFlagGet(0)
			then
				battleVarInc(36, 1)
			return end--if
			if battleVarGet(36) > 4
			and not battleFlagGet(0)
			then
				battleFlagSet(0, true)
				dialog("Gold Dragon begins to[PAUSE]\nstore energy![PAUSE]")	-- 115
			return end--if
			if wasTargetedWithAction("Magic")
			and not battleFlagGet(0)
			then
				pickAttack(254, 2, 7)	-- options: nothing, 🔴Bolt, 🔴Bolt 2
			return end--if
		end,
	},
	[337] = {	--  0x0fb87a-0x0fb8a5 Skull Drgn
		act=|:|do
			setTargets("nothing")
			pickAttack(238, 139, 107)	-- options: Battle, Condemned, Elf Fire
			passTurn()
			setTargets("nothing")
			pickAttack(238, 139, 108)	-- options: Battle, Condemned, Specter
			passTurn()
			setTargets("nothing")
			pickAttack(238, 139, 107)	-- options: Battle, Condemned, Elf Fire
			passTurn()
			setTargets("random character")
			doAttack(214)	-- Disaster
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={self}}
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 238, 254)	-- options: nothing, Battle, nothing
			return end--if
		end,
	},
	[338] = {	--  0x0fb8a5-0x0fb963 Blue Drgn
		act=|:|do
			if not battleFlagGet(288)
			then
				doAttack(141)	-- CleanSweep
				battleFlagSet(288, true)
			return end--if
			if battleTimer() < 40
			then
				resetBattleTimer()
				doAttack(141)	-- CleanSweep
			return end--if
			if not battleFlagGet(289)
			and 0 ~= targetStatus(characterFormationSlot[0]) & (1 << 0x0213)
			and 0 == targetStatus(self) & (1 << 0x13)
			and 0 == targetStatus(self) & (1 << 0x16)
			then
				setTargets(self)
				doAttack(25)	-- 🔵Slow
				setTargets(characterFormationSlot[0])
				doAttack(158)	-- Rippler
				battleFlagSet(289, true)
			return end--if
			if not battleFlagGet(289)
			and 0 ~= targetStatus(characterFormationSlot[1]) & (1 << 0x0213)
			and 0 == targetStatus(self) & (1 << 0x13)
			and 0 == targetStatus(self) & (1 << 0x16)
			then
				setTargets(self)
				doAttack(25)	-- 🔵Slow
				setTargets(characterFormationSlot[1])
				doAttack(158)	-- Rippler
				battleFlagSet(289, true)
			return end--if
			if not battleFlagGet(289)
			and 0 ~= targetStatus(characterFormationSlot[2]) & (1 << 0x0213)
			and 0 == targetStatus(self) & (1 << 0x13)
			and 0 == targetStatus(self) & (1 << 0x16)
			then
				setTargets(self)
				doAttack(25)	-- 🔵Slow
				setTargets(characterFormationSlot[2])
				doAttack(158)	-- Rippler
				battleFlagSet(289, true)
			return end--if
			if not battleFlagGet(289)
			and 0 ~= targetStatus(characterFormationSlot[3]) & (1 << 0x0213)
			and 0 == targetStatus(self) & (1 << 0x13)
			and 0 == targetStatus(self) & (1 << 0x16)
			then
				setTargets(self)
				doAttack(25)	-- 🔵Slow
				setTargets(characterFormationSlot[3])
				doAttack(158)	-- Rippler
				battleFlagSet(289, true)
			return end--if
			if self.hp < 16384
			then
				setTargets("nothing")
				pickAttack(238, 142, 142)	-- options: Battle, Aqua Rake, Aqua Rake
				passTurn()
				setTargets("nothing")
				pickAttack(238, 190, 190)	-- options: Battle, Flash Rain, Flash Rain
				battleFlagSet(289, false)
			return end--if
			pickAttack(238, 169, 169)	-- options: Battle, Acid Rain, Acid Rain
			passTurn()
			pickAttack(238, 238, 169)	-- options: Battle, Battle, Acid Rain
			battleFlagSet(289, false)
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={self}}
			return end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
		end,
	},
	[339] = {	--  0x0fb963-0x0fb9f5 Red Dragon
		act=|:|do
			if monsterTimer(self) > 80
			then
				resetMonsterTimer(self)
				pickAttack(204, 149, 198)	-- options: S. Cross, L.4 Flare, Flare Star
			return end--if
			if not battleFlagGet(288)
			and 0 ~= targetStatus(characterFormationSlot[0]) & (1 << 0x0217)
			then
				setTargets(characterFormationSlot[0])
				doAttack(239)	-- Special
				dialog("Remove “Rflect”")	-- 118
				battleFlagSet(288, true)
			return end--if
			if not battleFlagGet(288)
			and 0 ~= targetStatus(characterFormationSlot[1]) & (1 << 0x0217)
			then
				setTargets(characterFormationSlot[1])
				doAttack(239)	-- Special
				dialog("Remove “Rflect”")	-- 118
				battleFlagSet(288, true)
			return end--if
			if not battleFlagGet(288)
			and 0 ~= targetStatus(characterFormationSlot[2]) & (1 << 0x0217)
			then
				setTargets(characterFormationSlot[2])
				doAttack(239)	-- Special
				dialog("Remove “Rflect”")	-- 118
				battleFlagSet(288, true)
			return end--if
			if not battleFlagGet(288)
			and 0 ~= targetStatus(characterFormationSlot[3]) & (1 << 0x0217)
			then
				setTargets(characterFormationSlot[3])
				doAttack(239)	-- Special
				dialog("Remove “Rflect”")	-- 118
				battleFlagSet(288, true)
			return end--if
			if self.hp < 10240
			then
				setTargets("nothing")
				pickAttack(15, 9, 15)	-- options: 🔴Flare, 🔴Fire 3, 🔴Flare
				passTurn()
				setTargets("nothing")
				pickAttack(15, 9, 15)	-- options: 🔴Flare, 🔴Fire 3, 🔴Flare
				battleFlagSet(288, false)
			return end--if
			pickAttack(5, 179, 5)	-- options: 🔴Fire 2, Fire Ball, 🔴Fire 2
			passTurn()
			pickAttack(5, 5, 179)	-- options: 🔴Fire 2, 🔴Fire 2, Fire Ball
			battleFlagSet(288, false)
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={self}}
				battleFlagSet(288, false)
			return end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			return end--if
		end,
	},
	[340] = {	--  0x0fb9f5-0x0fba6f Piranha
		act=|:|do
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if isDead(self)
			and battleTimer() < 60
			and numEnemiesAlive() <= 0
			then
				hideMonster(self)
				setVis{visible=true, restoreHP=true, anim=4, targets={enemyFormationSlot[5]}}
			return end--if
			if numEnemiesAlive() <= 0
			and isDead(self)
			and battlePlaceAvailable(0)
			then
				hideMonster(self)
				setVis{visible=true, restoreHP=true, anim=4, targets={enemyFormationSlot[1], enemyFormationSlot[2], enemyFormationSlot[4]}}
			return end--if
			if numEnemiesAlive() <= 0
			and isDead(self)
			and battlePlaceAvailable(1)
			then
				hideMonster(self)
				setVis{visible=true, restoreHP=true, anim=4, targets={enemyFormationSlot[0], enemyFormationSlot[4]}}
			return end--if
			if numEnemiesAlive() <= 0
			and isDead(self)
			and battlePlaceAvailable(3)
			then
				hideMonster(self)
				setVis{visible=true, restoreHP=true, anim=4, targets={enemyFormationSlot[1], enemyFormationSlot[3], enemyFormationSlot[4]}}
			return end--if
			if numEnemiesAlive() <= 0
			and isDead(self)
			and battlePlaceAvailable(7)
			then
				hideMonster(self)
				setVis{visible=true, restoreHP=true, anim=4, targets={enemyFormationSlot[0], enemyFormationSlot[2]}}
			return end--if
			if numEnemiesAlive() <= 0
			and isDead(self)
			and battlePlaceAvailable(15)
			then
				hideMonster(self)
				setVis{visible=true, restoreHP=true, anim=4, targets={enemyFormationSlot[1], enemyFormationSlot[2], enemyFormationSlot[3]}}
			return end--if
		end,
	},
	[341] = {	--  0x0fba6f-0x0fba87 Rizopas
		act=|:|do
			pickAttack(238, 239, 184)	-- options: Battle, Special, Mega Volt
			pickAttack(238, 1, 1)	-- options: Battle, 🔴Ice, 🔴Ice
			passTurn()
			pickAttack(111, 238, 238)	-- options: El Nino, Battle, Battle
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
		end,
	},
	[342] = {	--  0x0fba87-0x0fbaa1 Specter
		act=|:|do
			pickAttack(1, 238, 254)	-- options: 🔴Ice, Battle, nothing
			passTurn()
			pickAttack(238, 1, 254)	-- options: Battle, 🔴Ice, nothing
			passTurn()
			pickAttack(254, 238, 189)	-- options: nothing, Battle, Raid
		end,
		react=|:|do
			if wasTargeted()
			then
				setTargets("attacker")
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
		end,
	},
	[343] = {	--  0x0fbaa1-0x0fbaba Short Arm
		act=|:|do
			if self.hp < 10112
			then
				setTargets("nothing")
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		react=|:|do
			if wasTargeted()
			then
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			return end--if
		end,
	},
	[344] = {	--  0x0fbaba-0x0fbaea Long Arm
		act=|:|do
			if self.hp < 10240
			then
				setTargets("nothing")
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
				setTargets("nothing")
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			return end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 227)	-- options: Battle, Battle, Shock Wave
			passTurn()
			pickAttack(238, 227, 227)	-- options: Battle, Shock Wave, Shock Wave
		end,
		react=|:|do
			if numEnemiesAlive() <= 0
			then
				setTargets("nothing")
				pickAttack(254, 227, 227)	-- options: nothing, Shock Wave, Shock Wave
				pickAttack(227, 254, 227)	-- options: Shock Wave, nothing, Shock Wave
				pickAttack(227, 227, 254)	-- options: Shock Wave, Shock Wave, nothing
			return end--if
		end,
	},
	[345] = {	--  0x0fbaea-0x0fbb3e Face
		act=|:|do
			if self.hp < 10240
			then
				setTargets("nothing")
				pickAttack(239, 239, 226)	-- options: Special, Special, Dread
				passTurn()
				setTargets("nothing")
				pickAttack(239, 239, 226)	-- options: Special, Special, Dread
				passTurn()
				setTargets("nothing")
				pickAttack(239, 239, 226)	-- options: Special, Special, Dread
				setTargets("nothing")
				pickAttack(239, 239, 226)	-- options: Special, Special, Dread
				passTurn()
				setTargets("nothing")
				pickAttack(226, 188, 201)	-- options: Dread, Magnitude8, R.Polarity
			return end--if
			pickAttack(201, 254, 254)	-- options: R.Polarity, nothing, nothing
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(201, 254, 254)	-- options: R.Polarity, nothing, nothing
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			setTargets("random other enemy")
			pickAttack(28, 28, 31)	-- options: 🔵Safe, 🔵Safe, 🔵Haste
			passTurn()
			setTargets("nothing")
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		react=|:|do
			if numEnemiesAlive() <= 0
			and isDead(self)
			then
				setTargets("nothing")
				doAttack(21)	-- 🔴Quake
			return end--if
		end,
	},
	[346] = {	--  0x0fbb3e-0x0fbb62 Tiger
		act=|:|do
			if self.hp < 11520
			then
				setTargets("nothing")
				pickAttack(204, 197, 198)	-- options: S. Cross, N. Cross, Flare Star
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
			pickAttack(254, 254, 254)	-- options: nothing, nothing, nothing
			passTurn()
			pickAttack(204, 198, 197)	-- options: S. Cross, Flare Star, N. Cross
			passTurn()
			pickAttack(254, 254, 254)	-- options: nothing, nothing, nothing
			passTurn()
			pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
		end,
	},
	[347] = {	--  0x0fbb62-0x0fbb8b Tools
		act=|:|do
			if self.hp < 11520
			then
				setTargets("nothing")
				pickAttack(182, 212, 181)	-- options: Diffuser, Grav Bomb, Tek Laser
				passTurn()
				setTargets("nothing")
				pickAttack(182, 221, 187)	-- options: Diffuser, Missile, Absolute 0
				passTurn()
				setTargets("nothing")
				pickAttack(175, 212, 187)	-- options: Delta Hit, Grav Bomb, Absolute 0
			return end--if
			pickAttack(182, 212, 181)	-- options: Diffuser, Grav Bomb, Tek Laser
			passTurn()
			pickAttack(182, 221, 180)	-- options: Diffuser, Missile, Atomic Ray
			passTurn()
			pickAttack(175, 212, 180)	-- options: Delta Hit, Grav Bomb, Atomic Ray
		end,
	},
	[348] = {	--  0x0fbb8b-0x0fbc00 Magic
		act=|:|do
			if self.hp < 20096
			then
				setTargets("nothing")
				pickAttack(11, 11, 27)	-- options: 🔴Bolt 3, 🔴Bolt 3, 🔵Mute
				passTurn()
				setTargets("nothing")
				pickAttack(14, 15, 26)	-- options: 🔴Pearl, 🔴Flare, 🔵Rasp
				passTurn()
				setTargets("nothing")
				pickAttack(9, 6, 11)	-- options: 🔴Fire 3, 🔴Ice 2, 🔴Bolt 3
			return end--if
			if self.hp < 30720
			then
				setTargets("nothing")
				pickAttack(36, 32, 53)	-- options: 🔵Rflect, 🔵Stop, ⚪Life 3
				passTurn()
				setTargets("nothing")
				pickAttack(10, 11, 29)	-- options: 🔴Ice 3, 🔴Bolt 3, 🔵Sleep
				passTurn()
				setTargets("nothing")
				pickAttack(14, 15, 40)	-- options: 🔴Pearl, 🔴Flare, 🔵Slow 2
			return end--if
			setTargets("nothing")
			pickAttack(39, 31, 35)	-- options: 🔵Haste2, 🔵Haste, 🔵Imp
			passTurn()
			pickAttack(9, 9, 30)	-- options: 🔴Fire 3, 🔴Fire 3, 🔵Muddle
			passTurn()
			pickAttack(3, 4, 8)	-- options: 🔴Poison, 🔴Drain, 🔴Bio
			setTargets("random character")
			pickAttack(44, 254, 254)	-- options: 🔵Dispel, nothing, nothing
			pickAttack(44, 254, 254)	-- options: 🔵Dispel, nothing, nothing
		end,
		react=|:|do
			if self.hp < 5120
			and wasTargeted()
			then
				setTargets("nothing")
				pickAttack(17, 254, 254)	-- options: 🔴Quartr, nothing, nothing
				setTargets("random character")
				pickAttack(44, 44, 254)	-- options: 🔵Dispel, 🔵Dispel, nothing
				pickAttack(44, 44, 254)	-- options: 🔵Dispel, 🔵Dispel, nothing
			return end--if
			if self.hp < 10240
			and wasTargeted()
			then
				setTargets("nothing")
				pickAttack(17, 254, 254)	-- options: 🔴Quartr, nothing, nothing
			return end--if
		end,
	},
	[349] = {	--  0x0fbc00-0x0fbc13 Hit
		act=|:|do
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if isDead(self)
			then
				setTargets("nothing")
				doAttack(239)	-- Special
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
			return end--if
		end,
	},
	[350] = {	--  0x0fbc13-0x0fbc35 Girl
		act=|:|do
			if numEnemiesAlive() <= 1
			then
				setTargets("all dead enemies")
				doAttack(49)	-- ⚪Life 2
			return end--if
			pickAttack(147, 147, 254)	-- options: Pearl Wind, Pearl Wind, nothing
			passTurn()
			pickAttack(147, 239, 254)	-- options: Pearl Wind, Special, nothing
			passTurn()
			pickAttack(147, 147, 254)	-- options: Pearl Wind, Pearl Wind, nothing
			passTurn()
			pickAttack(147, 239, 254)	-- options: Pearl Wind, Special, nothing
			passTurn()
			pickAttack(147, 254, 254)	-- options: Pearl Wind, nothing, nothing
		end,
	},
	[351] = {	--  0x0fbc35-0x0fbc62 Sleep
		act=|:|do
			if self.hp < 10240
			then
				setTargets("nothing")
				doAttack(223)	-- Meteo
			return end--if
			pickAttack(22, 23, 254)	-- options: 🔴W Wind, 🔴Merton, nothing
			passTurn()
			pickAttack(238, 238, 139)	-- options: Battle, Battle, Condemned
		end,
		react=|:|do
			if isDead(self)
			then
				setTargets("nothing")
				doAttack(239)	-- Special
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			return end--if
			if self.hp < 10240
			and wasTargeted()
			then
				setTargets("nothing")
				pickAttack(223, 210, 254)	-- options: Meteo, Train, nothing
			return end--if
		end,
	},
	[352] = {	--  0x0fbc62-0x0fbc87 Hidonite
		act=|:|do
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
			passTurn()
			pickAttack(254, 238, 238)	-- options: nothing, Battle, Battle
			passTurn()
			pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			passTurn()
			pickAttack(239, 254, 238)	-- options: Special, nothing, Battle
		end,
		react=|:|do
			if isDead(self)
			then
				resetBattleTimer()
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
		end,
	},
	[353] = {	--  0x0fbc87-0x0fbcac Hidonite
		act=|:|do
			pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			passTurn()
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
			passTurn()
			pickAttack(254, 238, 238)	-- options: nothing, Battle, Battle
			passTurn()
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
		end,
		react=|:|do
			if isDead(self)
			then
				resetBattleTimer()
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
		end,
	},
	[354] = {	--  0x0fbcac-0x0fbcd1 Hidonite
		act=|:|do
			pickAttack(254, 238, 238)	-- options: nothing, Battle, Battle
			passTurn()
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
			passTurn()
			pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			passTurn()
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
		end,
		react=|:|do
			if isDead(self)
			then
				resetBattleTimer()
			return end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
		end,
	},
	[359] = {	--  0x0fbcd1-0x0fbd36 SoulSaver
		act=|:|do
			if isAlive(enemyFormationSlot[0])
			and 0 == targetStatus(self) & (1 << 0x17)
			then
				setTargets(self)
				doAttack(36)	-- 🔵Rflect
			return end--if
			if not battleFlagGet(288)
			and self.mp < 16
			then
				setTargets("nothing")
				doAttack(239)	-- Special
				battleFlagSet(288, true)
			return end--if
			if onlyOneTypeOfEnemyAlive()
			then
				pickAttack(254, 10, 11)	-- options: nothing, 🔴Ice 3, 🔴Bolt 3
				passTurn()
				pickAttack(9, 254, 11)	-- options: 🔴Fire 3, nothing, 🔴Bolt 3
				passTurn()
				pickAttack(9, 10, 254)	-- options: 🔴Fire 3, 🔴Ice 3, nothing
				battleFlagSet(288, false)
			return end--if
			setTargets(enemyFormationSlot[0])
			pickAttack(45, 254, 254)	-- options: ⚪Cure, nothing, nothing
		end,
		react=|:|do
			if battlePlaceAvailable(7)
			and isDead(enemyFormationSlot[3])
			then
				setVis{visible=false, allowTargeting=true, anim=8, targets={enemyFormationSlot[3]}}
				setVis{visible=true, restoreHP=true, anim=9, targets={enemyFormationSlot[3]}}
			return end--if
			if battlePlaceAvailable(15)
			and isDead(enemyFormationSlot[4])
			then
				setVis{visible=false, allowTargeting=true, anim=8, targets={enemyFormationSlot[4]}}
				setVis{visible=true, restoreHP=true, anim=9, targets={enemyFormationSlot[4]}}
			return end--if
			if wasTargeted()
			then
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			return end--if
		end,
	},
	[360] = {	--  0x0fbd36-0x0fbdb5 Ultros
		act=|:|do
			if not battleFlagGet(288)
			then
				dialog("No, really,[PAUSE]\nthis is our LAST battle![PAUSE]\nTrust me![PAUSE]")	-- 81
				battleFlagSet(288, true)
			return end--if
			if battleFlagGet(289)
			and not battleFlagGet(292)
			and battleVarGet(0) > 2
			then
				dialog("Ultros:[PAUSE]\nI was drowsing the other day[PAUSE]\nwhen Mr. Chupon gnawed on[PAUSE]\nmy head![PAUSE]\nHe needed something to[PAUSE]\npolish his teeth on![PAUSE]")	-- 86
				battleFlagSet(292, true)
			return end--if
			if battleFlagGet(289)
			and not battleFlagGet(291)
			and battleVarGet(0) > 1
			then
				dialog("Ultros:[PAUSE]\nBetter not irritate him![PAUSE]\nHe gets hungry when he's[PAUSE]\nirritated…[PAUSE]")	-- 82
				battleFlagSet(291, true)
			return end--if
			if battleFlagGet(289)
			and not battleFlagGet(290)
			and battleVarGet(0) > 0
			then
				dialog("Ultros:[PAUSE]\nMr. Chupon's taciturn,[PAUSE]\nbut terribly powerful![PAUSE]")	-- 84
				battleFlagSet(290, true)
			return end--if
			if battleFlagGet(289)
			then
				pickAttack(238, 208, 239)	-- options: Battle, Tentacle, Special
				passTurn()
				pickAttack(238, 208, 239)	-- options: Battle, Tentacle, Special
				battleVarInc(0, 1)
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 208, 239)	-- options: Battle, Tentacle, Special
		end,
		react=|:|do
			if wasTargeted()
			and not battleFlagGet(289)
			and self.hp < 12800
			then
				dialog("Ultros:[PAUSE]\nI lose AGAIN![PAUSE]\nWell, today I've brought a pal![PAUSE]\nMr. Chupon! Come on down![PAUSE]")	-- 83
				setVis{visible=true, restoreHP=true, anim=3, targets={enemyFormationSlot[0]}}
				dialog("Chupon:[PAUSE]\nFungahhh![PAUSE]")	-- 87
				battleFlagSet(289, true)
			return end--if
		end,
	},
	[361] = {	--  0x0fbdb5-0x0fbdd8 Naughty
		act=|:|do
			if 0 ~= targetStatus(self) & (1 << 0x025)
			then
				setTargets(self)
				doAttack(35)	-- 🔵Imp
				doAttack(194)	-- Escape
			return end--if
			pickAttack(238, 207, 239)	-- options: Battle, Cold Dust, Special
			passTurn()
			pickAttack(238, 238, 6)	-- options: Battle, Battle, 🔴Ice 2
			passTurn()
			pickAttack(238, 6, 186)	-- options: Battle, 🔴Ice 2, Blizzard
		end,
		react=|:|do
			if wasTargetedWithAction("Magic")
			then
				setTargets("attacker")
				pickAttack(254, 254, 172)	-- options: nothing, nothing, Mute
			return end--if
		end,
	},
	[362] = {	--  0x0fbdd8-0x0fbdfd Phunbaba
		act=|:|do
			if not battleFlagGet(0)
			then
				makeInvisible(54)
				battleFlagSet(0, true)
			return end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(7, 7, 11)	-- options: 🔴Bolt 2, 🔴Bolt 2, 🔴Bolt 3
			passTurn()
			pickAttack(7, 144, 239)	-- options: 🔴Bolt 2, Blow Fish, Special
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
		end,
	},
	[363] = {	--  0x0fbdfd-0x0fbe22 Phunbaba
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(7, 7, 11)	-- options: 🔴Bolt 2, 🔴Bolt 2, 🔴Bolt 3
			passTurn()
			pickAttack(7, 144, 239)	-- options: 🔴Bolt 2, Blow Fish, Special
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			and self.hp < 20480
			then
				setTargets(self)
				doAttack(194)	-- Escape
			return end--if
		end,
	},
	[364] = {	--  0x0fbe22-0x0fbe50 Phunbaba
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(7, 7, 11)	-- options: 🔴Bolt 2, 🔴Bolt 2, 🔴Bolt 3
			passTurn()
			pickAttack(7, 144, 239)	-- options: 🔴Bolt 2, Blow Fish, Special
		end,
		react=|:|do
			if isDead(self)
			then
				setTargets("random character")
				doAttack(234)	-- BabaBreath
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			and self.hp < 15360
			then
				setTargets("random character")
				doAttack(234)	-- BabaBreath
				setTargets("random character")
				doAttack(234)	-- BabaBreath
				endBattle()
			return end--if
		end,
	},
	[365] = {	--  0x0fbe50-0x0fbe71 Phunbaba
		act=|:|do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(7, 7, 11)	-- options: 🔴Bolt 2, 🔴Bolt 2, 🔴Bolt 3
			passTurn()
			pickAttack(7, 144, 239)	-- options: 🔴Bolt 2, Blow Fish, Special
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			then
				pickAttack(7, 254, 254)	-- options: 🔴Bolt 2, nothing, nothing
			return end--if
		end,
	},
	[366] = {	--  0x0fbe71-0x0fbe79
		act=|:|do
			doAttack(131)	-- Fire Beam
			doBattleEvent(17)
			endBattle()
		end,
	},
	[367] = {	--  0x0fbe79-0x0fbe85
		act=|:|do
			doAttack(238)	-- Battle
		end,
		react=|:|do
			if wasTargeted()
			then
				doBattleEvent(29)
				endBattle()
			return end--if
		end,
	},
	[368] = {	--  0x0fbe85-0x0fbe93
		act=|:|do
			pickAttack(85, 238, 238)	-- options: Dispatch, Battle, Battle
		end,
		react=|:|do
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			return end--if
		end,
	},
	[369] = {	--  0x0fbe93-0x0fbeb0 Zone Eater
		act=|:|do
			pickAttack(16, 213, 213)	-- options: 🔴Demi, Engulf, Engulf
			passTurn()
			pickAttack(16, 213, 213)	-- options: 🔴Demi, Engulf, Engulf
		end,
		react=|:|do
			if wasTargetedWithAction("Magic")
			then
				pickAttack(254, 254, 213)	-- options: nothing, nothing, Engulf
			return end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(254, 254, 207)	-- options: nothing, nothing, Cold Dust
			return end--if
		end,
	},
	[370] = {	--  0x0fbeb0-0x0fbee1
		act=|:|do
			if not battleFlagGet(105)
			then
				dialog("Ooh…I'm hungry![PAUSE]")	-- 35
			return end--if
			addGauToParty()
			dialog("Uwao, aooh![PAUSE] I'm [SLEEP 11]![PAUSE]\nI'm your friend![PAUSE]\nLet's travel together![PAUSE][END]")	-- 36
			endBattleAfterGauReturnsFromVeldt()
		end,
		react=|:|do
			if wasTargetedWithItem("Dried Meat")
			and not battleFlagGet(105)
			then
				addGauToParty()
				battleFlagSet(105, true)
				doBattleEvent(13)
				endBattle()
			return end--if
			if wasTargeted()
			then
				doBattleEvent(28)
				endBattle()
			return end--if
		end,
	},
	[371] = {	--  0x0fbee1-0x0fbefe
		act=|:|do
			pickAttack(238, 238, 3)	-- options: Battle, Battle, 🔴Poison
			passTurn()
			pickAttack(238, 9, 2)	-- options: Battle, 🔴Fire 3, 🔴Bolt
			passTurn()
			pickAttack(8, 4, 8)	-- options: 🔴Bio, 🔴Drain, 🔴Bio
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=true, anim=11, targets={enemyFormationSlot[1]}}
				doBattleEvent(23)
				endBattle()
			return end--if
		end,
	},
	[372] = {	--  0x0fbefe-0x0fbf32
		act=|:|do
			if battleVarGet(0) > 3
			then
				battleVarSet(0, 0)
				setTargets(self)
				useItem("Tonic", "Potion")
			return end--if
			pickAttack(3, 5, 155)	-- options: 🔴Poison, 🔴Fire 2, Dischord
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 26, 25)	-- options: Battle, 🔵Rasp, 🔵Slow
		end,
		react=|:|do
			if isDead(self)
			then
				dialog("Look![PAUSE]\nThe, the door's opening![PAUSE]")	-- 75
				endBattle()
			return end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
				battleVarInc(0, 1)
			return end--if
		end,
	},
	[373] = {	--  0x0fbf32-0x0fbf52 Officer
		act=|:|do
			pickAttack(238, 238, 238)	-- options: Battle, Battle, Battle
		end,
		react=|:|do
			if wasTargetedWithAction("Steal")
			then
				battleFlagSet(109, true)
				battleFlagSet(108, false)
				setVis{visible=false, allowTargeting=true, anim=0, targets={enemyFormationSlot[2]}}
				setVis{visible=true, restoreHP=true, anim=0, targets={enemyFormationSlot[3]}}
				doBattleEvent(14)
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[2]}}
			return end--if
		end,
	},
	[374] = {	--  0x0fbf52-0x0fbf5d Cadet
		act=|:|do
			if battleIndex[15131]
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			return end--if
		end,
	},
	[375] = {	--  0x0fbf5d-0x0fbf60
		act=|:|do
			doAttack(238)	-- Battle
		end,
	},
	[376] = {	--  0x0fbf60-0x0fbf63
		act=|:|do
			doAttack(238)	-- Battle
		end,
	},
	[377] = {	--  0x0fbf63-0x0fbf65 Soldier
	},
	[378] = {	--  0x0fbf65-0x0fbf71
		act=|:|do
			setTargets(43)
			doAttack(0)	-- 🔴Fire
			doAttack(5)	-- 🔴Fire 2
			doAttack(9)	-- 🔴Fire 3
			doBattleEvent(26)
			endBattle()
		end,
	},
	[379] = {	--  0x0fbf71-0x0fbfb3
		act=|:|do
			makeUntargetable(54)
			if battleIndex[32795]
			then
				doBattleEvent(19)
				setVis{visible=false, allowTargeting=false, anim=0, targets={enemyFormationSlot[0]}}
			return end--if
			if battleIndex[33051]
			then
				doBattleEvent(20)
				endBattle()
			return end--if
			if battleIndex[33307]
			then
				doBattleEvent(21)
				endBattle()
			return end--if
			if battleIndex[34075]
			then
				doBattleEvent(24)
				endBattle()
			return end--if
			if battleIndex[34331]
			then
				doBattleEvent(25)
				endBattle()
			return end--if
			if battleIndex[35099]
			then
				doBattleEvent(30)
				endBattle()
			return end--if
		end,
	},
	[380] = {	--  0x0fbfb3-0x0fbfb6
		act=|:|do
			doAttack(238)	-- Battle
		end,
	},
	[381] = {	--  0x0fbfb6-0x0fc043 Atma
		act=|:|do
			if battleFlagGet(288)
			then
				dialog("Unknown light surrounded Atma![PAUSE]")	-- 131
				anim(12, 1, 0)
				pickAttack(254, 254, 254)	-- options: nothing, nothing, nothing
				passTurn()
				anim(12, 1, 0)
				pickAttack(254, 254, 254)	-- options: nothing, nothing, nothing
				passTurn()
				anim(11, 1, 0)
				setTargets("nothing")
				doAttack(20)	-- 🔴Ultima
				battleFlagSet(288, false)
			return end--if
			if self.hp < 32640
			then
				setTargets("nothing")
				pickAttack(9, 141, 21)	-- options: 🔴Fire 3, CleanSweep, 🔴Quake
				passTurn()
				setTargets("nothing")
				pickAttack(9, 19, 198)	-- options: 🔴Fire 3, 🔴Meteor, Flare Star
				passTurn()
				setTargets("nothing")
				pickAttack(19, 21, 141)	-- options: 🔴Meteor, 🔴Quake, CleanSweep
				passTurn()
				setTargets("nothing")
				pickAttack(9, 9, 198)	-- options: 🔴Fire 3, 🔴Fire 3, Flare Star
			return end--if
			if not battleFlagGet(291)
			then
				dialog("I'm Atma……[PAUSE]\nLeft here since birth…[PAUSE]\nForgotten in the river of time…[PAUSE]\nI've had an eternity to…[PAUSE]\nponder the meaning of things…[PAUSE]\nAnd now I have an answer…[PAUSE]")	-- 139
				anim(11, 1, 0)
				battleFlagSet(291, true)
			return end--if
			pickAttack(9, 10, 204)	-- options: 🔴Fire 3, 🔴Ice 3, S. Cross
			passTurn()
			pickAttack(11, 10, 9)	-- options: 🔴Bolt 3, 🔴Ice 3, 🔴Fire 3
			passTurn()
			pickAttack(11, 11, 204)	-- options: 🔴Bolt 3, 🔴Bolt 3, S. Cross
			passTurn()
			pickAttack(9, 197, 197)	-- options: 🔴Fire 3, N. Cross, N. Cross
		end,
		react=|:|do
			if isDead(self)
			then
				setVis{visible=false, allowTargeting=false, anim=12, targets={"all enemies"}}
			return end--if
			if wasTargeted()
			and not battleFlagGet(288)
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
				battleVarInc(3, 1)
			return end--if
			if battleVarGet(3) > 12
			then
				battleFlagSet(288, true)
				battleVarSet(3, 0)
			return end--if
		end,
	},
	[382] = {	--  0x0fc043-0x0fc046
		act=|:|do
			doAttack(238)	-- Battle
		end,
	},
	[383] = {	--  0x0fc046-0x0fc050
		act=|:|do
			doAttack(238)	-- Battle
		end,
	},
}
