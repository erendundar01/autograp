local Player = game:GetService("Players").LocalPlayer
local UIS = game:GetService("UserInputService")

local UI_Target = Player:WaitForChild("PlayerGui")

-- eski varsa sil
if UI_Target:FindFirstChild("DynexStatus") then
    UI_Target.DynexStatus:Destroy()
end

-- GUI oluştur
local sg = Instance.new("ScreenGui")
sg.Name = "DynexStatus"
sg.ResetOnSpawn = false
sg.Parent = UI_Target

-- ana label
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Parent = sg
StatusLabel.Size = UDim2.new(0, 260, 0, 50)
StatusLabel.Position = UDim2.new(0.5, -130, 0, 20)
StatusLabel.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
StatusLabel.BorderSizePixel = 0

StatusLabel.Text = "INSTANT E: OFF"
StatusLabel.TextColor3 = Color3.fromRGB(255, 60, 60)
StatusLabel.Font = Enum.Font.GothamBold
StatusLabel.TextScaled = true
StatusLabel.TextWrapped = true
StatusLabel.TextXAlignment = Enum.TextXAlignment.Center
StatusLabel.TextYAlignment = Enum.TextYAlignment.Center

-- köşe yuvarlatma
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = StatusLabel

-- kenarlık
local stroke = Instance.new("UIStroke")
stroke.Thickness = 2
stroke.Color = StatusLabel.TextColor3
stroke.Parent = StatusLabel

-- durum
local IsActive = false

local function toggle()
    IsActive = not IsActive

    if IsActive then
        StatusLabel.Text = "INSTANT E: ACTIVE"
        StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 150)
    else
        StatusLabel.Text = "INSTANT E: OFF"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 60, 60)
    end

    stroke.Color = StatusLabel.TextColor3
end

-- PC tuş
UIS.InputBegan:Connect(function(i, p)
    if not p and i.KeyCode == Enum.KeyCode.Z then
        toggle()
    end
end)

-- MOBİL buton
local Button = Instance.new("TextButton")
Button.Parent = sg
Button.Size = UDim2.new(0, 120, 0, 40)
Button.Position = UDim2.new(0, 20, 0.5, -20)
Button.BackgroundColor3 = Color3.fromRGB(20,20,20)
Button.Text = "TOGGLE"
Button.TextScaled = true
Button.Font = Enum.Font.GothamBold
Button.TextColor3 = Color3.new(1,1,1)

local btnCorner = Instance.new("UICorner", Button)

Button.MouseButton1Click:Connect(toggle)

print("UI Loaded (PC + Mobile)")
