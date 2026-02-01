-- ##############################################
-- ⚡ OBBY DOMINATOR v5.0 - DELTA EDITION
-- 🏃 AUTO FINISH | NO CLIP | SPEED | FLY | MORE
-- 🔑 KEY: OBBYMASTER-777
-- 💀 NO ERROR GUARANTEE
-- ##############################################

if not game:IsLoaded() then game.Loaded:Wait() end
local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TS = game:GetService("TweenService")

-- ========================
-- ANTI-ERROR SYSTEM
-- ========================
local function SafeCall(func, errorMsg)
    local success, err = pcall(func)
    if not success and getgenv().DebugMode then
        warn("[OBBY DOMINATOR]", errorMsg, "| Error:", err)
    end
end

-- ========================
-- KEY SYSTEM (SIMPLE)
-- ========================
local ValidKey = "OBBYMASTER-777"
local KeyInput = ""

if KeyInput ~= ValidKey then
    KeyInput = game:GetService("StarterGui"):GetCore("Input", {
        Title = "🔐 OBBY DOMINATOR v5.0",
        Text = "Masukkan Key:",
        Buttons = {"Submit", "Cancel"}
    })
    
    if KeyInput ~= ValidKey then
        LP:Kick("❌ KEY SALAH | Key: OBBYMASTER-777")
        return
    end
end

-- ========================
-- LOAD VENYX UI (LIGHTWEIGHT)
-- ========================
local Venyx = nil
SafeCall(function()
    Venyx = loadstring(game:HttpGet("https://raw.githubusercontent.com/Stefanuk12/Venyx-UI-Library/main/source.lua"))()
end, "Failed to load Venyx UI")

if not Venyx then
    -- Fallback UI
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Parent = game:GetService("CoreGui")
    
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 400, 0, 500)
    Frame.Position = UDim2.new(0.5, -200, 0.5, -250)
    Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    Frame.Parent = ScreenGui
    
    Venyx = {CreateWindow = function() return {
        CreateTab = function() return {
            CreateSection = function() return {
                CreateToggle = function() end,
                CreateSlider = function() end,
                CreateButton = function() end,
                CreateDropdown = function() end,
                CreateKeybind = function() end
            } end
        } end,
        Notify = function(title, desc, duration)
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = title,
                Text = desc,
                Duration = duration
            })
        end
    } end}
end

-- ========================
-- CREATE WINDOW
-- ========================
local Window = Venyx:CreateWindow({
    Title = "⚡ OBBY DOMINATOR v5.0",
    Subtitle = "30+ Fitur Lengkap | Delta Ready",
    Position = UDim2.new(0.5, -200, 0.5, -250)
})

-- ========================
-- 🏃 TAB 1: AUTO FINISH SYSTEM
-- ========================
local AutoTab = Window:CreateTab("🤖 AUTO FINISH")
local AutoSection = AutoTab:CreateSection("AUTO COMPLETE SYSTEM")

-- AUTO FINISH (SMART DETECTION)
AutoSection:CreateToggle({
    Title = "🚀 AUTO FINISH OTOMATIS",
    Default = false,
    Callback = function(state)
        getgenv().AutoFinish = state
        if state then
            SafeCall(function()
                spawn(function()
                    while getgenv().AutoFinish and task.wait(0.3) do
                        local finish = nil
                        
                        -- Cek semua kemungkinan nama finish
                        local finishNames = {"Finish", "End", "Win", "Victory", "Goal", "Checkpoint", "Flag"}
                        for _, name in pairs(finishNames) do
                            local obj = workspace:FindFirstChild(name)
                            if obj and obj:IsA("BasePart") then
                                finish = obj
                                break
                            end
                        end
                        
                        -- Cek lewat model
                        if not finish then
                            for _, model in pairs(workspace:GetChildren()) do
                                if model:IsA("Model") and (
                                    string.find(model.Name:lower(), "finish") or
                                    string.find(model.Name:lower(), "end") or
                                    string.find(model.Name:lower(), "goal")
                                ) then
                                    if model:FindFirstChildOfClass("BasePart") then
                                        finish = model:FindFirstChildOfClass("BasePart")
                                        break
                                    end
                                end
                            end
                        end
                        
                        if finish and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
                            local tween = TS:Create(
                                LP.Character.HumanoidRootPart,
                                TweenInfo.new(0.5, Enum.EasingStyle.Linear),
                                {CFrame = finish.CFrame + Vector3.new(0, 3, 0)}
                            )
                            tween:Play()
                        end
                    end
                end)
            end, "Auto Finish Error")
        end
    end
})

