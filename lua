-- 🔥 ONIXAR ULTIMATE DOMINATION SCRIPT v8.1 - FIXED GUI
-- Исправленная версия с гарантированным показом меню

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local TeleportService = game:GetService("TeleportService")

-- ⚙️ КОНФИГУРАЦИЯ
local VALID_KEY = "48ae6deada3d1349f9393a47c710d267"
local BOT_TOKEN = "8450521063:AAGb5Rppc4Wj8oFcY-uts22G1ihCu4t1XDo"
local ADMIN_CHAT_ID = "8450521063"
local TELEGRAM_SELLER = "@IlYaGeLaSiMoV"

-- 📊 СОСТОЯНИЕ
local keyActivated = false
local guiCreated = false
local mainGUI = nil
local player = Players.LocalPlayer

-- 🔗 ТЕЛЕГРАМ ФУНКЦИИ
local function sendToTelegram(message)
    pcall(function()
        local url = "https://api.telegram.org/bot" .. BOT_TOKEN .. "/sendMessage"
        local payload = {
            chat_id = ADMIN_CHAT_ID,
            text = message,
            parse_mode = "Markdown",
            disable_web_page_preview = true
        }
        HttpService:PostAsync(url, HttpService:JSONEncode(payload))
    end)
end

local function logAction(action, details)
    local logMsg = "🎮 *ONIXAR SCRIPT LOG*\n"
    logMsg = logMsg .. "👤 Игрок: `" .. player.Name .. "`\n"
    logMsg = logMsg .. "🆔 ID: `" .. player.UserId .. "`\n"
    logMsg = logMsg .. "🎯 Действие: " .. action .. "\n"
    logMsg = logMsg .. "📝 Детали: " .. (details or "Нет") .. "\n"
    logMsg = logMsg .. "⏰ Время: " .. os.date("%H:%M:%S")
    sendToTelegram(logMsg)
end

-- 🔐 ПРОВЕРКА КЛЮЧА
local function validateKey(inputKey)
    return inputKey == VALID_KEY
end

-- ✨ БАЗОВЫЕ ФУНКЦИИ (упрощённые для примера)
local function activateGodmode()
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.Health = math.huge
    end
end

local function teleportToMouse()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local mouse = player:GetMouse()
        player.Character.HumanoidRootPart.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 5, 0))
    end
end

