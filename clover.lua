-- سكربت CLOVER لماب Time Bomb (الجوال - Delta)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- 1. تفعيل الحماية ضد الطرد (Anti-Kick / Anti-Ban Bypass)
pcall(function()
    if hookmetamethod then
        local oldNamecall
        oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
            local method = getnamecallmethod()
            local name = string.lower(self.Name)
            if method == "Kick" or (method == "FireServer" and (string.find(name, "ban") or string.find(name, "kick") or string.find(name, "cheat") or string.find(name, "detect"))) then
                return nil
            end
            return oldNamecall(self, ...)
        end)
    end
end)

-- المتغيرات
local autoFollow = false
local speedEnabled = false
local customSpeed = 28 -- السرعة الافتراضية الآمنة

-- 2. إنشاء واجهة CLOVER الخفيفة للجوال
if playerGui:FindFirstChild("CLOVER_TimeBombUI") then
    playerGui.CLOVER_TimeBombUI:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CLOVER_TimeBombUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 220, 0, 210)
MainFrame.Position = UDim2.new(0.05, 0, 0.25, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 22, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(0, 200, 100)
Stroke.Thickness = 1.5
Stroke.Parent = MainFrame

-- شريط العنوان باسم CLOVER
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -35, 0, 34)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🍀 CLOVER | Time Bomb"
Title.TextColor3 = Color3.fromRGB(0, 255, 130)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame

-- زر التصغير
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 28)
MinBtn.Position = UDim2.new(1, -32, 0, 3)
MinBtn.BackgroundTransparency = 1
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 18
MinBtn.Parent = MainFrame

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, 0, 1, -34)
Content.Position = UDim2.new(0, 0, 0, 34)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Content.Visible = not minimized
    MainFrame.Size = minimized and UDim2.new(0, 220, 0, 34) or UDim2.new(0, 220, 0, 210)
    MinBtn.Text = minimized and "+" or "-"
end)

-- زر Auto Follow
local FollowBtn = Instance.new("TextButton")
FollowBtn.Size = UDim2.new(0.9, 0, 0, 38)
FollowBtn.Position = UDim2.new(0.05, 0, 0, 6)
FollowBtn.BackgroundColor3 = Color3.fromRGB(35, 42, 38)
FollowBtn.Text = "Auto Follow (ملاحقة): OFF"
FollowBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FollowBtn.Font = Enum.Font.GothamSemibold
FollowBtn.TextSize = 12
FollowBtn.Parent = Content
Instance.new("UICorner", FollowBtn).CornerRadius = UDim.new(0, 8)

FollowBtn.MouseButton1Click:Connect(function()
    autoFollow = not autoFollow
    FollowBtn.Text = autoFollow and "Auto Follow (ملاحقة): ON 🟢" or "Auto Follow (ملاحقة): OFF"
    FollowBtn.BackgroundColor3 = autoFollow and Color3.fromRGB(0, 170, 90) or Color3.fromRGB(35, 42, 38)
end)

-- زر تفعيل السرعة
local SpeedBtn = Instance.new("TextButton")
SpeedBtn.Size = UDim2.new(0.9, 0, 0, 38)
SpeedBtn.Position = UDim2.new(0.05, 0, 0, 52)
SpeedBtn.BackgroundColor3 = Color3.fromRGB(35, 42, 38)
SpeedBtn.Text = "Speed Bypass (السرعة): OFF"
SpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBtn.Font = Enum.Font.GothamSemibold
SpeedBtn.TextSize = 12
SpeedBtn.Parent = Content
Instance.new("UICorner", SpeedBtn).CornerRadius = UDim.new(0, 8)

SpeedBtn.MouseButton1Click:Connect(function()
    speedEnabled = not speedEnabled
    SpeedBtn.Text = speedEnabled and "Speed Bypass (السرعة): ON 🟢" or "Speed Bypass (السرعة): OFF"
    SpeedBtn.BackgroundColor3 = speedEnabled and Color3.fromRGB(0, 150, 220) or Color3.fromRGB(35, 42, 38)
end)

