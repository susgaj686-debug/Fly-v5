local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

-- إعدادات الحالة والقيم المطلوبة
local flyEnabled = false
local flySpeed = 50
local flyMin, flyMax, flyStep = 10, 150, 10

local noclipEnabled = false

local walkSpeedValue = 20
local walkMin, walkMax, walkStep = 20, 100, 5

local jumpValue = 20
local jumpMin, jumpMax, jumpStep = 1, 200, 10

local attachment, linearVelocity, alignOrientation
local savedCanCollide = {}

local function getCharacterParts()
	local character = player.Character
	if not character then return nil, nil, nil end
	local root = character:FindFirstChild("HumanoidRootPart")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	return character, root, humanoid
end

local function clearFlyPhysics()
	if linearVelocity then
		linearVelocity:Destroy()
		linearVelocity = nil
	end
	if alignOrientation then
		alignOrientation:Destroy()
		alignOrientation = nil
	end
	if attachment then
		attachment:Destroy()
		attachment = nil
	end
end

local function applyMovementStats()
	local _, _, humanoid = getCharacterParts()
	if not humanoid then return end

	walkSpeedValue = math.clamp(walkSpeedValue, walkMin, walkMax)
	jumpValue = math.clamp(jumpValue, jumpMin, jumpMax)

	humanoid.WalkSpeed = walkSpeedValue

	if humanoid.UseJumpPower then
		humanoid.JumpPower = jumpValue
	else
		humanoid.JumpHeight = jumpValue
	end
end

local function setFly(state)
	local _, root, humanoid = getCharacterParts()
	if not root or not humanoid then return end

	flyEnabled =