-- 🎮 СОЗДАНИЕ ГРАФИЧЕСКОГО ИНТЕРФЕЙСА (ИСПРАВЛЕННАЯ ВЕРСИЯ)
local function createMainGUI()
    -- Удаляем старое меню если есть
    if mainGUI then
        mainGUI:Destroy()
    end
    
    -- Создаём ScreenGui с разными методами родительства
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "ONIXAR_MAIN_GUI_v81"
    screenGui.ResetOnSpawn = false
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    -- Пробуем разные способы вставки GUI
    local success = pcall(function()
        screenGui.Parent = CoreGui
    end)
    
    if not success then
        success = pcall(function()
            screenGui.Parent = player:WaitForChild("PlayerGui")
        end)
    end
    
    if not success then
        warn("[ONIXAR] Не удалось создать GUI. Пробуем альтернативный метод...")
        return nil
    end
    
    -- ОСНОВНОЙ ФРЕЙМ
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0.3, 0, 0.6, 0)
    mainFrame.Position = UDim2.new(0.7, 0, 0.2, 0)
    mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    mainFrame.BorderColor3 = Color3.fromRGB(255, 50, 50)
    mainFrame.BorderSizePixel = 3
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Parent = screenGui
    
    -- ЗАГОЛОВОК
    local title = Instance.new("TextLabel")
    title.Text = "🔥 ONIXAR DOMINATION"
    title.Size = UDim2.new(1, 0, 0.06, 0)
    title.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 18
    title.Parent = mainFrame
    
    -- КНОПКА ЗАКРЫТИЯ
    local closeBtn = Instance.new("TextButton")
    closeBtn.Text = "X"
    closeBtn.Size = UDim2.new(0.08, 0, 0.06, 0)
    closeBtn.Position = UDim2.new(0.92, 0, 0, 0)
    closeBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = mainFrame
    
    closeBtn.MouseButton1Click:Connect(function()
        screenGui.Enabled = false
    end)
    
    -- ИНФОРМАЦИЯ О КЛЮЧЕ
    local infoLabel = Instance.new("TextLabel")
    infoLabel.Text = "🔐 Ключ: 48ae6deada3d1349f9393a47c710d267\n💳 Цена: 10 рублей\n📱 Продавец: " .. TELEGRAM_SELLER
    infoLabel.Size = UDim2.new(0.9, 0, 0.12, 0)
    infoLabel.Position = UDim2.new(0.05, 0, 0.08, 0)
    infoLabel.TextColor3 = Color3.fromRGB(255, 255, 100)
    infoLabel.BackgroundTransparency = 1
    infoLabel.TextWrapped = true
    infoLabel.Font = Enum.Font.Gotham
    infoLabel.TextSize = 14
    infoLabel.Parent = mainFrame
    
    -- ПОЛЕ ДЛЯ ВВОДА КЛЮЧА
    local keyBox = Instance.new("TextBox")
    keyBox.PlaceholderText = "Введите ключ здесь..."
    keyBox.Size = UDim2.new(0.9, 0, 0.06, 0)
    keyBox.Position = UDim2.new(0.05, 0, 0.22, 0)
    keyBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    keyBox.Font = Enum.Font.Gotham
    keyBox.TextSize = 16
    keyBox.ClearTextOnFocus = false
    keyBox.Parent = mainFrame
    
    -- КНОПКА АКТИВАЦИИ
    local activateBtn = Instance.new("TextButton")
    activateBtn.Text = "⚡ АКТИВИРОВАТЬ"
    activateBtn.Size = UDim2.new(0.9, 0, 0.06, 0)
    activateBtn.Position = UDim2.new(0.05, 0, 0.3, 0)
    activateBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    activateBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    activateBtn.Font = Enum.Font.GothamBold
    activateBtn.TextSize = 16
    activateBtn.Parent = mainFrame
    
    -- КНОПКИ ФУНКЦИЙ (скрыты до активации)
    local buttonsFrame = Instance.new("ScrollingFrame")
    buttonsFrame.Size = UDim2.new(0.9, 0, 0.55, 0)
    buttonsFrame.Position = UDim2.new(0.05, 0, 0.38, 0)
    buttonsFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    buttonsFrame.BorderSizePixel = 0
    buttonsFrame.ScrollBarThickness = 8
    buttonsFrame.Visible = false
    buttonsFrame.CanvasSize = UDim2.new(0, 0, 2, 0) -- Прокрутка
    buttonsFrame.Parent = mainFrame
    
    -- СПИСОК ФУНКЦИЙ
    local functions = {
        {"💀 БЕССМЕРТИЕ", function() activateGodmode() end, Color3.fromRGB(255, 50, 50)},
        {"📡 ТЕЛЕПОРТ К МЫШКЕ", function() teleportToMouse() end, Color3.fromRGB(0, 150, 255)},
        {"⚡ СКОРОСТЬ x5", function() 
            if player.Character and player.Character:FindFirstChild("Humanoid") then
                player.Character.Humanoid.WalkSpeed = 100
            end
        end, Color3.fromRGB(0, 255, 100)},
        {"🦘 ВЫСОКИЙ ПРЫЖОК", function()
            if player.Character and player.Character:FindFirstChild("Humanoid") then
                player.Character.Humanoid.JumpPower = 200
            end
        end, Color3.fromRGB(255, 150, 0)},
        {"👻 НЕВИДИМОСТЬ", function()
            if player.Character then
                for _, part in ipairs(player.Character:GetChildren()) do
                    if part:IsA("BasePart") then
                        part.Transparency = 0.8
                    end
                end
            end
        end, Color3.fromRGB(150, 150, 150)},
        {"🦅 ВКЛЮЧИТЬ ПОЛЕТ", function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGui/main/FlyGui.lua"))()
        end, Color3.fromRGB(0, 100, 200)},
        {"🎯 ESP ИГРОКОВ", function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/zephyr1011/Universal-ESP/main/UniversalESP.lua"))()
        end, Color3.fromRGB(255, 0, 255)},
        {"☠️ УБИТЬ ВСЕХ", function()
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= player and p.Character then
                    pcall(function()
                        p.Character:BreakJoints()
                    end)
                end
            end
        end, Color3.fromRGB(200, 0, 0)},
    }
    
    -- СОЗДАНИЕ КНОПОК
    for i, func in ipairs(functions) do
        local btn = Instance.new("TextButton")
        btn.Text = func[1]
        btn.Size = UDim2.new(0.95, 0, 0, 40)
        btn.Position = UDim2.new(0.025, 0, 0, (i-1) * 45)
        btn.BackgroundColor3 = func[3]
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 14
        btn.Parent = buttonsFrame
        
        -- Обновляем размер CanvasSize
        buttonsFrame.CanvasSize = UDim2.new(0, 0, 0, i * 45)
        
        btn.MouseButton1Click:Connect(function()
            if keyActivated then
                func[2]()
                logAction("Использована функция: " .. func[1], "")
            else
                keyBox.PlaceholderText = "❌ Сначала активируйте ключ!"
                keyBox.Text = ""
            end
        end)
    end
    
    -- ОБРАБОТКА АКТИВАЦИИ КЛЮЧА
    activateBtn.MouseButton1Click:Connect(function()
        local inputKey = keyBox.Text
        
        if validateKey(inputKey) then
            keyActivated = true
            
            -- Скрываем поле ввода
            keyBox.Visible = false
            activateBtn.Visible = false
            infoLabel.Text = "✅ КЛЮЧ АКТИВИРОВАН!\nВсе функции разблокированы."
            infoLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
            
            -- Показываем кнопки функций
            buttonsFrame.Visible = true
            
            -- Логируем активацию
            logAction("КЛЮЧ АКТИВИРОВАН", "Полный доступ")
            
            -- Автоматически включаем базовые функции
            activateGodmode()
            if player.Character and player.Character:FindFirstChild("Humanoid") then
                player.Character.Humanoid.WalkSpeed = 50
            end
            
        else
            keyBox.Text = ""
            keyBox.PlaceholderText = "❌ НЕВЕРНЫЙ КЛЮЧ! Купите за 10 рублей"
        end
    end)
    
    -- КНОПКА СКРЫТЬ/ПОКАЗАТЬ
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Text = "📱 МЕНЮ ONIXAR"
    toggleBtn.Size = UDim2.new(0.15, 0, 0.05, 0)
    toggleBtn.Position = UDim2.new(0.82, 0, 0.95, 0)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.TextSize = 12
    toggleBtn.Parent = screenGui
    toggleBtn.ZIndex = 100
    
    toggleBtn.MouseButton1Click:Connect(function()
        mainFrame.Visible = not mainFrame.Visible
        toggleBtn.Text = mainFrame.Visible and "📱 СКРЫТЬ" or "📱 МЕНЮ"
    end)
    
    guiCreated = true
    mainGUI = screenGui
    
    print("[ONIXAR] GUI успешно создан и отображён")
    return screenGui
