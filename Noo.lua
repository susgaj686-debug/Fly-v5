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
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 14
toggleBtn.Text = "Fly: OFF [F]"
toggleBtn.Parent = frame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = toggleBtn

-- أزرار التحكم بالسرعة (- / +)
local speedMinus = Instance.new("TextButton")
speedMinus.Size = UDim2.new(0.45, -12, 0, 26)
speedMinus.Position = UDim2.new(0, 10, 0, 80)
speedMinus.BackgroundColor3 = Color3.fromRGB(55, 55, 68)
speedMinus.TextColor3 = Color3.fromRGB(255, 255, 255)
speedMinus.Font = Enum.Font.GothamBold
speedMinus.TextSize = 13
speedMinus.Text = "- Speed"
speedMinus.Parent = frame

local minusCorner = Instance.new("UICorner")
minusCorner.CornerRadius = UDim.new(0, 6)
minusCorner.Parent = speedMinus

local speedPlus = Instance.new("TextButton")
speedPlus.Size = UDim2.new(0.45, -12, 0, 26)
speedPlus.Position = UDim2.new(0.55, 2, 0, 80)
speedPlus.BackgroundColor3 = Color3.fromRGB(55, 55, 68)
speedPlus.TextColor3 = Color3.fromRGB(255, 255, 255)
speedPlus.Font = Enum.Font.GothamBold
speedPlus.TextSize = 13
speedPlus.Text = "+ Speed"
speedPlus.Parent = frame

local plusCorner = Instance.new("UICorner")
plusCorner.CornerRadius = UDim.new(0, 6)
plusCorner.Parent = speedPlus

local function clearPhysics()
	if linearVelocity then linearVelocity:Destroy() linearVelocity = nil end
	if alignOrientation then alignOrientation:Destroy() alignOrientation = nil end
	if attachment then attachment:Destroy() attachment = nil end
end

local function setFly(state)
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not root or not humanoid then return end

	flying = state
	humanoid.PlatformStand = flying
	toggleBtn.Text = flying and ("Fly: ON (" .. flySpeed .. ")") or "Fly: OFF [F]"
	toggleBtn.BackgroundColor3 = flying and Color3.fromRGB(35, 130, 75) or Color3.fromRGB(40, 40, 50)
	clearPhysics()

	if flying then
		attachment = Instance.new("Attachment")
		attachment.Parent = root

		linearVelocity = Instance.new("LinearVelocity")
		linearVelocity.Attachment0 = attachment
		linearVelocity.MaxForce = math.huge
		linearVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
		linearVelocity.VectorVelocity = Vector3.zero
		linearVelocity.Parent = root

		alignOrientation = Instance.new("AlignOrientation")
		alignOrientation.Attachment0 = attachment
		alignOrientation.MaxTorque = math.huge
		alignOrientation.Responsiveness = 25
		alignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
		alignOrientation.CFrame = root.CFrame
		alignOrientation.Parent = root
	end
end

toggleBtn.MouseButton1Click:Connect(function()
	setFly(not flying)
end)

speedMinus.MouseButton1Click:Connect(function()
	flySpeed = math.max(15, flySpeed - 15)
	if flying then
		toggleBtn.Text = "Fly: ON (" .. flySpeed .. ")"
	end
end)

speedPlus.MouseButton1Click:Connect(function()
	flySpeed = math.min(250, flySpeed + 15)
	if flying then
		toggleBtn.Text = "Fly: ON (" .. flySpeed .. ")"
	end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.F then
		setFly(not flying)
	end
end)

RunService.RenderStepped:Connect(function()
	if not flying then return end
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local camera = workspace.CurrentCamera
	if not root or not camera or not linearVelocity or not alignOrientation then return end

	local moveDir = Vector3.zero
	if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir += camera.CFrame.LookVector end
	if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir -= camera.CFrame.LookVector end
	if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir += camera.CFrame.RightVector end
	if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir -= camera.CFrame.RightVector end
	if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.new(0, 1, 0) end
	if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir -= Vector3.new(0, 1, 0) end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if humanoid and humanoid.MoveDirection.Magnitude > 0 and moveDir.Magnitude == 0 then
		moveDir = humanoid.MoveDirection + Vector3.new(0, camera.CFrame.LookVector.Y * humanoid.MoveDirection.Magnitude, 0)
	end

	linearVelocity.VectorVelocity = (moveDir.Magnitude > 0) and (moveDir.Unit * flySpeed) or Vector3.zero
	alignOrientation.CFrame = CFrame.lookAt(root.Position, root.Position + camera.CFrame.LookVector)
end)

player.CharacterAdded:Connect(function()
	flying = false
	clearPhysics()
	toggleBtn.Text = "Fly: OFF [F]"
	toggleBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
end)
