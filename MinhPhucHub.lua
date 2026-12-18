-- MINH PHUC HUB
-- DAR K GOLD | MOBILE UI
-- LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local old = PlayerGui:FindFirstChild("MinhPhucHub")
if old then old:Destroy() end

local GOLD = Color3.fromRGB(58,48,27)
local DARK = Color3.fromRGB(30,25,17)
local ACCENT = Color3.fromRGB(148,115,47)
local TEXT = Color3.fromRGB(255,240,200)
local WHITE = Color3.new(1,1,1)

local function create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function style(obj, radius)
    create("UICorner", {CornerRadius = UDim.new(0, radius)}, obj)
    create("UIStroke", {Color = WHITE, Thickness = 1}, obj)
end

local gui = create("ScreenGui", {
    Name = "MinhPhucHub",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, PlayerGui)

local float = create("TextButton", {
    Size = UDim2.fromOffset(50, 50),
    Position = UDim2.new(0, 15, 0.5, -25),
    BackgroundColor3 = ACCENT,
    Text = "MP",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBold,
    TextSize = 19
}, gui)
style(float, 100)

local main = create("Frame", {
    Size = UDim2.fromOffset(330, 300),
    Position = UDim2.new(0.5, -165, 0.5, -150),
    BackgroundColor3 = GOLD,
    Visible = false,
    Active = true
}, gui)
style(main, 12)

local header = create("TextButton", {
    Size = UDim2.new(1, 0, 0, 40),
    BackgroundColor3 = ACCENT,
    Text = "MP | MINH PHUC HUB",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBold,
    TextSize = 14
}, main)
style(header, 10)

-- Drag with mouse or touch; release is tracked globally.
local dragging, dragStart, startPos = false, nil, nil
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

float.Activated:Connect(function() main.Visible = not main.Visible end)

local tabBar = create("Frame", {
    Position = UDim2.fromOffset(6, 47),
    Size = UDim2.new(1, -12, 0, 32),
    BackgroundTransparency = 1
}, main)

local content = create("Frame", {
    Position = UDim2.fromOffset(7, 86),
    Size = UDim2.new(1, -14, 1, -93),
    BackgroundColor3 = DARK
}, main)
style(content, 8)

local pages, states = {}, {}
local function createPage(name)
    local page = create("ScrollingFrame", {
        Size = UDim2.new(1, -10, 1, -10),
        Position = UDim2.fromOffset(5, 5),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Visible = false
    }, content)

    local layout = create("UIListLayout", {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 10)
    end)
    pages[name] = page
    return page
end

local function addToggle(page, name, callback)
    states[name] = false
    local button = create("TextButton", {
        Size = UDim2.new(1, -5, 0, 34),
        BackgroundColor3 = DARK,
        TextColor3 = TEXT,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    }, page)
    style(button, 6)

    local function update()
        button.Text = name .. "  [" .. (states[name] and "ON" or "OFF") .. "]"
        button.BackgroundColor3 = states[name] and ACCENT or DARK
    end

    button.Activated:Connect(function()
        states[name] = not states[name]
        update()
        if callback then
            local ok, err = pcall(callback, states[name])
            if not ok then warn("[MP HUB]", err) end
        end
    end)
    update()
    return button
end

local farm = createPage("Farm")
addToggle(farm, "Auto Farm Level")
addToggle(farm, "Auto Select Mob")
addToggle(farm, "Auto Farm Mastery")

local skill = createPage("Skill")
create("TextLabel", {
    Size = UDim2.new(1, -5, 0, 28),
    BackgroundTransparency = 1,
    Text = "SELECT SKILL",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBold,
    TextSize = 14
}, skill)

local selected = {}
for _, key in ipairs({"Z", "X", "C", "V", "E"}) do
    local button = create("TextButton", {
        Size = UDim2.new(1, -5, 0, 32),
        BackgroundColor3 = DARK,
        Text = key .. " [OFF]",
        TextColor3 = TEXT,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    }, skill)
    style(button, 6)
    button.Activated:Connect(function()
        selected[key] = not selected[key]
        button.Text = key .. (selected[key] and " [ON]" or " [OFF]")
        button.BackgroundColor3 = selected[key] and ACCENT or DARK
    end)
end

local pvp = createPage("PvP")
addToggle(pvp, "Combat Information")
addToggle(pvp, "Cooldown Display")
addToggle(pvp, "PvP Interface")

local visual = createPage("Visual")
addToggle(visual, "Remove Effects")
addToggle(visual, "Remove Particles")
addToggle(visual, "Hide Notifications")

local other = createPage("Other")
addToggle(other, "Low Graphics")
addToggle(other, "Reduce Effects")
addToggle(other, "FPS Display")

local names = {"Farm", "Skill", "PvP", "Visual", "Other"}
for i, name in ipairs(names) do
    local tab = create("TextButton", {
        Size = UDim2.new(0.2, -2, 1, 0),
        Position = UDim2.new((i - 1) * 0.2, 0, 0, 0),
        BackgroundColor3 = ACCENT,
        Text = name,
        TextColor3 = TEXT,
        Font = Enum.Font.GothamBold,
        TextSize = 10
    }, tabBar)
    style(tab, 5)
    tab.Activated:Connect(function()
        for _, page in pairs(pages) do page.Visible = false end
        pages[name].Visible = true
    end)
end

pages.Farm.Visible = true
print("MINH PHUC HUB LOADED")

-- Note: Farm/PvP toggles are UI state only. They do not attack or automate
-- another game's mechanics without an authorized game-provided integration.
