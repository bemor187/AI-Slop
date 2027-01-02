-- Continuous slop piece spawner (starter)
-- Place in ServerScriptService

local Workspace = game:GetService("Workspace")

local MAX_PIECES = 40
local SPAWN_INTERVAL = 1.5
local ARENA_CENTER = Vector3.new(0, 20, 0) -- adjust to your arena
local SPAWN_RADIUS = 40
local PIECE_LIFETIME = 45 -- seconds before an unheld piece is destroyed
local KILL_Y = ARENA_CENTER.Y - 60 -- pieces below this height are removed
local LIFETIME_RETRY = 5 -- seconds to wait when a piece is held at expiry

local pieceCount = 0

local function scheduleExpiry(part, delaySeconds)
	task.delay(delaySeconds or PIECE_LIFETIME, function()
		if part.Parent == nil then return end
		if part:GetAttribute("HeldBy") ~= nil then
			-- Held right now: keep the piece and try again a few seconds later.
			scheduleExpiry(part, LIFETIME_RETRY)
			return
		end
		part:Destroy()
	end)
end

local function clearFallenPieces()
	for _, part in Workspace:GetChildren() do
		if part.Name == "SlopPiece" and part:IsA("BasePart") then
			if part.Position.Y < KILL_Y and part:GetAttribute("HeldBy") == nil then
				part:Destroy()
			end
		end
	end
end

local function createSlopPiece()
	if pieceCount >= MAX_PIECES then return end

	local part = Instance.new("Part")
	part.Name = "SlopPiece"
	part.Size = Vector3.new(math.random(2, 6), math.random(2, 6), math.random(2, 6))
	part.Shape = math.random() > 0.5 and Enum.PartType.Ball or Enum.PartType.Block
	part.Material = Enum.Material.Neon
	part.Color = Color3.fromHSV(math.random(), 0.9, 1)
	part.Anchored = false
	part.CanCollide = true
	part.Density = 0.3
	part.Position = ARENA_CENTER + Vector3.new(
		math.random(-SPAWN_RADIUS, SPAWN_RADIUS),
		math.random(5, 25),
		math.random(-SPAWN_RADIUS, SPAWN_RADIUS)
	)
	part.Parent = Workspace

	pieceCount += 1
	part.Destroying:Connect(function()
		pieceCount = math.max(0, pieceCount - 1)
	end)

	part:SetAttribute("SpawnedAt", os.clock())
	scheduleExpiry(part)
end

while true do
	task.wait(SPAWN_INTERVAL)
	clearFallenPieces()
	createSlopPiece()
end
