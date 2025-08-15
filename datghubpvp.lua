--// Đánh Liên Tục (Spam Click Chuột Trái) + Xoay Tròn tại chỗ + Fix Lag + Tiêu đề "Đạt G Hub"
-- Dùng cho KRNL hoặc exploit hỗ trợ
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")

-- GUI chính
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.ResetOnSpawn = false

-- Icon ☠ cố định góc trái
local IconButton = Instance.new("TextButton")
IconButton.Size = UDim2.new(0, 50, 0, 50)
IconButton.Position = UDim2.new(0, 10, 0, 10)
IconButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
IconButton.Text = "☠️"
IconButton.TextSize = 28
IconButton.TextColor3 = Color3.fromRGB(255, 255, 255)
IconButton.Font = Enum.Font.GothamBold
IconButton.Parent = ScreenGui
IconButton.BorderSizePixel = 0

-- Menu (có thể kéo)
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 200, 0, 200)
MainFrame.Position = UDim2.new(0, -210, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

-- Tiêu đề "Đạt G Hub"
local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 25)
Title.BackgroundTransparency = 1
Title.Text = "Đạt G Hub"
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Nút Đánh Liên Tục
local AutoAttackButton = Instance.new("TextButton", MainFrame)
AutoAttackButton.Size = UDim2.new(0, 180, 0, 40)
AutoAttackButton.Position = UDim2.new(0, 10, 0, 30)
AutoAttackButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
AutoAttackButton.Text = "⚔ Đánh Liên Tục: OFF"
AutoAttackButton.TextSize = 16
AutoAttackButton.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoAttackButton.Font = Enum.Font.Gotham

-- Nút Xoay Tròn
local SpinButton = Instance.new("TextButton", MainFrame)
SpinButton.Size = UDim2.new(0, 180, 0, 40)
SpinButton.Position = UDim2.new(0, 10, 0, 80)
SpinButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
SpinButton.Text = "🔄 Xoay Tròn: OFF"
SpinButton.TextSize = 16
SpinButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SpinButton.Font = Enum.Font.Gotham

-- Nút Fix Lag
local FixLagButton = Instance.new("TextButton", MainFrame)
FixLagButton.Size = UDim2.new(0, 180, 0, 40)
FixLagButton.Position = UDim2.new(0, 10, 0, 130)
FixLagButton.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
FixLagButton.Text = "🚀 Fix Lag"
FixLagButton.TextSize = 16
FixLagButton.TextColor3 = Color3.fromRGB(255, 255, 255)
FixLagButton.Font = Enum.Font.Gotham

-- Biến trạng thái
local autoAttack = false
local spinActive = false
local spinSpeed = 2000 -- tốc độ xoay
local attackDelay = 0.1 -- delay đánh

-- Chức năng Đánh Liên Tục
AutoAttackButton.MouseButton1Click:Connect(function()
    autoAttack = not autoAttack
    AutoAttackButton.Text = "⚔ Đánh Liên Tục: " .. (autoAttack and "ON" or "OFF")
end)

task.spawn(function()
    while true do
        if autoAttack then
            VirtualUser:ClickButton1(Vector2.new())
        end
        task.wait(attackDelay)
    end
end)

-- Chức năng Xoay Tròn
SpinButton.MouseButton1Click:Connect(function()
    spinActive = not spinActive
    SpinButton.Text = "🔄 Xoay Tròn: " .. (spinActive and "ON" or "OFF")
end)

RunService.RenderStepped:Connect(function(deltaTime)
    if spinActive and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame *= CFrame.Angles(0, math.rad(spinSpeed * deltaTime), 0)
    end
end)

-- Chức năng Fix Lag
FixLagButton.MouseButton1Click:Connect(function()
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    game.Lighting.GlobalShadows = false
    game.Lighting.FogEnd = 500
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") then
            v.Enabled = false
        end
    end
    print("✅ Fix Lag đã kích hoạt!")
end)

-- Hiệu ứng trượt menu
local menuVisible = false
IconButton.MouseButton1Click:Connect(function()
    menuVisible = not menuVisible
    if menuVisible then
        MainFrame.Visible = true
        TweenService:Create(MainFrame, TweenInfo.new(0.3), {
            Position = UDim2.new(0, 10, MainFrame.Position.Y.Scale, MainFrame.Position.Y.Offset)
        }):Play()
    else
        local tween = TweenService:Create(MainFrame, TweenInfo.new(0.3), {
            Position = UDim2.new(0, -210, MainFrame.Position.Y.Scale, MainFrame.Position.Y.Offset)
        })
        tween:Play()
        tween.Completed:Connect(function()
            MainFrame.Visible = false
        end)
    end
end)
