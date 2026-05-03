--// MM2 Hitbox Murder GUI (Hidden Hitbox)
--// By DINH_KHOI28215

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer

-- GUI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 180, 0, 90)
Frame.Position = UDim2.new(0.4, 0, 0.4, 0)
Frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
Frame.Active = true
Frame.Draggable = true

local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1,0,0,30)
Title.Text = "Mm2 Hitbox Murder"
Title.TextColor3 = Color3.fromRGB(0,170,255)
Title.BackgroundTransparency = 1

local Toggle = Instance.new("TextButton", Frame)
Toggle.Size = UDim2.new(1,-20,0,30)
Toggle.Position = UDim2.new(0,10,0,40)
Toggle.Text = "Enable"
Toggle.BackgroundColor3 = Color3.fromRGB(0,0,0)
Toggle.TextColor3 = Color3.new(1,1,1)

local Credit = Instance.new("TextLabel", Frame)
Credit.Size = UDim2.new(1,0,0,20)
Credit.Position = UDim2.new(0,0,1,-20)
Credit.Text = "By DINH_KHOI28215"
Credit.TextColor3 = Color3.fromRGB(150,150,150)
Credit.BackgroundTransparency = 1
Credit.TextScaled = true

-- Logic
local enabled = false

local function notify(text)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "MM2 Hitbox",
            Text = text,
            Duration = 3
        })
    end)
end

local function setHitbox(char)
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.Size = Vector3.new(1000,1000,1000)
        hrp.Transparency = 1 -- ẨN HOÀN TOÀN
        hrp.CanCollide = false
        hrp.Massless = true
    end
end

local function resetHitbox(char)
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.Size = Vector3.new(2,2,1)
        hrp.Transparency = 1
        hrp.Massless = false
    end
end

-- Loop
task.spawn(function()
    while true do
        if enabled then
            for _,v in pairs(Players:GetPlayers()) do
                if v ~= LocalPlayer and v.Character then
                    setHitbox(v.Character)
                end
            end
        end
        task.wait(0.25)
    end
end)

-- Toggle
Toggle.MouseButton1Click:Connect(function()
    enabled = not enabled
    Toggle.Text = enabled and "Disable" or "Enable"

    if enabled then
        notify("Đã bật hitbox 1000 😈")
    else
        notify("Đã tắt hitbox")
        for _,v in pairs(Players:GetPlayers()) do
            if v.Character then
                resetHitbox(v.Character)
            end
        end
    end
end)
