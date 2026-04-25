local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local PlaceId = game.PlaceId

print("--- МОНИТОРИНГ СЕРВЕРОВ ЗАПУЩЕН ---")

local function getServers()
    local url = "https://roblox.com" .. PlaceId .. "/servers/Public?sortOrder=Desc&limit=50"
    local success, result = pcall(function() return game:HttpGet(url) end)
    
    if success then
        local data = HttpService:JSONDecode(result)
        for i, server in pairs(data.data) do
            -- Выводим инфу о сервере в консоль (F9)
            print(string.format("Сервер #%d | Игроков: %d/%d | Пинг: %d", i, server.playing, server.maxPlayers, server.ping or 0))
            print("ID сервера для ТП: " .. server.id)
            print("---------------------------")
        end
        print("Чтобы зайти на сервер, используй: TeleportService:TeleportToPlaceInstance(PlaceId, 'ID_СЕРВЕРА')")
    else
        warn("Ошибка при получении списка серверов")
    end
end

getServers()
