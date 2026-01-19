-- D4n1 HUB (Youtuber Empire)
-- Auto Click | Auto Collect FAST/TP | Auto Upgrade | Anti AFK | UI

local plr = game.Players.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")
local vu = game:GetService("VirtualUser")

-- ========== ANTI AFK ==========
plr.Idled:Connect(function()
    vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
    task.wait(1)
    vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
end)

-- ========== UI ==========
local gui = Instance.new("ScreenGui", plr.PlayerGui)
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,240,0,320)
frame.Position = UDim2.new(0,10,0,90)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Active = true
frame.Draggable = true

-- TITLE
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,30)
title.Position = UDim2.new(0,0,0,0)
title.BackgroundColor3 = Color3.fromRGB(20,20,20)
title.Text = "D4n1 HUB (Youtuber Empire)"
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true
title.Font = Enum.Font.GothamBold

local function Btn(text,y)
    local b = Instance.new("TextButton", frame)
    b.Size = UDim2.new(1,-10,0,35)
    b.Position = UDim2.new(0,5,0,y)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(55,55,55)
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.Gotham
    return b
end

-- BUTTONS
local bClick   = Btn("AUTO CLICK : OFF",40)
local bCollect = Btn("AUTO COLLECT : OFF",80)
local bMode    = Btn("MODE : FAST",120)
local bUp      = Btn("AUTO UPGRADE : OFF",160)
local bTP      = Btn("TP BASE",200)
local bHide    = Btn("HIDE UI",240)

-- ========== FLAGS ==========
_G.AutoClick = false
_G.AutoCollect = false
_G.AutoUpgrade = false
_G.CollectMode = "FAST" -- FAST / TP

-- ========== AUTO CLICK ==========
task.spawn(function()
    while task.wait(0.1) do
        if _G.AutoClick then
            pcall(function()
                for _,t in ipairs(plr.Backpack:GetChildren()) do
                    if t:IsA("Tool") then
                        t.Parent = char
                        t:Activate()
                    end
                end
            end)
        end
    end
end)

-- ========== AUTO COLLECT FAST / TP ==========
task.spawn(function()
    while task.wait() do
        if _G.AutoCollect then
            pcall(function()
                for _,v in ipairs(workspace:GetDescendants()) do
                    if v.Name == "Money" and v.Parent:IsA("BasePart") then
                        if _G.CollectMode == "FAST" then
                            firetouchinterest(hrp, v.Parent, 0)
                            firetouchinterest(hrp, v.Parent, 1)
                        else
                            hrp.CFrame = v.Parent.CFrame
                        end
                    end
                end
            end)
        end
    end
end)

-- ========== AUTO UPGRADE ==========
task.spawn(function()
    while task.wait(1.5) do
        if _G.AutoUpgrade then
            pcall(function()
                for _,v in ipairs(workspace:GetDescendants()) do
                    if v:IsA("ClickDetector") and v.Parent.Name:lower():find("upgrade") then
                        fireclickdetector(v)
                    end
                end
            end)
        end
    end
end)

-- ========== BUTTON LOGIC ==========
bClick.MouseButton1Click:Connect(function()
    _G.AutoClick = not _G.AutoClick
    bClick.Text = "AUTO CLICK : "..(_G.AutoClick and "ON" or "OFF")
end)

bCollect.MouseButton1Click:Connect(function()
    _G.AutoCollect = not _G.AutoCollect
    bCollect.Text = "AUTO COLLECT : "..(_G.AutoCollect and "ON" or "OFF")
end)

bMode.MouseButton1Click:Connect(function()
    _G.CollectMode = (_G.CollectMode == "FAST") and "TP" or "FAST"
    bMode.Text = "MODE : ".._G.CollectMode
end)

bUp.MouseButton1Click:Connect(function()
    _G.AutoUpgrade = not _G.AutoUpgrade
    bUp.Text = "AUTO UPGRADE : "..(_G.AutoUpgrade and "ON" or "OFF")
end)

bTP.MouseButton1Click:Connect(function()
    pcall(function()
        hrp.CFrame = workspace.SpawnLocation.CFrame + Vector3.new(0,3,0)
    end)
end)

bHide.MouseButton1Click:Connect(function()
    frame.Visible = not frame.Visible
end)
