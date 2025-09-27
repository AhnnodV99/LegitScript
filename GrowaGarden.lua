local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "LoadingScreen"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true -- makes it cover the whole screen
gui.Parent = player:WaitForChild("PlayerGui")

-- Fullscreen Background
local frame = Instance.new("Frame")
frame.Size = UDim2.new(1, 0, 1, 0)
frame.Position = UDim2.new(0, 0, 0, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.Parent = gui

-- Title Text
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.15, 0)
title.Position = UDim2.new(0, 0, 0.35, 0)
title.Text = "Loading Grow a Garden..."
title.Font = Enum.Font.FredokaOne
title.TextScaled = true -- auto-scales text
title.TextWrapped = true
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Parent = frame

-- Progress Bar Background
local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(0.6, 0, 0.05, 0) -- 60% width, 5% height
barBg.Position = UDim2.new(0.2, 0, 0.55, 0) -- centered
barBg.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
barBg.Parent = frame
barBg.AnchorPoint = Vector2.new(0, 0.5)

-- Progress Bar Fill
local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
barFill.Parent = barBg

-- TweenService for progress bar
local TweenService = game:GetService("TweenService")
-- 180 seconds = 3 minutes
local tweenInfo = TweenInfo.new(180, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)

-- Animate bar filling for 3 minutes
local tween = TweenService:Create(barFill, tweenInfo, {Size = UDim2.new(1, 0, 1, 0)})
tween:Play()

-- Fade out after 3 minutes
tween.Completed:Connect(function()
	wait(0.5)
	for i = 1, 20 do
		frame.BackgroundTransparency = i / 20
		title.TextTransparency = i / 20
		barBg.BackgroundTransparency = i / 20
		barFill.BackgroundTransparency = i / 20
		wait(0.05)
	end
	gui:Destroy()
end)