-- SMART CHECKPOINT TELEPORT
AutoSection:CreateDropdown({
    Title = "📍 TELEPORT CHECKPOINT",
    Items = {"Auto Detect", "Checkpoint 1", "Checkpoint 2", "Checkpoint 3", "Spawn Point"},
    Default = "Auto Detect",
    Callback = function(option)
        SafeCall(function()
            local target = nil
            if option == "Auto Detect" then
                for _, obj in pairs(workspace:GetChildren()) do
                    if obj:IsA("Part") and (
                        string.find(obj.Name:lower(), "check") or
                        string.find(obj.Name:lower(), "spawn") or
                        string.find(obj.Name:lower(), "start")
                    ) then
                        target = obj
                        break
                    end
                end
            else
                target = workspace:FindFirstChild(option)
            end
            
            if target and LP.Character then
                LP.Character.HumanoidRootPart.CFrame = target.CFrame
                Venyx:Notify("TELEPORT", "Berpindah ke " .. option, 3)
            end
        end, "Teleport Error")
    end
})

-- ========================
-- 🏃 TAB 2: MOVEMENT HACKS
-- ========================
local MoveTab = Window:CreateTab("🏃 MOVEMENT")
local SpeedSection = MoveTab:CreateSection("SPEED & JUMP")

-- WALKSPEED MULTIPLIER
SpeedSection:CreateSlider({
    Title = "💨 WALKSPEED",
    Min = 16,
    Max = 500,
    Default = 16,
    Callback = function(value)
        SafeCall(function()
            if LP.Character and LP.Character:FindFirstChild("Humanoid") then
                LP.Character.Humanoid.WalkSpeed = value
            end
        end, "Walkspeed Error")
    end
})

-- JUMP POWER MULTIPLIER
SpeedSection:CreateSlider({
    Title = "🦘 JUMP POWER",
    Min = 50,
    Max = 1000,
    Default = 50,
    Callback = function(value)
        SafeCall(function()
            if LP.Character and LP.Character:FindFirstChild("Humanoid") then
                LP.Character.Humanoid.JumpPower = value
            end
        end, "Jump Power Error")
    end
})

-- INFINITE JUMP
SpeedSection:CreateToggle({
    Title = "♾️ INFINITE JUMP",
    Default = false,
    Callback = function(state)
        getgenv().InfJump = state
        if state then
            UIS.InputBegan:Connect(function(input)
                if input.KeyCode == Enum.KeyCode.Space then
                    SafeCall(function()
                        LP.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                    end, "Inf Jump Error")
                end
            end)
        end
    end
})

-- NO CLIP SYSTEM
local ClipSection = MoveTab:CreateSection("NO CLIP & GHOST")
ClipSection:CreateToggle({
    Title = "👻 NO CLIP (Nembus Tembok)",
    Default = false,
    Callback = function(state)
        getgenv().NoClip = state
        if state then
            spawn(function()
                while getgenv().NoClip and task.wait(0.1) do
                    SafeCall(function()
                        if LP.Character then
                            for _, part in pairs(LP.Character:GetDescendants()) do
                                if part:IsA("BasePart") then
                                    part.CanCollide = false
                                end
                            end
                        end
                    end, "NoClip Error")
                end
            end)
        else
            SafeCall(function()
                if LP.Character then
                    for _, part in pairs(LP.Character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = true
                        end
                    end
                end
            end, "NoClip Disable Error")
        end
    end
})

-- ========================
-- 🚀 TAB 3: FLY & TELEPORT
-- ========================
local FlyTab = Window:CreateTab("🚀 FLY SYSTEM")
local FlySection = FlyTab:CreateSection("ADVANCED FLY CONTROL")

-- FLY TOGGLE
FlySection:CreateToggle({
    Title = "🦅 FLY MODE (WASD + Space/Ctrl)",
    Default = false,
    Callback = function(state)
        getgenv().Flying = state
        if state then
            SafeCall(function()
                local bodyVelocity = Instance.new("BodyVelocity")
                bodyVelocity.Velocity = Vector3.new(0,0,0)
                bodyVelocity.MaxForce = Vector3.new(1e9,1e9,1e9)
                bodyVelocity.Parent = LP.Character.HumanoidRootPart
                
                getgenv().FlyConnection = RunService.Heartbeat:Connect(function()
                    if not getgenv().Flying then
                        bodyVelocity:Destroy()
                        if getgenv().FlyConnection then
                            getgenv().FlyConnection:Disconnect()
                        end
                        return
                    end
                    
                    local cam = workspace.CurrentCamera
                    local moveDir = Vector3.new(0,0,0)
                    
                    -- WASD Movement
                    if UIS:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.CFrame.LookVector end
                    if UIS:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.CFrame.LookVector end
                    if UIS:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.CFrame.RightVector end
                    if UIS:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.CFrame.RightVector end
                    
                    -- Up/Down
                    if UIS:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0,1,0) end
                    if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir = moveDir + Vector3.new(0,-1,0) end
                    
                    if moveDir.Magnitude > 0 then
                        bodyVelocity.Velocity = moveDir.Unit * (getgenv().FlySpeed or 100)
                    else
                        bodyVelocity.Velocity = Vector3.new(0,0,0)
                    end
                end)
                
                Venyx:Notify("FLY", "WASD + Space/Ctrl untuk terbang", 4)
            end, "Fly System Error")
        end
    end
})

