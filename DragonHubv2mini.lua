-- 🐉 DragonV2 Mini Hub
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("🐉 DragonV2 Mini", "DarkTheme")

-- 🌐 Tab All
local TabAll = Window:NewTab("🌐 All")
local All = TabAll:NewSection("Chức năng tổng hợp")

All:NewSlider("⚡ Speed", "Chỉnh tốc độ", 500, 16, function(s) 
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s 
end)

All:NewSlider("🦘 Jump", "Chỉnh nhảy", 500, 50, function(s) 
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = s 
end)

All:NewToggle("♾️ Infinite Jump", "Nhảy vô hạn", function(state)
    local UIS = game:GetService("UserInputService")
    if state then
        _G.InfJump = UIS.JumpRequest:Connect(function()
            game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
        end)
    else
        if _G.InfJump then _G.InfJump:Disconnect() end
    end
end)

All:NewToggle("🚪 NoClip", "Đi xuyên tường", function(state)
    _G.NC = state
    game:GetService("RunService").Stepped:Connect(function()
        if _G.NC then
            for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end
    end)
end)

All:NewButton("🏠 Teleport Spawn", "Về Spawn", function()
    game.Players.LocalPlayer.Character:MoveTo(Vector3.new(0, 10, 0))
end)

All:NewToggle("🌲 Auto Chop (Click)", "Tự động click để chặt cây", function(state)
    _G.AutoChop = state
    local VirtualUser = game:GetService("VirtualUser")
    while _G.AutoChop do
        task.wait(0.1) -- spam click mỗi 0.1 giây
        pcall(function()
            VirtualUser:ClickButton1(Vector2.new(500, 500))
        end)
    end
end)

-- ⚔️ Tab Kill Aura
local TabKA = Window:NewTab("⚔️ Kill Aura")
local KA = TabKA:NewSection("Aura")

KA:NewToggle("Kill Aura", "Đánh quái liên tục", function(state)
    _G.KillAura = state
    while _G.KillAura do task.wait(0.3)
        pcall(function()
            for _,v in pairs(workspace:GetDescendants()) do
                if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 and v ~= game.Players.LocalPlayer.Character then
                    v.Humanoid.Health = 0
                end
            end
        end)
    end
end)
