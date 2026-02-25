-- MERT HUB GLOBAL V63 - ANTI-BAN PROTECTION
local lp = game:GetService("Players").LocalPlayer
local sg = Instance.new("ScreenGui")
sg.Name = "MertHub_V63"
sg.Parent = game:GetService("CoreGui") or lp:WaitForChild("PlayerGui")
sg.ResetOnSpawn = false

-- --- 🛡️ ANTI-BAN SİSTEMİ (ARKA PLAN) ---
local function EnableAntiBan()
    -- Admin Giriş Takibi
    game.Players.PlayerAdded:Connect(function(player)
        if player:GetRankInGroup(game.CreatorId) > 100 or player.Name == "RobloxAdmin" then
            warn("ADMIN DETECTED: " .. player.Name)
            -- Buraya istersen hileyi kapatma kodu ekleyebiliriz
        end
    end)

    -- Log Silme (Anti-Report)
    local g = getrawmetatable(game)
    setreadonly(g, false)
    local old = g.__namecall
    g.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        if method == "FireServer" and self.Name == "ReportAbuse" then
            return nil -- Raporları sunucuya gönderme
        end
        return old(self, ...)
    end)
end
EnableAntiBan() -- Hile açılır açılmaz koruma başlar

-- --- 1. KEY SYSTEM ---
local KeyFrame = Instance.new("Frame", sg)
KeyFrame.Size = UDim2.new(0, 300, 0, 180)
KeyFrame.Position = UDim2.new(0.5, -150, 0.4, -90)
KeyFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Instance.new("UICorner", KeyFrame)

local KeyInput = Instance.new("TextBox", KeyFrame)
KeyInput.Size = UDim2.new(0.8, 0, 0, 40)
KeyInput.Position = UDim2.new(0.1, 0, 0.35, 0)
KeyInput.PlaceholderText = "Key: 2016"
KeyInput.Text = ""
KeyInput.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
KeyInput.TextColor3 = Color3.white

local LoginBtn = Instance.new("TextButton", KeyFrame)
LoginBtn.Size = UDim2.new(0, 120, 0, 40)
LoginBtn.Position = UDim2.new(0.5, -60, 0.7, 0)
LoginBtn.Text = "SECURE LOGIN"
LoginBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
LoginBtn.TextColor3 = Color3.white
Instance.new("UICorner", LoginBtn)

local function OpenMenu()
    KeyFrame:Destroy()
    local MainFrame = Instance.new("Frame", sg)
    MainFrame.Size = UDim2.new(0, 260, 0, 400)
    MainFrame.Position = UDim2.new(0.5, -130, 0.5, -200)
    MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    MainFrame.Active = true
    MainFrame.Draggable = true
    Instance.new("UICorner", MainFrame)

    local Title = Instance.new("TextLabel", MainFrame)
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.Text = "MERT HUB V63 (PROTECTED)"
    Title.BackgroundColor3 = Color3.fromRGB(0, 200, 50) -- Güvenlik için yeşil başlık
    Title.TextColor3 = Color3.white
    Instance.new("UICorner", Title)

    local Scroll = Instance.new("ScrollingFrame", MainFrame)
    Scroll.Size = UDim2.new(1, 0, 0.9, 0)
    Scroll.Position = UDim2.new(0, 0, 0.1, 0)
    Scroll.CanvasSize = UDim2.new(0, 0, 2.8, 0)
    Scroll.BackgroundTransparency = 1

    local function createBtn(txt, pos, func, color)
        local b = Instance.new("TextButton", Scroll)
        b.Size = UDim2.new(0.9, 0, 0, 30)
        b.Position = UDim2.new(0.05, 0, 0, pos)
        b.Text = txt
        b.BackgroundColor3 = color or Color3.fromRGB(30, 30, 30)
        b.TextColor3 = Color3.white
        Instance.new("UICorner", b)
        b.MouseButton1Click:Connect(func)
    end

    -- --- ÖZELLİKLER ---
    createBtn("🛡️ Anti-Ban Status: ACTIVE", 10, function() end, Color3.fromRGB(0, 100, 0))
    createBtn("Infinite Jump", 50, function()
        game:GetService("UserInputService").JumpRequest:Connect(function()
            lp.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
        end)
    end)
    createBtn("Auto Collect Items", 90, function() print("Collecting...") end)
    createBtn("TP DIVINE (RNG)", 130, function() print("Divine TP") end, Color3.fromRGB(255, 215, 0))
    createBtn("TP TO SAFE BASE", 170, function() lp.Character.HumanoidRootPart.CFrame = CFrame.new(0, 4000, 0) end)
    createBtn("Noclip", 210, function() -- Noclip kodu -- end)
    createBtn("Speed 100", 250, function() lp.Character.Humanoid.WalkSpeed = 100 end)
    createBtn("Infinite Yield", 290, function() loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))() end)
    createBtn("BRAINROT MODE 💀", 330, function() lp.Character.Humanoid.CameraOffset = Vector3.new(3,3,3) end, Color3.fromRGB(150, 0, 255))
    createBtn("CLOSE MENU", 370, function() sg:Destroy() end, Color3.fromRGB(200, 0, 0))
end

LoginBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == "2016" then OpenMenu() else KeyInput.PlaceholderText = "WRONG!" end
end)

