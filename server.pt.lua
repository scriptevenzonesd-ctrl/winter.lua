
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local PlaceId = game.PlaceId
local JobId = game.JobId
local Player = Players.LocalPlayer

-- حذف أي واجهة قديمة لتجنب التكرار
if CoreGui:FindFirstChild("HambolaWinterGui") then
    CoreGui.HambolaWinterGui:Destroy()
end

-- إنشاء الواجهة الرئيسية
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HambolaWinterGui"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- 1. زر الفتح والإغلاق العائم (❄)
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "ToggleButton"
ToggleBtn.Parent = ScreenGui
ToggleBtn.Size = UDim2.new(0, 48, 0, 48)
ToggleBtn.Position = UDim2.new(0.05, 0, 0.2, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(16, 28, 46)
ToggleBtn.TextColor3 = Color3.fromRGB(185, 240, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 22
ToggleBtn.Text = "❄"
ToggleBtn.Active = true
ToggleBtn.Draggable = true

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleBtn

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(120, 215, 255)
ToggleStroke.Thickness = 2
ToggleStroke.Parent = ToggleBtn

-- 2. الإطار الرئيسي الجليدي
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 265, 0, 145)
MainFrame.Position = UDim2.new(0.5, -132, 0.35, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(14, 24, 40)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = true

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(130, 220, 255)
MainStroke.Thickness = 1.8
MainStroke.Parent = MainFrame

local BgGradient = Instance.new("UIGradient")
BgGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 42, 68)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 18, 32))
})
BgGradient.Rotation = 90
BgGradient.Parent = MainFrame

-- تساقط الثلوج
task.spawn(function()
    while MainFrame and MainFrame.Parent do
        if MainFrame.Visible then
            local flake = Instance.new("Frame")
            local size = math.random(2, 5)
            flake.Size = UDim2.new(0, size, 0, size)
            flake.Position = UDim2.new(math.random(), 0, -0.05, 0)
            flake.BackgroundColor3 = Color3.fromRGB(235, 250, 255)
            flake.BackgroundTransparency = math.random(2, 5) / 10
            flake.BorderSizePixel = 0
            flake.ZIndex = 1
            flake.Parent = MainFrame

            local fCorner = Instance.new("UICorner")
            fCorner.CornerRadius = UDim.new(1, 0)
            fCorner.Parent = flake

            task.spawn(function()
                local duration = math.random(25, 45) / 10
                flake:TweenPosition(
                    UDim2.new(flake.Position.X.Scale + (math.random(-10, 10) / 100), 0, 1.05, 0),
                    Enum.EasingDirection.In,
                    Enum.EasingStyle.Linear,
                    duration,
                    true
                )
                task.wait(duration)
                if flake then flake:Destroy() end
            end)
        end
        task.wait(0.25)
    end
end)