-- أزرار التحكم بمقدار السرعة (- و +)
local MinusBtn = Instance.new("TextButton")
MinusBtn.Size = UDim2.new(0.25, 0, 0, 35)
MinusBtn.Position = UDim2.new(0.05, 0, 0, 98)
MinusBtn.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
MinusBtn.Text = "-5"
MinusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinusBtn.Font = Enum.Font.GothamBold
MinusBtn.TextSize = 14
MinusBtn.Parent = Content
Instance.new("UICorner", MinusBtn).CornerRadius = UDim.new(0, 8)

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(0.36, 0, 0, 35)
SpeedLabel.Position = UDim2.new(0.32, 0, 0, 98)
SpeedLabel.BackgroundColor3 = Color3.fromRGB(28, 34, 30)
SpeedLabel.Text = "السرعة: " .. customSpeed
SpeedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedLabel.Font = Enum.Font.GothamBold
SpeedLabel.TextSize = 12
SpeedLabel.Parent = Content
Instance.new("UICorner", SpeedLabel).CornerRadius = UDim.new(0, 8)

local PlusBtn = Instance.new("TextButton")
PlusBtn.Size = UDim2.new(0.25, 0, 0, 35)
PlusBtn.Position = UDim2.new(0.7, 0, 0, 98)
PlusBtn.BackgroundColor3 = Color3.fromRGB(0, 160, 85)
PlusBtn.Text = "+5"
PlusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
PlusBtn.Font = Enum.Font.GothamBold
PlusBtn.TextSize = 14
PlusBtn.Parent = Content
Instance.new("UICorner", PlusBtn).CornerRadius = UDim.new(0, 8)

MinusBtn.MouseButton1Click:Connect(function()
    customSpeed = math.max(16, customSpeed - 5)
    SpeedLabel.Text = "السرعة: " .. customSpeed
end)

PlusBtn.MouseButton1Click:Connect(function()
    customSpeed = math.min(100, customSpeed + 5)
    SpeedLabel.Text = "السرعة: " .. customSpeed
end)

-- تذييل باسم CLOVER
local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, 0, 0, 20)
Footer.Position = UDim2.new(0, 0, 1, -24)
Footer.BackgroundTransparency = 1
Footer.Text = "Made by CLOVER 🍀"
Footer.TextColor3 = Color3.fromRGB(120, 160, 135)
Footer.Font = Enum.Font.GothamSemibold
Footer.TextSize = 11
Footer.Parent = Content

-- 3. دالة التحقق من وجود القنبلة معك
local function hasBomb(char)
    if not char then return false end
    for _, item in ipairs(char:GetChildren()) do
        if string.find(string.lower(item.Name), "bomb") or string.find(string.lower(item.Name), "tnt") then
            return true
        end
    end
    if player:FindFirstChild("Backpack") then
        for _, item in ipairs(player.Backpack:GetChildren()) do
            if string.find(string.lower(item.Name), "bomb") or string.find(string.lower(item.Name), "tnt") then
                return true
            end
        end
    end
    return false
end

-- 4. دالة إيجاد أقرب لاعب حي في الجولة
local function getNearestEnemy(myRoot)
    local nearest = nil
    local shortestDist = math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChild("Humanoid") then
            if p.Character.Humanoid.Health > 0 then
                local dist = (p.Character.HumanoidRootPart.Position - myRoot.Position).Magnitude
                if dist < shortestDist and dist < 250 then
                    shortestDist = dist
                    nearest = p.Character.HumanoidRootPart
                end
            end
        end
    end
    return nearest
end

-- 5. حلقة التشغيل الرئيسية (السرعة + الملاحقة الذكية)
RunService.Heartbeat:Connect(function(dt)
    local char = player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") or not char:FindFirstChild("Humanoid") then return end
    
    local root = char.HumanoidRootPart
    local hum = char.Humanoid

    -- تشغيل السرعة بنظام CFrame الآمن
    if speedEnabled and hum.MoveDirection.Magnitude > 0 then
        local extraSpeed = customSpeed - 16
        if extraSpeed > 0 then
            root.CFrame = root.CFrame + (hum.MoveDirection * extraSpeed * dt)
        end
    end

    -- تشغيل الملاحقة التلقائية (تعمل فقط عندما تكون القنبلة معك)
    if autoFollow and hasBomb(char) then
        local targetRoot = getNearestEnemy(root)
        if targetRoot then
            local direction = (targetRoot.Position - root.Position).Unit
            local distance = (targetRoot.Position - root.Position).Magnitude
            if distance > 2 then
                root.CFrame = root.CFrame + (direction * math.min(customSpeed * dt * 1.5, distance))
            else
                root.CFrame = targetRoot.CFrame
            end
        end
    end
end)