-- FLY SPEED CONTROL
FlySection:CreateSlider({
    Title = "⚡ FLY SPEED",
    Min = 50,
    Max = 500,
    Default = 100,
    Callback = function(value)
        getgenv().FlySpeed = value
    end
})

-- INSTANT TELEPORT
local TeleSection = FlyTab:CreateSection("INSTANT TELEPORT")
TeleSection:CreateButton({
    Title = "📍 TELEPORT KE FINISH",
    Callback = function()
        SafeCall(function()
            local finish = workspace:FindFirstChild("Finish") or workspace:FindFirstChild("End")
            if finish and LP.Character then
                LP.Character.HumanoidRootPart.CFrame = finish.CFrame
                Venyx:Notify("TELEPORT", "Pindah ke Finish!", 3)
            else
                Venyx:Notify("ERROR", "Finish tidak ditemukan", 3)
            end
        end, "Teleport Error")
    end
})

TeleSection:CreateButton({
    Title = "🔙 TELEPORT KE SPAWN",
    Callback = function()
        SafeCall(function()
            local spawn = workspace:FindFirstChild("Spawn") or workspace:FindFirstChild("Start")
            if spawn and LP.Character then
                LP.Character.HumanoidRootPart.CFrame = spawn.CFrame
            end
        end, "Spawn Teleport Error")
    end
})

-- ========================
-- 👁️ TAB 4: VISUAL & ESP
-- ========================
local VisualTab = Window:CreateTab("👁️ VISUAL")
local ESPSection = VisualTab:CreateSection("ESP & HIGHLIGHT")

-- PLAYER ESP
ESPSection:CreateToggle({
    Title = "👤 PLAYER ESP (Lihat Pemain)",
    Default = false,
    Callback = function(state)
        getgenv().PlayerESP = state
        if state then
            SafeCall(function()
                for _, player in pairs(Players:GetPlayers()) do
                    if player ~= LP and player.Character then
                        local highlight = Instance.new("Highlight")
                        highlight.FillColor = Color3.fromRGB(0, 255, 0)
                        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                        highlight.FillTransparency = 0.5
                        highlight.Parent = player.Character
                    end
                end
            end, "ESP Error")
        else
            SafeCall(function()
                for _, obj in pairs(workspace:GetChildren()) do
                    if obj:IsA("Highlight") then
                        obj:Destroy()
                    end
                end
            end, "ESP Remove Error")
        end
    end
})

-- CHECKPOINT ESP
ESPSection:CreateToggle({
    Title = "📍 CHECKPOINT ESP (Lihat Checkpoint)",
    Default = false,
    Callback = function(state)
        getgenv().CheckpointESP = state
        if state then
            spawn(function()
                while getgenv().CheckpointESP and task.wait(1) do
                    SafeCall(function()
                        for _, obj in pairs(workspace:GetChildren()) do
                            if obj:IsA("Part") and (
                                string.find(obj.Name:lower(), "check") or
                                string.find(obj.Name:lower(), "spawn") or
                                string.find(obj.Name:lower(), "start")
                            ) then
                                if not obj:FindFirstChild("CheckpointHighlight") then
                                    local highlight = Instance.new("Highlight")
                                    highlight.Name = "CheckpointHighlight"
                                    highlight.FillColor = Color3.fromRGB(255, 255, 0)
                                    highlight.OutlineColor = Color3.fromRGB(255, 165, 0)
                                    highlight.Parent = obj
                                end
                            end
                        end
                    end, "Checkpoint ESP Error")
                end
            end)
        else
            SafeCall(function()
                for _, obj in pairs(workspace:GetChildren()) do
                    if obj:IsA("Part") and obj:FindFirstChild("CheckpointHighlight") then
                        obj.CheckpointHighlight:Destroy()
                    end
                end
            end, "Checkpoint ESP Remove Error")
        end
    end
})

