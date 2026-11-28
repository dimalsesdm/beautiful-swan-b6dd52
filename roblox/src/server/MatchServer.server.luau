local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("ChaosIsland")
local Config = require(Shared:WaitForChild("Config"))
local MatchStateModule = require(Shared:WaitForChild("MatchState"))
local RewardCalculator = require(Shared:WaitForChild("RewardCalculator"))

local state = MatchStateModule.create(Config.STATES.Lobby)
state.matchDuration = Config.MATCH_SECONDS

local Remotes = ReplicatedStorage:FindFirstChild("ChaosIslandRemotes")
if not Remotes then
	Remotes = Instance.new("Folder")
	Remotes.Name = "ChaosIslandRemotes"
	Remotes.Parent = ReplicatedStorage
end

local StatusRemote = Remotes:FindFirstChild("Status") or Instance.new("RemoteEvent")
StatusRemote.Name = "Status"
StatusRemote.Parent = Remotes

local lobbyDeadline = 0

local function broadcast()
	StatusRemote:FireAllClients({
		phase = state.phase,
		secondsRemaining = math.max(0, math.ceil(state.phaseEndsAt - os.clock())),
		playerCount = #Players:GetPlayers(),
		aliveCount = MatchStateModule.aliveCount(state),
	})
end

local function resetLobby()
	MatchStateModule.setPhase(state, Config.STATES.Lobby, os.clock())
	for _, player in Players:GetPlayers() do
		player.CharacterAdded:Connect(function(character)
			character:PivotTo(workspace.SpawnLocation.CFrame)
		end)
		if player.Character then
			player.Character:PivotTo(workspace.SpawnLocation.CFrame)
		end
	end
	lobbyDeadline = os.clock() + Config.LOBBY_SECONDS
	broadcast()
end

local function startMatch()
	MatchStateModule.setPhase(state, Config.STATES.Starting, os.clock() + 5)
	for _, player in Players:GetPlayers() do
		MatchStateModule.addParticipant(state, player.UserId)
		if player.Character then
			local spawn = workspace:FindFirstChild("IslandSpawn")
			if spawn then
				player.Character:PivotTo(spawn.CFrame)
			end
		end
	end

	broadcast()
	for _ = 5, 1, -1 do
		StatusRemote:FireAllClients({
			phase = Config.STATES.Starting,
			secondsRemaining = _,
			playerCount = #Players:GetPlayers(),
			aliveCount = MatchStateModule.aliveCount(state),
		})
		 task.wait(1)
	end

	MatchStateModule.setPhase(state, Config.STATES.Survival, os.clock() + state.matchDuration)
	state.matchStartedAt = os.clock()
	broadcast()
end

local function setSpectator(player)
	local character = player.Character
	if not character then return end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		 humanoid.PlatformStand = true
	end
	player:LoadCharacter()
	local spectatorCharacter = player.Character
	if spectatorCharacter then
		local spawn = workspace:FindFirstChild("LobbySpawn") or workspace.SpawnLocation
		 spectatorCharacter:PivotTo(spawn.CFrame)
	end
end

local function finishMatch()
	MatchStateModule.setPhase(state, Config.STATES.Results, os.clock() + Config.RESULTS_SECONDS)
	for userId, participant in state.participants do
		local player = Players:GetPlayerByUserId(userId)
		if player then
			local reward = RewardCalculator.calculate(participant.survivalSeconds, participant.alive)
			StatusRemote:FireClient(player, {
				phase = Config.STATES.Results,
				secondsRemaining = Config.RESULTS_SECONDS,
				survivalSeconds = participant.survivalSeconds,
				reward = reward,
			})
		end
	end
	broadcast()
	task.wait(Config.RESULTS_SECONDS)
	resetLobby()
end

Players.PlayerAdded:Connect(function(player)
	if state.phase == Config.STATES.Survival or state.phase == Config.STATES.Results then
		MatchStateModule.addParticipant(state, player.UserId)
		setSpectator(player)
	else
		MatchStateModule.addParticipant(state, player.UserId)
	end
	if state.phase == Config.STATES.Lobby then
		lobbyDeadline = os.clock() + Config.LOBBY_SECONDS
	end
	broadcast()
end)

Players.PlayerRemoving:Connect(function(player)
	local participant = state.participants[player.UserId]
	if participant then
		participant.survivalSeconds = math.floor(os.clock() - state.matchStartedAt)
	end
	MatchStateModule.removeParticipant(state, player.UserId)
	broadcast()
end)

for _, player in Players:GetPlayers() do
	MatchStateModule.addParticipant(state, player.UserId)
end
lobbyDeadline = os.clock() + Config.LOBBY_SECONDS

while true do
	if state.phase == Config.STATES.Lobby then
		if #Players:GetPlayers() >= Config.MAX_PLAYERS then
			startMatch()
		elseif os.clock() >= lobbyDeadline then
			if #Players:GetPlayers() > 0 then
				startMatch()
			else
				lobbyDeadline = os.clock() + Config.LOBBY_SECONDS
			end
		end
	elseif state.phase == Config.STATES.Survival then
		local elapsed = os.clock() - state.matchStartedAt
		MatchStateModule.updateSurvivalTime(state, elapsed)
		if MatchStateModule.isFinished(state, elapsed) then
			finishMatch()
		end
	end

	broadcast()
	task.wait(1)
end
