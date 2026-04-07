local Players = game:GetService("Players")
local player = Players.LocalPlayer

local selected = nil
local allow = true
local friendsOnly = false

-- 🔍 scan intelligent
local function getTargets()
    local t = {}
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Model") and v:FindFirstChild("HumanoidRootPart") then
            table.insert(t, v)
        elseif v:IsA("BasePart") and v.Name:lower():find("brain") then
            table.insert(t, v)
        end
    end
    return t
end

-- 📏 closest
local function getClosest()
    local closest, dist = nil, math.huge
    for _, v in pairs(getTargets()) do
        local pos = v:IsA("Model") and v.HumanoidRootPart.Position or v.Position
        local d = (player.Character.HumanoidRootPart.Position - pos).Magnitude
        if d < dist then
            dist = d
            closest = v
        end
    end
    return closest
end

-- UI PRINCIPALE
local sg = Instance.new("ScreenGui", player.PlayerGui)
sg.Name = "PrivateBrainrotHub"

local main = Instance.new("Frame", sg)
main.Size = UDim2.new(0, 260, 0, 300)
main.Position = UDim2.new(1, -270, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(15,15,20)
Instance.new("UICorner", main)

-- TITLE
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,30)
title.Text = "Vster Carpet TP"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1

-- LIST
local listFrame = Instance.new("ScrollingFrame", main)
listFrame.Size = UDim2.new(1, -10, 0, 150)
listFrame.Position = UDim2.new(0,5,0,35)
listFrame.CanvasSize = UDim2.new(0,0,0,0)
listFrame.BackgroundTransparency = 1

local layout = Instance.new("UIListLayout", listFrame)

-- REFRESH LIST
local function refresh()
    listFrame:ClearAllChildren()
    layout.Parent = listFrame

    for _, v in pairs(getTargets()) do
        local b = Instance.new("TextButton", listFrame)
        b.Size = UDim2.new(1,0,0,25)
        b.Text = v.Name
        b.BackgroundColor3 = Color3.fromRGB(30,30,40)
        b.TextColor3 = Color3.new(1,1,1)

        b.MouseButton1Click:Connect(function()
            selected = v
        end)
    end
end

refresh()

-- BUTTONS
local function makeBtn(text, y)
    local b = Instance.new("TextButton", main)
    b.Size = UDim2.new(1, -10, 0, 30)
    b.Position = UDim2.new(0,5,0,y)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(40,40,60)
    b.TextColor3 = Color3.new(1,1,1)
    return b
end

local tpBtn = makeBtn("Teleport to Target", 190)
local blockBtn = makeBtn("Block Closest", 225)
local friendBtn = makeBtn("Friends: LOCKED", 260)

-- TP
tpBtn.MouseButton1Click:Connect(function()
    if not allow then return end
    if selected and player.Character then
        local pos = selected:IsA("Model") and selected.HumanoidRootPart.CFrame or selected.CFrame
        player.Character.HumanoidRootPart.CFrame = pos + Vector3.new(0,3,0)
    end
end)

-- BLOCK
blockBtn.MouseButton1Click:Connect(function()
    local c = getClosest()
    if c then
        c:Destroy()
    end
end)

-- FRIEND LOCK
friendBtn.MouseButton1Click:Connect(function()
    friendsOnly = not friendsOnly
    friendBtn.Text = friendsOnly and "Friends: UNLOCKED" or "Friends: LOCKED"
end)
