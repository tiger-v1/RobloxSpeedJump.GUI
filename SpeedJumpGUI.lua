-- ตัวแปรผู้เล่น
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- สร้าง ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.Name = "SpeedJumpGUI"

-- ====== หน้าต่าง 1 ====== ข้อมูลผู้เล่น ======
local infoFrame = Instance.new("Frame")
infoFrame.Size = UDim2.new(0, 220, 0, 100)
infoFrame.Position = UDim2.new(0, 10, 0.3, -50)
infoFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
infoFrame.BorderSizePixel = 0
infoFrame.Parent = screenGui

-- ชื่อผู้เล่น
local nameLabel = Instance.new("TextLabel")
nameLabel.Size = UDim2.new(1, -10, 0.5, -5)
nameLabel.Position = UDim2.new(0, 5, 0, 5)
nameLabel.TextColor3 = Color3.fromRGB(255,255,255)
nameLabel.BackgroundTransparency = 1
nameLabel.Text = "ชื่อ: "..player.Name
nameLabel.TextScaled = true
nameLabel.Parent = infoFrame

-- อายุการใช้งานไอดี
local accountAgeLabel = Instance.new("TextLabel")
accountAgeLabel.Size = UDim2.new(1, -10, 0.5, -5)
accountAgeLabel.Position = UDim2.new(0, 5, 0.5, 0)
accountAgeLabel.TextColor3 = Color3.fromRGB(255,255,255)
accountAgeLabel.BackgroundTransparency = 1
accountAgeLabel.Text = "อายุไอดี: "..player.AccountAge.." วัน"
accountAgeLabel.TextScaled = true
accountAgeLabel.Parent = infoFrame

-- ====== หน้าต่าง 2 ====== ปรับความเร็ว + กระโดด ======
local controlFrame = Instance.new("Frame")
controlFrame.Size = UDim2.new(0, 220, 0, 100)
controlFrame.Position = UDim2.new(0, 10, 0.5, -50) -- อยู่ด้านล่าง infoFrame
controlFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
controlFrame.BorderSizePixel = 0
controlFrame.Parent = screenGui

-- ความเร็ว
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.5, -5, 0.5, -5)
speedLabel.Position = UDim2.new(0, 5, 0, 5)
speedLabel.TextColor3 = Color3.fromRGB(255,255,255)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "ความเร็ว"
speedLabel.TextScaled = true
speedLabel.Parent = controlFrame

local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(0.5, -10, 0.5, -5)
speedBox.Position = UDim2.new(0.5, 0, 0, 5)
speedBox.Text = "50"
speedBox.ClearTextOnFocus = false
speedBox.TextScaled = true
speedBox.Parent = controlFrame

-- กระโดด
local jumpLabel = Instance.new("TextLabel")
jumpLabel.Size = UDim2.new(0.5, -5, 0.5, -5)
jumpLabel.Position = UDim2.new(0, 5, 0.5, 0)
jumpLabel.TextColor3 = Color3.fromRGB(255,255,255)
jumpLabel.BackgroundTransparency = 1
jumpLabel.Text = "กระโดด"
jumpLabel.TextScaled = true
jumpLabel.Parent = controlFrame

local jumpBox = Instance.new("TextBox")
jumpBox.Size = UDim2.new(0.5, -10, 0.5, -5)
jumpBox.Position = UDim2.new(0.5, 0, 0.5, 0)
jumpBox.Text = "50"
jumpBox.ClearTextOnFocus = false
jumpBox.TextScaled = true
jumpBox.Parent = controlFrame

-- ฟังก์ชันอัปเดตค่า
local function updateStats()
    local speed = tonumber(speedBox.Text)
    local jump = tonumber(jumpBox.Text)
    if speed then humanoid.WalkSpeed = speed end
    if jump then humanoid.JumpPower = jump end
end

-- อัปเดตเมื่อกด Enter
speedBox.FocusLost:Connect(updateStats)
jumpBox.FocusLost:Connect(updateStats)

-- เริ่มต้นค่า
updateStats()
