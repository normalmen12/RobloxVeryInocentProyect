-- src/client/init.client.lua
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Crear RemoteEvent si no existe
local teleportEvent = ReplicatedStorage:FindFirstChild("ESP_TeleportRequest")
if not teleportEvent then
    teleportEvent = Instance.new("RemoteEvent")
    teleportEvent.Name = "ESP_TeleportRequest"
    teleportEvent.Parent = ReplicatedStorage
end

-- Cargar módulos del cliente
local ClientESP = require(script.esp.client)
local ClientUI = require(script.esp.ui)

-- Inicializar sistemas
ClientESP.Initialize()
ClientUI.Initialize()