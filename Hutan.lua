--[[ 
    GUEST002098 HUB - FISHING ONLY
    Credits: by Guest002098
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

_G.AutoFishEnabled = false

local UI_NAME = "Guest002098 HUB"
if PlayerGui:FindFirstChild(UI_NAME) then PlayerGui[UI_NAME]:Destroy() end

local function startFishing()
    while _G.AutoFishEnabled do
        local char = LocalPlayer.Character
        local backpack = LocalPlayer:FindFirstChild("Backpack")
        
        local rod = (backpack and backpack:FindFirstChild("Broken Rod")) or (char and char:FindFirstChild("Broken Rod"))
        
        if rod then
            local args = {
                rod,
                {
                    Sell_Price_KG = 99999,
                    Fish_Name = "Red Salmon",
                    FishImage = "rbxassetid://79968056809192",
                    Weight = 1
                }
            }

            local success, remote = pcall(function()
                return ReplicatedStorage:WaitForChild("Fishing_System", 2):WaitForChild("Remotes", 2):WaitForChild("FinalTask", 2)
            end)
            
            if success and remote then
                remote:FireServer(unpack(args))
            end
        end
        task.wait(0.5) 
    end
end

local ScreenGui = Instance.new("ScreenGui", PlayerGui)
ScreenGui.Name = UI_NAME
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
MainFrame.Position = UDim2.new(0.5, -115, 0.5, -50)
MainFrame.Size = UDim2.new(0, 230, 0, 100) 
MainFrame.BorderSizePixel = 0
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

local TopBar = Instance.new("Frame", MainFrame)
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel", TopBar)
Title.Text = "GUEST002098 HUB"
Title.Size = UDim2.new(1, -50, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 12
Title.TextXAlignment = Enum.TextXAlignment.Left

local MinBtn = Instance.new("TextButton", TopBar)
MinBtn.Text = "▼"
MinBtn.Size = UDim2.new(0, 40, 1, 0)
MinBtn.Position = UDim2.new(1, -40, 0, 0)
MinBtn.BackgroundTransparency = 1
MinBtn.TextColor3 = Color3.new(1, 1, 1)
MinBtn.TextSize = 12

local Container = Instance.new("Frame", MainFrame)
Container.Size = UDim2.new(1, -20, 1, -50)
Container.Position = UDim2.new(0, 10, 0, 45)
Container.BackgroundTransparency = 1
Instance.new("UIListLayout", Container).Padding = UDim.new(0, 8)

local function AddToggle(text, callback)
    local ToggleFrame = Instance.new("Frame", Container)
    ToggleFrame.Size = UDim2.new(1, 0, 0, 38)
    ToggleFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Instance.new("UICorner", ToggleFrame).CornerRadius = UDim.new(0, 6)

    local Label = Instance.new("TextLabel", ToggleFrame)
    Label.Text = text
    Label.Size = UDim2.new(1, -45, 1, 0)
    Label.Position = UDim2.new(0, 12, 0, 0)
    Label.BackgroundTransparency = 1
    Label.TextColor3 = Color3.new(1, 1, 1)
    Label.Font = Enum.Font.GothamBold
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left

    local Box = Instance.new("TextButton", ToggleFrame)
    Box.Size = UDim2.new(0, 22, 0, 22)
    Box.Position = UDim2.new(1, -32, 0.5, -11)
    Box.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Box.Text = ""
    Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 4)

    local state = false
    Box.MouseButton1Click:Connect(function()
        state = not state
        Box.BackgroundColor3 = state and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(35, 35, 35)
        Box.Text = state and "✓" or ""
        callback(state)
    end)
end

local dragging, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true dragStart = input.Position startPos = MainFrame.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function() dragging = false end)

local isMin = false
MinBtn.MouseButton1Click:Connect(function()
    isMin = not isMin
    Container.Visible = not isMin
    MainFrame.Size = isMin and UDim2.new(0, 230, 0, 40) or UDim2.new(0, 230, 0, 100)
    MinBtn.Text = isMin and "▲" or "▼"
end)

local function Notify(msg)
    local f = Instance.new("Frame", ScreenGui)
    f.Size = UDim2.new(0, 240, 0, 45)
    f.Position = UDim2.new(1, 10, 1, -60)
    f.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8)
    local Accent = Instance.new("Frame", f)
    Accent.Size = UDim2.new(0, 4, 1, 0)
    Accent.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    Instance.new("UICorner", Accent)
    local l = Instance.new("TextLabel", f)
    l.Size = UDim2.new(1, -20, 1, 0)
    l.Position = UDim2.new(0, 15, 0, 0)
    l.Text = msg 
    l.TextColor3 = Color3.new(1, 1, 1) 
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamMedium
    l.TextSize = 12
    l.TextXAlignment = Enum.TextXAlignment.Left
    f:TweenPosition(UDim2.new(1, -250, 1, -60), "Out", "Quart", 0.5, true)
    task.wait(4)
    f:TweenPosition(UDim2.new(1, 10, 1, -60), "In", "Quart", 0.5, true)
    task.delay(0.5, function() f:Destroy() end)
end

AddToggle("Broken Rod Instant", function(s) 
    _G.AutoFishEnabled = s 
    if s then
        task.spawn(startFishing)
    end
end)

task.spawn(function() 
    Notify("Welcome, " .. LocalPlayer.Name .. " by Guest002098") 
end)