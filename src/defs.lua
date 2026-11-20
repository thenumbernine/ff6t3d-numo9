-- this is supposed to be a sort of master config file

local defs = {}

-- false is default, which means attribute battle ticks happen continuously wth a frequency proportional to the charge timers
-- true means only handle them on turn end
defs.battleTimedAttributesOnTurnEnd = false

-- tick max is 65536.  30 ticks/second is standard, scaled by the client's speed
defs.battleTicksPerSecond = 250		-- 30

-- max ticks before a turn ends
defs.battleChargeTimeMax = 65536

-- whether we reset hp & mp (& stats plz) on start
defs.battleResetStatsOnStart = true	-- false

-- set to 'true' and call `require 'stages'.buildStageArgs()` to mixin 3d-voxelmap with original game
defs.mixingIn3DStages = false

return defs
