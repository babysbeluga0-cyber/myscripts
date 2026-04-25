local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local PlaceId = game.PlaceId

print("--- SERVER HOPPER ЗАПУЩЕН ---")

local function hop()
    -- Получаем список серверов
    local url = "https://roblox.com" .. PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
    
    local success, result = pcall(function()
        return game:HttpGet(url)
    end)
    
    if success then
        local data = HttpService:JSONDecode(result)
        if data and data.data then
            -- Ищем сервер, где есть место и это не наш текущий сервер
            for _, server in pairs(data.data) do
                if server.playing < server.maxPlayers and server.id ~= game.JobId then
                    print("Сервер найден! Игроков: " .. server.playing .. ". Перехожу...")
                    TeleportService:TeleportToPlaceInstance(PlaceId, server.id)
                    return
                end
            end
        end
        warn("Не нашли куда прыгнуть, пробуем еще раз...")
    else
        warn("Ошибка связи с Roblox API.")
    end
end

-- Запускаем прыжок
hop()