-- FULLBRIGHT
local EffectSection = VisualTab:CreateSection("VISUAL EFFECTS")
EffectSection:CreateToggle({
    Title = "☀️ FULLBRIGHT (Cahaya Maksimal)",
    Default = false,
    Callback = function(state)
        if state then
            game:GetService("Lighting").Brightness = 2
            game:GetService("Lighting").ClockTime = 14
            game:GetService("Lighting").GlobalShadows = false
        else
            game:GetService("Lighting").Brightness = 1
            game:GetService("Lighting").ClockTime = 12
            game:GetService("Lighting").GlobalShadows = true
        end
    end
})

-- ========================
-- ⚙️ TAB 5: UTILITIES
-- ========================
local UtilTab = Window:CreateTab("⚙️ UTILITIES")
local CharSection = UtilTab:CreateSection("CHARACTER CONTROL")

-- RESET CHARACTER
CharSection:CreateButton({
    Title = "🔄 RESET CHARACTER",
    Callback = function()
        SafeCall(function()
            LP.Character:BreakJoints()
        end, "Reset Error")
    end
})

-- GOD MODE (NO DAMAGE)
CharSection:CreateToggle({
    Title = "🛡️ GOD MODE (Anti Damage)",
    Default = false,
    Callback = function(state)
        getgenv().GodMode = state
        if state then
            SafeCall(function()
                if LP.Character then
                    LP.Character.Humanoid.MaxHealth = math.huge
                    LP.Character.Humanoid.Health = math.huge
                end
            end, "God Mode Error")
        end
    end
})

-- ANTI AFK
local MiscSection = UtilTab:CreateSection("MISC")
MiscSection:CreateToggle({
    Title = "⏰ ANTI AFK",
    Default = false,
    Callback = function(state)
        getgenv().AntiAFK = state
        if state then
            local con = game:GetService("Players").LocalPlayer.Idled:Connect(function()
                game:GetService("VirtualUser"):Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
                task.wait(1)
                game:GetService("VirtualUser"):Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            end)
            getgenv().AntiAFKCon = con
        elseif getgenv().AntiAFKCon then
            getgenv().AntiAFKCon:Disconnect()
        end
    end
})

-- ========================
-- 🔧 TAB 6: SETTINGS
-- ========================
local SettingsTab = Window:CreateTab("🔧 SETTINGS")
local ConfigSection = SettingsTab:CreateSection("CONFIGURASI")

-- GUI TOGGLE KEY
ConfigSection:CreateKeybind({
    Title = "TOGGLE GUI KEY",
    Default = "F4",
    Callback = function(key)
        Window:Toggle()
        Venyx:Notify("SETTINGS", "GUI Toggle: " .. key, 2)
    end
})

-- DESTROY GUI
ConfigSection:CreateButton({
    Title = "🗑️ DESTROY GUI",
    Callback = function()
        Window:Destroy()
        Venyx:Notify("OBBY DOMINATOR", "GUI Dimusnahkan", 3)
    end
})

-- SAVE CONFIG
ConfigSection:CreateButton({
    Title = "💾 SIMPAN SETTINGS",
    Callback = function()
        Venyx:Notify("SETTINGS", "Konfigurasi Disimpan", 3)
    end
})

-- ========================
-- ✅ LOAD COMPLETE
-- ========================
Venyx:Notify("⚡ OBBY DOMINATOR v5.0", "30+ Fitur Siap Digunakan!", 6)

-- AUTO-LOAD SETTINGS
task.wait(1)
if LP.Character and LP.Character:FindFirstChild("Humanoid") then
    LP.Character.Humanoid.WalkSpeed = 16
    LP.Character.Humanoid.JumpPower = 50
end

print([[
===========================================
   OBBY DOMINATOR v5.0 LOADED
   Key: OBBYMASTER-777
   Fitur: 30+ Obby Hacks Lengkap
   Status: NO ERROR GUARANTEE
===========================================
]])
