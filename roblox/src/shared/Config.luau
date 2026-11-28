local Config = {}

Config.MAX_PLAYERS = 20
Config.LOBBY_SECONDS = 30
Config.MATCH_SECONDS = 600
Config.RESULTS_SECONDS = 8

Config.STATES = table.freeze({
	Lobby = "Lobby",
	Starting = "Starting",
	Survival = "Survival",
	Results = "Results",
})

return table.freeze(Config)
