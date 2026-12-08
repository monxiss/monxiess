local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local KEY = "MONXIESS-2026"
local SCRIPT_URL = "https://raw.githubusercontent.com/XITHHUB/Main/refs/heads/main/AssassinLevelingHub.obf.lua"

local guiParent = (gethui and gethui()) or CoreGui

-- Ganti teks "XithHub" jadi "monxiess" di semua UI
local function rename(o)
    if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then
        local function r()
            local t = o.Text
            if t:lower():find("xith") then
                o.Text = (t:gsub("[Xx][Ii][Tt][Hh]%s?[Hh][Uu][Bb]", "monxiess"))
            end
        end
        r()
        o:GetPropertyChangedSignal("Text"):Connect(r)
    end
end

local function watch(root)
    if not root then return end
    for _, d in ipairs(root:GetDescendants()) do rename(d) end
    root.DescendantAdded:Connect(rename)
end

local function loadMain()
    watch(guiParent)
    if guiParent ~= CoreGui then watch(CoreGui) end
    local pg = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    watch(pg)
    loadstring(game:HttpGet(SCRIPT_URL))()
end

-- UI Key
local gui = Instance.new("ScreenGui")
gui.Name = "MonxiessKey"
gui.ResetOnSpawn = false
gui.Parent = guiParent

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 320, 0, 190)
frame.Position = UDim2.new(0.5, -160, 0.5, -95)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.BorderSizePixel = 0
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundTransparency = 1
title.Text = "monxiess | Key System"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 18

local box = Instance.new("TextBox", frame)
box.Size = UDim2.new(1, -40, 0, 38)
box.Position = UDim2.new(0, 20, 0, 55)
box.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
box.PlaceholderText = "Masukkan key..."
box.Text = ""
box.TextColor3 = Color3.new(1, 1, 1)
box.Font = Enum.Font.Gotham
box.TextSize = 15
box.ClearTextOnFocus = false
Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)

local btn = Instance.new("TextButton", frame)
btn.Size = UDim2.new(1, -40, 0, 38)
btn.Position = UDim2.new(0, 20, 0, 105)
btn.BackgroundColor3 = Color3.fromRGB(90, 80, 220)
btn.Text = "Submit"
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 15
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

local status = Instance.new("TextLabel", frame)
status.Size = UDim2.new(1, 0, 0, 30)
status.Position = UDim2.new(0, 0, 0, 150)
status.BackgroundTransparency = 1
status.Text = ""
status.TextColor3 = Color3.fromRGB(255, 90, 90)
status.Font = Enum.Font.Gotham
status.TextSize = 14

btn.MouseButton1Click:Connect(function()
    if box.Text == KEY then
        status.TextColor3 = Color3.fromRGB(90, 255, 120)
        status.Text = "Key benar!"
        task.wait(0.5)
        gui:Destroy()
        loadMain()
    else
        status.TextColor3 = Color3.fromRGB(255, 90, 90)
        status.Text = "Key salah!"
    end
end)
