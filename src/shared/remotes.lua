-- src/shared/remotes.lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Remotes = {}

Remotes.ESP_TeleportRequest = ReplicatedStorage:WaitForChild("ESP_TeleportRequest")

return Remotes