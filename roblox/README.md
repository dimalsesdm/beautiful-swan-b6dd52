# Chaos Island — Plan 1: boucle de manche

Base Roblox/Luau compatible avec Rojo pour la première itération jouable.

## Arborescence Studio

```text
ReplicatedStorage/ChaosIsland/Shared
  Config.luau
  MatchState.luau
  RewardCalculator.luau
ServerScriptService/ChaosIsland
  MatchServer.server.luau
  IslandBootstrap.server.luau
StarterPlayer/StarterPlayerScripts/ChaosIsland
  MatchClient.client.luau
```

Les modules partagés peuvent aussi être copiés manuellement dans `ReplicatedStorage` dans le même emplacement.

## Installation rapide

1. Ouvre Roblox Studio.
2. Crée une nouvelle place vide.
3. Installe Rojo, puis connecte ce dossier à Studio avec `rojo serve roblox/default.project.json`.
4. Lance une partie avec un ou plusieurs joueurs test.
5. Clique **Play** dans Studio et attends le countdown du lobby.

Sans Rojo, copie les fichiers dans les emplacements indiqués ci-dessous dans l’Explorer.

## Fichiers

- `src/shared/Config.luau` → `ReplicatedStorage/ChaosIsland/Shared/Config`
- `src/shared/MatchState.luau` → `ReplicatedStorage/ChaosIsland/Shared/MatchState`
- `src/shared/RewardCalculator.luau` → `ReplicatedStorage/ChaosIsland/Shared/RewardCalculator`
- `src/server/MatchServer.server.luau` → `ServerScriptService/ChaosIsland/MatchServer`
- `src/server/IslandBootstrap.server.luau` → `ServerScriptService/ChaosIsland/IslandBootstrap`
- `src/client/MatchClient.client.luau` → `StarterPlayer/StarterPlayerScripts/ChaosIsland/MatchClient`

## Comportement du lobby

- Dès qu’un joueur rejoint, le serveur reste en lobby.
- Le countdown démarre à 30 secondes.
- À 20 joueurs, la manche démarre immédiatement.
- Avec un seul joueur, la manche peut démarrer normalement.
- Les joueurs éliminés deviennent spectateurs jusqu’à la fin.
- Les joueurs qui rejoignent pendant une manche deviennent spectateurs jusqu’à la manche suivante.

## Limites de cette livraison

Cette première version contient uniquement la boucle de manche et un terrain provisoire en blocs. Elle ne contient pas encore les ressources, l’inventaire, les créatures, le directeur ni DataStore.
