-- job.lua is the class, jobs.lua is the list
local class = require 'ext.class'

local Job = class()

Job.price = 1500

-- TODO this isn't used ...
Job.getEquippableSkills = |:|do
	local skills = table()
	if self.primarySkill then skills:insert(self.primarySkill) end
	if self.skills then
		skills:append(self.skills)
	end
	return skills
end

-- TODO this needs getJobLevelForTotalJP to be defined somewhere...
Job.prereqFulfilled = |:,unit|do
	if self.prereq then
		if not unit then return false end
		for jobname, level in pairs(self.prereq) do
			local jobInfo = unit.jobInfo[jobname]
			if not jobInfo then return false end
			if getJobLevelForTotalJP(jobInfo.totalJP) < level then return false end
		end
	end
	return true
end

return Job
