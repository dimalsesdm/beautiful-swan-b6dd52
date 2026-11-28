local RewardCalculator = {}

function RewardCalculator.calculate(survivalSeconds, survivedFully)
	survivalSeconds = math.max(0, math.floor(survivalSeconds))
	local secondsReward = math.floor(survivalSeconds / 10)
	local completionReward = if survivedFully then 50 else 0
	return math.max(0, secondsReward + completionReward)
end

return table.freeze(RewardCalculator)