-- العنوان
local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.Size = UDim2.new(1, -45, 0, 36)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "سكربتات- حمبوله ❄"
Title.TextColor3 = Color3.fromRGB(210, 245, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 2

local HeaderLine = Instance.new("Frame")
HeaderLine.Size = UDim2.new(0.9, 0, 0, 1)
HeaderLine.Position = UDim2.new(0.05, 0, 0, 36)
HeaderLine.BackgroundColor3 = Color3.fromRGB(90, 180, 230)
HeaderLine.BackgroundTransparency = 0.5
HeaderLine.BorderSizePixel = 0
HeaderLine.ZIndex = 2
HeaderLine.Parent = MainFrame

-- زر الإغلاق
local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = MainFrame
CloseBtn.Size = UDim2.new(0, 26, 0, 26)
CloseBtn.Position = UDim2.new(1, -32, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(30, 55, 85)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(180, 235, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 13
CloseBtn.ZIndex = 2

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 7)
CloseCorner.Parent = CloseBtn

-- زر التشغيل
local ActionBtn = Instance.new("TextButton")
ActionBtn.Parent = MainFrame
ActionBtn.Size = UDim2.new(0.88, 0, 0, 44)
ActionBtn.Position = UDim2.new(0.06, 0, 0.34, 0)
ActionBtn.BackgroundColor3 = Color3.fromRGB(35, 145, 215)
ActionBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ActionBtn.Font = Enum.Font.GothamBold
ActionBtn.TextSize = 14
ActionBtn.Text = "❄ دخول أقل سيرفر (1 أو 2)"
ActionBtn.ZIndex = 2

local ActionCorner = Instance.new("UICorner")
ActionCorner.CornerRadius = UDim.new(0, 9)
ActionCorner.Parent = ActionBtn

local ActionStroke = Instance.new("UIStroke")
ActionStroke.Color = Color3.fromRGB(170, 235, 255)
ActionStroke.Thickness = 1
ActionStroke.Parent = ActionBtn

-- نص الحالة
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Parent = MainFrame
StatusLabel.Size = UDim2.new(0.9, 0, 0, 32)
StatusLabel.Position = UDim2.new(0.05, 0, 0.70, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "الحالة: جاهز للبحث السريع ⛄"
StatusLabel.TextColor3 = Color3.fromRGB(175, 220, 245)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 11
StatusLabel.TextWrapped = true
StatusLabel.ZIndex = 2

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

-- بناء الروابط الصحيحة بالكامل لمنع أخطاء الاتصال
local function FetchServers(cursor)
    local query = "/v1/games/" .. tostring(PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100&excludeFullGames=true"
    if cursor ~= "" then
        query = query .. "&cursor=" .. cursor
    end

    local urls = {
        "https://games" .. ".roblox.com" .. query,
        "https://games" .. ".roproxy.com" .. query
    }

    local req = request or http_request or (syn and syn.request)

    for _, url in ipairs(urls) do
        local success, body = pcall(function()
            if req then
                local res = req({Url = url, Method = "GET"})
                if res and res.Body and res.Body ~= "" then
                    return res.Body
                end
            end
            return game:HttpGet(url)
        end)

        if success and body then
            local ok, decoded = pcall(function()
                return HttpService:JSONDecode(body)
            end)
            if ok and decoded and decoded.data then
                return decoded
            end
        end
    end
    return nil
end

local FailedServers = {}
local isSearching = false

TeleportService.TeleportInitFailed:Connect(function(player, teleportResult)
    if player == Player and isSearching then
        StatusLabel.Text = "تعذر دخول السيرفر (" .. tostring(teleportResult.Name) .. ")، جاري البديل..."
    end
end)

local function FastServerHop()
    if isSearching then
        isSearching = false
        ActionBtn.Text = "❄ دخول أقل سيرفر (1 أو 2)"
        ActionBtn.BackgroundColor3 = Color3.fromRGB(35, 145, 215)
        StatusLabel.Text = "الحالة: تم إيقاف البحث ⛄"
        return
    end

    isSearching = true
    ActionBtn.Text = "إيقاف البحث ❄"
    ActionBtn.BackgroundColor3 = Color3.fromRGB(185, 65, 85)
    StatusLabel.Text = "الحالة: بحث سريع عن أقل سيرفر..."

    local cursor = ""

    task.spawn(function()
        while isSearching do
            local data = FetchServers(cursor)

            if data and data.data then
                local bestServer = nil
                local bestCount = math.huge

                for _, server in ipairs(data.data) do
                    local playing = tonumber(server.playing) or 0
                    local maxPlayers = tonumber(server.maxPlayers) or 0

                    if server.id ~= JobId and not FailedServers[server.id] and playing > 0 and playing < maxPlayers then
                        -- الأولوية الفورية لأي سيرفر فيه 1 أو 2 لاعبين
                        if playing <= 2 and playing < bestCount then
                            bestCount = playing
                            bestServer = server
                            if playing == 1 then
                                break -- وجدنا 1 لاعب، انطلق فوراً بدون انتظار
                            end
                        end
                    end
                end

                -- إذا لم نجد 1 أو 2 في الصفحة، نأخذ أقل سيرفر متاح في الصفحة فوراً لتسريع الدخول
                if not bestServer then
                    for _, server in ipairs(data.data) do
                        local playing = tonumber(server.playing) or 0
                        local maxPlayers = tonumber(server.maxPlayers) or 0
                        if server.id ~= JobId and not FailedServers[server.id] and playing > 0 and playing < maxPlayers then
                            if playing < bestCount then
                                bestCount = playing
                                bestServer = server
                            end
                        end
                    end
                end

                if bestServer then
                    FailedServers[bestServer.id] = true
                    StatusLabel.Text = "تم العثور! (" .. bestCount .. " لاعب) جاري النقل ❄..."
                    ActionBtn.Text = "جاري الدخول..."

                    pcall(function()
TeleportService:TeleportToPlaceInstance(PlaceId, bestServer.id, Player)
end)
task.wait(3)
elseif data.nextPageCursor then
cursor = data.nextPageCursor
StatusLabel.Text = "تخطي للصفحة التالية..."
else
StatusLabel.Text = "إعادة تحديث القائمة..."
cursor = ""
task.wait(1.5)
end
else
StatusLabel.Text = "جاري إعادة الاتصال بالسيرفرات..."
task.wait(1.5)
end
task.wait(0.2)
end
end)
end
ActionBtn.MouseButton1Click:Connect(FastServerHop)
