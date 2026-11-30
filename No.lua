loadstring(game:HttpGet("https://raw.githubusercontent.com/susgaj686-debug/Fly%20V5/main/No.lua"))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local flying = false
local flySpeed = 65

local attachment, linearVelocity, alignOrientation

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KingAbbasFly_" .. tostring(math.random(1000, 9999))
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = player:WaitForChild("PlayerGui")

-- الإطار الرئيسي للواجهة
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 115)
frame.Position = UDim2.new(0, 20, 0.5, -57)
frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 10)
frameCorner.Parent = frame

local frameStroke = Instance.new("UIStroke")
frameStroke.Color = Color3.fromRGB(212, 175, 55)
frameStroke.Thickness = 1.5
frameStroke.Parent = frame

-- عنوان الواجهة بالإنجليزية
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -16, 0, 30)
titleLabel.Position = UDim2.new(0, 8, 0, 6)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "King Abbas"
titleLabel.TextColor3 = Color3.fromRGB(255, 215, 90)
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.TextSize = 18
titleLabel.Parent = frame

-- زر تشغيل وإيقاف الطيران
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(1, -20, 0, 34)
toggleBtn.Position = UDim2.new(0, 10, 0, 40)
toggleBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
toggleBtn.TextColor3 = Color3.fromRGB(255, 255
