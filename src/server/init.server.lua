-- src/server/init.server.lua
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Crear RemoteEvent si no existe
local teleportEvent = ReplicatedStorage:FindFirstChild("ESP_TeleportRequest")
if not teleportEvent then
    teleportEvent = Instance.new("RemoteEvent")
    teleportEvent.Name = "ESP_TeleportRequest"
    teleportEvent.Parent = ReplicatedStorage
end

-- Cargar módulos del servidor
local IDManager = require(script.esp.id_manager)
local Server = require(script.esp.server)

-- Inicializar sistemas
IDManager.Initialize()
Server.Initialize()