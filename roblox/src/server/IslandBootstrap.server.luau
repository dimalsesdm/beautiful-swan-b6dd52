local Workspace = game:GetService("Workspace")

local function part(name, size, position, color)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.Position = position
	p.Anchored = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.BrickColor = BrickColor.new(color)
	p.Parent = Workspace
	return p
end

for _, old in Workspace:GetChildren() do
	if old:GetAttribute("ChaosIslandTemporary") then
		old:Destroy()
	end
end

local island = part("TemporaryIsland", Vector3.new(180, 10, 180), Vector3.new(0, -5, 0), "Camo")
island:SetAttribute("ChaosIslandTemporary", true)

for x = -70, 70, 35 do
	for z = -70, 70, 35 do
		local block = part("ForestBlock", Vector3.new(30, 1, 30), Vector3.new(x, 1, z), "Forest green")
		block:SetAttribute("ChaosIslandTemporary", true)
	end
end

local lobby = part("LobbyPlatform", Vector3.new(60, 2, 60), Vector3.new(0, 7, -240), "Lime green")
lobby:SetAttribute("ChaosIslandTemporary", true)

local lobbySpawn = Instance.new("SpawnLocation")
lobbySpawn.Name = "LobbySpawn"
lobbySpawn.Size = Vector3.new(8, 1, 8)
lobbySpawn.Position = Vector3.new(0, 9, -240)
lobbySpawn.Anchored = true
lobbySpawn.Neutral = true
lobbySpawn:SetAttribute("ChaosIslandTemporary", true)
lobbySpawn.Parent = Workspace

local islandSpawn = Instance.new("SpawnLocation")
islandSpawn.Name = "IslandSpawn"
islandSpawn.Size = Vector3.new(8, 1, 8)
islandSpawn.Position = Vector3.new(0, 2, 0)
islandSpawn.Anchored = true
islandSpawn.Neutral = true
islandSpawn:SetAttribute("ChaosIslandTemporary", true)
islandSpawn.Parent = Workspace

local globalSpawn = workspace:FindFirstChild("SpawnLocation")
if not globalSpawn then
	globalSpawn = Instance.new("SpawnLocation")
	globalSpawn.Name = "SpawnLocation"
	globalSpawn.Size = Vector3.new(8, 1, 8)
	globalSpawn.Position = Vector3.new(0, 9, -240)
	globalSpawn.Anchored = true
	globalSpawn.Neutral = true
	globalSpawn.Parent = Workspace
end