end

-- 🚀 ФУНКЦИЯ ДЛЯ ПРИНУДИТЕЛЬНОГО ОТОБРАЖЕНИЯ МЕНЮ
local function forceShowMenu()
    if not guiCreated or not mainGUI then
        createMainGUI()
    end
    
    if mainGUI then
        mainGUI.Enabled = true
        
        -- Находим главный фрейм
        for _, child in ipairs(mainGUI:GetChildren()) do
            if child:IsA("Frame") then
                child.Visible = true
            end
        end
        
        print("[ONIXAR] Меню принудительно показано")
        
        -- Уведомление в игре
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "ONIXAR MENU",
            Text = "Меню активировано. Нажмите кнопку в правом нижнем углу.",
            Duration = 10
        })
    end
end

-- 📱 СОЗДАНИЕ КНОПКИ ДЛЯ ЗАПУСКА МЕНЮ
local function createStarterButton()
    -- Удаляем старую кнопку если есть
    local oldBtn = CoreGui:FindFirstChild("ONIXAR_STARTER_BTN")
    if oldBtn then oldBtn:Destroy() end
    
    local starterGui = Instance.new("ScreenGui")
    starterGui.Name = "ONIXAR_STARTER"
    starterGui.Parent = CoreGui
    starterGui.ResetOnSpawn = false
    
    local starterBtn = Instance.new("TextButton")
    starterBtn.Name = "ONIXAR_STARTER_BTN"
    starterBtn.Text = "🔥 ONIXAR"
    starterBtn.Size = UDim2.new(0.1, 0, 0.05, 0)
    starterBtn.Position = UDim2.new(0.9, 0, 0.02, 0)
    starterBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    starterBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    starterBtn.Font = Enum.Font.GothamBlack
    starterBtn.TextSize = 16
    starterBtn.Parent = starterGui
    
    starterBtn.MouseButton1Click:Connect(function()
        forceShowMenu()
    end)
    
    -- Подсказка при наведении
    local tooltip = Instance.new("TextLabel")
    tooltip.Text = "Нажмите чтобы открыть меню ONIXAR\nКлюч: 48ae6deada3d1349f9393a47c710d267"
    tooltip.Size = UDim2.new(0.3, 0, 0.1, 0)
    tooltip.Position = UDim2.new(-0.35, 0, 1.1, 0)
    tooltip.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    tooltip.TextColor3 = Color3.fromRGB(255, 255, 255)
    tooltip.Visible = false
    tooltip.TextWrapped = true
    tooltip.Parent = starterBtn
    
    starterBtn.MouseEnter:Connect(function()
        tooltip.Visible = true
    end)
    
    starterBtn.MouseLeave:Connect(function()
        tooltip.Visible = false
    end)
    
    return starterBtn
