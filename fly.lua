-- سكربت طيران حمبوله ❄️ (ستايل الشتاء)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- حذف أي نسخة سابقة للواجهة
if playerGui:FindFirstChild("HamboulaWinterFly") then
	playerGui.HamboulaWinterFly:Destroy()
end

-- إعدادات الطيران
local flying = false
local speed = 1
local upHold = false
local downHold = false
local bg, bv

-- إنشاء الواجهة الرئيسية
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "HamboulaWinterFly"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- الإطار الرئيسي (نفس تقسيمة الصورة بستايل جليدي)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 310, 0, 95)
mainFrame.Position = UDim2.new(0.5, -155, 0.25, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(14, 32, 56)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(130, 225, 255)
mainStroke.Thickness = 2
mainStroke.Parent = mainFrame

-- تأثير تساقط الثلج داخل الواجهة
task.spawn(function()
	while mainFrame and mainFrame.Parent do
		local snow = Instance.new("Frame")
		local size = math.random(2, 5)
		snow.Size = UDim2.new(0, size, 0, size)
		snow.Position = UDim2.new(math.random(), 0, -0.1, 0)
		snow.BackgroundColor3 = Color3.fromRGB(240, 250, 255)
		snow.BackgroundTransparency = 0.3
		snow.BorderSizePixel = 0
		snow.ZIndex = 1
		snow.Parent = mainFrame

		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(1, 0)
		c.Parent = snow

		task.spawn(function()
			for i = 1, 25 do
				if not snow or not snow.Parent then break end
				snow.Position = snow.Position + UDim2.new(0, 0, 0.05, 0)
				task.wait(0.04)
			end
			if snow then snow:Destroy() end
		end)
		task.wait(0.25)
	end
end)

-- دالة مساعدة لإنشاء الأزرار بنفس ستايل الشتاء
local function createWinterBtn(text, pos, size, bgColor, textColor)
	local btn = Instance.new("TextButton")
	btn.Text = text
	btn.Position = pos
	btn.Size = size
	btn.BackgroundColor3 = bgColor
	btn.TextColor3 = textColor or Color3.fromRGB(240, 250, 255)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 15
	btn.ZIndex = 2
	btn.AutoButtonColor = true
	btn.Parent = mainFrame

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = btn

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(160, 235, 255)
	stroke.Thickness = 1.2
	stroke.Transparency = 0.4
	stroke.Parent = btn

	return btn
end

-- الصف العلوي (نفس أماكن الصورة: UP | + | الاسم)
local upBtn = createWinterBtn("UP ⬆️", UDim2.new(0, 6, 0, 6), UDim2.new(0, 72, 0, 38), Color3.fromRGB(28, 75, 115))
local plusBtn = createWinterBtn("+", UDim2.new(0, 84, 0, 6), UDim2.new(0, 64, 0, 38), Color3.fromRGB(35, 95, 145))

local titleLabel = Instance.new("TextLabel")
titleLabel.Text = "❄️ حمبوله ❄️"
titleLabel.Position = UDim2.new(0, 154, 0, 6)
titleLabel.Size = UDim2.new(0, 120, 0, 38)
titleLabel.BackgroundColor3 = Color3.fromRGB(20, 52, 85)
titleLabel.TextColor3 = Color3.fromRGB(190, 240, 255)
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.TextSize = 15
titleLabel.ZIndex = 2
titleLabel.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 8)
titleCorner.Parent = titleLabel

-- زر تصغير/إخفاء الواجهة
local minBtn = createWinterBtn("—", UDim2.new(0, 278, 0, 6), UDim2.new(0, 26, 0, 38), Color3.fromRGB(22, 58, 92))

-- الصف السفلي (نفس أماكن الصورة: DOWN | - | السرعة | FLY)
local downBtn = createWinterBtn("DOWN ⬇️", UDim2.new(0, 6, 0, 50), UDim2.new(0, 72, 0, 38), Color3.fromRGB(28, 75, 115))
local minusBtn = createWinterBtn("-", UDim2.new(0, 84, 0, 50), UDim2.new(0, 64, 0, 38), Color3.fromRGB(35, 95, 145))

local speedLabel = Instance.new("TextLabel")
speedLabel.Text = tostring(speed)
speedLabel.Position = UDim2.new(0, 154, 0, 50)
speedLabel.Size = UDim2.new(0, 62, 0, 38)
speedLabel.BackgroundColor3 = Color3.fromRGB(18, 45, 75)
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
speedLabel.Font = Enum.Font.GothamBold
speedLabel.TextSize = 16
speedLabel.ZIndex = 2
speedLabel.Parent = mainFrame

local speedCorner = Instance.new("UICorner")
speedCorner.CornerRadius = UDim.new(0, 8)
speedCorner.Parent = speedLabel

local flyBtn = createWinterBtn("FLY ❄️", UDim2.new(0, 222, 0, 50), UDim2.new(0, 82, 0, 38), Color3.fromRGB(0, 145, 210))

