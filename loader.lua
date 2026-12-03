local GAMES = {
    [4777817887] = "dceacebeff5afc68d2e0c68049966a80",
    [6931042565] = "b276126718ba6d1944d65c078e9de092",
}

local script = GAMES[game.GameId]
if not script then
    warn(`[Hydra] This game is not supported (GameId {game.GameId}, PlaceId {game.PlaceId}).`)
    return
end

local key = (getgenv and getgenv().script_key) or script_key
if type(key) ~= "string" or key == "" then
    warn("[Hydra] Set script_key = \"YOUR_KEY\" before running the loader.")
    return
end
getgenv().script_key = key

loadstring(game:HttpGet(`https://api.luarmor.net/files/v4/loaders/{script}.lua`))()