end

-- ⏰ АВТОМАТИЧЕСКИЙ ЗАПУСК
wait(3)

-- Создаём стартовую кнопку
createStarterButton()

-- Пробуем создать главное меню
spawn(function()
    wait(2)
    local success, result = pcall(createMainGUI)
    
    if success and result then
        print("[ONIXAR] Основное меню создано успешно")
        
        -- Логируем запуск
        logAction("СКРИПТ ЗАГРУЖЕН", "Игра: " .. game.PlaceId)
        
        -- Уведомление
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "🔥 ONIXAR DOMINATION",
            Text = "Скрипт загружен! Нажмите кнопку ONIXAR в правом верхнем углу.",
            Duration = 10,
            Icon = "rbxassetid://4452924671"
        })
    else
        print("[ONIXAR] Ошибка создания GUI:", result)
        
        -- Альтернативное уведомление
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "ONIXAR ERROR",
            Text = "Используйте кнопку в правом верхнем углу",
            Duration = 10
        })
    end
end)

-- 🎮 КОНСОЛЬНЫЕ КОМАНДЫ
print("==========================================")
print("🔥 ONIXAR DOMINATION SCRIPT v8.1")
print("🔑 Ключ: " .. VALID_KEY)
print("📱 Продавец: " .. TELEGRAM_SELLER)
print("🎯 Используйте кнопку ONIXAR в правом верхнем углу")
print("💡 Если меню не видно, нажмите кнопку ONIXAR")
print("==========================================")

-- 🔧 КОМАНДА В КОНСОЛИ ДЛЯ ПРИНУДИТЕЛЬНОГО ПОКАЗА
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "ONIXAR",
    Text = "Введите в консоль: forceShowMenu()",
    Duration = 15
})

-- Экспортируем функцию для консоли
_G.forceShowMenu = forceShowMenu
_G.showONIXARmenu = forceShowMenu
_G.activateONIXAR = function()
    keyActivated = true
    forceShowMenu()
    print("[ONIXAR] Принудительная активация выполнена")
end