-- زر عائم لإعادة إظهار الواجهة عند تصغيرها
local openIcon = Instance.new("TextButton")
openIcon.Text = "❄️ حمبوله"
openIcon.Size = UDim2.new(0, 95, 0, 34)
openIcon.Position = UDim2.new(0.05, 0, 0.25, 0)
openIcon.BackgroundColor3 = Color3.fromRGB(14, 32, 56)
openIcon.TextColor3 = Color3.fromRGB(180, 238, 255)
openIcon.Font = Enum.Font.GothamBold
openIcon.TextSize = 13
openIcon.Visible = false
openIcon.Parent = screenGui

local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(0, 10)
openCorner.Parent = openIcon

local openStroke = Instance.new("UIStroke")
openStroke.Color = Color3.fromRGB(130, 225, 255)
openStroke.Thickness = 1.5
openStroke.Parent = openIcon

-- ميزة تحريك الواجهة باللمس أو الماوس
local function makeDraggable(guiObject)
	local dragging, dragInput, dragStart, startPos
	guiObject.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = guiObject.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	guiObject.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			guiObject.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end

makeDraggable(mainFrame)
makeDraggable(openIcon)

-- وظائف الطيران
local function stopFly()
	flying = false
	flyBtn.Text = "FLY ❄️"
	flyBtn.BackgroundColor3 = Color3.fromRGB(0, 145, 210)
	if bg then bg:Destroy() bg = nil end
	if bv then bv:Destroy() bv = nil end
	local char = player.Character
	if char and char:FindFirstChildOfClass("Humanoid") then
		char:FindFirstChildOfClass("Humanoid").PlatformStand = false
	end
end

local function startFly()
	local char = player.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hrp or not hum then return end

	flying = true
	flyBtn.Text = "STOP 🛑"
	flyBtn.BackgroundColor3 = Color3.fromRGB(200, 65, 85)
	hum.PlatformStand = true

	bg = Instance.new("BodyGyro")
	bg.P = 9e4
	bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
	bg.CFrame = hrp.CFrame
	bg.Parent = hrp

	bv = Instance.new("BodyVelocity")
	bv.Velocity = Vector3.new(0, 0, 0)
	bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
	bv.Parent = hrp
end

-- حلقة الحركة المستمرة أثناء الطيران
RunService.RenderStepped:Connect(function()
	if flying and player.Character then
		local hrp = player.Character:FindFirstChild("HumanoidRootPart")
		local hum = player.Character:FindFirstChildOfClass("Humanoid")
		local cam = workspace.CurrentCamera
		if hrp and hum and bg and bv and cam then
			local currentSpeed = speed * 35
			local moveDir = hum.MoveDirection
			local vertical = 0
			if upHold then vertical = vertical + 1 end
			if downHold then vertical = vertical - 1 end

			-- حساب الاتجاه بناءً على الكاميرا وحركة اللاعب
			local camLook = cam.CFrame.LookVector
			local camRight = cam.CFrame.RightVector
			local flatForward = Vector3.new(camLook.X, 0, camLook.Z)
			if flatForward.Magnitude > 0 then flatForward = flatForward.Unit end
			local flatRight = Vector3.new(camRight.X, 0, camRight.Z)
			if flatRight.Magnitude > 0 then flatRight = flatRight.Unit end

			local forwardInput = moveDir:Dot(flatForward)
			local rightInput = moveDir:Dot(flatRight)

			local finalVel = (camLook * forwardInput + camRight * rightInput) * currentSpeed + Vector3.new(0, vertical * currentSpeed, 0)
			bv.Velocity = finalVel
			bg.CFrame = cam.CFrame
		end
	end
end)

-- ربط الأزرار
flyBtn.MouseButton1Click:Connect(function()
	if flying then
		stopFly()
	else
		startFly()
	end
end)

plusBtn.MouseButton1Click:Connect(function()
	speed = speed + 1
	speedLabel.Text = tostring(speed)
end)

minusBtn.MouseButton1Click:Connect(function()
	if speed > 1 then
		speed = speed - 1
		speedLabel.Text = tostring(speed)
	end
end)

-- أزرار الصعود والنزول بالضغط المستمر (مناسبة للجوال)
upBtn.MouseButton1Down:Connect(function() upHold = true end)
upBtn.MouseButton1Up:Connect(function() upHold = false end)
upBtn.MouseLeave:Connect(function() upHold = false end)

downBtn.MouseButton1Down:Connect(function() downHold = true end)
downBtn.MouseButton1Up:Connect(function() downHold = false end)
downBtn.MouseLeave:Connect(function() downHold = false end)

-- تصغير وإظهار القائمة
minBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
	openIcon.Visible = true
end)

openIcon.MouseButton1Click:Connect(function()
	mainFrame.Visible = true
	openIcon.Visible = false
end)

-- إعادة ضبط الطيران عند موت الشخصية
player.CharacterAdded:Connect(function()
	stopFly()
end)
