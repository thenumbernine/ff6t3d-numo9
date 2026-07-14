-- anim.lua is the utillity functions, anims.lua is the list

local animGetFrame = |anim, seqName, frameIndex, angle, animSpeed| do
	local seq = anim.seqs[seqName] or anim.seq0
	if not frameIndex then
		frameIndex = frameIndex or math.floor(time() * (animSpeed or 6))
	end
	frameIndex %= #seq
	local seqFrame = assert.index(seq, frameIndex+1, "seq[frameIndex+1]")
	local frameForAngle = seqFrame:forAngle(angle)
	local frameName = assert.index(frameForAngle, 'frame', "frameForAngle.frame")
	local hflip = frameForAngle.hflip
	local frame = anim.frames[frameName]
		--or error("missing anim.frames["..frameName"]")
	return frame, hflip
end

return {
	animGetFrame = animGetFrame,
}
