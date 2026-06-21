--[[
md5	544311e104805e926083acf29ec664da
sha256	10eccc5d2fab81346dd759f6be478dcb682eef981e8d3d662da176e1f9a996bc

--]]
monsterScripts = {
	[0] = {	--  0x0f8700-0x0f8706 Guard
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[25] = {	--  0x0f8706-0x0f8716 Lobo
		think=||do
			if randomTarget().level > 7
			then
				pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[27] = {	--  0x0f8716-0x0f872a Vomammoth
		think=||do
			if randomTarget().level > 5
			then
				setTarget(67)
				doAttack(186)	-- Blizzard
				passTurn()
				pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[19] = {	--  0x0f872a-0x0f8735 Were-Rat
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
		counter=||do
		end,
	},
	[70] = {	--  0x0f8735-0x0f8745 Vaporite
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
		counter=||do
		end,
	},
	[77] = {	--  0x0f8745-0x0f8756 Repo Man
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
		end,
		counter=||do
			if wasTargeted()
			then
				setTarget(self)
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[100] = {	--  0x0f8756-0x0f8770 Marshal
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 239, 239)	-- options: Battle, Special, Special
			end--if
			setTarget(68)
			pickAttack(238, 173, 238)	-- options: Battle, Net, Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(173, 173, 238)	-- options: Net, Net, Battle
			passTurn()
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[23] = {	--  0x0f8770-0x0f877b Leafer
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[40] = {	--  0x0f877b-0x0f8786 Dark Wind
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[92] = {	--  0x0f8786-0x0f878c Sand Ray
		think=||do
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
		counter=||do
		end,
	},
	[93] = {	--  0x0f878c-0x0f879a Areneid
		think=||do
			if getObj(0).level > 7
			then
				pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
				passTurn()
				doAttack(238)	-- Battle
			end--if
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[46] = {	--  0x0f879a-0x0f87a5 Hornet
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[98] = {	--  0x0f87a5-0x0f87b0 Crawly
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(239, 238, 254)	-- options: Special, Battle, nothing
		end,
		counter=||do
		end,
	},
	[99] = {	--  0x0f87b0-0x0f87bb Bleary
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[18] = {	--  0x0f87bb-0x0f87c1 Rhodox
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[21] = {	--  0x0f87c1-0x0f87d4 Rhinotaur
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if wasTargetedWithAction("Magic")
			then
				pickAttack(184, 254, 254)	-- options: Mega Volt, nothing, nothing
			end--if
		end,
	},
	[168] = {	--  0x0f87d4-0x0f87e3 GreaseMonk
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 239, 239)	-- options: Battle, Special, Special
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[11] = {	--  0x0f87e3-0x0f87ee Brawler
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[50] = {	--  0x0f87ee-0x0f87fe Trilium
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[122] = {	--  0x0f87fe-0x0f880e Tusker
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[134] = {	--  0x0f880e-0x0f8824 Cirpius
		think=||do
			if numEnemiesAlive() <= 1
			then
				doAttack(238)	-- Battle
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[34] = {	--  0x0f8824-0x0f8848 Pterodon
		think=||do
			if var[0] > 3
			then
				battleVarSet(0, 0)
				setTarget(14)
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			end--if
			doAttack(238)	-- Battle
			battleVarInc(0, 1)
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			battleVarInc(0, 1)
			passTurn()
			pickAttack(238, 238, 179)	-- options: Battle, Battle, Fire Ball
			battleVarInc(0, 1)
		end,
		counter=||do
		end,
	},
	[56] = {	--  0x0f8848-0x0f885c Nautiloid
		think=||do
			if var[0] > 3
			then
				battleVarSet(0, 0)
				setTarget(14)
				doAttack(238)	-- Battle
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			battleVarInc(0, 1)
		end,
		counter=||do
		end,
	},
	[57] = {	--  0x0f885c-0x0f8875 Exocite
		think=||do
			if var[0] > 3
			then
				battleVarSet(0, 0)
				setTarget(14)
				doAttack(238)	-- Battle
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			battleVarInc(0, 1)
		end,
		counter=||do
		end,
	},
	[159] = {	--  0x0f8875-0x0f889b HeavyArmor
		think=||do
			if not battleFlagGet(0)
			and targetIsValid(6)
			then
				battleFlagSet(0)
				setTarget(self)
				doAttack(191)	-- TekBarrier
			end--if
			if numPartyAlive() >= 4
			then
				pickAttack(238, 181, 239)	-- options: Battle, Tek Laser, Special
				passTurn()
				pickAttack(238, 238, 221)	-- options: Battle, Battle, Missile
			end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 181, 239)	-- options: Battle, Tek Laser, Special
		end,
		counter=||do
		end,
	},
	[17] = {	--  0x0f889b-0x0f88a8 Commander
		think=||do
			if numEnemiesAlive() <= 1
			then
				doAttack(239)	-- Special
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			end--if
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[113] = {	--  0x0f88a8-0x0f88c0 Vector Pup
		think=||do
			if numEnemiesAlive() <= 1
			then
				setTarget(self)
				doAttack(194)	-- Escape
			end--if
			doAttack(238)	-- Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[54] = {	--  0x0f88c0-0x0f88d0 Trilobiter
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[148] = {	--  0x0f88d0-0x0f88dc Primordite
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[245] = {	--  0x0f88dc-0x0f88ec Gold Bear
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[96] = {	--  0x0f88ec-0x0f88f7 Dark Side
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[182] = {	--  0x0f88f7-0x0f8904 Spectre
		think=||do
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			passTurn()
			pickAttack(0, 1, 2)	-- options: 🔴Fire, 🔴Ice, 🔴Bolt
			passTurn()
			doAttack(239)	-- Special
		end,
		counter=||do
		end,
	},
	[207] = {	--  0x0f8904-0x0f890f Rinn
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[239] = {	--  0x0f890f-0x0f891a 1st Class
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[244] = {	--  0x0f891a-0x0f8925 Wild Rat
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[24] = {	--  0x0f8925-0x0f8935 Stray Cat
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[41] = {	--  0x0f8935-0x0f894e Beakor
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
			if wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[47] = {	--  0x0f894e-0x0f8959 CrassHoppr
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[118] = {	--  0x0f8959-0x0f8964 Rhobite
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[1] = {	--  0x0f8964-0x0f896f Soldier
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
			if wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[2] = {	--  0x0f896f-0x0f897a Templar
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
			if wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[26] = {	--  0x0f897a-0x0f8992 Doberman
		think=||do
			if numEnemiesAlive() <= 1
			then
				setTarget(self)
				doAttack(194)	-- Escape
			end--if
			doAttack(238)	-- Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			end--if
		end,
	},
	[66] = {	--  0x0f8992-0x0f89aa M-TekArmor
		think=||do
			pickAttack(239, 239, 181)	-- options: Special, Special, Tek Laser
		end,
		counter=||do
			if battleFlagGet(97)
			and wasTargetedWithAction("Magic")
			and not battleFlagGet(73)
			then
				battleFlagToggle(73)
				doBattleEvent(6)
				doAttack(6)	-- 🔴Ice 2
			end--if
		end,
	},
	[68] = {	--  0x0f89aa-0x0f8a17 Telstar
		think=||do
			if monsterTimer() < 200
			and not battleFlagGet(0)
			then
				battleFlagSet(0)
				playSound(241, 48)
				dialog("Alarm's ringing!F")	-- 68
				showAndSetHPToMax{target=59, anim=3}
				misc(0, 0)
			end--if
			if monsterTimer() < 80
			and not battleFlagGet(1)
			then
				battleFlagSet(1)
				playSound(241, 48)
				dialog("Alarm's ringing!F")	-- 68
				showAndSetHPToMax{target=27, anim=3}
			end--if
			if monsterTimer() < 25
			and not battleFlagGet(2)
			then
				battleFlagSet(2)
				playSound(241, 48)
				dialog("Alarm's ringing!F")	-- 68
				showAndSetHPToMax{target=11, anim=3}
			end--if
			if var[3] > 3
			then
				doAttack(155)	-- Dischord
				battleVarSet(3, 0)
			end--if
			pickAttack(238, 238, 167)	-- options: Battle, Battle, Schiller
			passTurn()
			pickAttack(238, 239, 181)	-- options: Battle, Special, Tek Laser
			passTurn()
			pickAttack(238, 238, 221)	-- options: Battle, Battle, Missile
			passTurn()
			battleVarInc(3, 1)
		end,
		counter=||do
			if wasTargetedWithAction("Blitz")
			then
				doAttack(171)	-- Megazerk
			end--if
		end,
	},
	[90] = {	--  0x0f8a17-0x0f8a22 Ghost
		think=||do
			pickAttack(0, 0, 254)	-- options: 🔴Fire, 🔴Fire, nothing
			passTurn()
			pickAttack(238, 239, 236)	-- options: Battle, Special, Fire Wall
		end,
		counter=||do
		end,
	},
	[162] = {	--  0x0f8a22-0x0f8a2d Poplium
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[8] = {	--  0x0f8a2d-0x0f8a38 Hazer
		think=||do
			pickAttack(4, 254, 254)	-- options: 🔴Drain, nothing, nothing
			passTurn()
			pickAttack(239, 4, 254)	-- options: Special, 🔴Drain, nothing
		end,
		counter=||do
		end,
	},
	[14] = {	--  0x0f8a38-0x0f8a45 Whisper
		think=||do
			setTarget(68)
			pickAttack(16, 238, 254)	-- options: 🔴Demi, Battle, nothing
			passTurn()
			pickAttack(238, 16, 254)	-- options: Battle, 🔴Demi, nothing
		end,
		counter=||do
		end,
	},
	[15] = {	--  0x0f8a45-0x0f8a56 Over-Mind
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(226, 238, 254)	-- options: Dread, Battle, nothing
		end,
		counter=||do
		end,
	},
	[79] = {	--  0x0f8a56-0x0f8a69 Bomb
		think=||do
			pickAttack(228, 254, 254)	-- options: Blaze, nothing, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(162, 254, 254)	-- options: Exploder, nothing, nothing
			end--if
		end,
	},
	[186] = {	--  0x0f8a69-0x0f8a74 StillGoing
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[58] = {	--  0x0f8a74-0x0f8a8d Anguiform
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 142)	-- options: Battle, Battle, Aqua Rake
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[89] = {	--  0x0f8a8d-0x0f8aa9 Aspik
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if wasTargetedWithAction("Fight")
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
			if wasTargeted()
			then
				pickAttack(185, 254, 254)	-- options: Giga Volt, nothing, nothing
			end--if
		end,
	},
	[94] = {	--  0x0f8aa9-0x0f8ab4 Actaneon
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[28] = {	--  0x0f8ab4-0x0f8ac1 Fidor
		think=||do
			if numEnemiesAlive() <= 1
			then
				doAttack(239)	-- Special
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
		end,
		counter=||do
		end,
	},
	[63] = {	--  0x0f8ac1-0x0f8ae6 Rider
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 165)	-- options: Battle, Battle, Virite
		end,
		counter=||do
			if wasTargetedWithAction("Steal", "Capture")
			then
				setTarget(69)
				doAttack(239)	-- Special
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(201, 254, 254)	-- options: R.Polarity, nothing, nothing
			end--if
		end,
	},
	[101] = {	--  0x0f8ae6-0x0f8af6 Trooper
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[121] = {	--  0x0f8af6-0x0f8b09 Bounty Man
		think=||do
			if numEnemiesAlive() <= 1
			then
				setTarget(self)
				doAttack(194)	-- Escape
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[120] = {	--  0x0f8b09-0x0f8b18 Red Fang
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(239, 238, 238)	-- options: Special, Battle, Battle
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[42] = {	--  0x0f8b18-0x0f8b2c Vulture
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(239, 231, 231)	-- options: Special, Shimsham, Shimsham
			end--if
			pickAttack(238, 231, 238)	-- options: Battle, Shimsham, Battle
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[108] = {	--  0x0f8b2c-0x0f8b40 Iron Fist
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 159, 159)	-- options: Battle, Stone, Stone
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[140] = {	--  0x0f8b40-0x0f8b57 Mind Candy
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if numEnemiesAlive() <= 1
			and wasTargetedWithAction("Steal", "Capture")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[144] = {	--  0x0f8b57-0x0f8b68 Over Grunk
		think=||do
			if numEnemiesAlive() <= 1
			then
				doAttack(238)	-- Battle
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[35] = {	--  0x0f8b68-0x0f8b76 FossilFang
		think=||do
			pickAttack(238, 105, 239)	-- options: Battle, Sand Storm, Special
		end,
		counter=||do
			if wasTargetedWithAction("Fight")
			then
				pickAttack(105, 254, 254)	-- options: Sand Storm, nothing, nothing
			end--if
		end,
	},
	[78] = {	--  0x0f8b76-0x0f8b93 Harvester
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			useItem("Potion", "Potion")
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			throwItem("🔪MithrilKnife", "🔪MithrilKnife")
		end,
		counter=||do
			if wasTargetedWithAction("Steal", "Capture")
			then
				cmd(5, 5, 6)
			end--if
		end,
	},
	[82] = {	--  0x0f8b93-0x0f8ba7 SlamDancer
		think=||do
			if onlyOneTypeOfEnemyAlive()
			then
				pickAttack(5, 6, 7)	-- options: 🔴Fire 2, 🔴Ice 2, 🔴Bolt 2
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[83] = {	--  0x0f8ba7-0x0f8bc1 HadesGigas
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				setTarget(67)
				pickAttack(188, 254, 254)	-- options: Magnitude8, nothing, nothing
			end--if
		end,
	},
	[223] = {	--  0x0f8bc1-0x0f8bcc Gabbldegak
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 38)	-- options: Battle, Battle, 🔵Vanish
		end,
		counter=||do
		end,
	},
	[115] = {	--  0x0f8bcc-0x0f8be2 Sewer Rat
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if onlyOneTypeOfEnemyAlive()
			and wasTargetedWithAction("Magic")
			then
				setTarget(self)
				doAttack(194)	-- Escape
			end--if
		end,
	},
	[209] = {	--  0x0f8be2-0x0f8c0b Vermin
		think=||do
			if onlyOneTypeOfEnemyAlive()
			and battleIndex[28699]
			and onlyOneTypeOfEnemyAlive()
			then
				showAndSetHPToMax{target=23, anim=3}
			end--if
			if battleIndex[28955]
			and onlyOneTypeOfEnemyAlive()
			then
				showAndSetHPToMax{target=25, anim=3}
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[170] = {	--  0x0f8c0b-0x0f8c28 Grenade
		think=||do
			pickAttack(228, 254, 239)	-- options: Blaze, nothing, Special
			passTurn()
			pickAttack(228, 179, 254)	-- options: Blaze, Fire Ball, nothing
			passTurn()
			pickAttack(228, 179, 254)	-- options: Blaze, Fire Ball, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(162, 254, 254)	-- options: Exploder, nothing, nothing
			end--if
		end,
	},
	[129] = {	--  0x0f8c28-0x0f8c41 Wyvern
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 178)	-- options: Battle, Battle, Cyclonic
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[107] = {	--  0x0f8c41-0x0f8c5a Joker
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 7, 7)	-- options: Battle, 🔴Bolt 2, 🔴Bolt 2
			end--if
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 169, 254)	-- options: Battle, Acid Rain, nothing
			passTurn()
			pickAttack(238, 169, 169)	-- options: Battle, Acid Rain, Acid Rain
		end,
		counter=||do
		end,
	},
	[123] = {	--  0x0f8c5a-0x0f8c65 Ralph
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[61] = {	--  0x0f8c65-0x0f8c7e ChickenLip
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 21)	-- options: Battle, Battle, 🔴Quake
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[141] = {	--  0x0f8c7e-0x0f8c8e WeedFeeder
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[232] = {	--  0x0f8c8e-0x0f8c9d Bug
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
			if numEnemiesAlive() <= 1
			and wasTargetedWithAction("Fight")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[65] = {	--  0x0f8c9d-0x0f8cb5 Pipsqueak
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(162, 254, 254)	-- options: Exploder, nothing, nothing
			end--if
		end,
	},
	[199] = {	--  0x0f8cb5-0x0f8cc1 Commando
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[203] = {	--  0x0f8cc1-0x0f8ccd Garm
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[357] = {	--  0x0f8ccd-0x0f8ce9 ProtoArmor
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(205, 167, 181)	-- options: Launcher, Schiller, Tek Laser
			end--if
			pickAttack(181, 181, 239)	-- options: Tek Laser, Tek Laser, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(205, 167, 254)	-- options: Launcher, Schiller, nothing
			end--if
		end,
	},
	[71] = {	--  0x0f8ce9-0x0f8d46 Flan
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 174)	-- options: Battle, Battle, Slimer
		end,
		counter=||do
			if thisEnemyIsDead()
			and battleIndex[25627]
			and battlePlaceAvailable(0)
			then
				hideAndAllowTargeting{target=0, anim=8}
				showAndSetHPToMax{target=33, anim=2}
				hideAndDisableTargeting{target=0, anim=0}
			end--if
			if thisEnemyIsDead()
			and battleIndex[25627]
			and battlePlaceAvailable(1)
			and numEnemiesAlive() <= 0
			then
				hideAndAllowTargeting{target=1, anim=8}
				showAndSetHPToMax{target=27, anim=2}
				hideAndDisableTargeting{target=1, anim=0}
			end--if
			if thisEnemyIsDead()
			and battleIndex[25627]
			and battlePlaceAvailable(31)
			and numEnemiesAlive() <= 0
			then
				hideAndAllowTargeting{target=31, anim=8}
				showAndSetHPToMax{target=27, anim=2}
				hideAndDisableTargeting{target=31, anim=0}
			end--if
		end,
	},
	[102] = {	--  0x0f8d46-0x0f8d51 General
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 46)	-- options: Battle, Battle, ⚪Cure 2
		end,
		counter=||do
		end,
	},
	[117] = {	--  0x0f8d51-0x0f8d65 Rhinox
		think=||do
			if onlyOneTypeOfEnemyAlive()
			then
				pickAttack(238, 238, 53)	-- options: Battle, Battle, ⚪Life 3
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[136] = {	--  0x0f8d65-0x0f8d71 Gobbler
		think=||do
			if numEnemiesAlive() <= 1
			then
				doAttack(231)	-- Shimsham
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[160] = {	--  0x0f8d71-0x0f8dcd Chaser
		think=||do
			if battleIndex[31515]
			and numEnemiesAlive() <= 1
			then
				battleVarSet(0, 0)
				playSound(241, 48)
				showAndSetHPToMax{target=3, anim=2}
				showAndSetHPToMax{target=7, anim=2}
				showAndSetHPToMax{target=15, anim=2}
			end--if
			setTarget(self)
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(238, 238, 112)	-- options: Battle, Battle, Plasma
			passTurn()
			pickAttack(238, 238, 155)	-- options: Battle, Battle, Dischord
			passTurn()
			pickAttack(238, 238, 181)	-- options: Battle, Battle, Tek Laser
		end,
		counter=||do
			if battleIndex[31259]
			and thisEnemyIsDead()
			then
				hideButDontEndBattle{target=0, anim=11}
				playSound(241, 48)
				showAndSetHPToMax{target=15, anim=2}
				showAndSetHPToMax{target=7, anim=2}
				showAndSetHPToMax{target=3, anim=2}
				hideAndDisableTargeting{target=0, anim=0}
			end--if
			if wasTargetedWithAction("SwdTech", "Blitz")
			then
				battleFlagSet(0)
			end--if
		end,
	},
	[45] = {	--  0x0f8dcd-0x0f8ddd Trapper
		think=||do
			pickAttack(239, 148, 254)	-- options: Special, L.5 Doom, nothing
			passTurn()
			pickAttack(239, 149, 254)	-- options: Special, L.4 Flare, nothing
			passTurn()
			pickAttack(239, 150, 254)	-- options: Special, L.3 Muddle, nothing
		end,
		counter=||do
		end,
	},
	[6] = {	--  0x0f8ddd-0x0f8de8 Mag Roader
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(0, 5, 5)	-- options: 🔴Fire, 🔴Fire 2, 🔴Fire 2
		end,
		counter=||do
		end,
	},
	[175] = {	--  0x0f8de8-0x0f8df3 Mag Roader
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(1, 6, 6)	-- options: 🔴Ice, 🔴Ice 2, 🔴Ice 2
		end,
		counter=||do
		end,
	},
	[258] = {	--  0x0f8df3-0x0f8e0f Mega Armor
		think=||do
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(181, 181, 254)	-- options: Tek Laser, Tek Laser, nothing
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(221, 221, 254)	-- options: Missile, Missile, nothing
			end--if
		end,
	},
	[194] = {	--  0x0f8e0f-0x0f8e1f Sp Forces
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[150] = {	--  0x0f8e1f-0x0f8e2c Cephaler
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(208, 254, 254)	-- options: Tentacle, nothing, nothing
		end,
		counter=||do
		end,
	},
	[29] = {	--  0x0f8e2c-0x0f8e45 Baskervor
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(203, 254, 254)	-- options: Sneeze, nothing, nothing
			end--if
		end,
	},
	[31] = {	--  0x0f8e45-0x0f8e65 Chimera
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 186)	-- options: Battle, Battle, Blizzard
				passTurn()
				pickAttack(238, 238, 179)	-- options: Battle, Battle, Fire Ball
				passTurn()
				pickAttack(238, 238, 178)	-- options: Battle, Battle, Cyclonic
			end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 142)	-- options: Battle, Battle, Aqua Rake
		end,
		counter=||do
		end,
	},
	[222] = {	--  0x0f8e65-0x0f8e82 Balloon
		think=||do
			pickAttack(254, 238, 238)	-- options: nothing, Battle, Battle
			passTurn()
			pickAttack(254, 238, 238)	-- options: nothing, Battle, Battle
			passTurn()
			pickAttack(254, 254, 162)	-- options: nothing, nothing, Exploder
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasHitByElement(1)
			then
				pickAttack(162, 239, 254)	-- options: Exploder, Special, nothing
			end--if
		end,
	},
	[184] = {	--  0x0f8e82-0x0f8e8d Slurm
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
		counter=||do
		end,
	},
	[208] = {	--  0x0f8e8d-0x0f8e95 Insecare
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[214] = {	--  0x0f8e95-0x0f8ea5 Adamanchyt
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if wasTargetedWithAction("Fight")
			then
				pickAttack(203, 254, 254)	-- options: Sneeze, nothing, nothing
			end--if
		end,
	},
	[235] = {	--  0x0f8ea5-0x0f8eb5 Abolisher
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(147)	-- Pearl Wind
		end,
		counter=||do
		end,
	},
	[238] = {	--  0x0f8eb5-0x0f8ecd Mandrake
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if wasTargeted()
			then
				pickAttack(189, 254, 254)	-- options: Raid, nothing, nothing
			end--if
		end,
	},
	[179] = {	--  0x0f8ecd-0x0f8ee7 Coelecite
		think=||do
			if numEnemiesAlive() <= 1
			then
				doAttack(238)	-- Battle
			end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if numEnemiesAlive() <= 1
			and thisEnemyIsDead()
			then
				pickAttack(188, 254, 254)	-- options: Magnitude8, nothing, nothing
			end--if
		end,
	},
	[72] = {	--  0x0f8ee7-0x0f8f03 Ing
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 235)	-- options: Battle, Battle, Lifeshaver
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			and numEnemiesAlive() <= 1
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[110] = {	--  0x0f8f03-0x0f8f1a Apparite
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(163, 254, 254)	-- options: Imp Song, nothing, nothing
			end--if
		end,
	},
	[130] = {	--  0x0f8f1a-0x0f8f2f Zombone
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[229] = {	--  0x0f8f2f-0x0f8f52 Lich
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(9, 9, 254)	-- options: 🔴Fire 3, 🔴Fire 3, nothing
			end--if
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
		counter=||do
		end,
	},
	[67] = {	--  0x0f8f52-0x0f8f66 Sky Armor
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(239, 181, 221)	-- options: Special, Tek Laser, Missile
			end--if
			pickAttack(181, 181, 254)	-- options: Tek Laser, Tek Laser, nothing
			passTurn()
			pickAttack(181, 239, 254)	-- options: Tek Laser, Special, nothing
		end,
		counter=||do
		end,
	},
	[227] = {	--  0x0f8f66-0x0f8f75 Spit Fire
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(182, 254, 254)	-- options: Diffuser, nothing, nothing
			end--if
			pickAttack(187, 239, 254)	-- options: Absolute 0, Special, nothing
		end,
		counter=||do
		end,
	},
	[32] = {	--  0x0f8f75-0x0f8f90 Behemoth
		think=||do
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
		counter=||do
			if wasTargetedWithAction("Summon")
			then
				pickAttack(223, 223, 254)	-- options: Meteo, Meteo, nothing
			end--if
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			end--if
		end,
	},
	[12] = {	--  0x0f8f90-0x0f8fa7 Apokryphos
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(148, 149, 150)	-- options: L.5 Doom, L.4 Flare, L.3 Muddle
			end--if
		end,
	},
	[3] = {	--  0x0f8fa7-0x0f8fc6 Ninja
		think=||do
			pickAttack(81, 82, 238)	-- options: Fire Skean, Water Edge, Battle
			passTurn()
			pickAttack(81, 238, 83)	-- options: Fire Skean, Battle, Bolt Edge
			passTurn()
			pickAttack(238, 82, 83)	-- options: Battle, Water Edge, Bolt Edge
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				setTarget(self)
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[74] = {	--  0x0f8fc6-0x0f8fd5 Brainpan
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 144)	-- options: Battle, Battle, Blow Fish
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[164] = {	--  0x0f8fd5-0x0f8fe5 Misfit
		think=||do
			pickAttack(238, 238, 235)	-- options: Battle, Battle, Lifeshaver
			passTurn()
			pickAttack(238, 235, 235)	-- options: Battle, Lifeshaver, Lifeshaver
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		counter=||do
		end,
	},
	[216] = {	--  0x0f8fe5-0x0f8ff4 Wirey Drgn
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 178)	-- options: Battle, Battle, Cyclonic
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[131] = {	--  0x0f8ff4-0x0f9016 Dragon
		think=||do
			pickAttack(238, 238, 146)	-- options: Battle, Battle, Revenge
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 186)	-- options: Battle, Battle, Blizzard
			passTurn()
			pickAttack(238, 238, 207)	-- options: Battle, Battle, Cold Dust
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(203, 254, 254)	-- options: Sneeze, nothing, nothing
			end--if
		end,
	},
	[174] = {	--  0x0f9016-0x0f9029 Gigantos
		think=||do
			doAttack(239)	-- Special
			doAttack(239)	-- Special
			doAttack(239)	-- Special
			passTurn()
			doAttack(238)	-- Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(239)	-- Special
			end--if
		end,
	},
	[114] = {	--  0x0f9029-0x0f902f Peepers
		think=||do
			pickAttack(238, 147, 239)	-- options: Battle, Pearl Wind, Special
		end,
		counter=||do
		end,
	},
	[178] = {	--  0x0f902f-0x0f9032 EarthGuard
		think=||do
			doAttack(239)	-- Special
		end,
		counter=||do
		end,
	},
	[213] = {	--  0x0f9032-0x0f903d Black Drgn
		think=||do
			pickAttack(238, 238, 105)	-- options: Battle, Battle, Sand Storm
			passTurn()
			pickAttack(238, 239, 105)	-- options: Battle, Special, Sand Storm
		end,
		counter=||do
		end,
	},
	[33] = {	--  0x0f903d-0x0f905b Mesosaur
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 239, 239)	-- options: Battle, Special, Special
			end--if
			setTarget(self)
			pickAttack(194, 194, 254)	-- options: Escape, Escape, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[49] = {	--  0x0f905b-0x0f906e Gilomantis
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[124] = {	--  0x0f906e-0x0f9080 Chitonid
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(203, 254, 254)	-- options: Sneeze, nothing, nothing
			end--if
		end,
	},
	[152] = {	--  0x0f9080-0x0f9095 Gigan Toad
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 174)	-- options: Battle, Battle, Slimer
			passTurn()
			pickAttack(238, 238, 158)	-- options: Battle, Battle, Rippler
		end,
		counter=||do
		end,
	},
	[202] = {	--  0x0f9095-0x0f909d Lunaris
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[230] = {	--  0x0f909d-0x0f90b4 Osprey
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(231, 254, 254)	-- options: Shimsham, nothing, nothing
			end--if
		end,
	},
	[44] = {	--  0x0f90b4-0x0f90ca HermitCrab
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 173)	-- options: Battle, Battle, Net
		end,
		counter=||do
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[163] = {	--  0x0f90ca-0x0f90ef Intangir
		think=||do
			if self.hp < 1280
			then
				setTarget(self)
				doAttack(194)	-- Escape
			end--if
			if battleFlagGet(288)
			then
				doAttack(223)	-- Meteo
				setTarget(self)
				doAttack(239)	-- Special
				battleFlagClear(288)
			end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				doAttack(223)	-- Meteo
			end--if
			if wasTargeted()
			then
				battleFlagSet(288)
			end--if
		end,
	},
	[225] = {	--  0x0f90ef-0x0f9101 Scorpion
		think=||do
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
		counter=||do
		end,
	},
	[192] = {	--  0x0f9101-0x0f9119 Pm Stalker
		think=||do
			pickAttack(238, 238, 4)	-- options: Battle, Battle, 🔴Drain
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(4, 254, 254)	-- options: 🔴Drain, nothing, nothing
			end--if
		end,
	},
	[48] = {	--  0x0f9119-0x0f9126 Delta Bug
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 184)	-- options: Battle, Battle, Mega Volt
		end,
		counter=||do
		end,
	},
	[60] = {	--  0x0f9126-0x0f9130 Lizard
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[53] = {	--  0x0f9130-0x0f913d Bloompire
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(8, 8, 238)	-- options: 🔴Bio, 🔴Bio, Battle
		end,
		counter=||do
		end,
	},
	[88] = {	--  0x0f913d-0x0f9152 Buffalax
		think=||do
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
		counter=||do
			if wasTargetedWithAction("Magic")
			then
				pickAttack(102, 254, 254)	-- options: Sun Bath, nothing, nothing
			end--if
		end,
	},
	[76] = {	--  0x0f9152-0x0f9174 Cactrot
		think=||do
			dialog("Bundling up somethingF")	-- 134
			passTurn()
			doAttack(144)	-- Blow Fish
			passTurn()
			dialog("Bundling up somethingF")	-- 134
			passTurn()
			doAttack(144)	-- Blow Fish
			passTurn()
			dialog("Bundling up somethingF")	-- 134
			passTurn()
			doAttack(144)	-- Blow Fish
			passTurn()
			dialog("Work load up 10 times!F")	-- 135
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
		counter=||do
		end,
	},
	[195] = {	--  0x0f9174-0x0f9186 Nohrabbit
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			doAttack(238)	-- Battle
		end,
		counter=||do
			if wasTargetedWithAction("Fight")
			then
				setTarget(68)
				pickAttack(45, 46, 51)	-- options: ⚪Cure, ⚪Cure 2, ⚪Remedy
			end--if
		end,
	},
	[185] = {	--  0x0f9186-0x0f9191 Latimeria
		think=||do
			pickAttack(188, 254, 254)	-- options: Magnitude8, nothing, nothing
			passTurn()
			pickAttack(239, 188, 188)	-- options: Special, Magnitude8, Magnitude8
		end,
		counter=||do
		end,
	},
	[151] = {	--  0x0f9191-0x0f91a6 Maliga
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[95] = {	--  0x0f91a6-0x0f91ba Sand Horse
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
			pickAttack(105, 105, 254)	-- options: Sand Storm, Sand Storm, nothing
			passTurn()
			pickAttack(239, 105, 105)	-- options: Special, Sand Storm, Sand Storm
		end,
		counter=||do
		end,
	},
	[73] = {	--  0x0f91ba-0x0f91c7 Humpty
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[75] = {	--  0x0f91c7-0x0f91d7 Cruller
		think=||do
			pickAttack(5, 238, 254)	-- options: 🔴Fire 2, Battle, nothing
			passTurn()
			pickAttack(238, 238, 174)	-- options: Battle, Battle, Slimer
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[215] = {	--  0x0f91d7-0x0f91ec Dante
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			doAttack(238)	-- Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(150, 254, 254)	-- options: L.3 Muddle, nothing, nothing
			end--if
		end,
	},
	[139] = {	--  0x0f91ec-0x0f91fc Drop
		think=||do
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				doAttack(238)	-- Battle
			end--if
		end,
	},
	[169] = {	--  0x0f91fc-0x0f9208 NeckHunter
		think=||do
			pickAttack(239, 238, 254)	-- options: Special, Battle, nothing
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[137] = {	--  0x0f9208-0x0f921d Harpiai
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 143)	-- options: Battle, Battle, Aero
			passTurn()
			pickAttack(238, 238, 147)	-- options: Battle, Battle, Pearl Wind
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[219] = {	--  0x0f921d-0x0f9246 Muus
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
			pickAttack(238, 239, 157)	-- options: Battle, Special, Pep Up
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if numEnemiesAlive() <= 1
			and wasTargetedWithAction("Magic")
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(157, 254, 254)	-- options: Pep Up, nothing, nothing
			end--if
		end,
	},
	[211] = {	--  0x0f9246-0x0f9251 Bogy
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[167] = {	--  0x0f9251-0x0f925e Deep Eye
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			setTarget(self)
			pickAttack(254, 254, 194)	-- options: nothing, nothing, Escape
		end,
		counter=||do
		end,
	},
	[62] = {	--  0x0f925e-0x0f927f Hoover
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 203)	-- options: Battle, Battle, Sneeze
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(105, 105, 254)	-- options: Sand Storm, Sand Storm, nothing
				pickAttack(105, 254, 254)	-- options: Sand Storm, nothing, nothing
			end--if
		end,
	},
	[5] = {	--  0x0f927f-0x0f92a3 Orog
		think=||do
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(8, 254, 254)	-- options: 🔴Bio, nothing, nothing
			end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
		end,
	},
	[16] = {	--  0x0f92a3-0x0f92b3 Osteosaur
		think=||do
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 238, 166)	-- options: Battle, Battle, ChokeSmoke
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[97] = {	--  0x0f92b3-0x0f92c0 Mad Oscar
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 156)	-- options: Battle, Battle, Sour Mouth
			passTurn()
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
		counter=||do
		end,
	},
	[111] = {	--  0x0f92c0-0x0f92cb PowerDemon
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 229)	-- options: Battle, Battle, Soul Out
		end,
		counter=||do
		end,
	},
	[145] = {	--  0x0f92cb-0x0f92da Exoray
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 165)	-- options: Battle, Battle, Virite
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[55] = {	--  0x0f92da-0x0f92e0 Siegfried
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[64] = {	--  0x0f92e0-0x0f92e3 Chupon
		think=||do
			doAttack(203)	-- Sneeze
		end,
		counter=||do
		end,
	},
	[84] = {	--  0x0f92e3-0x0f92ec Pug
		think=||do
			doAttack(153)	-- Step Mine
		end,
		counter=||do
			if wasTargeted()
			then
				doAttack(239)	-- Special
				doAttack(153)	-- Step Mine
			end--if
		end,
	},
	[205] = {	--  0x0f92ec-0x0f92f4 Kiwok
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[201] = {	--  0x0f92f4-0x0f92ff Poppers
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 159)	-- options: Battle, Battle, Stone
		end,
		counter=||do
		end,
	},
	[158] = {	--  0x0f92ff-0x0f9311 Tomb Thumb
		think=||do
			if numEnemiesAlive() <= 1
			then
				doAttack(163)	-- Imp Song
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			setTarget(self)
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		counter=||do
		end,
	},
	[198] = {	--  0x0f9311-0x0f9317 Ceritops
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[180] = {	--  0x0f9317-0x0f932f Anemone
		think=||do
			if numEnemiesAlive() <= 1
			then
				doAttack(185)	-- Giga Volt
			end--if
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				setTarget(self)
				doAttack(184)	-- Mega Volt
			end--if
		end,
	},
	[221] = {	--  0x0f932f-0x0f9351 Punisher
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			doAttack(239)	-- Special
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Steal")
			then
				cmd(5, 5, 254)
			end--if
		end,
	},
	[20] = {	--  0x0f9351-0x0f9368 Ursus
		think=||do
			cmd(5, 5, 254)
			passTurn()
			setTarget(self)
			doAttack(194)	-- Escape
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				cmd(5, 254, 254)
			end--if
		end,
	},
	[142] = {	--  0x0f9368-0x0f937f Luridan
		think=||do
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
		counter=||do
		end,
	},
	[242] = {	--  0x0f937f-0x0f939b Borras
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			passTurn()
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
		counter=||do
		end,
	},
	[197] = {	--  0x0f939b-0x0f93b0 Scrapper
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			end--if
		end,
	},
	[143] = {	--  0x0f93b0-0x0f93c3 Toe Cutter
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[126] = {	--  0x0f93c3-0x0f93ee Rhyos
		think=||do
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
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
		end,
	},
	[248] = {	--  0x0f93ee-0x0f93f9 Red Wolf
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[156] = {	--  0x0f93f9-0x0f940f Test Rider
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if wasTargetedWithAction("Steal", "Capture")
			then
				setTarget(69)
				doAttack(239)	-- Special
			end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
		end,
	},
	[196] = {	--  0x0f940f-0x0f9427 Wizard
		think=||do
			pickAttack(27, 41, 254)	-- options: 🔵Mute, 🔵Osmose, nothing
			passTurn()
			pickAttack(26, 32, 254)	-- options: 🔵Rasp, 🔵Stop, nothing
			passTurn()
			pickAttack(30, 29, 254)	-- options: 🔵Muddle, 🔵Sleep, nothing
		end,
		counter=||do
			if wasTargetedWithAction("Magic")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[206] = {	--  0x0f9427-0x0f9432 Nastidon
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[218] = {	--  0x0f9432-0x0f943d Psychot
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[231] = {	--  0x0f943d-0x0f9448 Mag Roader
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(1, 6, 6)	-- options: 🔴Ice, 🔴Ice 2, 🔴Ice 2
		end,
		counter=||do
		end,
	},
	[243] = {	--  0x0f9448-0x0f9452 Mag Roader
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(0, 5, 5)	-- options: 🔴Fire, 🔴Fire 2, 🔴Fire 2
		end,
		counter=||do
-- !!! battle script at 0f9448 only has 1 returns, expected 2
		end,
	},
	[119] = {	--  0x0f9452-0x0f9466 Wild Cat
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(179, 254, 254)	-- options: Fire Ball, nothing, nothing
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[146] = {	--  0x0f9466-0x0f9482 Crusher
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(235, 254, 254)	-- options: Lifeshaver, nothing, nothing
			end--if
		end,
	},
	[204] = {	--  0x0f9482-0x0f9493 Vindr
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[173] = {	--  0x0f9493-0x0f94b0 SoulDancer
		think=||do
			throwItem("🔪Dirk", "🔪MithrilKnife")
			passTurn()
			throwItem("🔪MithrilKnife", "🔪Guardian")
			passTurn()
			throwItem("🔪Air Lancet", "🔪ThiefKnife")
			passTurn()
			throwItem("🔪ThiefKnife", "🔪Assassin")
		end,
		counter=||do
			if wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[9] = {	--  0x0f94b0-0x0f94c8 Dahling
		think=||do
			pickAttack(239, 27, 254)	-- options: Special, 🔵Mute, nothing
			passTurn()
			pickAttack(6, 7, 254)	-- options: 🔴Ice 2, 🔴Bolt 2, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(46, 254, 254)	-- options: ⚪Cure 2, nothing, nothing
			end--if
		end,
	},
	[51] = {	--  0x0f94c8-0x0f94d3 Nightshade
		think=||do
			pickAttack(238, 238, 206)	-- options: Battle, Battle, Charm
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[80] = {	--  0x0f94d3-0x0f94ea Still Life
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 168)	-- options: Battle, Battle, Lullaby
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				setTarget(71)
				doAttack(139)	-- Condemned
			end--if
		end,
	},
	[116] = {	--  0x0f94ea-0x0f94fa Slatter
		think=||do
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[181] = {	--  0x0f94fa-0x0f951b Hipocampus
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(169, 254, 254)	-- options: Acid Rain, nothing, nothing
			end--if
			if wasTargeted()
			then
				pickAttack(190, 254, 254)	-- options: Flash Rain, nothing, nothing
			end--if
		end,
	},
	[105] = {	--  0x0f951b-0x0f952c Warlock
		think=||do
			if numEnemiesAlive() <= 1
			then
				doAttack(14)	-- 🔴Pearl
			end--if
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			passTurn()
			pickAttack(239, 239, 14)	-- options: Special, Special, 🔴Pearl
		end,
		counter=||do
		end,
	},
	[112] = {	--  0x0f952c-0x0f953c Displayer
		think=||do
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 238, 166)	-- options: Battle, Battle, ChokeSmoke
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[154] = {	--  0x0f953c-0x0f9550 Cluck
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 21)	-- options: Battle, Battle, 🔴Quake
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[165] = {	--  0x0f9550-0x0f955b Eland
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[200] = {	--  0x0f955b-0x0f9575 Opinicus
		think=||do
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
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(101, 254, 254)	-- options: Wind Slash, nothing, nothing
			end--if
		end,
	},
	[109] = {	--  0x0f9575-0x0f9589 Goblin
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(148, 149, 150)	-- options: L.5 Doom, L.4 Flare, L.3 Muddle
				passTurn()
				pickAttack(228, 254, 254)	-- options: Blaze, nothing, nothing
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[69] = {	--  0x0f9589-0x0f9598 Lethal Wpn
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(182, 205, 221)	-- options: Diffuser, Launcher, Missile
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[81] = {	--  0x0f9598-0x0f95a7 Boxed Set
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 223, 207)	-- options: Battle, Meteo, Cold Dust
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[166] = {	--  0x0f95a7-0x0f95b6 Enuo
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(141, 142, 239)	-- options: CleanSweep, Aqua Rake, Special
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[87] = {	--  0x0f95b6-0x0f95c5 Figaliz
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(155, 189, 239)	-- options: Dischord, Raid, Special
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[4] = {	--  0x0f95c5-0x0f95d0 Samurai
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[10] = {	--  0x0f95d0-0x0f95e4 Rain Man
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 11, 11)	-- options: Battle, 🔴Bolt 3, 🔴Bolt 3
			end--if
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 190, 190)	-- options: Battle, Flash Rain, Flash Rain
		end,
		counter=||do
		end,
	},
	[30] = {	--  0x0f95e4-0x0f9601 Suriander
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(203, 254, 254)	-- options: Sneeze, nothing, nothing
			end--if
		end,
	},
	[133] = {	--  0x0f9601-0x0f9607 Allosaurus
		think=||do
			pickAttack(239, 254, 165)	-- options: Special, nothing, Virite
		end,
		counter=||do
		end,
	},
	[177] = {	--  0x0f9607-0x0f9624 Parasite
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(185, 185, 254)	-- options: Giga Volt, Giga Volt, nothing
			end--if
		end,
	},
	[172] = {	--  0x0f9624-0x0f9641 Pan Dora
		think=||do
			pickAttack(146, 211, 254)	-- options: Revenge, Evil Toot, nothing
			passTurn()
			pickAttack(146, 187, 254)	-- options: Revenge, Absolute 0, nothing
			passTurn()
			pickAttack(211, 187, 254)	-- options: Evil Toot, Absolute 0, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[190] = {	--  0x0f9641-0x0f9658 Barb-e
		think=||do
			setTarget(68)
			doAttack(35)	-- 🔵Imp
			passTurn()
			pickAttack(4, 199, 254)	-- options: 🔴Drain, Love Token, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			end--if
		end,
	},
	[171] = {	--  0x0f9658-0x0f9668 Critic
		think=||do
			pickAttack(238, 140, 239)	-- options: Battle, Roulette, Special
			passTurn()
			pickAttack(238, 152, 168)	-- options: Battle, L? Pearl, Lullaby
			passTurn()
			pickAttack(238, 238, 139)	-- options: Battle, Battle, Condemned
		end,
		counter=||do
		end,
	},
	[149] = {	--  0x0f9668-0x0f967c Sky Cap
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(239, 181, 221)	-- options: Special, Tek Laser, Missile
			end--if
			pickAttack(181, 181, 201)	-- options: Tek Laser, Tek Laser, R.Polarity
			passTurn()
			pickAttack(181, 201, 254)	-- options: Tek Laser, R.Polarity, nothing
		end,
		counter=||do
		end,
	},
	[157] = {	--  0x0f967c-0x0f9698 PlutoArmor
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(205, 215, 181)	-- options: Launcher, Shrapnel, Tek Laser
			end--if
			pickAttack(181, 238, 239)	-- options: Tek Laser, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(205, 215, 254)	-- options: Launcher, Shrapnel, nothing
			end--if
		end,
	},
	[254] = {	--  0x0f9698-0x0f96ad Io
		think=||do
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(183, 183, 182)	-- options: WaveCannon, WaveCannon, Diffuser
		end,
		counter=||do
		end,
	},
	[39] = {	--  0x0f96ad-0x0f96bd Tyranosaur
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 19)	-- options: Battle, Battle, 🔴Meteor
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[38] = {	--  0x0f96bd-0x0f96e0 Brachosaur
		think=||do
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
		counter=||do
		end,
	},
	[59] = {	--  0x0f96e0-0x0f96f0 Reach Frog
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			cmd(22, 22, 22)
			passTurn()
			pickAttack(238, 238, 158)	-- options: Battle, Battle, Rippler
		end,
		counter=||do
		end,
	},
	[91] = {	--  0x0f96f0-0x0f96ff Crawler
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(155, 189, 239)	-- options: Dischord, Raid, Special
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[52] = {	--  0x0f96ff-0x0f971b TumbleWeed
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(235, 254, 254)	-- options: Lifeshaver, nothing, nothing
			end--if
		end,
	},
	[210] = {	--  0x0f971b-0x0f9726 Mantodea
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(239, 238, 238)	-- options: Special, Battle, Battle
		end,
		counter=||do
		end,
	},
	[153] = {	--  0x0f9726-0x0f9736 Geckorex
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[135] = {	--  0x0f9736-0x0f9743 Sprinter
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 147)	-- options: Battle, Battle, Pearl Wind
		end,
		counter=||do
		end,
	},
	[176] = {	--  0x0f9743-0x0f974e Spek Tor
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[43] = {	--  0x0f974e-0x0f976b Harpy
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 239, 143)	-- options: Battle, Special, Aero
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(238, 178, 254)	-- options: Battle, Cyclonic, nothing
			end--if
		end,
	},
	[212] = {	--  0x0f976b-0x0f9776 Prussian
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
		end,
		counter=||do
		end,
	},
	[138] = {	--  0x0f9776-0x0f978f GloomShell
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 173)	-- options: Battle, Battle, Net
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if numEnemiesAlive() <= 1
			and wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[188] = {	--  0x0f978f-0x0f97ab Phase
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 238, 144)	-- options: Battle, Battle, Blow Fish
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(144, 254, 254)	-- options: Blow Fish, nothing, nothing
			end--if
		end,
	},
	[191] = {	--  0x0f97ab-0x0f97bf Parasoul
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 111, 111)	-- options: Battle, El Nino, El Nino
			end--if
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 190, 190)	-- options: Battle, Flash Rain, Flash Rain
		end,
		counter=||do
		end,
	},
	[226] = {	--  0x0f97bf-0x0f97d3 Chaos Drgn
		think=||do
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
		counter=||do
		end,
	},
	[233] = {	--  0x0f97d3-0x0f97e3 Sea Flower
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
		end,
	},
	[236] = {	--  0x0f97e3-0x0f9805 Aquila
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 178)	-- options: Battle, Battle, Cyclonic
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(231, 254, 254)	-- options: Shimsham, nothing, nothing
			end--if
		end,
	},
	[241] = {	--  0x0f9805-0x0f9826 Necromancr
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(13, 18, 15)	-- options: 🔴Doom, 🔴X-Zone, 🔴Flare
			end--if
			pickAttack(238, 239, 254)	-- options: Battle, Special, nothing
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
			if wasTargetedWithAction("Fight")
			then
			end--if
			if wasTargeted()
			then
				pickAttack(16, 17, 254)	-- options: 🔴Demi, 🔴Quartr, nothing
			end--if
		end,
	},
	[247] = {	--  0x0f9826-0x0f983e Trixter
		think=||do
			if targetHasStatus{target=56, status=23}
			then
				pickAttack(0, 5, 9)	-- options: 🔴Fire, 🔴Fire 2, 🔴Fire 3
			end--if
			if targetHasStatus{target=67, status=23}
			then
				pickAttack(46, 36, 31)	-- options: ⚪Cure 2, 🔵Rflect, 🔵Haste
			end--if
			pickAttack(5, 254, 254)	-- options: 🔴Fire 2, nothing, nothing
		end,
		counter=||do
		end,
	},
	[36] = {	--  0x0f983e-0x0f9860 White Drgn
		think=||do
			pickAttack(14, 14, 254)	-- options: 🔴Pearl, 🔴Pearl, nothing
			pickAttack(14, 14, 254)	-- options: 🔴Pearl, 🔴Pearl, nothing
			pickAttack(14, 254, 254)	-- options: 🔴Pearl, nothing, nothing
			passTurn()
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargetedWithAction("Magic")
			then
				setTarget(67)
				pickAttack(44, 44, 254)	-- options: 🔵Dispel, 🔵Dispel, nothing
			end--if
		end,
	},
	[147] = {	--  0x0f9860-0x0f9875 Uroburos
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(8, 8, 238)	-- options: 🔴Bio, 🔴Bio, Battle
			passTurn()
			pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		counter=||do
		end,
	},
	[103] = {	--  0x0f9875-0x0f9893 Covert
		think=||do
			pickAttack(238, 238, 101)	-- options: Battle, Battle, Wind Slash
			passTurn()
			pickAttack(81, 82, 83)	-- options: Fire Skean, Water Edge, Bolt Edge
		end,
		counter=||do
			if wasTargetedWithAction("Throw")
			then
				throwItem("𖣘Shuriken", "𖣘Ninja Star")
			end--if
			if wasTargetedWithAction("Fight")
			then
				setTarget(self)
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[125] = {	--  0x0f9893-0x0f98a6 Wart Puck
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(203, 254, 254)	-- options: Sneeze, nothing, nothing
			end--if
		end,
	},
	[250] = {	--  0x0f98a6-0x0f98b1 Woolly
		think=||do
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		counter=||do
			if wasTargetedWithAction("Fight")
			then
				doAttack(238)	-- Battle
			end--if
		end,
	},
	[220] = {	--  0x0f98b1-0x0f98d3 Karkass
		think=||do
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(11, 12, 15)	-- options: 🔴Bolt 3, 🔴Break, 🔴Flare
			end--if
			if wasTargeted()
			then
				doAttack(235)	-- Lifeshaver
			end--if
		end,
	},
	[240] = {	--  0x0f98d3-0x0f98e1 Tap Dancer
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if wasTargetedWithAction("Throw")
			then
				throwItem("🗡️Enhancer", "🗡️Crystal")
			end--if
		end,
	},
	[104] = {	--  0x0f98e1-0x0f9900 Ogor
		think=||do
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		counter=||do
			if wasTargetedWithAction("Magic")
			then
				pickAttack(8, 254, 254)	-- options: 🔴Bio, nothing, nothing
			end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
		end,
	},
	[85] = {	--  0x0f9900-0x0f9950 Magic Urn
		think=||do
			if targetHasStatus{target=67, status=7}
			then
				pickAttack(48, 48, 49)	-- options: ⚪Life, ⚪Life, ⚪Life 2
				setTarget(self)
				pickAttack(194, 254, 254)	-- options: Escape, nothing, nothing
			end--if
			if targetHasStatus{target=67, status=6}
			then
				useItem("Soft", "Soft")
				setTarget(self)
				pickAttack(194, 254, 254)	-- options: Escape, nothing, nothing
			end--if
			setTarget(68)
			useItem("Remedy", "Tincture")
			setTarget(self)
			pickAttack(194, 254, 254)	-- options: Escape, nothing, nothing
			passTurn()
			setTarget(68)
			useItem("Potion", "Elixir")
			setTarget(self)
			pickAttack(194, 254, 254)	-- options: Escape, nothing, nothing
			passTurn()
			setTarget(68)
			useItem("Tincture", "Ether")
			setTarget(self)
			pickAttack(194, 254, 254)	-- options: Escape, nothing, nothing
		end,
		counter=||do
			if wasTargeted()
			then
				setTarget(self)
				pickAttack(194, 254, 254)	-- options: Escape, nothing, nothing
			end--if
		end,
	},
	[306] = {	--  0x0f9950-0x0f9963 L.10 Magic
		think=||do
			pickAttack(0, 1, 2)	-- options: 🔴Fire, 🔴Ice, 🔴Bolt
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(25, 32, 31)	-- options: 🔵Slow, 🔵Stop, 🔵Haste
			end--if
		end,
	},
	[304] = {	--  0x0f9963-0x0f997b L.20 Magic
		think=||do
			pickAttack(16, 17, 12)	-- options: 🔴Demi, 🔴Quartr, 🔴Break
			passTurn()
			pickAttack(16, 17, 18)	-- options: 🔴Demi, 🔴Quartr, 🔴X-Zone
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(26, 30, 28)	-- options: 🔵Rasp, 🔵Muddle, 🔵Safe
			end--if
		end,
	},
	[293] = {	--  0x0f997b-0x0f998e L.30 Magic
		think=||do
			pickAttack(5, 6, 7)	-- options: 🔴Fire 2, 🔴Ice 2, 🔴Bolt 2
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(35, 41, 36)	-- options: 🔵Imp, 🔵Osmose, 🔵Rflect
			end--if
		end,
	},
	[299] = {	--  0x0f998e-0x0f99a1 L.40 Magic
		think=||do
			pickAttack(4, 12, 38)	-- options: 🔴Drain, 🔴Break, 🔵Vanish
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(27, 29, 254)	-- options: 🔵Mute, 🔵Sleep, nothing
			end--if
		end,
	},
	[307] = {	--  0x0f99a1-0x0f99bb L.50 Magic
		think=||do
			pickAttack(3, 8, 13)	-- options: 🔴Poison, 🔴Bio, 🔴Doom
			passTurn()
			setTarget(56)
			pickAttack(51, 44, 44)	-- options: ⚪Remedy, 🔵Dispel, 🔵Dispel
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(33, 25, 39)	-- options: 🔵Bserk, 🔵Slow, 🔵Haste2
			end--if
		end,
	},
	[313] = {	--  0x0f99bb-0x0f99ce L.60 Magic
		think=||do
			pickAttack(21, 22, 14)	-- options: 🔴Quake, 🔴W Wind, 🔴Pearl
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(41, 40, 52)	-- options: 🔵Osmose, 🔵Slow 2, ⚪Regen
			end--if
		end,
	},
	[323] = {	--  0x0f99ce-0x0f99e1 L.70 Magic
		think=||do
			pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(29, 26, 37)	-- options: 🔵Sleep, 🔵Rasp, 🔵Shell
			end--if
		end,
	},
	[355] = {	--  0x0f99e1-0x0f9a17 L.80 Magic
		think=||do
			if targetHasStatus{target=67, status=23}
			then
				pickAttack(46, 51, 31)	-- options: ⚪Cure 2, ⚪Remedy, 🔵Haste
			end--if
			if targetHasStatus{target=56, status=23}
			then
				pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
			end--if
			pickAttack(8, 8, 3)	-- options: 🔴Bio, 🔴Bio, 🔴Poison
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			and targetHasStatus{target=67, status=23}
			then
				pickAttack(47, 45, 53)	-- options: ⚪Cure 3, ⚪Cure, ⚪Life 3
			end--if
			if wasTargeted()
			and targetHasStatus{target=56, status=23}
			then
				pickAttack(32, 44, 14)	-- options: 🔵Stop, 🔵Dispel, 🔴Pearl
			end--if
		end,
	},
	[356] = {	--  0x0f9a17-0x0f9a44 L.90 Magic
		think=||do
			pickAttack(19, 23, 15)	-- options: 🔴Meteor, 🔴Merton, 🔴Flare
			passTurn()
			pickAttack(19, 23, 15)	-- options: 🔴Meteor, 🔴Merton, 🔴Flare
			passTurn()
			pickAttack(19, 23, 15)	-- options: 🔴Meteor, 🔴Merton, 🔴Flare
			passTurn()
			setTarget(71)
			doAttack(44)	-- 🔵Dispel
			pickAttack(15, 15, 254)	-- options: 🔴Flare, 🔴Flare, nothing
			pickAttack(15, 15, 254)	-- options: 🔴Flare, 🔴Flare, nothing
			pickAttack(15, 15, 254)	-- options: 🔴Flare, 🔴Flare, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(32, 11, 53)	-- options: 🔵Stop, 🔴Bolt 3, ⚪Life 3
			end--if
		end,
	},
	[358] = {	--  0x0f9a44-0x0f9a87 MagiMaster
		think=||do
			if targetHasStatus{target=56, status=23}
			then
				pickAttack(9, 10, 11)	-- options: 🔴Fire 3, 🔴Ice 3, 🔴Bolt 3
			end--if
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
		counter=||do
			if thisEnemyIsDead()
			then
				setTarget(71)
				doAttack(20)	-- 🔴Ultima
			end--if
			if wasTargeted()
			then
				setTarget(self)
				doAttack(193)	-- WallChange
			end--if
		end,
	},
	[253] = {	--  0x0f9a87-0x0f9a8d IronHitman
		think=||do
			pickAttack(239, 155, 238)	-- options: Special, Dischord, Battle
		end,
		counter=||do
		end,
	},
	[237] = {	--  0x0f9a8d-0x0f9aa0 Junk
		think=||do
			if numEnemiesAlive() <= 1
			then
				doAttack(162)	-- Exploder
			end--if
			pickAttack(157, 162, 254)	-- options: Pep Up, Exploder, nothing
			passTurn()
			setTarget(self)
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		counter=||do
		end,
	},
	[234] = {	--  0x0f9aa0-0x0f9ab0 Fortis
		think=||do
			pickAttack(115, 179, 221)	-- options: Snowball, Fire Ball, Missile
		end,
		counter=||do
			if wasHitByElement(4)
			and wasTargeted()
			then
				doAttack(239)	-- Special
				doAttack(238)	-- Battle
			end--if
		end,
	},
	[217] = {	--  0x0f9ab0-0x0f9ac3 Dueller
		think=||do
			pickAttack(148, 149, 239)	-- options: L.5 Doom, L.4 Flare, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				pickAttack(215, 254, 254)	-- options: Shrapnel, nothing, nothing
			end--if
		end,
	},
	[246] = {	--  0x0f9ac3-0x0f9ada Innoc
		think=||do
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
		counter=||do
		end,
	},
	[252] = {	--  0x0f9ada-0x0f9b0a Sky Base
		think=||do
			doAttack(148)	-- L.5 Doom
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(13, 254, 254)	-- options: 🔴Doom, nothing, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
			end--if
			if wasTargeted()
			then
				pickAttack(177, 254, 254)	-- options: Blaster, nothing, nothing
				pickAttack(177, 254, 254)	-- options: Blaster, nothing, nothing
				pickAttack(177, 254, 254)	-- options: Blaster, nothing, nothing
				pickAttack(177, 254, 254)	-- options: Blaster, nothing, nothing
			end--if
		end,
	},
	[274] = {	--  0x0f9b0a-0x0f9c2c Guardian
		think=||do
			if battleFlagGet(289)
			then
				dialog("Included battle program!F")	-- 130
				dialog("Ran Ultros's battle program!F")	-- 126
				pickAttack(238, 208, 208)	-- options: Battle, Tentacle, Tentacle
				passTurn()
				pickAttack(238, 176, 239)	-- options: Battle, Entwine, Special
				passTurn()
				pickAttack(238, 159, 239)	-- options: Battle, Stone, Special
				passTurn()
				doAttack(176)	-- Entwine
				battleFlagClear(289)
				battleFlagClear(0)
			end--if
			if battleFlagGet(290)
			then
				dialog("Included battle program!F")	-- 130
				dialog("Ran battle program!F")	-- 127
				pickAttack(238, 227, 227)	-- options: Battle, Shock Wave, Shock Wave
				passTurn()
				pickAttack(238, 227, 227)	-- options: Battle, Shock Wave, Shock Wave
				passTurn()
				throwItem("🔪MithrilKnife", "🔱Ashura")
				useItem("Tonic", "Potion")
				useItem("Tonic", "Potion")
				useItem("Tonic", "Potion")
				setTarget(self)
				doAttack(191)	-- TekBarrier
				battleFlagClear(290)
				battleFlagClear(0)
			end--if
			if battleFlagGet(291)
			then
				dialog("Included battle program!F")	-- 130
				dialog("Ran Air Force's battle program!F")	-- 128
				pickAttack(181, 182, 182)	-- options: Tek Laser, Diffuser, Diffuser
				passTurn()
				pickAttack(181, 182, 182)	-- options: Tek Laser, Diffuser, Diffuser
				passTurn()
				pickAttack(181, 205, 205)	-- options: Tek Laser, Launcher, Launcher
				passTurn()
				dialog("Wave Cannon! Count down!!FBCount 3!F")	-- 103
				dialog("Count 2!F")	-- 60
				dialog("Count 1!F")	-- 69
				doAttack(183)	-- WaveCannon
				battleFlagClear(291)
				battleFlagClear(0)
			end--if
			if battleFlagGet(292)
			then
				dialog("Included battle program!F")	-- 130
				dialog("Ran Atma's battle program!F")	-- 129
				pickAttack(15, 223, 223)	-- options: 🔴Flare, Meteo, Meteo
				passTurn()
				pickAttack(238, 15, 15)	-- options: Battle, 🔴Flare, 🔴Flare
				passTurn()
				pickAttack(238, 223, 238)	-- options: Battle, Meteo, Battle
				passTurn()
				dialog("Vast energy focusedF")	-- 101
				anim(12, 1, 0)
				anim(12, 1, 0)
				anim(12, 1, 0)
				setTarget(71)
				doAttack(198)	-- Flare Star
				battleFlagClear(292)
				battleFlagClear(0)
			end--if
			if battleFlagGet(0)
			and var[3] > 3
			then
				battleVarSet(3, 0)
				battleVarSet(36, 0)
				battleFlagSet(292)
			end--if
			if battleFlagGet(0)
			and var[3] > 2
			then
				battleVarInc(3, 1)
				battleVarSet(36, 0)
				battleFlagSet(291)
			end--if
			if battleFlagGet(0)
			and var[3] > 1
			then
				battleVarInc(3, 1)
				battleVarSet(36, 0)
				battleFlagSet(290)
			end--if
			if battleFlagGet(0)
			and var[3] > 0
			then
				battleVarInc(3, 1)
				battleVarSet(36, 0)
				battleFlagSet(289)
			end--if
			dialog("Ran basic program!F")	-- 104
			pickAttack(238, 181, 221)	-- options: Battle, Tek Laser, Missile
			passTurn()
			pickAttack(180, 221, 181)	-- options: Atomic Ray, Missile, Tek Laser
			battleFlagSet(0)
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
		end,
	},
	[261] = {	--  0x0f9c2c-0x0f9c48 Prometheus
		think=||do
			pickAttack(239, 215, 254)	-- options: Special, Shrapnel, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(204, 254, 254)	-- options: S. Cross, nothing, nothing
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(197, 254, 254)	-- options: N. Cross, nothing, nothing
			end--if
		end,
	},
	[161] = {	--  0x0f9c48-0x0f9c64 Scullion
		think=||do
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
		counter=||do
			if thisEnemyIsDead()
			then
				doAttack(180)	-- Atomic Ray
			end--if
		end,
	},
	[251] = {	--  0x0f9c64-0x0f9c81 Veteran
		think=||do
			pickAttack(238, 139, 139)	-- options: Battle, Condemned, Condemned
			passTurn()
			pickAttack(238, 139, 238)	-- options: Battle, Condemned, Battle
			passTurn()
			pickAttack(238, 226, 226)	-- options: Battle, Dread, Dread
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(254, 254, 140)	-- options: nothing, nothing, Roulette
			end--if
		end,
	},
	[249] = {	--  0x0f9c81-0x0f9cb0 Didalos
		think=||do
			if not battleFlagGet(288)
			and targetHasStatus{target=67, status=23}
			then
				doAttack(151)	-- Reflect???
				battleFlagSet(288)
			end--if
			pickAttack(238, 148, 8)	-- options: Battle, L.5 Doom, 🔴Bio
			passTurn()
			pickAttack(16, 16, 165)	-- options: 🔴Demi, 🔴Demi, Virite
			passTurn()
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			battleFlagClear(288)
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(236, 254, 254)	-- options: Fire Wall, nothing, nothing
			end--if
		end,
	},
	[86] = {	--  0x0f9cb0-0x0f9cbf Mover
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(145, 144, 144)	-- options: Big Guard, Blow Fish, Blow Fish
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
		end,
	},
	[7] = {	--  0x0f9cbf-0x0f9ce9 Retainer
		think=||do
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
		counter=||do
			if thisEnemyIsDead()
			then
				doAttack(239)	-- Special
			end--if
		end,
	},
	[13] = {	--  0x0f9ce9-0x0f9d0d Dark Force
		think=||do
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
		counter=||do
		end,
	},
	[22] = {	--  0x0f9d0d-0x0f9d27 Steroidite
		think=||do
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
		counter=||do
		end,
	},
	[189] = {	--  0x0f9d27-0x0f9d5e Outsider
		think=||do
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
			setTarget(self)
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				throwItem("𖣘Shuriken", "𖣘Shuriken")
			end--if
			if wasTargeted()
			then
				throwItem("𖣘Ninja Star", "𖣘Tack Star")
			end--if
		end,
	},
	[193] = {	--  0x0f9d5e-0x0f9d82 Hemophyte
		think=||do
			if numEnemiesAlive() <= 1
			then
				pickAttack(227, 227, 254)	-- options: Shock Wave, Shock Wave, nothing
				pickAttack(227, 227, 254)	-- options: Shock Wave, Shock Wave, nothing
				pickAttack(227, 227, 254)	-- options: Shock Wave, Shock Wave, nothing
			end--if
			pickAttack(238, 238, 166)	-- options: Battle, Battle, ChokeSmoke
		end,
		counter=||do
			if wasTargeted()
			and thisEnemyIsDead()
			then
			end--if
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
		end,
	},
	[106] = {	--  0x0f9d82-0x0f9dc5 Madam
		think=||do
			if targetHasStatus{target=56, status=23}
			then
				doAttack(47)	-- ⚪Cure 3
			end--if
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
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				setTarget(71)
				pickAttack(46, 254, 254)	-- options: ⚪Cure 2, nothing, nothing
				pickAttack(19, 254, 254)	-- options: 🔴Meteor, nothing, nothing
			end--if
		end,
	},
	[128] = {	--  0x0f9dc5-0x0f9dcd Vectaur
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 179, 239)	-- options: Battle, Fire Ball, Special
		end,
		counter=||do
		end,
	},
	[183] = {	--  0x0f9dcd-0x0f9de6 Evil Oscar
		think=||do
			if numEnemiesAlive() <= 1
			then
				doAttack(156)	-- Sour Mouth
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[155] = {	--  0x0f9de6-0x0f9df6 Land Worm
		think=||do
			pickAttack(188, 188, 232)	-- options: Magnitude8, Magnitude8, Lode Stone
			passTurn()
			pickAttack(188, 188, 232)	-- options: Magnitude8, Magnitude8, Lode Stone
			passTurn()
			pickAttack(188, 239, 232)	-- options: Magnitude8, Special, Lode Stone
		end,
		counter=||do
		end,
	},
	[228] = {	--  0x0f9df6-0x0f9e18 Vectagoyle
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(185, 186, 228)	-- options: Giga Volt, Blizzard, Blaze
			passTurn()
			pickAttack(142, 186, 238)	-- options: Aqua Rake, Blizzard, Battle
			passTurn()
			pickAttack(142, 185, 228)	-- options: Aqua Rake, Giga Volt, Blaze
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			end--if
		end,
	},
	[132] = {	--  0x0f9e18-0x0f9e36 Brontaur
		think=||do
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
		counter=||do
		end,
	},
	[224] = {	--  0x0f9e36-0x0f9e4b GtBehemoth
		think=||do
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			passTurn()
			pickAttack(238, 238, 19)	-- options: Battle, Battle, 🔴Meteor
		end,
		counter=||do
			if wasTargeted()
			then
				setTarget(71)
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[37] = {	--  0x0f9e4b-0x0f9e7a Doom Drgn
		think=||do
			pickAttack(204, 238, 238)	-- options: S. Cross, Battle, Battle
			passTurn()
			pickAttack(204, 238, 238)	-- options: S. Cross, Battle, Battle
			passTurn()
			pickAttack(204, 238, 238)	-- options: S. Cross, Battle, Battle
			passTurn()
			pickAttack(204, 238, 238)	-- options: S. Cross, Battle, Battle
			passTurn()
			pickAttack(197, 198, 238)	-- options: N. Cross, Flare Star, Battle
			setTarget(self)
			pickAttack(239, 239, 254)	-- options: Special, Special, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
			end--if
			if wasTargeted()
			then
				setTarget(67)
				pickAttack(192, 254, 254)	-- options: Fallen One, nothing, nothing
			end--if
		end,
	},
	[187] = {	--  0x0f9e7a-0x0f9ea8 Allo Ver
		think=||do
			if monsterTimer() < 60
			then
				setTarget(67)
				doAttack(180)	-- Atomic Ray
				setTarget(67)
				doAttack(180)	-- Atomic Ray
				setTarget(67)
				doAttack(180)	-- Atomic Ray
				setTarget(67)
				doAttack(180)	-- Atomic Ray
				setTarget(67)
				doAttack(180)	-- Atomic Ray
				setTarget(67)
				doAttack(180)	-- Atomic Ray
				setTarget(67)
				doAttack(180)	-- Atomic Ray
				setTarget(67)
				doAttack(180)	-- Atomic Ray
				misc(0, 0)
			end--if
			pickAttack(13, 139, 254)	-- options: 🔴Doom, Condemned, nothing
		end,
		counter=||do
			if wasTargeted()
			then
				pickAttack(254, 254, 13)	-- options: nothing, nothing, 🔴Doom
			end--if
		end,
	},
	[127] = {	--  0x0f9ea8-0x0f9f11 SrBehemoth
		think=||do
			if targetHasStatus{target=72, status=15}
			and targetDoesntHaveStatus{target=72, status=7}
			then
				dialog("4 attacks!!")	-- 138
				setTarget(72)
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
			end--if
			if targetHasStatus{target=73, status=15}
			and targetDoesntHaveStatus{target=73, status=7}
			then
				dialog("4 attacks!!")	-- 138
				setTarget(73)
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
			end--if
			if targetHasStatus{target=74, status=15}
			and targetDoesntHaveStatus{target=74, status=7}
			then
				dialog("4 attacks!!")	-- 138
				setTarget(74)
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
			end--if
			if targetHasStatus{target=75, status=15}
			and targetDoesntHaveStatus{target=75, status=7}
			then
				dialog("4 attacks!!")	-- 138
				setTarget(75)
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
			end--if
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
			passTurn()
			pickAttack(238, 13, 238)	-- options: Battle, 🔴Doom, Battle
			passTurn()
			pickAttack(254, 223, 239)	-- options: nothing, Meteo, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=11}
			end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
		end,
	},
	[255] = {	--  0x0f9f11-0x0f9fef Pugs
		think=||do
			if battlePlaceAvailable(3)
			and var[36] > 8
			then
				doAttack(239)	-- Special
				battleVarSet(36, 0)
				hideButDontEndBattle{target=3, anim=10}
				anim(7, 4, 0)
				show{target=3, anim=10}
			end--if
			if battlePlaceAvailable(3)
			then
				anim(4, 4, 0)
				doAttack(238)	-- Battle
				battleVarInc(36, 1)
			end--if
			if battlePlaceAvailable(7)
			and var[36] > 8
			then
				doAttack(239)	-- Special
				battleVarSet(36, 0)
				hideButDontEndBattle{target=7, anim=10}
				anim(7, 8, 0)
				show{target=7, anim=10}
			end--if
			if battlePlaceAvailable(7)
			then
				anim(4, 8, 0)
				doAttack(238)	-- Battle
				battleVarInc(36, 1)
			end--if
			if battlePlaceAvailable(15)
			and var[36] > 8
			then
				doAttack(239)	-- Special
				battleVarSet(36, 0)
				hideButDontEndBattle{target=15, anim=10}
				anim(7, 16, 0)
				show{target=15, anim=10}
			end--if
			if battlePlaceAvailable(15)
			then
				anim(4, 16, 0)
				doAttack(238)	-- Battle
				battleVarInc(36, 1)
			end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target=self, anim=11}
			end--if
			if battlePlaceAvailable(3)
			and wasTargetedWithAction("Fight")
			then
				battleVarInc(0, 1)
			end--if
			if var[36] > 2
			and var[0] > 3
			then
				battleVarSet(0, 0)
				anim(3, 4, 0)
				battleVarDec(36, 1)
			end--if
			if battlePlaceAvailable(7)
			and wasTargetedWithAction("Fight")
			then
				battleVarInc(1, 1)
			end--if
			if var[36] > 2
			and var[1] > 3
			then
				battleVarSet(1, 0)
				anim(3, 8, 0)
				battleVarDec(36, 1)
			end--if
			if battlePlaceAvailable(15)
			and wasTargetedWithAction("Fight")
			then
				battleVarInc(2, 1)
			end--if
			if var[36] > 2
			and var[2] > 3
			then
				battleVarSet(2, 0)
				anim(3, 16, 0)
				battleVarDec(36, 1)
			end--if
			if wasTargetedWithAction("Magic")
			then
				setTarget(69)
				doAttack(14)	-- 🔴Pearl
			end--if
		end,
	},
	[256] = {	--  0x0f9fef-0x0fa032 Whelk
		think=||do
			if not battleFlagGet(24)
			then
				battleFlagToggle(24)
				doBattleEvent(5)
				doAttack(5)	-- 🔴Fire 2
			end--if
			if monsterTimer() < 10
			and enemyIsDead(1)
			then
				dialog("Gruuu……F")	-- 5
				show{target=1, anim=9}
				misc(0, 0)
			end--if
			if monsterTimer() < 10
			and enemyIsAlive(1)
			then
				dialog("Gruuu……F")	-- 5
				hideAndDisableTargeting{target=1, anim=8}
				misc(0, 0)
			end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				setTarget(71)
				doAttack(184)	-- Mega Volt
			end--if
		end,
	},
	[257] = {	--  0x0fa032-0x0fa05f Presenter
		think=||do
			if battleFlagGet(0)
			then
				pickAttack(254, 188, 188)	-- options: nothing, Magnitude8, Magnitude8
			end--if
			pickAttack(254, 238, 238)	-- options: nothing, Battle, Battle
			passTurn()
			pickAttack(254, 184, 144)	-- options: nothing, Mega Volt, Blow Fish
		end,
		counter=||do
			if not battleFlagGet(24)
			and thisEnemyIsDead()
			then
				battleFlagSet(24)
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 185)	-- options: nothing, nothing, Giga Volt
			end--if
		end,
	},
	[259] = {	--  0x0fa05f-0x0fa0e0 Vargas
		think=||do
			if battleFlagGet(0)
			and not battleFlagGet(4)
			and targetDoesntHaveStatus{target=5, status=8}
			then
				doAttack(239)	-- Special
				dialog("Phew…FBI tire of this!F")	-- 18
				battleFlagSet(4)
			end--if
			if battleFlagGet(4)
			and not battleFlagGet(2)
			and targetHasStatus{target=5, status=8}
			then
				battleFlagSet(2)
				dialog("Come on, CF!FBThere's no going back!F")	-- 67
			end--if
			if monsterTimer() < 50
			then
				misc(0, 0)
				dialog("Come on.F What's the matter?F")	-- 10
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
			end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(230, 230, 230)	-- options: Gale Cut, Gale Cut, Gale Cut
			passTurn()
			doAttack(238)	-- Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargetedWithFight(93, 93)
			then
				doBattleEvent(9)
				doAttack(9)	-- 🔴Fire 3
				hideAndDisableTargeting{target="all enemies", anim=11}
			end--if
			if wasTargeted()
			and self.hp < 10880
			and not battleFlagGet(0)
			then
				battleFlagSet(0)
				dialog("Enough!!FBOff with ya now!F")	-- 66
				doBattleEvent(7)
				doAttack(7)	-- 🔴Bolt 2
			end--if
			if wasTargeted()
			and battleFlagGet(0)
			and not battleFlagGet(1)
			and self.hp < 10368
			then
				doBattleEvent(8)
				doAttack(8)	-- 🔴Bio
				battleFlagSet(1)
			end--if
		end,
	},
	[260] = {	--  0x0fa0e0-0x0fa119 TunnelArmr
		think=||do
			if not battleFlagGet(0)
			then
				doBattleEvent(16)
				doAttack(16)	-- 🔴Demi
				battleFlagToggle(0)
			end--if
			if self.hp < 384
			then
				setTarget(71)
				pickAttack(238, 0, 238)	-- options: Battle, 🔴Fire, Battle
				passTurn()
				setTarget(71)
				pickAttack(181, 239, 2)	-- options: Tek Laser, Special, 🔴Bolt
			end--if
			pickAttack(238, 2, 0)	-- options: Battle, 🔴Bolt, 🔴Fire
			passTurn()
			pickAttack(3, 239, 0)	-- options: 🔴Poison, Special, 🔴Fire
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
		end,
	},
	[262] = {	--  0x0fa119-0x0fa15d GhostTrain
		think=||do
			if not battleFlagGet(0)
			then
				battleFlagToggle(0)
				pickAttack(238, 239, 211)	-- options: Battle, Special, Evil Toot
			end--if
			if var[3] > 2
			and numPartyAlive() >= 2
			then
				battleVarSet(3, 0)
				doAttack(211)	-- Evil Toot
			end--if
			if monsterTimer() < 15
			then
				misc(0, 0)
				pickAttack(169, 169, 233)	-- options: Acid Rain, Acid Rain, Scar Beam
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			battleVarInc(3, 1)
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 239)	-- options: nothing, nothing, Special
			end--if
		end,
	},
	[263] = {	--  0x0fa15d-0x0fa1f2 Dadaluma
		think=||do
			if targetDoesntHaveStatus{target=54, status=11}
			and monsterTimer() < 30
			then
				misc(0, 0)
			end--if
			if enemyIsDead(5)
			then
				playSound(64, 184)
				showAndSetHPToMax{target=5, anim=3}
			end--if
			if not battleFlagGet(0)
			and self.hp < 1920
			then
				setTarget(self)
				useItem("Potion", "Tonic")
				useItem("Potion", "Tonic")
				useItem("Potion", "Tonic")
				doAttack(28)	-- 🔵Safe
				battleFlagSet(0)
			end--if
			if var[3] > 4
			then
				setTarget(68)
				throwItem("🔪Dirk", "🔪MithrilKnife")
				setTarget(68)
				throwItem("🔪Dirk", "🔪MithrilKnife")
				battleVarSet(3, 0)
			end--if
			if var[2] > 2
			and targetDoesntHaveStatus{target=54, status=18}
			then
				setTarget(67)
				throwItem("🔪Dirk", "🔪MithrilKnife")
				passTurn()
				setTarget(68)
				cmd(22, 22, 22)
				battleVarSet(2, 0)
			end--if
			setTarget(71)
			pickAttack(238, 238, 227)	-- options: Battle, Battle, Shock Wave
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargetedWithAction("Fight")
			then
				battleVarInc(3, 1)
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
			if wasTargetedWithAction("Magic")
			then
				battleVarInc(2, 1)
				setTarget(68)
			end--if
			if wasTargetedWithAction("Steal")
			then
				cmd(5, 5, 5)
			end--if
		end,
	},
	[264] = {	--  0x0fa1f2-0x0fa261 Shiva
		think=||do
			if var[3] > 5
			then
				battleVarSet(3, 0)
				hideButDontEndBattle{target=1, anim=10}
				show{target=0, anim=10}
				hideAndDisableTargeting{target=1, anim=0}
			end--if
			if var[36] > 3
			then
				battleVarSet(36, 0)
				hideButDontEndBattle{target=1, anim=10}
				show{target=7, anim=10}
				setTarget(68)
				doAttack(36)	-- 🔵Rflect
				hideButDontEndBattle{target=7, anim=10}
				show{target=1, anim=10}
				hideAndDisableTargeting{target=7, anim=0}
			end--if
			setTarget(71)
			pickAttack(1, 1, 6)	-- options: 🔴Ice, 🔴Ice, 🔴Ice 2
			passTurn()
			pickAttack(1, 6, 186)	-- options: 🔴Ice, 🔴Ice 2, Blizzard
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				dialog("Who're you…?F")	-- 27
				showAndSetHPToMax{target=2, anim=0}
				dialog("I sensed a kindred spirit…F")	-- 28
				dialog("You have Ramuh's power…?FBWait!FBWe're…FBEspers…F")	-- 29
				misc(2, 0)
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(254, 254, 1)	-- options: nothing, nothing, 🔴Ice
				battleVarInc(36, 1)
				battleVarInc(3, 1)
			end--if
			if wasTargeted()
			then
				battleVarInc(3, 1)
				pickAttack(254, 254, 1)	-- options: nothing, nothing, 🔴Ice
			end--if
		end,
	},
	[265] = {	--  0x0fa261-0x0fa2d1 Ifrit
		think=||do
			if var[3] > 5
			then
				battleVarSet(3, 0)
				hideButDontEndBattle{target=0, anim=10}
				show{target=1, anim=10}
				hideAndDisableTargeting{target=0, anim=0}
			end--if
			if var[36] > 3
			then
				battleVarSet(36, 0)
				hideButDontEndBattle{target=0, anim=10}
				show{target=3, anim=10}
				setTarget(68)
				doAttack(9)	-- 🔴Fire 3
				hideButDontEndBattle{target=3, anim=10}
				show{target=0, anim=10}
				hideAndDisableTargeting{target=3, anim=0}
			end--if
			pickAttack(238, 0, 0)	-- options: Battle, 🔴Fire, 🔴Fire
			passTurn()
			pickAttack(238, 228, 5)	-- options: Battle, Blaze, 🔴Fire 2
			battleVarInc(2, 1)
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				dialog("I sensed a kindred spirit…F")	-- 28
				showAndSetHPToMax{target=2, anim=0}
				dialog("Who're you…?F")	-- 27
				dialog("You have Ramuh's power…?FBWait!FBWe're…FBEspers…F")	-- 29
				misc(2, 0)
			end--if
			if wasTargetedWithAction("Magic")
			then
				battleVarInc(36, 1)
				battleVarInc(3, 1)
				pickAttack(254, 254, 0)	-- options: nothing, nothing, 🔴Fire
			end--if
			if wasTargeted()
			then
				battleVarInc(3, 1)
				pickAttack(254, 254, 0)	-- options: nothing, nothing, 🔴Fire
			end--if
		end,
	},
	[266] = {	--  0x0fa2d1-0x0fa3d3 Number 024
		think=||do
			if monsterTimer() < 30
			then
				misc(0, 0)
				doAttack(193)	-- WallChange
				battleVarInc(3, 1)
			end--if
			if var[3] > 3
			then
				dialog("System error!F")	-- 0
				setTarget(self)
				pickAttack(102, 124, 24)	-- options: Sun Bath, Ice Rabbit, 🔵Scan
				passTurn()
				setTarget(self)
				pickAttack(102, 124, 24)	-- options: Sun Bath, Ice Rabbit, 🔵Scan
				passTurn()
				setTarget(self)
				pickAttack(102, 124, 24)	-- options: Sun Bath, Ice Rabbit, 🔵Scan
				battleVarSet(3, 0)
			end--if
			if wasHitWithElement(54, 1)
			then
				setTarget(71)
				pickAttack(1, 1, 6)	-- options: 🔴Ice, 🔴Ice, 🔴Ice 2
			end--if
			if wasHitWithElement(54, 2)
			then
				setTarget(71)
				pickAttack(0, 5, 179)	-- options: 🔴Fire, 🔴Fire 2, Fire Ball
			end--if
			if wasHitWithElement(54, 4)
			then
				setTarget(71)
				pickAttack(142, 169, 169)	-- options: Aqua Rake, Acid Rain, Acid Rain
			end--if
			if wasHitWithElement(54, 8)
			then
				setTarget(71)
				pickAttack(45, 45, 46)	-- options: ⚪Cure, ⚪Cure, ⚪Cure 2
			end--if
			if wasHitWithElement(54, 16)
			then
				setTarget(71)
				pickAttack(188, 188, 114)	-- options: Magnitude8, Magnitude8, Cave In
			end--if
			if wasHitWithElement(54, 32)
			then
				setTarget(71)
				pickAttack(238, 238, 201)	-- options: Battle, Battle, R.Polarity
			end--if
			if wasHitWithElement(54, 64)
			then
				setTarget(71)
				pickAttack(110, 230, 230)	-- options: Sonic Boom, Gale Cut, Gale Cut
			end--if
			if wasHitWithElement(54, 128)
			then
				setTarget(71)
				pickAttack(2, 2, 7)	-- options: 🔴Bolt, 🔴Bolt, 🔴Bolt 2
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasHitByElement(1)
			and wasHitWithElement(54, 1)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			end--if
			if wasHitByElement(2)
			and wasHitWithElement(54, 2)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			end--if
			if wasHitByElement(4)
			and wasHitWithElement(54, 4)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			end--if
			if wasHitByElement(8)
			and wasHitWithElement(54, 8)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			end--if
			if wasHitByElement(16)
			and wasHitWithElement(54, 16)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			end--if
			if wasHitByElement(32)
			and wasHitWithElement(54, 32)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			end--if
			if wasHitByElement(64)
			and wasHitWithElement(54, 64)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			end--if
			if wasHitByElement(128)
			and wasHitWithElement(54, 128)
			then
				battleVarInc(3, 1)
				doAttack(193)	-- WallChange
			end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
		end,
	},
	[267] = {	--  0x0fa3d3-0x0fa411 Number 128
		think=||do
			if not battleFlagGet(288)
			and numEnemiesAlive() <= 1
			and targetDoesntHaveStatus{target=54, status=19}
			then
				setTarget(self)
				doAttack(31)	-- 🔵Haste
				battleFlagSet(288)
			end--if
			if numEnemiesAlive() <= 1
			then
				pickAttack(238, 230, 180)	-- options: Battle, Gale Cut, Atomic Ray
				passTurn()
				pickAttack(177, 180, 227)	-- options: Blaster, Atomic Ray, Shock Wave
			end--if
			pickAttack(238, 238, 1)	-- options: Battle, Battle, 🔴Ice
			passTurn()
			pickAttack(238, 239, 173)	-- options: Battle, Special, Net
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 239)	-- options: nothing, nothing, Special
			end--if
		end,
	},
	[268] = {	--  0x0fa411-0x0fa461 Inferno
		think=||do
			if battleTimer() < 30
			and enemyIsAlive(10)
			then
				doAttack(175)	-- Delta Hit
				misc(4, 0)
			end--if
			if not battleFlagGet(288)
			and numEnemiesAlive() <= 1
			and targetDoesntHaveStatus{target=54, status=19}
			then
				setTarget(self)
				doAttack(191)	-- TekBarrier
				battleFlagSet(288)
			end--if
			if numEnemiesAlive() <= 2
			then
				pickAttack(11, 11, 19)	-- options: 🔴Bolt 3, 🔴Bolt 3, 🔴Meteor
			end--if
			pickAttack(7, 180, 180)	-- options: 🔴Bolt 2, Atomic Ray, Atomic Ray
			passTurn()
			pickAttack(185, 185, 180)	-- options: Giga Volt, Giga Volt, Atomic Ray
			passTurn()
			pickAttack(7, 180, 227)	-- options: 🔴Bolt 2, Atomic Ray, Shock Wave
			passTurn()
			pickAttack(7, 180, 227)	-- options: 🔴Bolt 2, Atomic Ray, Shock Wave
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 239)	-- options: nothing, nothing, Special
			end--if
		end,
	},
	[269] = {	--  0x0fa461-0x0fa4d1 Crane
		think=||do
			if var[1] > 3
			then
				battleVarSet(1, 0)
				setTarget(49)
				doAttack(5)	-- 🔴Fire 2
			end--if
			if not battleFlagGet(288)
			and numEnemiesAlive() <= 1
			then
				setTarget(self)
				doAttack(191)	-- TekBarrier
				battleFlagSet(288)
			end--if
			if battleTimer() < 60
			then
				misc(4, 0)
				dialog("The crane shook the deck!F")	-- 31
				doAttack(188)	-- Magnitude8
			end--if
			pickAttack(238, 2, 2)	-- options: Battle, 🔴Bolt, 🔴Bolt
			passTurn()
			pickAttack(238, 7, 239)	-- options: Battle, 🔴Bolt 2, Special
		end,
		counter=||do
			if wasHitByElement(4)
			and var[3] > 2
			then
				dialog("Electrified LV 3")	-- 49
				dialog("Unleashed electric energy!F")	-- 38
				battleVarSet(3, 0)
				setTarget(67)
				doAttack(185)	-- Giga Volt
			end--if
			if wasHitByElement(4)
			and var[3] > 1
			then
				battleVarInc(3, 1)
				dialog("Electrified LV 2")	-- 45
			end--if
			if wasHitByElement(4)
			and var[3] > 0
			then
				battleVarInc(3, 1)
				dialog("Electrified LV 1")	-- 44
			end--if
			if wasTargeted()
			then
				battleVarInc(1, 1)
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
		end,
	},
	[270] = {	--  0x0fa4d1-0x0fa541 Crane
		think=||do
			if var[0] > 3
			then
				battleVarSet(0, 0)
				setTarget(48)
				doAttack(7)	-- 🔴Bolt 2
			end--if
			if not battleFlagGet(288)
			and numEnemiesAlive() <= 1
			then
				setTarget(self)
				doAttack(191)	-- TekBarrier
				battleFlagSet(288)
			end--if
			if battleTimer() < 60
			then
				misc(4, 0)
				dialog("The crane shook the deck!F")	-- 31
				doAttack(188)	-- Magnitude8
			end--if
			pickAttack(238, 0, 0)	-- options: Battle, 🔴Fire, 🔴Fire
			passTurn()
			pickAttack(238, 5, 239)	-- options: Battle, 🔴Fire 2, Special
		end,
		counter=||do
			if wasHitByElement(1)
			and var[2] > 2
			then
				dialog("Heat source LV 3")	-- 71
				dialog("Unleashed thermal energy!F")	-- 50
				battleVarSet(2, 0)
				setTarget(67)
				doAttack(9)	-- 🔴Fire 3
			end--if
			if wasHitByElement(1)
			and var[2] > 1
			then
				battleVarInc(2, 1)
				dialog("Heat source LV 2")	-- 70
			end--if
			if wasHitByElement(1)
			and var[2] > 0
			then
				battleVarInc(2, 1)
				dialog("Heat source LV 1")	-- 51
			end--if
			if wasTargeted()
			then
				battleVarInc(0, 1)
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
		end,
	},
	[271] = {	--  0x0fa541-0x0fa568 Umaro
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 238, 186)	-- options: Battle, Battle, Blizzard
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasHitByElement(1)
			then
				setTarget(71)
				pickAttack(254, 239, 186)	-- options: nothing, Special, Blizzard
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
		end,
	},
	[272] = {	--  0x0fa568-0x0fa607 Umaro
		think=||do
			if not battleFlagGet(0)
			and not battleFlagGet(1)
			and self.hp < 10240
			then
				setTarget(self)
				useItem("Green Cherry", "Green Cherry")
				anim(0, 1, 0)
				dialog("Power 100 times up!FBDefense upFBMag Def upFBSpeed upFBRecovery upF")	-- 73
				misc(11, 22)
				misc(11, 21)
				misc(11, 19)
				misc(11, 17)
				battleFlagSet(0)
			end--if
			if var[36] > 3
			then
				cmd(22, 22, 22)
				battleVarSet(36, 0)
			end--if
			if numPartyAlive() >= 2
			and monsterTimer() < 40
			then
				misc(0, 0)
				pickAttack(115, 116, 232)	-- options: Snowball, Surge, Lode Stone
			end--if
			if numPartyAlive() >= 2
			then
				pickAttack(238, 238, 186)	-- options: Battle, Battle, Blizzard
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if not battleFlagGet(0)
			and not battleFlagGet(1)
			and wasTargetedWithItem("Green Cherry")
			then
				anim(0, 1, 0)
				dialog("Power 100 times up!FBDefense upFBMag Def upFBSpeed upFBRecovery upF")	-- 73
				misc(11, 22)
				misc(11, 21)
				misc(11, 19)
				misc(11, 17)
				battleFlagSet(1)
			end--if
			if wasTargetedWithAction("Magic")
			then
				battleVarInc(36, 1)
			end--if
			if wasHitByElement(1)
			then
				pickAttack(254, 239, 186)	-- options: nothing, Special, Blizzard
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 239)	-- options: nothing, nothing, Special
			end--if
		end,
	},
	[273] = {	--  0x0fa607-0x0fa632 Guardian
		think=||do
			if not battleFlagGet(0)
			then
				misc(1, 54)
				dialog("Won't let you pass!!F")	-- 48
				battleFlagSet(0)
			end--if
		end,
		counter=||do
			if wasTargetedWithAction("Fight")
			and var[1] > 2
			then
				battleVarSet(1, 0)
				dialog("No use!F")	-- 47
			end--if
			if wasTargetedWithAction("Fight")
			then
				battleVarInc(1, 1)
				dialog("No use!F")	-- 46
				doAttack(238)	-- Battle
			end--if
		end,
	},
	[275] = {	--  0x0fa632-0x0fa6bf Air Force
		think=||do
			if battleFlagGet(0)
			and var[1] > 6
			then
				hideAndDisableTargeting{target=7, anim=2}
				doAttack(183)	-- WaveCannon
				battleVarSet(1, 0)
			end--if
			if battleFlagGet(0)
			and var[1] > 5
			then
				dialog("Count 1!F")	-- 69
				battleVarInc(1, 1)
			end--if
			if battleFlagGet(0)
			and var[1] > 4
			then
				dialog("Count 2!F")	-- 60
				battleVarInc(1, 1)
			end--if
			if battleFlagGet(0)
			and var[1] > 3
			then
				dialog("Count 3!F")	-- 59
				battleVarInc(1, 1)
			end--if
			if battleFlagGet(0)
			and var[1] > 2
			then
				dialog("Count 4!F")	-- 58
				battleVarInc(1, 1)
			end--if
			if battleFlagGet(0)
			and var[1] > 1
			then
				dialog("Count 5!F")	-- 57
				battleVarInc(1, 1)
			end--if
			if battleFlagGet(0)
			and var[1] > 0
			then
				showAndSetHPToMax{target=7, anim=3}
				misc(11, 19)
				dialog("Air Force launched a Speck.FBA Speck absorbs magic!F")	-- 34
				dialog("Count 6!F")	-- 56
				battleVarInc(1, 1)
			end--if
			if numEnemiesAlive() <= 2
			then
				pickAttack(181, 182, 254)	-- options: Tek Laser, Diffuser, nothing
			end--if
			pickAttack(181, 181, 254)	-- options: Tek Laser, Tek Laser, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
		end,
	},
	[276] = {	--  0x0fa6bf-0x0fa6c6 Tritoch
		think=||do
			doBattleEvent(4)
			doAttack(4)	-- 🔴Drain
			misc(2, 0)
		end,
		counter=||do
		end,
	},
	[277] = {	--  0x0fa6c6-0x0fa6cd Tritoch
		think=||do
			doBattleEvent(18)
			doAttack(18)	-- 🔴X-Zone
			misc(2, 0)
		end,
		counter=||do
		end,
	},
	[278] = {	--  0x0fa6cd-0x0fa7ae FlameEater
		think=||do
			if not battleFlagGet(288)
			then
				battleFlagSet(288)
				doAttack(216)	-- Bomblet
				showAndSetHPToMax{target=59, anim=1}
			end--if
			if monsterTimer() < 15
			then
				misc(0, 0)
				battleVarInc(3, 1)
			end--if
			if var[3] > 6
			then
				battleVarSet(3, 0)
			end--if
			if var[2] > 6
			and targetDoesntHaveStatus{target=54, status=23}
			then
				setTarget(self)
				doAttack(28)	-- 🔵Safe
				doAttack(36)	-- 🔵Rflect
				battleVarSet(2, 0)
			end--if
			if not battleFlagGet(289)
			and numEnemiesAlive() <= 1
			and var[3] > 5
			then
				doAttack(216)	-- Bomblet
				showAndSetHPToMax{target=1, anim=1}
				battleFlagSet(289)
			end--if
			if not battleFlagGet(289)
			and numEnemiesAlive() <= 1
			and var[3] > 4
			then
				doAttack(216)	-- Bomblet
				showAndSetHPToMax{target=35, anim=1}
				battleFlagSet(289)
			end--if
			if not battleFlagGet(289)
			and numEnemiesAlive() <= 1
			and var[3] > 3
			then
				doAttack(216)	-- Bomblet
				showAndSetHPToMax{target=59, anim=1}
				battleFlagSet(289)
			end--if
			if not battleFlagGet(289)
			and numEnemiesAlive() <= 1
			and var[3] > 2
			then
				doAttack(216)	-- Bomblet
				showAndSetHPToMax{target=51, anim=1}
				battleFlagSet(289)
			end--if
			if not battleFlagGet(289)
			and numEnemiesAlive() <= 1
			and var[3] > 1
			then
				doAttack(216)	-- Bomblet
				showAndSetHPToMax{target=39, anim=1}
				battleFlagSet(289)
			end--if
			if targetHasStatus{target=54, status=23}
			then
				pickAttack(5, 9, 5)	-- options: 🔴Fire 2, 🔴Fire 3, 🔴Fire 2
				battleVarInc(3, 1)
				battleFlagClear(289)
			end--if
			pickAttack(0, 254, 0)	-- options: 🔴Fire, nothing, 🔴Fire
			passTurn()
			pickAttack(0, 179, 179)	-- options: 🔴Fire, Fire Ball, Fire Ball
			passTurn()
			pickAttack(0, 179, 254)	-- options: 🔴Fire, Fire Ball, nothing
			battleFlagClear(289)
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargetedWithFight(16, 17)
			then
				setTarget(67)
				pickAttack(17, 15, 17)	-- options: 🔴Quartr, 🔴Flare, 🔴Quartr
			end--if
			if wasTargeted()
			then
				battleVarInc(2, 1)
				pickAttack(254, 254, 5)	-- options: nothing, nothing, 🔴Fire 2
			end--if
		end,
	},
	[279] = {	--  0x0fa7ae-0x0fa847 AtmaWeapon
		think=||do
			if not battleFlagGet(295)
			then
				dialog("My name is Atma……FBI am pure energy…FBand as ancient as the cosmos.FBFeeble creatures,F GO!F")	-- 133
				battleFlagSet(295)
			end--if
			if battleFlagGet(288)
			then
				dialog("Vast energy focusedF")	-- 101
				misc(11, 21)
				misc(11, 22)
				misc(11, 19)
				anim(12, 1, 0)
				pickAttack(254, 254, 254)	-- options: nothing, nothing, nothing
				passTurn()
				anim(12, 1, 0)
				pickAttack(254, 254, 254)	-- options: nothing, nothing, nothing
				passTurn()
				anim(11, 1, 0)
				setTarget(71)
				doAttack(198)	-- Flare Star
				battleFlagClear(288)
				battleFlagClear(289)
			end--if
			if self.hp < 6144
			then
				setTarget(71)
				pickAttack(238, 17, 17)	-- options: Battle, 🔴Quartr, 🔴Quartr
				passTurn()
				setTarget(71)
				pickAttack(26, 22, 228)	-- options: 🔵Rasp, 🔴W Wind, Blaze
			end--if
			if self.hp < 12800
			then
				setTarget(71)
				pickAttack(8, 21, 223)	-- options: 🔴Bio, 🔴Quake, Meteo
				passTurn()
				setTarget(71)
				pickAttack(238, 239, 239)	-- options: Battle, Special, Special
				passTurn()
				setTarget(67)
				doAttack(5)	-- 🔴Fire 2
				passTurn()
				setTarget(71)
				doAttack(196)	-- Mind Blast
				battleFlagSet(288)
				battleFlagSet(289)
			end--if
			pickAttack(238, 15, 238)	-- options: Battle, 🔴Flare, Battle
			passTurn()
			pickAttack(15, 238, 228)	-- options: 🔴Flare, Battle, Blaze
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			and not battleFlagGet(289)
			and self.hp < 6144
			then
				setTarget(71)
				pickAttack(254, 15, 254)	-- options: nothing, 🔴Flare, nothing
			end--if
		end,
	},
	[280] = {	--  0x0fa847-0x0fa883 Nerapa
		think=||do
			if not battleFlagGet(288)
			then
				dialog("Mwa ha ha……FYou can't run!F")	-- 102
				setTarget(72)
				doAttack(139)	-- Condemned
				setTarget(73)
				doAttack(139)	-- Condemned
				setTarget(74)
				doAttack(139)	-- Condemned
				setTarget(75)
				doAttack(139)	-- Condemned
				battleFlagSet(288)
			end--if
			if var[0] > 6
			then
				battleVarSet(0, 0)
				doAttack(140)	-- Roulette
			end--if
			pickAttack(238, 238, 5)	-- options: Battle, Battle, 🔴Fire 2
			passTurn()
			pickAttack(238, 179, 9)	-- options: Battle, Fire Ball, 🔴Fire 3
			passTurn()
			pickAttack(238, 238, 5)	-- options: Battle, Battle, 🔴Fire 2
		end,
		counter=||do
			if wasTargetedWithAction("Fight")
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
				battleVarInc(0, 1)
			end--if
		end,
	},
	[281] = {	--  0x0fa883-0x0fa945 SrBehemoth
		think=||do
			if targetHasStatus{target=54, status=5}
			then
				setTarget(68)
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				passTurn()
				setTarget(68)
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				passTurn()
				setTarget(68)
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				passTurn()
			end--if
			if targetDoesntHaveStatus{target=54, status=23}
			then
				setTarget(self)
				doAttack(35)	-- 🔵Imp
			end--if
			if not battleFlagGet(288)
			and targetHasStatus{target=72, status=23}
			then
				setTarget(72)
				doAttack(239)	-- Special
				dialog("Effect of “Rflect” vanished")	-- 90
				battleFlagSet(288)
			end--if
			if not battleFlagGet(288)
			and targetHasStatus{target=73, status=23}
			then
				setTarget(73)
				doAttack(239)	-- Special
				dialog("Effect of “Rflect” vanished")	-- 90
				battleFlagSet(288)
			end--if
			if not battleFlagGet(288)
			and targetHasStatus{target=74, status=23}
			then
				setTarget(74)
				doAttack(239)	-- Special
				dialog("Effect of “Rflect” vanished")	-- 90
				battleFlagSet(288)
			end--if
			if not battleFlagGet(288)
			and targetHasStatus{target=75, status=23}
			then
				setTarget(75)
				doAttack(239)	-- Special
				dialog("Effect of “Rflect” vanished")	-- 90
				battleFlagSet(288)
			end--if
			if self.hp < 10240
			then
				setTarget(71)
				pickAttack(238, 10, 10)	-- options: Battle, 🔴Ice 3, 🔴Ice 3
				passTurn()
				setTarget(71)
				pickAttack(238, 223, 14)	-- options: Battle, Meteo, 🔴Pearl
				passTurn()
				setTarget(71)
				pickAttack(238, 6, 223)	-- options: Battle, 🔴Ice 2, Meteo
				battleFlagClear(288)
			end--if
			pickAttack(14, 6, 254)	-- options: 🔴Pearl, 🔴Ice 2, nothing
			passTurn()
			pickAttack(238, 10, 254)	-- options: Battle, 🔴Ice 3, nothing
			battleFlagClear(288)
		end,
		counter=||do
			if enemyIsDead(0)
			then
				battleFlagSet(80)
				hideAndAllowTargeting{target=self, anim=11}
				dialog("Enemy's coming from behind!F")	-- 124
				anim(6, 0, 0)
				dialog("Another monster appeared!F")	-- 125
				changeBattle{exitEffect=0, scrollBG=false, battleIndex=424, restoreMonsters=true}
				battleFlagSet(0)
			end--if
			if wasTargetedWithFight(14, 15)
			then
				setTarget(71)
				doAttack(223)	-- Meteo
			end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
		end,
	},
	[282] = {	--  0x0fa945-0x0fa97a Kefka
		think=||do
			if not battleFlagGet(288)
			then
				misc(7, 54)
				battleFlagSet(288)
			end--if
			if battleIndex[55067]
			and numEnemiesAlive() <= 1
			then
				changeBattle{exitEffect=16, scrollBG=true, battleIndex=512, restoreMonsters=true}
			end--if
			if battleIndex[27]
			and numEnemiesAlive() <= 1
			then
				changeBattle{exitEffect=16, scrollBG=true, battleIndex=513, restoreMonsters=true}
			end--if
			if battleIndex[283]
			and numEnemiesAlive() <= 1
			then
				changeBattle{exitEffect=15, scrollBG=true, battleIndex=514, restoreMonsters=true}
			end--if
		end,
		counter=||do
		end,
	},
	[283] = {	--  0x0fa97a-0x0fa9e7 Tentacle
		think=||do
			if battleFlagGet(295)
			and monsterTimer() < 30
			then
				doAttack(219)	-- Discard
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=72, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=73, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=74, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=75, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			then
				misc(0, 0)
				pickAttack(239, 3, 239)	-- options: Special, 🔴Poison, Special
				passTurn()
				misc(0, 0)
				pickAttack(176, 176, 239)	-- options: Entwine, Entwine, Special
				passTurn()
				misc(0, 0)
				pickAttack(238, 8, 239)	-- options: Battle, 🔴Bio, Special
				passTurn()
				misc(0, 0)
				pickAttack(3, 239, 176)	-- options: 🔴Poison, Special, Entwine
			end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			and battleFlagGet(295)
			then
				doAttack(219)	-- Discard
			end--if
			if not battleFlagGet(295)
			and wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
		end,
	},
	[284] = {	--  0x0fa9e7-0x0faa5c Dullahan
		think=||do
			if not battleFlagGet(288)
			then
				doAttack(152)	-- L? Pearl
				battleFlagSet(288)
			end--if
			if not battleFlagGet(290)
			and self.hp < 10240
			then
				setTarget(self)
				doAttack(46)	-- ⚪Cure 2
				battleFlagSet(290)
			end--if
			if var[1] > 8
			then
				pickAttack(197, 239, 254)	-- options: N. Cross, Special, nothing
				passTurn()
				pickAttack(6, 239, 254)	-- options: 🔴Ice 2, Special, nothing
				passTurn()
				pickAttack(152, 254, 187)	-- options: L? Pearl, nothing, Absolute 0
				passTurn()
				pickAttack(6, 187, 254)	-- options: 🔴Ice 2, Absolute 0, nothing
				battleVarSet(1, 0)
			end--if
			if not battleFlagGet(289)
			and targetHasStatus{target=67, status=23}
			then
				doAttack(151)	-- Reflect???
				battleFlagSet(289)
			end--if
			pickAttack(10, 6, 254)	-- options: 🔴Ice 3, 🔴Ice 2, nothing
			passTurn()
			pickAttack(10, 254, 14)	-- options: 🔴Ice 3, nothing, 🔴Pearl
			passTurn()
			pickAttack(14, 6, 254)	-- options: 🔴Pearl, 🔴Ice 2, nothing
			passTurn()
			pickAttack(254, 6, 14)	-- options: nothing, 🔴Ice 2, 🔴Pearl
			battleFlagClear(289)
			battleFlagClear(290)
			--end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
				battleVarInc(1, 1)
			end--if
		end,
	},
	[285] = {	--  0x0faa5c-0x0faa8f Doom Gaze
		think=||do
			if not battleFlagGet(288)
			then
				doAttack(148)	-- L.5 Doom
				battleFlagSet(288)
			end--if
			setTarget(71)
			pickAttack(238, 13, 10)	-- options: Battle, 🔴Doom, 🔴Ice 3
			passTurn()
			pickAttack(13, 143, 143)	-- options: 🔴Doom, Aero, Aero
			passTurn()
			setTarget(self)
			pickAttack(254, 194, 194)	-- options: nothing, Escape, Escape
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				battleFlagSet(104)
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(254, 238, 254)	-- options: nothing, Battle, nothing
			end--if
		end,
	},
	[286] = {	--  0x0faa8f-0x0faae6 Chadarnook
		think=||do
			if not battleFlagGet(288)
			then
				dialog("DEMON:FBThe girl in the picture is mine!FBYou can't have her!F")	-- 95
				battleFlagSet(288)
			end--if
			if var[3] > 1
			then
				pickAttack(238, 238, 206)	-- options: Battle, Battle, Charm
				passTurn()
				pickAttack(238, 239, 168)	-- options: Battle, Special, Lullaby
				passTurn()
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
				battleVarSet(3, 0)
				show{target=1, anim=14}
				hideAndDisableTargeting{target=0, anim=14}
			end--if
			if var[3] > 0
			then
				pickAttack(238, 206, 238)	-- options: Battle, Charm, Battle
				battleVarSet(3, 0)
				show{target=1, anim=14}
				hideAndDisableTargeting{target=0, anim=14}
			end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndAllowTargeting{target=0, anim=8}
				showAndSetHPToMax{target=0, anim=9}
			end--if
			if wasTargeted()
			then
				setTarget(71)
				pickAttack(254, 238, 225)	-- options: nothing, Battle, Phantasm
			end--if
		end,
	},
	[287] = {	--  0x0faae6-0x0fab50 Curley
		think=||do
			if enemyIsAlive(6)
			and battleTimer() < 30
			then
				misc(4, 0)
				setTarget(68)
				doAttack(175)	-- Delta Hit
			end--if
			if var[3] > 4
			and targetDoesntHaveStatus{target=54, status=23}
			then
				battleVarSet(3, 0)
				setTarget(self)
				doAttack(36)	-- 🔵Rflect
			end--if
			if targetHasStatus{target=54, status=23}
			then
				setTarget(self)
				pickAttack(5, 9, 9)	-- options: 🔴Fire 2, 🔴Fire 3, 🔴Fire 3
			end--if
			if enemyIsDead(1)
			then
				setTarget(49)
				doAttack(49)	-- ⚪Life 2
			end--if
			if enemyIsDead(3)
			then
				setTarget(50)
				doAttack(49)	-- ⚪Life 2
			end--if
			if numEnemiesAlive() <= 2
			then
				pickAttack(5, 9, 9)	-- options: 🔴Fire 2, 🔴Fire 3, 🔴Fire 3
			end--if
			pickAttack(25, 254, 147)	-- options: 🔵Slow, nothing, Pearl Wind
			passTurn()
			pickAttack(27, 25, 254)	-- options: 🔵Mute, 🔵Slow, nothing
			passTurn()
			pickAttack(32, 27, 254)	-- options: 🔵Stop, 🔵Mute, nothing
		end,
		counter=||do
			if wasTargetedWithAction("Magic")
			then
				battleVarInc(3, 1)
				setTarget(17)
				pickAttack(254, 254, 5)	-- options: nothing, nothing, 🔴Fire 2
			end--if
			if wasTargeted()
			then
				setTarget(17)
				pickAttack(254, 5, 254)	-- options: nothing, 🔴Fire 2, nothing
			end--if
		end,
	},
	[288] = {	--  0x0fab50-0x0fabf5 Larry
		think=||do
			if enemyIsAlive(6)
			and battleTimer() < 30
			then
				misc(4, 0)
				setTarget(68)
				doAttack(175)	-- Delta Hit
			end--if
			if var[3] > 4
			and targetDoesntHaveStatus{target=54, status=23}
			then
				battleVarSet(3, 0)
				setTarget(self)
				doAttack(36)	-- 🔵Rflect
			end--if
			if targetHasStatus{target=54, status=23}
			then
				setTarget(self)
				pickAttack(6, 10, 10)	-- options: 🔴Ice 2, 🔴Ice 3, 🔴Ice 3
			end--if
			if battleFlagGet(288)
			and not battleFlagGet(289)
			and monsterTimer() < 30
			then
				battleFlagSet(289)
				battleFlagSet(290)
				battleFlagClear(288)
				dialog("Larry came backF")	-- 100
				showAndSetHPToMax{target=1, anim=2}
			end--if
			if not battleFlagGet(288)
			and not battleFlagGet(290)
			and numEnemiesAlive() <= 2
			and var[2] > 4
			then
				battleVarSet(2, 0)
				dialog("Larry ran awayF")	-- 91
				battleFlagSet(288)
				misc(0, 0)
				hideAndAllowTargeting{target=1, anim=2}
			end--if
			if not battleFlagGet(288)
			and numEnemiesAlive() <= 2
			then
				pickAttack(6, 254, 10)	-- options: 🔴Ice 2, nothing, 🔴Ice 3
				passTurn()
				pickAttack(6, 254, 10)	-- options: 🔴Ice 2, nothing, 🔴Ice 3
				passTurn()
				pickAttack(254, 6, 6)	-- options: nothing, 🔴Ice 2, 🔴Ice 2
			end--if
			if not battleFlagGet(288)
			then
				doAttack(238)	-- Battle
			end--if
		end,
		counter=||do
			if numEnemiesAlive() <= 2
			and wasTargeted()
			then
				setTarget(17)
				pickAttack(254, 6, 254)	-- options: nothing, 🔴Ice 2, nothing
				battleVarInc(2, 1)
			end--if
			if wasTargeted()
			then
				setTarget(17)
				pickAttack(254, 6, 254)	-- options: nothing, 🔴Ice 2, nothing
			end--if
		end,
	},
	[289] = {	--  0x0fabf5-0x0fac54 Moe
		think=||do
			if enemyIsAlive(6)
			and battleTimer() < 30
			then
				misc(4, 0)
				setTarget(68)
				doAttack(175)	-- Delta Hit
			end--if
			if var[3] > 4
			and targetDoesntHaveStatus{target=54, status=23}
			then
				battleVarSet(3, 0)
				setTarget(self)
				doAttack(36)	-- 🔵Rflect
			end--if
			if targetHasStatus{target=54, status=23}
			then
				setTarget(self)
				pickAttack(7, 11, 11)	-- options: 🔴Bolt 2, 🔴Bolt 3, 🔴Bolt 3
			end--if
			if numEnemiesAlive() <= 2
			then
				pickAttack(7, 254, 254)	-- options: 🔴Bolt 2, nothing, nothing
				passTurn()
				pickAttack(7, 11, 254)	-- options: 🔴Bolt 2, 🔴Bolt 3, nothing
				passTurn()
				pickAttack(11, 11, 254)	-- options: 🔴Bolt 3, 🔴Bolt 3, nothing
			end--if
			pickAttack(28, 31, 254)	-- options: 🔵Safe, 🔵Haste, nothing
			passTurn()
			pickAttack(37, 46, 254)	-- options: 🔵Shell, ⚪Cure 2, nothing
		end,
		counter=||do
			if wasTargetedWithAction("Magic")
			then
				battleVarInc(3, 1)
				setTarget(17)
				pickAttack(254, 254, 7)	-- options: nothing, nothing, 🔴Bolt 2
			end--if
			if wasTargeted()
			then
				setTarget(17)
				pickAttack(254, 7, 254)	-- options: nothing, 🔴Bolt 2, nothing
			end--if
		end,
	},
	[290] = {	--  0x0fac54-0x0fac98 Wrexsoul
		think=||do
			if not battleFlagGet(1)
			then
				battleFlagSet(1)
				doBattleEvent(31)
				doAttack(31)	-- 🔵Haste
				doAttack(218)	-- Zinger
			end--if
			if battleFlagGet(0)
			then
				setTarget(65)
				pickAttack(254, 11, 11)	-- options: nothing, 🔴Bolt 3, 🔴Bolt 3
				passTurn()
				setTarget(65)
				pickAttack(254, 11, 11)	-- options: nothing, 🔴Bolt 3, 🔴Bolt 3
				passTurn()
				setTarget(68)
				pickAttack(254, 218, 218)	-- options: nothing, Zinger, Zinger
			end--if
			doAttack(238)	-- Battle
			passTurn()
			doAttack(238)	-- Battle
			battleFlagSet(0)
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if battleFlagGet(0)
			and wasTargetedWithAction("Fight")
			then
				pickAttack(254, 238, 254)	-- options: nothing, Battle, nothing
			end--if
		end,
	},
	[291] = {	--  0x0fac98-0x0fad38 Hidon
		think=||do
			if enemyIsDead(59)
			and battleTimer() < 80
			then
				showAndSetHPToMax{target=3, anim=9}
				showAndSetHPToMax{target=7, anim=9}
				showAndSetHPToMax{target=15, anim=9}
				showAndSetHPToMax{target=31, anim=9}
				battleFlagClear(288)
			end--if
			if var[3] > 10
			then
				battleFlagSet(0)
				battleVarSet(3, 0)
			end--if
			if not battleFlagGet(288)
			and numEnemiesAlive() <= 1
			then
				anim(12, 1, 0)
				setTarget(71)
				doAttack(161)	-- GrandTrain
				battleFlagClear(0)
				battleFlagSet(288)
			end--if
			if numEnemiesAlive() <= 1
			then
				setTarget(71)
				pickAttack(165, 238, 189)	-- options: Virite, Battle, Raid
				passTurn()
				pickAttack(238, 189, 238)	-- options: Battle, Raid, Battle
				passTurn()
				pickAttack(165, 238, 189)	-- options: Virite, Battle, Raid
			end--if
			if targetHasStatus{target=72, status=7}
			and targetDoesntHaveStatus{target=72, status=1}
			then
				setTarget(72)
				doAttack(166)	-- ChokeSmoke
			end--if
			if targetHasStatus{target=73, status=7}
			and targetDoesntHaveStatus{target=73, status=1}
			then
				setTarget(73)
				doAttack(166)	-- ChokeSmoke
			end--if
			if targetHasStatus{target=74, status=7}
			and targetDoesntHaveStatus{target=74, status=1}
			then
				setTarget(74)
				doAttack(166)	-- ChokeSmoke
			end--if
			if targetHasStatus{target=75, status=7}
			and targetDoesntHaveStatus{target=75, status=1}
			then
				setTarget(75)
				doAttack(166)	-- ChokeSmoke
			end--if
			pickAttack(238, 238, 8)	-- options: Battle, Battle, 🔴Bio
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 3)	-- options: nothing, nothing, 🔴Poison
				battleVarInc(3, 1)
			end--if
		end,
	},
	[292] = {	--  0x0fad38-0x0fadab KatanaSoul
		think=||do
			if not battleFlagGet(288)
			and battleTimer() < 40
			then
				anim(12, 1, 0)
				dialog("KatanaSoul's power up!F")	-- 99
				setTarget(self)
				misc(11, 10)
				misc(11, 23)
				misc(11, 19)
				battleFlagSet(288)
			end--if
			if var[3] > 3
			then
				throwItem("🔱Ashura", "🔪Imperial")
				passTurn()
				setTarget(67)
				cmd(24, 24, 24)
				battleVarSet(3, 0)
			end--if
			if var[1] > 6
			then
				battleVarSet(1, 0)
				setTarget(68)
				doAttack(239)	-- Special
			end--if
			pickAttack(82, 238, 230)	-- options: Water Edge, Battle, Gale Cut
			passTurn()
			pickAttack(238, 83, 227)	-- options: Battle, Bolt Edge, Shock Wave
			passTurn()
			pickAttack(83, 81, 82)	-- options: Bolt Edge, Fire Skean, Water Edge
			passTurn()
			pickAttack(238, 144, 81)	-- options: Battle, Blow Fish, Fire Skean
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
				battleVarInc(1, 1)
			end--if
			if wasTargetedWithAction("Magic", "Lore")
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
				battleVarInc(3, 1)
			end--if
		end,
	},
	[294] = {	--  0x0fadab-0x0fadcb Hidonite
		think=||do
			pickAttack(238, 254, 238)	-- options: Battle, nothing, Battle
			passTurn()
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
			passTurn()
			pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				misc(4, 0)
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
		end,
	},
	[295] = {	--  0x0fadcb-0x0fae57 Doom
		think=||do
			if targetIsValid(77)
			then
				doAttack(239)	-- Special
			end--if
			if battleFlagGet(288)
			and monsterTimer() < 20
			and var[2] < 8
			then
				doAttack(154)	-- ForceField
				battleVarInc(2, 1)
				misc(0, 0)
			end--if
			if var[3] > 8
			then
				battleVarSet(3, 0)
				setTarget(67)
				doAttack(201)	-- R.Polarity
			end--if
			if battleFlagGet(288)
			then
				pickAttack(238, 202, 202)	-- options: Battle, Targetting, Targetting
				passTurn()
				pickAttack(238, 202, 202)	-- options: Battle, Targetting, Targetting
				passTurn()
				pickAttack(238, 238, 202)	-- options: Battle, Battle, Targetting
				passTurn()
				pickAttack(238, 202, 202)	-- options: Battle, Targetting, Targetting
			end--if
			pickAttack(10, 197, 187)	-- options: 🔴Ice 3, N. Cross, Absolute 0
			passTurn()
			pickAttack(254, 10, 197)	-- options: nothing, 🔴Ice 3, N. Cross
			passTurn()
			pickAttack(10, 197, 10)	-- options: 🔴Ice 3, N. Cross, 🔴Ice 3
			passTurn()
			pickAttack(254, 10, 187)	-- options: nothing, 🔴Ice 3, Absolute 0
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
				battleVarInc(3, 1)
			end--if
			if self.hp < 32640
			and not battleFlagGet(289)
			then
				anim(12, 1, 0)
				anim(12, 1, 0)
				dialog("Doom's aura is shaking!F")	-- 136
				setTarget(self)
				misc(11, 10)
				misc(11, 23)
				misc(11, 19)
				battleFlagSet(288)
				battleFlagSet(289)
			end--if
		end,
	},
	[296] = {	--  0x0fae57-0x0faeba Goddess
		think=||do
			if not battleFlagGet(0)
			and var[3] > 8
			then
				battleVarSet(3, 0)
				setTarget(71)
				doAttack(220)	-- Overcast
				battleFlagSet(0)
			end--if
			if self.hp < 32640
			then
				setTarget(71)
				pickAttack(11, 190, 254)	-- options: 🔴Bolt 3, Flash Rain, nothing
				passTurn()
				setTarget(71)
				pickAttack(11, 11, 190)	-- options: 🔴Bolt 3, 🔴Bolt 3, Flash Rain
				passTurn()
				setTarget(71)
				pickAttack(11, 160, 160)	-- options: 🔴Bolt 3, Quasar, Quasar
				passTurn()
				setTarget(71)
				pickAttack(11, 11, 190)	-- options: 🔴Bolt 3, 🔴Bolt 3, Flash Rain
			end--if
			pickAttack(7, 238, 168)	-- options: 🔴Bolt 2, Battle, Lullaby
			passTurn()
			pickAttack(11, 206, 238)	-- options: 🔴Bolt 3, Charm, Battle
			passTurn()
			pickAttack(7, 238, 11)	-- options: 🔴Bolt 2, Battle, 🔴Bolt 3
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(254, 254, 199)	-- options: nothing, nothing, Love Token
				battleVarInc(3, 1)
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 7)	-- options: nothing, nothing, 🔴Bolt 2
				battleVarInc(3, 1)
			end--if
		end,
	},
	[297] = {	--  0x0faeba-0x0faf14 Poltrgeist
		think=||do
			if var[3] > 8
			then
				battleVarSet(3, 0)
				doAttack(183)	-- WaveCannon
			end--if
			if targetHasStatus{target=72, status=20}
			then
				doAttack(177)	-- Blaster
			end--if
			if targetHasStatus{target=73, status=20}
			then
				doAttack(177)	-- Blaster
			end--if
			if targetHasStatus{target=74, status=20}
			then
				doAttack(177)	-- Blaster
			end--if
			if targetHasStatus{target=75, status=20}
			then
				doAttack(177)	-- Blaster
			end--if
			if self.hp < 32640
			then
				setTarget(71)
				pickAttack(198, 204, 254)	-- options: Flare Star, S. Cross, nothing
				passTurn()
				setTarget(71)
				pickAttack(223, 143, 254)	-- options: Meteo, Aero, nothing
				passTurn()
				setTarget(71)
				pickAttack(143, 198, 254)	-- options: Aero, Flare Star, nothing
			end--if
			pickAttack(238, 215, 32)	-- options: Battle, Shrapnel, 🔵Stop
			passTurn()
			pickAttack(238, 215, 239)	-- options: Battle, Shrapnel, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				battleVarInc(3, 1)
				pickAttack(254, 9, 254)	-- options: nothing, 🔴Fire 3, nothing
			end--if
		end,
	},
	[298] = {	--  0x0faf14-0x0fafcc Kefka
		think=||do
			if not battleFlagGet(288)
			then
				doBattleEvent(32)
				doAttack(32)	-- 🔵Stop
				battleFlagSet(288)
			end--if
			if self.hp < 7680
			and not battleFlagGet(1)
			then
				dialog("The end comes…beyond chaos.F")	-- 140
				battleFlagSet(0)
				anim(10, 1, 0)
				passTurn()
				setTarget(71)
				doAttack(222)	-- Goner
				passTurn()
				setTarget(71)
				doAttack(19)	-- 🔴Meteor
				battleFlagClear(0)
			end--if
			if self.hp < 32640
			then
				dialog("The end comes…beyond chaos.F")	-- 140
				battleFlagSet(0)
				battleFlagSet(1)
				anim(10, 1, 0)
				passTurn()
				setTarget(71)
				doAttack(222)	-- Goner
				passTurn()
				battleFlagClear(0)
				battleFlagClear(1)
				setTarget(71)
				pickAttack(239, 210, 224)	-- options: Special, Train, Revenger
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
				passTurn()
				setTarget(71)
				pickAttack(210, 239, 224)	-- options: Train, Special, Revenger
				pickAttack(239, 239, 254)	-- options: Special, Special, nothing
			end--if
			setTarget(67)
			doAttack(192)	-- Fallen One
			passTurn()
			setTarget(71)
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
		counter=||do
			if thisEnemyIsDead()
			then
				anim(13, 1, 0)
				hideAndDisableTargeting{target="all enemies", anim=17}
			end--if
			if self.hp < 10240
			and not battleFlagGet(0)
			and wasTargeted()
			then
				setTarget(71)
				pickAttack(254, 238, 20)	-- options: nothing, Battle, 🔴Ultima
			end--if
			if self.hp < 30080
			and not battleFlagGet(0)
			and wasTargeted()
			then
				setTarget(71)
				pickAttack(254, 238, 209)	-- options: nothing, Battle, HyperDrive
			end--if
		end,
	},
	[300] = {	--  0x0fafcc-0x0fb037 Ultros
		think=||do
			if not battleFlagGet(0)
			then
				dialog("Uwee hee hee…FBGame over!FBDon't tease the octopus, kids!F")	-- 12
				battleFlagToggle(0)
				doAttack(238)	-- Battle
			end--if
			if not battleFlagGet(1)
			and monsterTimer() < 10
			and getObj(0).level > 0
			then
				dialog("Delicious morsel!FBLet me get my bib…!F")	-- 13
				doAttack(208)	-- Tentacle
				battleFlagToggle(1)
				misc(0, 0)
			end--if
			if not battleFlagGet(2)
			and monsterTimer() < 10
			and getObj(5).level > 0
			then
				dialog("Muscle-heads? Hate 'em!F")	-- 14
				doAttack(208)	-- Tentacle
				battleFlagToggle(2)
				misc(0, 0)
			end--if
			setTarget(67)
			doAttack(208)	-- Tentacle
			setTarget(68)
			pickAttack(238, 239, 208)	-- options: Battle, Special, Tentacle
			passTurn()
			doAttack(238)	-- Battle
			pickAttack(238, 239, 208)	-- options: Battle, Special, Tentacle
			passTurn()
			dialog("Y…you frighten me!F")	-- 77
			setTarget(14)
			doAttack(208)	-- Tentacle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndAllowTargeting{target=self, anim=4}
				dialog("Th…that's all, friends!F")	-- 9
				doBattleEvent(10)
				doAttack(10)	-- 🔴Ice 3
			end--if
			if wasHitByElement(1)
			then
				dialog("Yaaooouch!FBSeafood soup!F")	-- 11
				doAttack(239)	-- Special
			end--if
		end,
	},
	[301] = {	--  0x0fb037-0x0fb198 Ultros
		think=||do
			if not battleFlagGet(0)
			then
				dialog("Long time no see!FBYou've changed!FBDid ya miss me?F")	-- 19
				battleFlagSet(0)
			end--if
			if battleTimer() < 60
			then
				misc(4, 0)
				dialog("Imp! Pal! Buddy!F")	-- 98
				pickAttack(163, 163, 163)	-- options: Imp Song, Imp Song, Imp Song
			end--if
			if battlePlaceAvailable(0)
			then
				pickAttack(238, 239, 208)	-- options: Battle, Special, Tentacle
				battleVarInc(3, 1)
			end--if
			if battlePlaceAvailable(1)
			then
				pickAttack(238, 0, 0)	-- options: Battle, 🔴Fire, 🔴Fire
				battleVarInc(3, 1)
			end--if
			if battlePlaceAvailable(3)
			then
				pickAttack(238, 150, 150)	-- options: Battle, L.3 Muddle, L.3 Muddle
				battleVarInc(3, 1)
			end--if
			if battlePlaceAvailable(7)
			then
				pickAttack(238, 184, 4)	-- options: Battle, Mega Volt, 🔴Drain
				battleVarInc(3, 1)
			end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				dialog("What an unlucky day!FBAdios!F")	-- 4
				hideAndDisableTargeting{target="all enemies", anim=3}
			end--if
			if wasTargetedWithAction("SwdTech", "Blitz")
			then
				doAttack(169)	-- Acid Rain
			end--if
			if battlePlaceAvailable(1)
			and var[3] > 16
			and not battleFlagGet(23)
			then
				battleFlagSet(23)
				hideAndAllowTargeting{target=1, anim=6}
				show{target=3, anim=6}
				dialog("I ain't ready ta go yet.F")	-- 30
				hideAndDisableTargeting{target=1, anim=0}
				battleVarSet(3, 0)
			end--if
			if battlePlaceAvailable(7)
			and var[3] > 14
			and not battleFlagGet(22)
			then
				battleFlagSet(22)
				hideAndAllowTargeting{target=7, anim=6}
				show{target=1, anim=6}
				dialog("I ain't no…FBgarden-variety octopus!F")	-- 25
				hideAndDisableTargeting{target=7, anim=0}
			end--if
			if battlePlaceAvailable(0)
			and var[3] > 12
			and not battleFlagGet(21)
			then
				battleFlagSet(21)
				hideAndAllowTargeting{target=0, anim=6}
				show{target=7, anim=6}
				dialog("Here! Over here!F")	-- 22
				hideAndDisableTargeting{target=0, anim=0}
			end--if
			if battlePlaceAvailable(1)
			and var[3] > 10
			and not battleFlagGet(20)
			then
				battleFlagSet(20)
				hideAndAllowTargeting{target=1, anim=6}
				show{target=0, anim=6}
				dialog("How sweet it is!F")	-- 26
				hideAndDisableTargeting{target=1, anim=0}
			end--if
			if battlePlaceAvailable(7)
			and var[3] > 8
			and not battleFlagGet(19)
			then
				battleFlagSet(19)
				hideAndAllowTargeting{target=7, anim=6}
				show{target=1, anim=6}
				dialog("Have ya read it?F")	-- 24
				hideAndDisableTargeting{target=7, anim=0}
			end--if
			if battlePlaceAvailable(1)
			and var[3] > 6
			and not battleFlagGet(18)
			then
				battleFlagSet(18)
				hideAndAllowTargeting{target=1, anim=6}
				show{target=7, anim=6}
				dialog("Havin' fun?F")	-- 23
				hideAndDisableTargeting{target=1, anim=0}
			end--if
			if battlePlaceAvailable(3)
			and var[3] > 4
			and not battleFlagGet(17)
			then
				battleFlagSet(17)
				hideAndAllowTargeting{target=3, anim=6}
				show{target=1, anim=6}
				dialog("I ain't no…FBgarden-variety octopus!F")	-- 25
				hideAndDisableTargeting{target=3, anim=0}
			end--if
			if battlePlaceAvailable(0)
			and var[3] > 2
			and not battleFlagGet(16)
			then
				battleFlagSet(16)
				hideAndAllowTargeting{target=0, anim=6}
				show{target=3, anim=6}
				dialog("Here! Over here!F")	-- 22
				hideAndDisableTargeting{target=0, anim=0}
			end--if
		end,
	},
	[302] = {	--  0x0fb198-0x0fb286 Ultros
		think=||do
			if not battleFlagGet(6)
			then
				dialog("I was just thinking about you!FBI've more lives than I do arms!F")	-- 79
				battleFlagSet(6)
			end--if
			if not battleFlagGet(5)
			and self.hp < 15360
			then
				setTarget(self)
				doAttack(31)	-- 🔵Haste
				doAttack(28)	-- 🔵Safe
				battleFlagSet(5)
				dialog("Hope I'm not making a nuisanceFBof myself!F So sorry!F")	-- 78
			end--if
			if monsterTimer() < 60
			then
				misc(0, 0)
				setTarget(68)
				doAttack(232)	-- Lode Stone
			end--if
			if var[1] < 8
			then
				battleVarInc(1, 1)
				anim(2, 1, 0)
				pickAttack(238, 239, 208)	-- options: Battle, Special, Tentacle
				passTurn()
				setTarget(68)
				pickAttack(238, 238, 159)	-- options: Battle, Battle, Stone
			end--if
			if var[1] > 8
			then
				pickAttack(188, 142, 188)	-- options: Magnitude8, Aqua Rake, Magnitude8
				hideButDontEndBattle{target=0, anim=6}
				anim(7, 1, 0)
				show{target=0, anim=6}
				battleVarSet(1, 0)
				battleFlagClear(1)
			end--if
		end,
		counter=||do
			if wasTargeted()
			and not battleFlagGet(4)
			and self.hp < 10240
			then
				doBattleEvent(22)
				doAttack(22)	-- 🔴W Wind
				battleFlagSet(4)
			end--if
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=6}
			end--if
			if wasTargetedWithFight(208, 208)
			then
				dialog("How can this be?FBI…I'm nothing more than aFBstupid octopus!F")	-- 80
				hideAndDisableTargeting{target="all enemies", anim=6}
			end--if
			if var[3] > 8
			and var[1] > 2
			then
				battleVarSet(3, 0)
				anim(1, 1, 0)
				battleVarDec(1, 1)
			end--if
			if wasTargetedWithAction("Fight")
			then
				battleVarInc(3, 1)
			end--if
			if battleFlagGet(3)
			and wasHitByElement(1)
			then
				doAttack(9)	-- 🔴Fire 3
			end--if
			if battleFlagGet(3)
			and wasHitByElement(2)
			then
				doAttack(10)	-- 🔴Ice 3
			end--if
			if battleFlagGet(3)
			and wasHitByElement(4)
			then
				doAttack(11)	-- 🔴Bolt 3
			end--if
			if battleFlagGet(2)
			and wasTargetedWithAction("Magic")
			then
				battleVarInc(3, 4)
			end--if
			if wasTargetedWithAction("Magic")
			then
				battleVarInc(2, 1)
				battleVarInc(3, 4)
			end--if
			if not battleFlagGet(2)
			and var[2] > 4
			then
				battleFlagSet(2)
				battleFlagSet(3)
				anim(0, 1, 0)
				dialog("Ultros's form has changed!FBBeware his tri-elemental attack!F")	-- 1
			end--if
		end,
	},
	[303] = {	--  0x0fb286-0x0fb298 Chupon
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 179)	-- options: Battle, Battle, Fire Ball
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				setTarget(67)
				doAttack(203)	-- Sneeze
				misc(2, 0)
			end--if
		end,
	},
	[305] = {	--  0x0fb298-0x0fb2bb Siegfried
		think=||do
			if not battleFlagGet(0)
			then
				dialog("Go!F Guys!!FBHa,F ha,F ha!FBGive up?F")	-- 93
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				doAttack(238)	-- Battle
				dialog("Ha,F ha,F ha!FBGive up?F")	-- 94
				battleFlagToggle(0)
			end--if
			doAttack(238)	-- Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=11}
			end--if
		end,
	},
	[308] = {	--  0x0fb2bb-0x0fb2c9 Head
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
		end,
	},
	[309] = {	--  0x0fb2c9-0x0fb314 Whelk Head
		think=||do
			if battleFlagGet(0)
			and monsterTimer() < 20
			then
				show{target=1, anim=9}
				battleFlagClear(0)
			end--if
			if var[36] > 2
			then
				battleVarSet(36, 0)
				hideAndAllowTargeting{target=1, anim=8}
				misc(0, 0)
				battleFlagSet(0)
			end--if
			if not battleFlagGet(0)
			then
				pickAttack(238, 238, 184)	-- options: Battle, Battle, Mega Volt
				passTurn()
				pickAttack(238, 111, 239)	-- options: Battle, El Nino, Special
			end--if
		end,
		counter=||do
			if not battleFlagGet(24)
			and thisEnemyIsDead()
			then
				battleFlagSet(24)
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				battleVarInc(36, 1)
			end--if
		end,
	},
	[310] = {	--  0x0fb314-0x0fb351 Colossus
		think=||do
			if wasTargetedWithAction("Blitz", "SwdTech")
			then
				setTarget(71)
				pickAttack(238, 239, 232)	-- options: Battle, Special, Lode Stone
				passTurn()
				pickAttack(236, 188, 232)	-- options: Fire Wall, Magnitude8, Lode Stone
			end--if
			if targetIsValid(11)
			then
				setTarget(71)
				pickAttack(238, 236, 239)	-- options: Battle, Fire Wall, Special
				passTurn()
				setTarget(71)
				pickAttack(238, 188, 232)	-- options: Battle, Magnitude8, Lode Stone
				passTurn()
				setTarget(71)
				pickAttack(238, 238, 236)	-- options: Battle, Battle, Fire Wall
			end--if
			pickAttack(238, 236, 239)	-- options: Battle, Fire Wall, Special
			passTurn()
			pickAttack(238, 238, 236)	-- options: Battle, Battle, Fire Wall
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
		end,
	},
	[311] = {	--  0x0fb351-0x0fb354 CzarDragon
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[312] = {	--  0x0fb354-0x0fb3e6 Master Pug
		think=||do
			if monsterTimer() < 15
			then
				misc(0, 0)
				doAttack(193)	-- WallChange
				anim(4, 4, 0)
				battleVarInc(3, 1)
			end--if
			if var[3] > 7
			then
				battleVarSet(3, 0)
				setTarget(68)
				doAttack(239)	-- Special
				hideButDontEndBattle{target=3, anim=10}
				anim(7, 4, 0)
				show{target=3, anim=10}
			end--if
			if wasHitWithElement(54, 2)
			then
				setTarget(71)
				pickAttack(254, 9, 9)	-- options: nothing, 🔴Fire 3, 🔴Fire 3
			end--if
			if wasHitWithElement(54, 1)
			then
				setTarget(71)
				pickAttack(254, 10, 10)	-- options: nothing, 🔴Ice 3, 🔴Ice 3
			end--if
			if wasHitWithElement(54, 16)
			then
				setTarget(71)
				pickAttack(254, 11, 11)	-- options: nothing, 🔴Bolt 3, 🔴Bolt 3
			end--if
			if wasHitWithElement(54, 32)
			then
				setTarget(67)
				pickAttack(254, 8, 8)	-- options: nothing, 🔴Bio, 🔴Bio
			end--if
			if wasHitWithElement(54, 4)
			then
				setTarget(71)
				pickAttack(254, 22, 22)	-- options: nothing, 🔴W Wind, 🔴W Wind
			end--if
			if wasHitWithElement(54, 8)
			then
				setTarget(71)
				pickAttack(254, 14, 14)	-- options: nothing, 🔴Pearl, 🔴Pearl
			end--if
			if wasHitWithElement(54, 128)
			then
				setTarget(71)
				pickAttack(254, 21, 21)	-- options: nothing, 🔴Quake, 🔴Quake
			end--if
			if wasHitWithElement(54, 64)
			then
				setTarget(71)
				pickAttack(254, 141, 141)	-- options: nothing, CleanSweep, CleanSweep
			end--if
			doAttack(238)	-- Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(153, 254, 254)	-- options: Step Mine, nothing, nothing
			end--if
		end,
	},
	[314] = {	--  0x0fb3e6-0x0fb403 Merchant
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
			if wasTargetedWithAction("Steal")
			then
				battleFlagSet(108)
				battleFlagClear(109)
				hideAndAllowTargeting{target=0, anim=0}
				showAndSetHPToMax{target=1, anim=0}
				doBattleEvent(15)
				doAttack(15)	-- 🔴Flare
				hideAndDisableTargeting{target=0, anim=0}
			end--if
		end,
	},
	[315] = {	--  0x0fb403-0x0fb40e B.Day Suit
		think=||do
			dialog("Wh…whew!!F")	-- 8
			setTarget(self)
			pickAttack(194, 194, 194)	-- options: Escape, Escape, Escape
		end,
		counter=||do
		end,
	},
	[316] = {	--  0x0fb40e-0x0fb47b Tentacle
		think=||do
			if battleFlagGet(295)
			and monsterTimer() < 30
			then
				doAttack(219)	-- Discard
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=72, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=73, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=74, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=75, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			then
				misc(0, 0)
				pickAttack(238, 8, 239)	-- options: Battle, 🔴Bio, Special
				passTurn()
				misc(0, 0)
				pickAttack(239, 176, 239)	-- options: Special, Entwine, Special
				passTurn()
				misc(0, 0)
				pickAttack(238, 8, 239)	-- options: Battle, 🔴Bio, Special
				passTurn()
				misc(0, 0)
				pickAttack(3, 239, 176)	-- options: 🔴Poison, Special, Entwine
			end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			and battleFlagGet(295)
			then
				doAttack(219)	-- Discard
			end--if
			if not battleFlagGet(295)
			and wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
		end,
	},
	[317] = {	--  0x0fb47b-0x0fb4e8 Tentacle
		think=||do
			if battleFlagGet(295)
			and monsterTimer() < 30
			then
				doAttack(219)	-- Discard
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=72, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=73, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=74, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=75, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			then
				misc(0, 0)
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
				passTurn()
				misc(0, 0)
				pickAttack(238, 176, 239)	-- options: Battle, Entwine, Special
				passTurn()
				misc(0, 0)
				pickAttack(238, 8, 239)	-- options: Battle, 🔴Bio, Special
				passTurn()
				misc(0, 0)
				pickAttack(3, 239, 176)	-- options: 🔴Poison, Special, Entwine
			end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			and battleFlagGet(295)
			then
				doAttack(219)	-- Discard
			end--if
			if not battleFlagGet(295)
			and wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[318] = {	--  0x0fb4e8-0x0fb555 Tentacle
		think=||do
			if battleFlagGet(295)
			and monsterTimer() < 30
			then
				doAttack(219)	-- Discard
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=72, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=73, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=74, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			and targetHasStatus{target=75, status=18}
			then
				doAttack(200)	-- Seize
			end--if
			if not battleFlagGet(295)
			then
				misc(0, 0)
				pickAttack(238, 8, 239)	-- options: Battle, 🔴Bio, Special
				passTurn()
				misc(0, 0)
				pickAttack(238, 176, 239)	-- options: Battle, Entwine, Special
				passTurn()
				misc(0, 0)
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
				passTurn()
				misc(0, 0)
				pickAttack(3, 239, 176)	-- options: 🔴Poison, Special, Entwine
			end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			and battleFlagGet(295)
			then
				doAttack(219)	-- Discard
			end--if
			if not battleFlagGet(295)
			and wasTargeted()
			then
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[319] = {	--  0x0fb555-0x0fb57c RightBlade
		think=||do
			if enemyIsDead(7)
			and monsterTimer() < 15
			then
				showAndSetHPToMax{target=7, anim=8}
			end--if
			if enemyIsAlive(7)
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				showAndSetHPToMax{target=7, anim=0}
				hideAndAllowTargeting{target=7, anim=9}
				misc(0, 0)
			end--if
		end,
	},
	[320] = {	--  0x0fb57c-0x0fb5a8 Left Blade
		think=||do
			if enemyIsDead(1)
			and monsterTimer() < 30
			then
				showAndSetHPToMax{target=1, anim=8}
			end--if
			if enemyIsAlive(1)
			then
				pickAttack(238, 238, 231)	-- options: Battle, Battle, Shimsham
				passTurn()
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				showAndSetHPToMax{target=1, anim=0}
				hideAndAllowTargeting{target=1, anim=9}
				misc(0, 0)
			end--if
		end,
	},
	[321] = {	--  0x0fb5a8-0x0fb5cf Rough
		think=||do
			if enemyIsDead(7)
			and monsterTimer() < 20
			then
				showAndSetHPToMax{target=7, anim=8}
			end--if
			if enemyIsAlive(7)
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				showAndSetHPToMax{target=7, anim=0}
				hideAndAllowTargeting{target=7, anim=9}
				misc(0, 0)
			end--if
		end,
	},
	[322] = {	--  0x0fb5cf-0x0fb5f6 Striker
		think=||do
			if enemyIsDead(1)
			and monsterTimer() < 40
			then
				showAndSetHPToMax{target=1, anim=8}
			end--if
			if enemyIsAlive(1)
			then
				pickAttack(238, 238, 215)	-- options: Battle, Battle, Shrapnel
			end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				showAndSetHPToMax{target=1, anim=0}
				hideAndAllowTargeting{target=1, anim=9}
				misc(0, 0)
			end--if
		end,
	},
	[324] = {	--  0x0fb5f6-0x0fb638 Tritoch
		think=||do
			pickAttack(26, 26, 10)	-- options: 🔵Rasp, 🔵Rasp, 🔴Ice 3
			passTurn()
			pickAttack(10, 10, 26)	-- options: 🔴Ice 3, 🔴Ice 3, 🔵Rasp
			passTurn()
			pickAttack(26, 207, 10)	-- options: 🔵Rasp, Cold Dust, 🔴Ice 3
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasHitByElement(1)
			then
				pickAttack(254, 254, 26)	-- options: nothing, nothing, 🔵Rasp
			end--if
			if wasTargetedWithAction("SwdTech", "Tools")
			then
				setTarget(69)
				pickAttack(254, 254, 207)	-- options: nothing, nothing, Cold Dust
			end--if
			if wasTargetedWithAction("Blitz", "Lore")
			then
				setTarget(69)
				pickAttack(254, 254, 207)	-- options: nothing, nothing, Cold Dust
			end--if
			if wasTargetedWithAction("Sketch", "Rage")
			then
				setTarget(69)
				pickAttack(254, 254, 207)	-- options: nothing, nothing, Cold Dust
			end--if
		end,
	},
	[325] = {	--  0x0fb638-0x0fb660 Laser Gun
		think=||do
			if self.hp < 1536
			then
				setTarget(71)
				pickAttack(182, 182, 181)	-- options: Diffuser, Diffuser, Tek Laser
				passTurn()
				setTarget(71)
				pickAttack(182, 182, 181)	-- options: Diffuser, Diffuser, Tek Laser
			end--if
			pickAttack(180, 181, 181)	-- options: Atomic Ray, Tek Laser, Tek Laser
		end,
		counter=||do
			if thisEnemyIsDead()
			and numEnemiesAlive() <= 2
			then
				battleFlagSet(0)
				hideAndDisableTargeting{target=3, anim=1}
			end--if
		end,
	},
	[326] = {	--  0x0fb660-0x0fb662 Speck
		think=||do
		end,
		counter=||do
		end,
	},
	[327] = {	--  0x0fb662-0x0fb680 MissileBay
		think=||do
			if self.hp < 1536
			then
				setTarget(71)
				doAttack(221)	-- Missile
				passTurn()
				setTarget(71)
				pickAttack(205, 221, 221)	-- options: Launcher, Missile, Missile
				passTurn()
				setTarget(71)
				doAttack(205)	-- Launcher
			end--if
			doAttack(221)	-- Missile
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target=15, anim=1}
			end--if
		end,
	},
	[328] = {	--  0x0fb680-0x0fb6f2 Chadarnook
		think=||do
			if monsterTimer() < 40
			then
				misc(0, 0)
				battleVarSet(3, 1)
				show{target=0, anim=14}
				hideAndDisableTargeting{target=1, anim=14}
			end--if
			if self.hp < 15360
			then
				setTarget(71)
				pickAttack(238, 190, 11)	-- options: Battle, Flash Rain, 🔴Bolt 3
				passTurn()
				setTarget(71)
				pickAttack(190, 11, 190)	-- options: Flash Rain, 🔴Bolt 3, Flash Rain
				passTurn()
				setTarget(71)
				pickAttack(190, 238, 11)	-- options: Flash Rain, Battle, 🔴Bolt 3
				passTurn()
				setTarget(71)
				pickAttack(190, 11, 238)	-- options: Flash Rain, 🔴Bolt 3, Battle
			end--if
			pickAttack(238, 238, 11)	-- options: Battle, Battle, 🔴Bolt 3
			passTurn()
			pickAttack(238, 7, 254)	-- options: Battle, 🔴Bolt 2, nothing
			passTurn()
			pickAttack(238, 7, 11)	-- options: Battle, 🔴Bolt 2, 🔴Bolt 3
			passTurn()
			pickAttack(238, 7, 254)	-- options: Battle, 🔴Bolt 2, nothing
			--end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				dialog("I…I'm…FBThis can't be……F")	-- 122
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 7)	-- options: nothing, nothing, 🔴Bolt 2
				battleVarInc(0, 1)
			end--if
			if var[0] > 4
			then
				battleVarSet(0, 0)
				battleVarSet(3, 0)
				show{target=0, anim=14}
				hideAndDisableTargeting{target=1, anim=14}
			end--if
		end,
	},
	[329] = {	--  0x0fb6f2-0x0fb720 Ice Dragon
		think=||do
			pickAttack(238, 197, 197)	-- options: Battle, N. Cross, N. Cross
			passTurn()
			pickAttack(238, 187, 187)	-- options: Battle, Absolute 0, Absolute 0
			passTurn()
			pickAttack(238, 116, 187)	-- options: Battle, Surge, Absolute 0
			--end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if thisEnemyIsDead()
			then
				misc(4, 0)
				pickAttack(254, 254, 116)	-- options: nothing, nothing, Surge
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
		end,
	},
	[330] = {	--  0x0fb720-0x0fb73c Kefka
		think=||do
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 3)	-- options: Battle, Battle, 🔴Poison
			passTurn()
			pickAttack(238, 6, 2)	-- options: Battle, 🔴Ice 2, 🔴Bolt
			passTurn()
			pickAttack(30, 4, 1)	-- options: 🔵Muddle, 🔴Drain, 🔴Ice
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				dialog("Don't think you won.FBI'll be back!F")	-- 21
				setTarget(self)
				doAttack(194)	-- Escape
			end--if
		end,
	},
	[331] = {	--  0x0fb73c-0x0fb76a Storm Drgn
		think=||do
			if self.hp < 15360
			then
				setTarget(71)
				pickAttack(238, 238, 143)	-- options: Battle, Battle, Aero
				passTurn()
				setTarget(71)
				pickAttack(238, 239, 178)	-- options: Battle, Special, Cyclonic
			end--if
			pickAttack(238, 101, 103)	-- options: Battle, Wind Slash, Rage
			passTurn()
			pickAttack(238, 101, 238)	-- options: Battle, Wind Slash, Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
		end,
	},
	[332] = {	--  0x0fb76a-0x0fb7a0 Dirt Drgn
		think=||do
			if monsterTimer() < 20
			then
				misc(0, 0)
			end--if
			if targetHasStatus{target=68, status=31}
			then
				setTarget(67)
				doAttack(195)	-- 50 Gs
			end--if
			pickAttack(238, 21, 21)	-- options: Battle, 🔴Quake, 🔴Quake
			passTurn()
			pickAttack(238, 188, 237)	-- options: Battle, Magnitude8, Slide
			passTurn()
			pickAttack(238, 188, 21)	-- options: Battle, Magnitude8, 🔴Quake
			passTurn()
			pickAttack(238, 238, 237)	-- options: Battle, Battle, Slide
			--end--if
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 239)	-- options: nothing, nothing, Special
			end--if
		end,
	},
	[333] = {	--  0x0fb7a0-0x0fb7ad Ipooh
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if enemyIsDead(5)
			then
				misc(6, 48)
			end--if
		end,
	},
	[334] = {	--  0x0fb7ad-0x0fb7bb Leader
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
		end,
		counter=||do
			if wasTargeted()
			then
				pickAttack(254, 254, 239)	-- options: nothing, nothing, Special
			end--if
		end,
	},
	[335] = {	--  0x0fb7bb-0x0fb7be Grunt
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[336] = {	--  0x0fb7be-0x0fb87a Gold Drgn
		think=||do
			if battleFlagGet(0)
			and var[3] > 2
			then
				battleFlagClear(0)
				battleVarSet(36, 0)
				battleVarSet(3, 0)
				setTarget(67)
				doAttack(11)	-- 🔴Bolt 3
			end--if
			if battleFlagGet(0)
			then
				battleVarInc(3, 1)
			end--if
			if targetHasStatus{target=72, status=23}
			and targetDoesntHaveStatus{target=72, status=7}
			and targetDoesntHaveStatus{target=54, status=23}
			then
				doAttack(36)	-- 🔵Rflect
			end--if
			if targetHasStatus{target=73, status=23}
			and targetDoesntHaveStatus{target=73, status=7}
			and targetDoesntHaveStatus{target=54, status=23}
			then
				doAttack(36)	-- 🔵Rflect
			end--if
			if targetHasStatus{target=74, status=23}
			and targetDoesntHaveStatus{target=74, status=7}
			and targetDoesntHaveStatus{target=54, status=23}
			then
				doAttack(36)	-- 🔵Rflect
			end--if
			if targetHasStatus{target=75, status=23}
			and targetDoesntHaveStatus{target=75, status=7}
			and targetDoesntHaveStatus{target=54, status=23}
			then
				doAttack(36)	-- 🔵Rflect
			end--if
			if targetHasStatus{target=54, status=23}
			then
				setTarget(71)
				doAttack(238)	-- Battle
				passTurn()
				setTarget(self)
				pickAttack(7, 7, 2)	-- options: 🔴Bolt 2, 🔴Bolt 2, 🔴Bolt
				passTurn()
				battleFlagClear(1)
				setTarget(71)
				doAttack(238)	-- Battle
				passTurn()
				setTarget(self)
				pickAttack(254, 7, 2)	-- options: nothing, 🔴Bolt 2, 🔴Bolt
				battleFlagClear(1)
			end--if
			pickAttack(185, 2, 7)	-- options: Giga Volt, 🔴Bolt, 🔴Bolt 2
			passTurn()
			pickAttack(185, 2, 2)	-- options: Giga Volt, 🔴Bolt, 🔴Bolt
			passTurn()
			battleFlagClear(1)
			pickAttack(7, 2, 2)	-- options: 🔴Bolt 2, 🔴Bolt, 🔴Bolt
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargetedWithAction("Fight")
			and not battleFlagGet(0)
			then
				battleVarInc(36, 1)
			end--if
			if var[36] > 4
			and not battleFlagGet(0)
			then
				battleFlagSet(0)
				dialog("Gold Dragon begins toFBstore energy!F")	-- 115
			end--if
			if wasTargetedWithAction("Magic")
			and not battleFlagGet(0)
			then
				pickAttack(254, 2, 7)	-- options: nothing, 🔴Bolt, 🔴Bolt 2
			end--if
		end,
	},
	[337] = {	--  0x0fb87a-0x0fb8a5 Skull Drgn
		think=||do
			setTarget(71)
			pickAttack(238, 139, 107)	-- options: Battle, Condemned, Elf Fire
			passTurn()
			setTarget(71)
			pickAttack(238, 139, 108)	-- options: Battle, Condemned, Specter
			passTurn()
			setTarget(71)
			pickAttack(238, 139, 107)	-- options: Battle, Condemned, Elf Fire
			passTurn()
			setTarget(68)
			doAttack(214)	-- Disaster
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target=self, anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(254, 238, 254)	-- options: nothing, Battle, nothing
			end--if
		end,
	},
	[338] = {	--  0x0fb8a5-0x0fb963 Blue Drgn
		think=||do
			if not battleFlagGet(288)
			then
				doAttack(141)	-- CleanSweep
				battleFlagSet(288)
			end--if
			if battleTimer() < 40
			then
				misc(4, 0)
				doAttack(141)	-- CleanSweep
			end--if
			if not battleFlagGet(289)
			and targetHasStatus{target=72, status=19}
			and targetDoesntHaveStatus{target=54, status=19}
			and targetDoesntHaveStatus{target=54, status=22}
			then
				setTarget(self)
				doAttack(25)	-- 🔵Slow
				setTarget(72)
				doAttack(158)	-- Rippler
				battleFlagSet(289)
			end--if
			if not battleFlagGet(289)
			and targetHasStatus{target=73, status=19}
			and targetDoesntHaveStatus{target=54, status=19}
			and targetDoesntHaveStatus{target=54, status=22}
			then
				setTarget(self)
				doAttack(25)	-- 🔵Slow
				setTarget(73)
				doAttack(158)	-- Rippler
				battleFlagSet(289)
			end--if
			if not battleFlagGet(289)
			and targetHasStatus{target=74, status=19}
			and targetDoesntHaveStatus{target=54, status=19}
			and targetDoesntHaveStatus{target=54, status=22}
			then
				setTarget(self)
				doAttack(25)	-- 🔵Slow
				setTarget(74)
				doAttack(158)	-- Rippler
				battleFlagSet(289)
			end--if
			if not battleFlagGet(289)
			and targetHasStatus{target=75, status=19}
			and targetDoesntHaveStatus{target=54, status=19}
			and targetDoesntHaveStatus{target=54, status=22}
			then
				setTarget(self)
				doAttack(25)	-- 🔵Slow
				setTarget(75)
				doAttack(158)	-- Rippler
				battleFlagSet(289)
			end--if
			if self.hp < 16384
			then
				setTarget(71)
				pickAttack(238, 142, 142)	-- options: Battle, Aqua Rake, Aqua Rake
				passTurn()
				setTarget(71)
				pickAttack(238, 190, 190)	-- options: Battle, Flash Rain, Flash Rain
				battleFlagClear(289)
			end--if
			pickAttack(238, 169, 169)	-- options: Battle, Acid Rain, Acid Rain
			passTurn()
			pickAttack(238, 238, 169)	-- options: Battle, Battle, Acid Rain
			battleFlagClear(289)
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target=self, anim=12}
			end--if
			if wasTargetedWithAction("Magic")
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
		end,
	},
	[339] = {	--  0x0fb963-0x0fb9f5 Red Dragon
		think=||do
			if monsterTimer() < 40
			then
				misc(0, 0)
				pickAttack(204, 149, 198)	-- options: S. Cross, L.4 Flare, Flare Star
			end--if
			if not battleFlagGet(288)
			and targetHasStatus{target=72, status=23}
			then
				setTarget(72)
				doAttack(239)	-- Special
				dialog("Remove “Rflect”")	-- 118
				battleFlagSet(288)
			end--if
			if not battleFlagGet(288)
			and targetHasStatus{target=73, status=23}
			then
				setTarget(73)
				doAttack(239)	-- Special
				dialog("Remove “Rflect”")	-- 118
				battleFlagSet(288)
			end--if
			if not battleFlagGet(288)
			and targetHasStatus{target=74, status=23}
			then
				setTarget(74)
				doAttack(239)	-- Special
				dialog("Remove “Rflect”")	-- 118
				battleFlagSet(288)
			end--if
			if not battleFlagGet(288)
			and targetHasStatus{target=75, status=23}
			then
				setTarget(75)
				doAttack(239)	-- Special
				dialog("Remove “Rflect”")	-- 118
				battleFlagSet(288)
			end--if
			if self.hp < 10240
			then
				setTarget(71)
				pickAttack(15, 9, 15)	-- options: 🔴Flare, 🔴Fire 3, 🔴Flare
				passTurn()
				setTarget(71)
				pickAttack(15, 9, 15)	-- options: 🔴Flare, 🔴Fire 3, 🔴Flare
				battleFlagClear(288)
			end--if
			pickAttack(5, 179, 5)	-- options: 🔴Fire 2, Fire Ball, 🔴Fire 2
			passTurn()
			pickAttack(5, 5, 179)	-- options: 🔴Fire 2, 🔴Fire 2, Fire Ball
			battleFlagClear(288)
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target=self, anim=12}
				battleFlagClear(288)
			end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			end--if
		end,
	},
	[340] = {	--  0x0fb9f5-0x0fba6f Piranha
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			and battleTimer() < 60
			and numEnemiesAlive() <= 0
			then
				misc(13, 0)
				showAndSetHPToMax{target=31, anim=4}
			end--if
			if numEnemiesAlive() <= 0
			and thisEnemyIsDead()
			and battlePlaceAvailable(0)
			then
				misc(13, 0)
				showAndSetHPToMax{target=21, anim=4}
			end--if
			if numEnemiesAlive() <= 0
			and thisEnemyIsDead()
			and battlePlaceAvailable(1)
			then
				misc(13, 0)
				showAndSetHPToMax{target=16, anim=4}
			end--if
			if numEnemiesAlive() <= 0
			and thisEnemyIsDead()
			and battlePlaceAvailable(3)
			then
				misc(13, 0)
				showAndSetHPToMax{target=25, anim=4}
			end--if
			if numEnemiesAlive() <= 0
			and thisEnemyIsDead()
			and battlePlaceAvailable(7)
			then
				misc(13, 0)
				showAndSetHPToMax{target=4, anim=4}
			end--if
			if numEnemiesAlive() <= 0
			and thisEnemyIsDead()
			and battlePlaceAvailable(15)
			then
				misc(13, 0)
				showAndSetHPToMax{target=13, anim=4}
			end--if
		end,
	},
	[341] = {	--  0x0fba6f-0x0fba87 Rizopas
		think=||do
			pickAttack(238, 239, 184)	-- options: Battle, Special, Mega Volt
			pickAttack(238, 1, 1)	-- options: Battle, 🔴Ice, 🔴Ice
			passTurn()
			pickAttack(111, 238, 238)	-- options: El Nino, Battle, Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
		end,
	},
	[342] = {	--  0x0fba87-0x0fbaa1 Specter
		think=||do
			pickAttack(1, 238, 254)	-- options: 🔴Ice, Battle, nothing
			passTurn()
			pickAttack(238, 1, 254)	-- options: Battle, 🔴Ice, nothing
			passTurn()
			pickAttack(254, 238, 189)	-- options: nothing, Battle, Raid
		end,
		counter=||do
			if wasTargeted()
			then
				setTarget(69)
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
		end,
	},
	[343] = {	--  0x0fbaa1-0x0fbaba Short Arm
		think=||do
			if self.hp < 10112
			then
				setTarget(71)
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
			pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
		end,
		counter=||do
			if wasTargeted()
			then
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			end--if
		end,
	},
	[344] = {	--  0x0fbaba-0x0fbaea Long Arm
		think=||do
			if self.hp < 10240
			then
				setTarget(71)
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
				setTarget(71)
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			end--if
			doAttack(238)	-- Battle
			passTurn()
			pickAttack(238, 238, 227)	-- options: Battle, Battle, Shock Wave
			passTurn()
			pickAttack(238, 227, 227)	-- options: Battle, Shock Wave, Shock Wave
		end,
		counter=||do
			if numEnemiesAlive() <= 0
			then
				setTarget(71)
				pickAttack(254, 227, 227)	-- options: nothing, Shock Wave, Shock Wave
				pickAttack(227, 254, 227)	-- options: Shock Wave, nothing, Shock Wave
				pickAttack(227, 227, 254)	-- options: Shock Wave, Shock Wave, nothing
			end--if
		end,
	},
	[345] = {	--  0x0fbaea-0x0fbb3e Face
		think=||do
			if self.hp < 10240
			then
				setTarget(71)
				pickAttack(239, 239, 226)	-- options: Special, Special, Dread
				passTurn()
				setTarget(71)
				pickAttack(239, 239, 226)	-- options: Special, Special, Dread
				passTurn()
				setTarget(71)
				pickAttack(239, 239, 226)	-- options: Special, Special, Dread
				setTarget(71)
				pickAttack(239, 239, 226)	-- options: Special, Special, Dread
				passTurn()
				setTarget(71)
				pickAttack(226, 188, 201)	-- options: Dread, Magnitude8, R.Polarity
			end--if
			pickAttack(201, 254, 254)	-- options: R.Polarity, nothing, nothing
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			pickAttack(201, 254, 254)	-- options: R.Polarity, nothing, nothing
			passTurn()
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			passTurn()
			setTarget(57)
			pickAttack(28, 28, 31)	-- options: 🔵Safe, 🔵Safe, 🔵Haste
			passTurn()
			setTarget(71)
			pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
		end,
		counter=||do
			if numEnemiesAlive() <= 0
			and thisEnemyIsDead()
			then
				setTarget(71)
				doAttack(21)	-- 🔴Quake
			end--if
		end,
	},
	[346] = {	--  0x0fbb3e-0x0fbb62 Tiger
		think=||do
			if self.hp < 11520
			then
				setTarget(71)
				pickAttack(204, 197, 198)	-- options: S. Cross, N. Cross, Flare Star
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
			pickAttack(254, 254, 254)	-- options: nothing, nothing, nothing
			passTurn()
			pickAttack(204, 198, 197)	-- options: S. Cross, Flare Star, N. Cross
			passTurn()
			pickAttack(254, 254, 254)	-- options: nothing, nothing, nothing
			passTurn()
			pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
		end,
		counter=||do
		end,
	},
	[347] = {	--  0x0fbb62-0x0fbb8b Tools
		think=||do
			if self.hp < 11520
			then
				setTarget(71)
				pickAttack(182, 212, 181)	-- options: Diffuser, Grav Bomb, Tek Laser
				passTurn()
				setTarget(71)
				pickAttack(182, 221, 187)	-- options: Diffuser, Missile, Absolute 0
				passTurn()
				setTarget(71)
				pickAttack(175, 212, 187)	-- options: Delta Hit, Grav Bomb, Absolute 0
			end--if
			pickAttack(182, 212, 181)	-- options: Diffuser, Grav Bomb, Tek Laser
			passTurn()
			pickAttack(182, 221, 180)	-- options: Diffuser, Missile, Atomic Ray
			passTurn()
			pickAttack(175, 212, 180)	-- options: Delta Hit, Grav Bomb, Atomic Ray
		end,
		counter=||do
		end,
	},
	[348] = {	--  0x0fbb8b-0x0fbc00 Magic
		think=||do
			if self.hp < 20096
			then
				setTarget(71)
				pickAttack(11, 11, 27)	-- options: 🔴Bolt 3, 🔴Bolt 3, 🔵Mute
				passTurn()
				setTarget(71)
				pickAttack(14, 15, 26)	-- options: 🔴Pearl, 🔴Flare, 🔵Rasp
				passTurn()
				setTarget(71)
				pickAttack(9, 6, 11)	-- options: 🔴Fire 3, 🔴Ice 2, 🔴Bolt 3
			end--if
			if self.hp < 30720
			then
				setTarget(71)
				pickAttack(36, 32, 53)	-- options: 🔵Rflect, 🔵Stop, ⚪Life 3
				passTurn()
				setTarget(71)
				pickAttack(10, 11, 29)	-- options: 🔴Ice 3, 🔴Bolt 3, 🔵Sleep
				passTurn()
				setTarget(71)
				pickAttack(14, 15, 40)	-- options: 🔴Pearl, 🔴Flare, 🔵Slow 2
			end--if
			setTarget(71)
			pickAttack(39, 31, 35)	-- options: 🔵Haste2, 🔵Haste, 🔵Imp
			passTurn()
			pickAttack(9, 9, 30)	-- options: 🔴Fire 3, 🔴Fire 3, 🔵Muddle
			passTurn()
			pickAttack(3, 4, 8)	-- options: 🔴Poison, 🔴Drain, 🔴Bio
			setTarget(68)
			pickAttack(44, 254, 254)	-- options: 🔵Dispel, nothing, nothing
			pickAttack(44, 254, 254)	-- options: 🔵Dispel, nothing, nothing
		end,
		counter=||do
			if self.hp < 5120
			and wasTargeted()
			then
				setTarget(71)
				pickAttack(17, 254, 254)	-- options: 🔴Quartr, nothing, nothing
				setTarget(68)
				pickAttack(44, 44, 254)	-- options: 🔵Dispel, 🔵Dispel, nothing
				pickAttack(44, 44, 254)	-- options: 🔵Dispel, 🔵Dispel, nothing
			end--if
			if self.hp < 10240
			and wasTargeted()
			then
				setTarget(71)
				pickAttack(17, 254, 254)	-- options: 🔴Quartr, nothing, nothing
			end--if
		end,
	},
	[349] = {	--  0x0fbc00-0x0fbc13 Hit
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				setTarget(71)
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
			end--if
		end,
	},
	[350] = {	--  0x0fbc13-0x0fbc35 Girl
		think=||do
			if numEnemiesAlive() <= 1
			then
				setTarget(61)
				doAttack(49)	-- ⚪Life 2
			end--if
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
		counter=||do
		end,
	},
	[351] = {	--  0x0fbc35-0x0fbc62 Sleep
		think=||do
			if self.hp < 10240
			then
				setTarget(71)
				doAttack(223)	-- Meteo
			end--if
			pickAttack(22, 23, 254)	-- options: 🔴W Wind, 🔴Merton, nothing
			passTurn()
			pickAttack(238, 238, 139)	-- options: Battle, Battle, Condemned
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				setTarget(71)
				doAttack(239)	-- Special
				pickAttack(239, 254, 254)	-- options: Special, nothing, nothing
			end--if
			if self.hp < 10240
			and wasTargeted()
			then
				setTarget(71)
				pickAttack(223, 210, 254)	-- options: Meteo, Train, nothing
			end--if
		end,
	},
	[352] = {	--  0x0fbc62-0x0fbc87 Hidonite
		think=||do
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
			passTurn()
			pickAttack(254, 238, 238)	-- options: nothing, Battle, Battle
			passTurn()
			pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			passTurn()
			pickAttack(239, 254, 238)	-- options: Special, nothing, Battle
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				misc(4, 0)
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
		end,
	},
	[353] = {	--  0x0fbc87-0x0fbcac Hidonite
		think=||do
			pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			passTurn()
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
			passTurn()
			pickAttack(254, 238, 238)	-- options: nothing, Battle, Battle
			passTurn()
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				misc(4, 0)
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
		end,
	},
	[354] = {	--  0x0fbcac-0x0fbcd1 Hidonite
		think=||do
			pickAttack(254, 238, 238)	-- options: nothing, Battle, Battle
			passTurn()
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
			passTurn()
			pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
			passTurn()
			pickAttack(238, 254, 239)	-- options: Battle, nothing, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				misc(4, 0)
			end--if
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
		end,
	},
	[359] = {	--  0x0fbcd1-0x0fbd36 SoulSaver
		think=||do
			if enemyIsAlive(0)
			and targetDoesntHaveStatus{target=54, status=23}
			then
				setTarget(self)
				doAttack(36)	-- 🔵Rflect
			end--if
			if not battleFlagGet(288)
			and self.mp < 16
			then
				setTarget(71)
				doAttack(239)	-- Special
				battleFlagSet(288)
			end--if
			if onlyOneTypeOfEnemyAlive()
			then
				pickAttack(254, 10, 11)	-- options: nothing, 🔴Ice 3, 🔴Bolt 3
				passTurn()
				pickAttack(9, 254, 11)	-- options: 🔴Fire 3, nothing, 🔴Bolt 3
				passTurn()
				pickAttack(9, 10, 254)	-- options: 🔴Fire 3, 🔴Ice 3, nothing
				battleFlagClear(288)
			end--if
			setTarget(48)
			pickAttack(45, 254, 254)	-- options: ⚪Cure, nothing, nothing
		end,
		counter=||do
			if battlePlaceAvailable(7)
			and enemyIsDead(7)
			then
				hideAndAllowTargeting{target=7, anim=8}
				showAndSetHPToMax{target=7, anim=9}
			end--if
			if battlePlaceAvailable(15)
			and enemyIsDead(15)
			then
				hideAndAllowTargeting{target=15, anim=8}
				showAndSetHPToMax{target=15, anim=9}
			end--if
			if wasTargeted()
			then
				pickAttack(238, 238, 254)	-- options: Battle, Battle, nothing
			end--if
		end,
	},
	[360] = {	--  0x0fbd36-0x0fbdb5 Ultros
		think=||do
			if not battleFlagGet(288)
			then
				dialog("No, really,FBthis is our LAST battle!FBTrust me!F")	-- 81
				battleFlagSet(288)
			end--if
			if battleFlagGet(289)
			and not battleFlagGet(292)
			and var[0] > 2
			then
				dialog("Ultros:FBI was drowsing the other dayFBwhen Mr. Chupon gnawed onFBmy head!FBHe needed something toFBpolish his teeth on!F")	-- 86
				battleFlagSet(292)
			end--if
			if battleFlagGet(289)
			and not battleFlagGet(291)
			and var[0] > 1
			then
				dialog("Ultros:FBBetter not irritate him!FBHe gets hungry when he'sFBirritated…F")	-- 82
				battleFlagSet(291)
			end--if
			if battleFlagGet(289)
			and not battleFlagGet(290)
			and var[0] > 0
			then
				dialog("Ultros:FBMr. Chupon's taciturn,FBbut terribly powerful!F")	-- 84
				battleFlagSet(290)
			end--if
			if battleFlagGet(289)
			then
				pickAttack(238, 208, 239)	-- options: Battle, Tentacle, Special
				passTurn()
				pickAttack(238, 208, 239)	-- options: Battle, Tentacle, Special
				battleVarInc(0, 1)
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 208, 239)	-- options: Battle, Tentacle, Special
		end,
		counter=||do
			if wasTargeted()
			and not battleFlagGet(289)
			and self.hp < 12800
			then
				dialog("Ultros:FBI lose AGAIN!FBWell, today I've brought a pal!FBMr. Chupon! Come on down!F")	-- 83
				showAndSetHPToMax{target=0, anim=3}
				dialog("Chupon:FBFungahhh!F")	-- 87
				battleFlagSet(289)
			end--if
		end,
	},
	[361] = {	--  0x0fbdb5-0x0fbdd8 Naughty
		think=||do
			if targetHasStatus{target=54, status=5}
			then
				setTarget(self)
				doAttack(35)	-- 🔵Imp
				doAttack(194)	-- Escape
			end--if
			pickAttack(238, 207, 239)	-- options: Battle, Cold Dust, Special
			passTurn()
			pickAttack(238, 238, 6)	-- options: Battle, Battle, 🔴Ice 2
			passTurn()
			pickAttack(238, 6, 186)	-- options: Battle, 🔴Ice 2, Blizzard
		end,
		counter=||do
			if wasTargetedWithAction("Magic")
			then
				setTarget(69)
				pickAttack(254, 254, 172)	-- options: nothing, nothing, Mute
			end--if
		end,
	},
	[362] = {	--  0x0fbdd8-0x0fbdfd Phunbaba
		think=||do
			if not battleFlagGet(0)
			then
				misc(1, 54)
				battleFlagSet(0)
			end--if
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(7, 7, 11)	-- options: 🔴Bolt 2, 🔴Bolt 2, 🔴Bolt 3
			passTurn()
			pickAttack(7, 144, 239)	-- options: 🔴Bolt 2, Blow Fish, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
		end,
	},
	[363] = {	--  0x0fbdfd-0x0fbe22 Phunbaba
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(7, 7, 11)	-- options: 🔴Bolt 2, 🔴Bolt 2, 🔴Bolt 3
			passTurn()
			pickAttack(7, 144, 239)	-- options: 🔴Bolt 2, Blow Fish, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			and self.hp < 20480
			then
				setTarget(self)
				doAttack(194)	-- Escape
			end--if
		end,
	},
	[364] = {	--  0x0fbe22-0x0fbe50 Phunbaba
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(7, 7, 11)	-- options: 🔴Bolt 2, 🔴Bolt 2, 🔴Bolt 3
			passTurn()
			pickAttack(7, 144, 239)	-- options: 🔴Bolt 2, Blow Fish, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				setTarget(68)
				doAttack(234)	-- BabaBreath
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			and self.hp < 15360
			then
				setTarget(68)
				doAttack(234)	-- BabaBreath
				setTarget(68)
				doAttack(234)	-- BabaBreath
				misc(2, 0)
			end--if
		end,
	},
	[365] = {	--  0x0fbe50-0x0fbe71 Phunbaba
		think=||do
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(7, 7, 11)	-- options: 🔴Bolt 2, 🔴Bolt 2, 🔴Bolt 3
			passTurn()
			pickAttack(7, 144, 239)	-- options: 🔴Bolt 2, Blow Fish, Special
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			then
				pickAttack(7, 254, 254)	-- options: 🔴Bolt 2, nothing, nothing
			end--if
		end,
	},
	[366] = {	--  0x0fbe71-0x0fbe79
		think=||do
			doAttack(131)	-- Fire Beam
			doBattleEvent(17)
			doAttack(17)	-- 🔴Quartr
			misc(2, 0)
		end,
		counter=||do
		end,
	},
	[367] = {	--  0x0fbe79-0x0fbe85
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
			if wasTargeted()
			then
				doBattleEvent(29)
				doAttack(29)	-- 🔵Sleep
				misc(2, 0)
			end--if
		end,
	},
	[368] = {	--  0x0fbe85-0x0fbe93
		think=||do
			pickAttack(85, 238, 238)	-- options: Joker Doom, Battle, Battle
		end,
		counter=||do
			if wasTargeted()
			then
				pickAttack(254, 254, 238)	-- options: nothing, nothing, Battle
			end--if
		end,
	},
	[369] = {	--  0x0fbe93-0x0fbeb0 Zone Eater
		think=||do
			pickAttack(16, 213, 213)	-- options: 🔴Demi, Engulf, Engulf
			passTurn()
			pickAttack(16, 213, 213)	-- options: 🔴Demi, Engulf, Engulf
		end,
		counter=||do
			if wasTargetedWithAction("Magic")
			then
				pickAttack(254, 254, 213)	-- options: nothing, nothing, Engulf
			end--if
			if wasTargetedWithAction("Fight")
			then
				pickAttack(254, 254, 207)	-- options: nothing, nothing, Cold Dust
			end--if
		end,
	},
	[370] = {	--  0x0fbeb0-0x0fbee1
		think=||do
			if not battleFlagGet(105)
			then
				dialog("Ooh…I'm hungry!F")	-- 35
			end--if
			misc(3, 0)
			dialog("Uwao, aooh!F I'm CL!FBI'm your friend!FBLet's travel together!F")	-- 36
			misc(9, 0)
		end,
		counter=||do
			if wasTargetedWithItem("Dried Meat")
			and not battleFlagGet(105)
			then
				misc(3, 0)
				battleFlagSet(105)
				doBattleEvent(13)
				doAttack(13)	-- 🔴Doom
				misc(2, 0)
			end--if
			if wasTargeted()
			then
				doBattleEvent(28)
				doAttack(28)	-- 🔵Safe
				misc(2, 0)
			end--if
		end,
	},
	[371] = {	--  0x0fbee1-0x0fbefe
		think=||do
			pickAttack(238, 238, 3)	-- options: Battle, Battle, 🔴Poison
			passTurn()
			pickAttack(238, 9, 2)	-- options: Battle, 🔴Fire 3, 🔴Bolt
			passTurn()
			pickAttack(8, 4, 8)	-- options: 🔴Bio, 🔴Drain, 🔴Bio
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndAllowTargeting{target=1, anim=11}
				doBattleEvent(23)
				doAttack(23)	-- 🔴Merton
				misc(2, 0)
			end--if
		end,
	},
	[372] = {	--  0x0fbefe-0x0fbf32
		think=||do
			if var[0] > 3
			then
				battleVarSet(0, 0)
				setTarget(self)
				useItem("Tonic", "Potion")
			end--if
			pickAttack(3, 5, 155)	-- options: 🔴Poison, 🔴Fire 2, Dischord
			passTurn()
			pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			passTurn()
			pickAttack(238, 26, 25)	-- options: Battle, 🔵Rasp, 🔵Slow
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				dialog("Look!FBThe, the door's opening!F")	-- 75
				misc(2, 0)
			end--if
			if wasTargeted()
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
				battleVarInc(0, 1)
			end--if
		end,
	},
	[373] = {	--  0x0fbf32-0x0fbf52 Officer
		think=||do
			pickAttack(238, 238, 238)	-- options: Battle, Battle, Battle
		end,
		counter=||do
			if wasTargetedWithAction("Steal")
			then
				battleFlagSet(109)
				battleFlagClear(108)
				hideAndAllowTargeting{target=3, anim=0}
				showAndSetHPToMax{target=7, anim=0}
				doBattleEvent(14)
				doAttack(14)	-- 🔴Pearl
				hideAndDisableTargeting{target=3, anim=0}
			end--if
		end,
	},
	[374] = {	--  0x0fbf52-0x0fbf5d Cadet
		think=||do
			if battleIndex[15131]
			then
				pickAttack(238, 238, 239)	-- options: Battle, Battle, Special
			end--if
		end,
		counter=||do
		end,
	},
	[375] = {	--  0x0fbf5d-0x0fbf60
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[376] = {	--  0x0fbf60-0x0fbf63
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[377] = {	--  0x0fbf63-0x0fbf65 Soldier
		think=||do
		end,
		counter=||do
		end,
	},
	[378] = {	--  0x0fbf65-0x0fbf71
		think=||do
			setTarget(43)
			doAttack(0)	-- 🔴Fire
			doAttack(5)	-- 🔴Fire 2
			doAttack(9)	-- 🔴Fire 3
			doBattleEvent(26)
			doAttack(26)	-- 🔵Rasp
			misc(2, 0)
		end,
		counter=||do
		end,
	},
	[379] = {	--  0x0fbf71-0x0fbfb3
		think=||do
			misc(7, 54)
			if battleIndex[32795]
			then
				doBattleEvent(19)
				doAttack(19)	-- 🔴Meteor
				hideAndDisableTargeting{target=0, anim=0}
			end--if
			if battleIndex[33051]
			then
				doBattleEvent(20)
				doAttack(20)	-- 🔴Ultima
				misc(2, 0)
			end--if
			if battleIndex[33307]
			then
				doBattleEvent(21)
				doAttack(21)	-- 🔴Quake
				misc(2, 0)
			end--if
			if battleIndex[34075]
			then
				doBattleEvent(24)
				doAttack(24)	-- 🔵Scan
				misc(2, 0)
			end--if
			if battleIndex[34331]
			then
				doBattleEvent(25)
				doAttack(25)	-- 🔵Slow
				misc(2, 0)
			end--if
			if battleIndex[35099]
			then
				doBattleEvent(30)
				doAttack(30)	-- 🔵Muddle
				misc(2, 0)
			end--if
		end,
		counter=||do
		end,
	},
	[380] = {	--  0x0fbfb3-0x0fbfb6
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[381] = {	--  0x0fbfb6-0x0fc043 Atma
		think=||do
			if battleFlagGet(288)
			then
				dialog("Unknown light surrounded Atma!F")	-- 131
				anim(12, 1, 0)
				pickAttack(254, 254, 254)	-- options: nothing, nothing, nothing
				passTurn()
				anim(12, 1, 0)
				pickAttack(254, 254, 254)	-- options: nothing, nothing, nothing
				passTurn()
				anim(11, 1, 0)
				setTarget(71)
				doAttack(20)	-- 🔴Ultima
				battleFlagClear(288)
			end--if
			if self.hp < 32640
			then
				setTarget(71)
				pickAttack(9, 141, 21)	-- options: 🔴Fire 3, CleanSweep, 🔴Quake
				passTurn()
				setTarget(71)
				pickAttack(9, 19, 198)	-- options: 🔴Fire 3, 🔴Meteor, Flare Star
				passTurn()
				setTarget(71)
				pickAttack(19, 21, 141)	-- options: 🔴Meteor, 🔴Quake, CleanSweep
				passTurn()
				setTarget(71)
				pickAttack(9, 9, 198)	-- options: 🔴Fire 3, 🔴Fire 3, Flare Star
			end--if
			if not battleFlagGet(291)
			then
				dialog("I'm Atma……FBLeft here since birth…FBForgotten in the river of time…FBI've had an eternity to…FBponder the meaning of things…FBAnd now I have an answer…F")	-- 139
				anim(11, 1, 0)
				battleFlagSet(291)
			end--if
			pickAttack(9, 10, 204)	-- options: 🔴Fire 3, 🔴Ice 3, S. Cross
			passTurn()
			pickAttack(11, 10, 9)	-- options: 🔴Bolt 3, 🔴Ice 3, 🔴Fire 3
			passTurn()
			pickAttack(11, 11, 204)	-- options: 🔴Bolt 3, 🔴Bolt 3, S. Cross
			passTurn()
			pickAttack(9, 197, 197)	-- options: 🔴Fire 3, N. Cross, N. Cross
		end,
		counter=||do
			if thisEnemyIsDead()
			then
				hideAndDisableTargeting{target="all enemies", anim=12}
			end--if
			if wasTargeted()
			and not battleFlagGet(288)
			then
				pickAttack(238, 254, 254)	-- options: Battle, nothing, nothing
				battleVarInc(3, 1)
			end--if
			if var[3] > 12
			then
				battleFlagSet(288)
				battleVarSet(3, 0)
			end--if
		end,
	},
	[382] = {	--  0x0fc043-0x0fc046
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
	},
	[383] = {	--  0x0fc046-0x0fc050
		think=||do
			doAttack(238)	-- Battle
		end,
		counter=||do
		end,
-- !!! battle script at 0fc046 only has 9 returns, expected 2
	},
}
