local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local status = ReplicatedStorage:WaitForChild("ChaosIslandRemotes"):WaitForChild("Status")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ChaosIslandHUD"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local panel = Instance.new("TextLabel")
panel.Name = "StatusPanel"
panel.Size = UDim2.fromOffset(320, 116)
panel.Position = UDim2.new(0.5, -160, 0, 20)
panel.BackgroundColor3 = Color3.fromRGB(15, 20, 22)
panel.BackgroundTransparency = 0.12
panel.BorderSizePixel = 0
panel.TextColor3 = Color3.new(1, 1, 1)
panel.TextScaled = true
panel.TextWrapped = true
panel.Font = Enum.Font.GothamBold
panel.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = panel

status.OnClientEvent:Connect(function(payload)
	if payload.phase == "Lobby" then
		panel.Text = string.format("Lobby\n%s joueur(s)\nDépart dans %ds", payload.playerCount, payload.secondsRemaining)
	elseif payload.phase == "Starting" then
		panel.Text = string.format("La manche commence dans %d", payload.secondsRemaining)
	elseif payload.phase == "Survival" then
		panel.Text = string.format("SURVIE\n%d survivants\n%ds restantes", payload.aliveCount, payload.secondsRemaining)
	elseif payload.phase == "Results" then
		panel.Text = string.format("FIN DE MANCHE\nSurvie : %ds\nRécompense : %d", payload.survivalSeconds or 0, payload.reward or 0)
	end
end)
