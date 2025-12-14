-- =====================================================
-- WHITELIST GATE (USERNAME)
-- =====================================================
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local WHITELIST = {
    ["soui1l"] = true,
}

if not WHITELIST[LocalPlayer.Name] then
    LocalPlayer:Kick("Access denied.")
    return
end

-- =====================================================
-- SERVICES
-- =====================================================
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")

-- BLUR
local blur = Instance.new("BlurEffect", Lighting)
TweenService:Create(blur, TweenInfo.new(.4), {Size = 20}):Play()

-- GUI
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.IgnoreGuiInset = true

-- PREMIUM ANIMATED BACKGROUND
local bg = Instance.new("Frame", gui)
bg.AnchorPoint = Vector2.new(.5,.5)
bg.Position = UDim2.new(.5,0,.5,0)
bg.Size = UDim2.new(1,0,1,0)
bg.BackgroundTransparency = 0.8
bg.BorderSizePixel = 0

-- Gradient
local gradient = Instance.new("UIGradient", bg)
gradient.Rotation = 0
gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(20,20,30)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(35,35,55)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20,20,30)),
}

task.spawn(function()
    while bg.Parent do
        gradient.Rotation = (gradient.Rotation + 0.5) % 360
        RunService.RenderStepped:Wait()
    end
end)

-- MAIN FRAME
local frame = Instance.new("Frame", gui)
frame.AnchorPoint = Vector2.new(.5,.5)
frame.Position = UDim2.new(.5,0,.5,0)
frame.Size = UDim2.new(0,0,0,0)
frame.BackgroundColor3 = Color3.fromRGB(15,15,15)
frame.BackgroundTransparency = 0.6
frame.ClipsDescendants = true

-- FRAME STROKE
local stroke = Instance.new("UIStroke", frame)
stroke.Color = Color3.fromRGB(120,140,255)
stroke.Thickness = 2
stroke.Transparency = 1

-- ROTATING LOGO
local logo = Instance.new("ImageLabel", frame)
logo.Size = UDim2.new(0,36,0,36)
logo.Position = UDim2.new(0,28,0,26)
logo.BackgroundTransparency = 1
logo.Image = "rbxassetid://107904589783906"
logo.AnchorPoint = Vector2.new(0.5,0.5)

task.spawn(function()
    while logo.Parent do
        logo.Rotation += RunService.RenderStepped:Wait()*180
    end
end)

-- TERMINAL TEXT
local termText = Instance.new("TextLabel", frame)
termText.Size = UDim2.new(1,-40,0,130)
termText.Position = UDim2.new(0,20,0,60)
termText.BackgroundTransparency = 1
termText.TextColor3 = Color3.fromRGB(0,255,0)
termText.Font = Enum.Font.Code
termText.TextSize = 14
termText.TextXAlignment = Left
termText.TextYAlignment = Top
termText.TextWrapped = true

-- LOADING BAR
local barBack = Instance.new("Frame", frame)
barBack.Size = UDim2.new(1,-40,0,6)
barBack.Position = UDim2.new(0,20,1,-60)
barBack.BackgroundColor3 = Color3.fromRGB(40,40,40)
Instance.new("UICorner", barBack).CornerRadius = UDim.new(0,3)

local bar = Instance.new("Frame", barBack)
bar.Size = UDim2.new(0,0,1,0)
bar.BackgroundColor3 = Color3.fromRGB(120,140,255)
Instance.new("UICorner", bar).CornerRadius = UDim.new(1,0)

-- SOUND
local function sound(id)
    local s = Instance.new("Sound", SoundService)
    s.SoundId = "rbxassetid://"..id
    s.Volume = .45
    s:Play()
    Debris:AddItem(s,2)
end
sound(9118828567)

-- ENTRANCE
TweenService:Create(frame, TweenInfo.new(3, Enum.EasingStyle.Sine), {
    Size = UDim2.new(0,400,0,300)
}):Play()

TweenService:Create(bar, TweenInfo.new(3), {
    Size = UDim2.new(1,0,1,0)
}):Play()

-- TERMINAL TEXT EFFECT
local messages = {
    "[SYSTEM] Welcome back, "..LocalPlayer.Name..".",
    "[SYSTEM] Initializing AXIOS GUI...",
    "[SYSTEM] Loading modules...",
    "[SYSTEM] Setup complete."
}

task.spawn(function()
    for _,msg in ipairs(messages) do
        for i=1,#msg do
            termText.Text ..= msg:sub(i,i)
            task.wait(0.03)
        end
        termText.Text ..= "\n"
        task.wait(0.3)
    end
end)

-- KEY + UNLOCK
local function k(x)
    local r = 0
    for i=1,#x do r += x:byte(i) end
    return r
end

-- (rest of your script continues exactly the same)
