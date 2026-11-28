local MatchState = require(script.Parent:WaitForChild("MatchState"))
local RewardCalculator = require(script.Parent:WaitForChild("RewardCalculator"))

local function assertEqual(actual, expected, message)
	assert(actual == expected, string.format("%s: attendu %s, obtenu %s", message, tostring(expected), tostring(actual)))
end

local state = MatchState.create(MatchState.States.Lobby)
assertEqual(state.phase, "Lobby", "état initial")

MatchState.addParticipant(state, 123)
assertEqual(MatchState.aliveCount(state), 1, "participant vivant")

MatchState.markEliminated(state, 123)
assertEqual(MatchState.aliveCount(state), 0, "élimination")

assertEqual(RewardCalculator.calculate(0, false), 0, "récompense minimale")
assertEqual(RewardCalculator.calculate(100, false), 10, "récompense temps")
assertEqual(RewardCalculator.calculate(100, true), 60, "bonus survie")

print("Chaos Island — tests du module logique : OK")
