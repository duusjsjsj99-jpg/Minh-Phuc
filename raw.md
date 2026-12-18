https://raw.githubusercontent.com/ 
-- MINH PHUC HUB
-- DARK GOLD MOBILE UI
-- Roblox Studio LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "MinhPhucHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local GOLD = Color3.fromRGB(58,48,27)
local DARK = Color3.fromRGB(38,31,18)
local ACCENT = Color3.fromRGB(148,115,47)
local WHITE = Color3.fromRGB(255,255,255)
local TEXT = Color3.fromRGB(255,240,200)

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0,radius)
    c.Parent = obj
end

local function border(obj)
    local s = Instance.new("UIStroke")
    s.Color = WHITE
    s.Thickness = 1
    s.Parent = obj
end

-- FLOATING MP BUTTON

local float = Instance.new("TextButton")
float.Size = UDim2.fromOffset(48,48)
float.Position = UDim2.new(0,20,0.5,-24)
float.BackgroundColor3 = ACCENT
float.Text = "MP"
float.TextColor3 = TEXT
float.Font = Enum.Font.GothamBold
float.TextSize = 19
float.Parent = gui
corner(float,100)
border(float)

-- MAIN MENU

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(320,260)
main.Position = UDim2.new(0.5,-160,0.5,-130)
main.BackgroundColor3 = GOLD
main.Visible = false
main.Active = true
main.Parent = gui
corner(main,12)
border(main)

-- HEADER

local header = Instance.new("TextButton")
header.Size = UDim2.new(1,0,0,42)
header.BackgroundColor3 = ACCENT
header.Text = "MP  |  MINH PHUC HUB"
header.TextColor3 = TEXT
header.Font = Enum.Font.GothamBold
header.TextSize = 14
header.Parent = main
corner(header,10)

-- DRAG MENU

local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- FLOAT BUTTON

float.Activated:Connect(function()
    main.Visible = not main.Visible
end)

-- TAB BAR

local tabBar = Instance.new("Frame")
tabBar.Position = UDim2.fromOffset(7,49)
tabBar.Size = UDim2.new(1,-14,0,32)
tabBar.BackgroundTransparency = 1
tabBar.Parent = main

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(7,88)
content.Size = UDim2.new(1,-14,1,-95)
content.BackgroundColor3 = DARK
content.Parent = main
corner(content,8)
border(content)

local pages = {}
local currentPage

local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1,-10,1,-10)
    page.Position = UDim2.fromOffset(5,5)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.CanvasSize = UDim2.new(0,0,0,0)
    page.Visible = false
    page.Parent = content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0,6)
    layout.Parent = page

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(
            0,0,0,layout.AbsoluteContentSize.Y+8
        )
    end)

    pages[name] = page
    return page
end

local function addButton(page,name)
    local state = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-5,0,30)
    button.BackgroundColor3 = Color3.fromRGB(75,61,35)
    button.TextColor3 = TEXT
    button.TextSize = 12
    button.Font = Enum.Font.Gotham
    button.Parent = page
    corner(button,6)
    border(button)

    local function update()
        button.Text = name.."  ["..
            (state and "ON" or "OFF").."]"
        button.BackgroundColor3 = state
            and ACCENT
            or Color3.fromRGB(75,61,35)
    end

    button.Activated:Connect(function()
        state = not state
        update()
    end)

    update()
end

-- FARM

local farm = createPage("Farm")

for _,name in ipairs({
    "Auto Farm Level",
    "Auto Select Mob",
    "Auto Farm Mastery"
}) do
    addButton(farm,name)
end

-- SELECT SKILL

local skillLabel = Instance.new("TextLabel")
skillLabel.Size = UDim2.new(1,-5,0,25)
skillLabel.BackgroundTransparency = 1
skillLabel.Text = "SELECT SKILL"
skillLabel.TextColor3 = TEXT
skillLabel.Font = Enum.Font.GothamBold
skillLabel.TextSize = 13
skillLabel.Parent = farm

local selected = {}

for _,key in ipairs({"Z","X","C","V","E"}) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0,43,0,32)
    button.BackgroundColor3 = Color3.fromRGB(75,61,35)
    button.Text = key
    button.TextColor3 = TEXT
    button.Font = Enum.Font.GothamBold
    button.Parent = farm
    corner(button,6)
    border(button)

    button.Activated:Connect(function()
        selected[key] = not selected[key]
        button.BackgroundColor3 = selected[key]
            and ACCENT
            or Color3.fromRGB(75,61,35)
    end)
end

-- PVP

local pvp = createPage("PvP")

for _,name in ipairs({
    "Combat Information",
    "Cooldown Display",
    "PvP Interface"
}) do
    addButton(pvp,name)
end

-- VISUAL

local visual = createPage("Visual")

for _,name in ipairs({
    "Remove Effects",
    "Remove Particles",
    "Hide Notifications"
}) do
    addButton(visual,name)
end

-- OTHER

local other = createPage("Other")

for _,name in ipairs({
    "Low Graphics",
    "Reduce Effects"
}) do
    addButton(other,name)
end

-- TABS

local names = {"Farm","PvP","Visual","Other"}

for i,name in ipairs(names) do
    local tab = Instance.new("TextButton")
    tab.Size = UDim2.new(0.25,-3,1,0)
    tab.Position = UDim2.new((i-1)*0.25,0,0,0)
    tab.BackgroundColor3 = ACCENT
    tab.Text = name
    tab.TextColor3 = TEXT
    tab.TextSize = 11
    tab.Font = Enum.Font.GothamBold
    tab.Parent = tabBar
    corner(tab,5)
    border(tab)

    tab.Activated:Connect(function()
        for _,page in pairs(pages) do
            page.Visible = false
        end
        pages[name].Visible = true
    end)
end

farm.Visible = true

print("MINH PHUC HUB LOADED")
/main/script.lua
