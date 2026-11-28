local MatchState = {}

MatchState.States = table.freeze({
	Lobby = "Lobby",
	Starting = "Starting",
	Survival = "Survival",
	Results = "Results",
})

function MatchState.create(initialState)
	return {
		phase = initialState or MatchState.States.Lobby,
		phaseEndsAt = 0,
		matchStartedAt = 0,
		participants = {},
		joinedDuringMatch = {},
	}
end

function MatchState.setPhase(state, phase, endsAt)
	state.phase = phase
	state.phaseEndsAt = endsAt or 0
end

function MatchState.addParticipant(state, userId)
	state.participants[userId] = {
		userId = userId,
		alive = true,
		survivalSeconds = 0,
		joinedDuringMatch = state.phase == MatchState.States.Survival,
	}
end

function MatchState.removeParticipant(state, userId)
	state.participants[userId] = nil
end

function MatchState.markEliminated(state, userId)
	local participant = state.participants[userId]
	if participant then
		participant.alive = false
	end
end

function MatchState.updateSurvivalTime(state, elapsedSeconds)
	for _, participant in state.participants do
		if participant.alive then
			participant.survivalSeconds = elapsedSeconds
		end
	end
end

function MatchState.aliveCount(state)
	local count = 0
	for _, participant in state.participants do
		if participant.alive then
			count += 1
		end
	end
	return count
end

function MatchState.isFinished(state, elapsedSeconds)
	return elapsedSeconds >= state.matchDuration or MatchState.aliveCount(state) == 0
end

return table.freeze(MatchState)
