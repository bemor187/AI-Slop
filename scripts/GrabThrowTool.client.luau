-- Client-side grab/throw tool (starter)
-- Place this LocalScript inside a Tool named "SlopGrabber" in StarterPack,
-- and set the Tool's RequiresHandle to false.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local mouse = player:GetMouse()
local tool = script.Parent
local grabEvent = ReplicatedStorage:WaitForChild("GrabThrowEvent")

local holding = false

local function fireAction(actionName, target)
	grabEvent:FireServer(actionName, target)
end

tool.Activated:Connect(function()
	if holding then
		holding = false
		fireAction("Throw")
		return
	end

	local target = mouse.Target
	if target and target:IsA("BasePart") and target.Name == "SlopPiece" then
		holding = true
		fireAction("Grab", target)
	end
end)

tool.Unequipped:Connect(function()
	if holding then
		holding = false
		fireAction("Throw")
	end
end)
