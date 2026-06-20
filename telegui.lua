-- LocalScript đặt trong StarterPlayerScripts

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Tạo ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "TeleportHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- Nút Open
local openBtn = Instance.new("TextButton")
openBtn.Parent = gui
openBtn.Size = UDim2.new(0,60,0,60)
openBtn.Position = UDim2.new(0,15,0.5,-30)
openBtn.Text = "🚀"
openBtn.TextSize = 24
-- thêm màu, UICorner...

-- Frame chính
local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,260,0,140)
frame.Position = UDim2.new(0,-300,0.5,-70) -- ẩn bên trái
frame.Visible = true

-- Tiêu đề
local title = Instance.new("TextLabel")
title.Parent = frame
title.Text = "Teleport Hub"

-- Nút Teleport
local tpBtn = Instance.new("TextButton")
tpBtn.Parent = frame
tpBtn.Text = "TELEPORT OFF"

local guiOpen = false
local enabled = false
local savedCFrame

openBtn.MouseButton1Click:Connect(function()
    guiOpen = not guiOpen

    local goal = {}
    if guiOpen then
        goal.Position = UDim2.new(0,90,0.5,-70)
    else
        goal.Position = UDim2.new(0,-300,0.5,-70)
    end

    TweenService:Create(
        frame,
        TweenInfo.new(0.3, Enum.EasingStyle.Quad),
        goal
    ):Play()
end)

tpBtn.MouseButton1Click:Connect(function()
    local char = player.Character
    if not char then return end

    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    if not enabled then
        savedCFrame = hrp.CFrame
        enabled = true
        tpBtn.Text = "TELEPORT ON"
    else
        if savedCFrame then
            hrp.CFrame = savedCFrame
        end
        enabled = false
        tpBtn.Text = "TELEPORT OFF"
    end
end)
