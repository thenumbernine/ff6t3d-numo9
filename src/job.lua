-- job.lua is the class, jobs.lua is the list
local class = require 'ext.class'

local getJobLevelForTotalJP = require 'util'.getJobLevelForTotalJP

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

Job.prereqFulfilled = |:,ent|do
	if self.prereq then
		if not ent then return false end
		for jobname, level in pairs(self.prereq) do
			local jobInfo = ent.jobInfo[jobname]
			if not jobInfo then return false end
			if getJobLevelForTotalJP(jobInfo.jpTotal) < level then return false end
		end
		return true
	end
	-- if there's no .prereq then don't unlock
end

return Job
