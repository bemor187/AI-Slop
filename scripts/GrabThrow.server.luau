-- Server-side grab/throw logic (starter)
-- Place in ServerScriptService or as a Script inside the Tool

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local grabEvent = ReplicatedStorage:FindFirstChild("GrabThrowEvent") or Instance.new("RemoteEvent")
grabEvent.Name = "GrabThrowEvent"
grabEvent.Parent = ReplicatedStorage

local GRAB_RANGE = 12
local COOLDOWN = 1
local THROW_FORCE = 80

local lastGrab = {}

local function releaseAll(player)
	for _, part in workspace:GetChildren() do
		if part:GetAttribute("HeldBy") == player.UserId then
			part:SetAttribute("HeldBy", nil)
			part.CanCollide = true
		end
	end
end

local function onCharacterRemoving(player)
	releaseAll(player)
end

Players.PlayerAdded:Connect(function(player)
	player.CharacterRemoving:Connect(function()
		onCharacterRemoving(player)
	end)
end)

for _, player in Players:GetPlayers() do
	player.CharacterRemoving:Connect(function()
		onCharacterRemoving(player)
	end)
end

Players.PlayerRemoving:Connect(function(player)
	releaseAll(player)
	lastGrab[player] = nil
end)

grabEvent.OnServerEvent:Connect(function(player, action, target)
	local character = player.Character
	if not character then return end
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end

	if action == "Grab" and typeof(target) == "Instance" and target:IsA("BasePart") and not target.Anchored then
		if target.Name ~= "SlopPiece" or not target:IsDescendantOf(workspace) then return end
		if target:GetAttribute("HeldBy") ~= nil then return end

		local now = tick()
		if lastGrab[player] and now - lastGrab[player] < COOLDOWN then return end

		local dist = (target.Position - root.Position).Magnitude
		if dist > GRAB_RANGE then return end

		lastGrab[player] = now
		-- Attach or mark as held (simplified)
		target:SetAttribute("HeldBy", player.UserId)
		target.CanCollide = false
	elseif action == "Throw" then
		for _, part in workspace:GetChildren() do
			if part:GetAttribute("HeldBy") == player.UserId then
				part:SetAttribute("HeldBy", nil)
				part.CanCollide = true
				local dir = root.CFrame.LookVector
				part:ApplyImpulse(dir * THROW_FORCE * part.AssemblyMass)
			end
		end
	end
end)
