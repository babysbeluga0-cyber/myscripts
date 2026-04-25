local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local PlaceId = game.PlaceId

print("--- МОНИТОРИНГ И ESP ЗАПУЩЕНЫ ---")

-- [[ ФУНКЦИЯ ESP (Подсветка предметов) ]] --
local function applyESP()
    for _, obj in pairs(workspace:GetDescendants()) do
        -- Ищем предметы (в Steal a Brainrot это обычно объекты с именами Brainrot, Item или Head)
        if obj:IsA("BasePart") and (obj.Name:find("Brainrot") or obj.Name:find("Head")) then
            if not obj:FindFirstChild("SelectionBox") then
                local box = Instance.new("SelectionBox")
                box.Adornee = obj
                box.Color3 = Color3.fromRGB(255, 0, 0) -- Красный цвет
                box.LineThickness = 0.05
                box.Parent = obj
                
                local bill = Instance.new("BillboardGui", obj)
                bill.AlwaysOnTop = true
                bill.Size = UDim2.new(0, 100, 0, 50)
                bill.StudsOffset = Vector3.new(0, 2, 0)
                
                local lab = Instance.new("TextLabel", bill)
                lab.Text = obj.Name
                lab.TextColor3 = Color3.new(1, 1, 1)
                lab.BackgroundTransparency = 1
                lab.Size = UDim2.new(1, 0, 1, 0)
            end
        end
    end
end

-- [[ ИСПРАВЛЕННЫЙ СЕРВЕР ХОППЕР ]] --
local function getServers()
    -- Используем правильный API адрес
    local url = "https://roblox.com" .. PlaceId .. "/servers/Public?sortOrder=Desc&limit=50"
    local success, result = pcall(function() return game:HttpGet(url) end)
    
    if success and result then
        local data = HttpService:JSONDecode(result)
        if data and data.data then
            for i, server in pairs(data.data) do
                print(string.format("Сервер #%d | Игроков: %d/%d", i, server.playing, server.maxPlayers))
            end
        else
            warn("Данные серверов пусты")
        end
    else
        warn("Ошибка запроса к API")
    end
end

-- Запуск
applyESP()
getServers()
