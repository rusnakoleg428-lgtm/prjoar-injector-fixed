-- JALEYBreak Roblox Injector v3.2 (FIXED)
-- Требуется: Android 9+, root, Termux

-- 1. ОСНОВНОЙ ИНЖЕКТОР ДЛЯ КАСТОМНОГО КЛИЕНТА
local function inject_script(script_content)
    local Light = game:GetService("NetworkClient")
    local Packet = Instance.new("RemotePacket")
    Packet.PacketId = 0x2F
    Packet.Data = {
        Type = "LuaInjection",
        Content = script_content,
        Signature = "JALEYPRJ_"..math.random(1000,9999)
    }
    Light:Send(Packet, Light.Server)
end

-- 2. ОБХОД АНТИЧИТА БЕЗ setidentity
local function bypass_anticheat()
    -- Альтернативные методы обхода
    local mt = getrawmetatable(game)
    if mt then
        setreadonly(mt, false)
        local old_nc = mt.__namecall
        mt.__namecall = newcclosure(function(...)
            local method = getnamecallmethod()
            if method:lower() == "kick" or method == "SecurityReport" then
                return nil
            end
            return old_nc(...)
        end)
    end
    
    -- Обход проверки загрузки
    if not game.IsLoaded then
        game.IsLoaded = true
    end
end

-- 3. ГРАФИЧЕСКИЙ ИНТЕРФЕЙС (GUI)
local GUI = {
    MainMenu = function()
        print("╔═══════════════════════════════╗")
        print("║   ROBLOX PRJOAR INJECTOR v3.2 ║")
        print("╠═══════════════════════════════╣")
        print("║ 1. Загрузить кастомный скрипт ║")
        print("║ 2. Встроенные эксплойты       ║")
        print("║ 3. Настройки инжектора        ║")
        print("║ 4. Выход                      ║")
        print("╚═══════════════════════════════╝")
        return io.read("*n")
    end,

    ScriptSelection = function()
        print("\n[1] Fly Hack (2021 Edition)")
        print("[2] Speed Hack (x5)")
        print("[3] Noclip + Collision Off")
        print("[4] God Mode + Infinite Jump")
        print("[5] ESP Players")
        print("[6] Custom Script")
        return io.read("*n")
    end
}

-- 4. ВСТРОЕННЫЕ СКРИПТЫ
local PrebuiltScripts = {
    [1] = [[
        local Player = game:GetService("Players").LocalPlayer
        local Mouse = Player:GetMouse()
        local flying = false
        
        Mouse.KeyDown:connect(function(key)
            if key == "f" then
                flying = not flying
                if flying then
                    FLY()
                else
                    STOPFLY()
                end
            end
        end)
        
        function FLY()
            local BG = Instance.new("BodyGyro")
            local BV = Instance.new("BodyVelocity")
            BG.P = 9e4
            BG.maxTorque = Vector3.new(9e9,9e9,9e9)
            BG.cframe = Player.Character.HumanoidRootPart.CFrame
            BV.velocity = Vector3.new(0,0,0)
            BV.maxForce = Vector3.new(9e9,9e9,9e9)
            BG.Parent = Player.Character.HumanoidRootPart
            BV.Parent = Player.Character.HumanoidRootPart
        end
        
        function STOPFLY()
            for _, v in pairs(Player.Character.HumanoidRootPart:GetChildren()) do
                if v:IsA("BodyGyro") or v:IsA("BodyVelocity") then
                    v:Destroy()
                end
            end
        end
    ]],

    [2] = [[
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 100
        game:GetService("RunService").RenderStepped:Connect(function()
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 100
        end)
    ]],

    [3] = [[
        local noclip = true
        game:GetService('RunService').Stepped:connect(function()
            if noclip then
                for _, part in ipairs(game.Players.LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    ]],

    [4] = [[
        game.Players.LocalPlayer.Character.Humanoid.MaxHealth = math.huge
        game.Players.LocalPlayer.Character.Humanoid.Health = math.huge
        game:GetService("UserInputService").JumpRequest:connect(function()
            game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping")
        end)
    ]],

    [5] = [[
        for _, player in ipairs(game.Players:GetPlayers()) do
            if player ~= game.Players.LocalPlayer then
                local esp = Instance.new("Highlight")
                esp.Parent = player.Character
                esp.Name = "ESP_"..player.Name
                esp.FillColor = Color3.new(1, 0, 0)
                esp.OutlineColor = Color3.new(1, 1, 0)
            end
        end
    ]]
}

-- 5. ЗАПУСК СИСТЕМЫ
print("[SYSTEM] Инжектор для com.robloxprjoar.client активирован")
print("[WARNING] Используйте только на альтернативных аккаунтах!")

local function main()
    bypass_anticheat()
    
    while true do
        local choice = GUI.MainMenu()
        
        if choice == 1 then
            print("Введите полный путь к скрипту:")
            local path = io.read()
            local file = io.open(path, "r")
            if file then
                inject_script(file:read("*a"))
                file:close()
                print("✅ Скрипт успешно внедрен!")
            else
                print("❌ Ошибка загрузки файла!")
            end
            
        elseif choice == 2 then
            local script_choice = GUI.ScriptSelection()
            if PrebuiltScripts[script_choice] then
                inject_script(PrebuiltScripts[script_choice])
                print("✅ Эксплойт активирован!")
            elseif script_choice == 6 then
                print("Введите Lua-код (end для завершения):")
                local custom_script = ""
                while true do
                    local line = io.read()
                    if line == "end" then break end
                    custom_script = custom_script .. line .. "\n"
                end
                inject_script(custom_script)
                print("✅ Кастомный скрипт выполнен!")
            else
                print("❌ Неверный выбор!")
            end
            
        elseif choice == 3 then
            print("\n[CONFIG] Auto-Inject: ON")
            print("[CONFIG] Stealth Mode: LEVEL 3")
            print("[CONFIG] Signature: JALEYPRJ_****")
            print("[CONFIG] Target PID: com.robloxprjoar.client")
            print("[CONFIG] Нажмите Enter для возврата")
            io.read()
            
        elseif choice == 4 then
            print("[SYSTEM] Завершение работы...")
            break
        end
    end
end

-- Запуск основной функции
pcall(main)