-- src/server/esp/server.lua
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Remotes = require(ReplicatedStorage.Shared.remotes)

local Server = {}
local COOLDOWN_TIME = 3  -- segundos
local lastTeleportTimes = {}

-- Función para teletransportar un jugador a otro
function Server.TeleportPlayer(requester, targetId)
    local now = tick()
    local lastTime = lastTeleportTimes[requester] or 0
    
    -- Verificar cooldown
    if now - lastTime < COOLDOWN_TIME then
        return false, "Debes esperar antes de teletransportarte de nuevo."
    end
    
    -- Encontrar al jugador objetivo por su ESP_ID
    local target = nil
    for _, player in pairs(Players:GetPlayers()) do
        if player:GetAttribute("ESP_ID") == targetId then
            target = player
            break
        end
    end
    
    if not target then
        return false, "Jugador no encontrado."
    end
    
    -- Obtener character y HumanoidRootPart
    local targetCharacter = target.Character
    local requesterCharacter = requester.Character
    
    if not targetCharacter or not requesterCharacter then
        return false, "Uno de los personajes no está disponible."
    end
    
    local targetHRP = targetCharacter:FindFirstChild("HumanoidRootPart")
    local requesterHRP = requesterCharacter:FindFirstChild("HumanoidRootPart")
    
    if not targetHRP or not requesterHRP then
        return false, "No se encontró HumanoidRootPart."
    end
    
    -- Teletransportar con un pequeño offset
    local offset = Vector3.new(0, 5, 0)  -- 5 studs arriba del objetivo
    requesterHRP.CFrame = targetHRP.CFrame + offset
    
    -- Actualizar tiempo de último teletransporte
    lastTeleportTimes[requester] = now
    
    return true, "Teletransportado con éxito."
end

-- Inicializa el servidor
function Server.Initialize()
    Remotes.ESP_TeleportRequest.OnServerEvent:Connect(function(player, targetId)
        local success, message = Server.TeleportPlayer(player, targetId)
        
        -- Enviar respuesta al cliente (opcional)
        if not success then
            Remotes.ESP_TeleportRequest:FireClient(player, false, message)
        else
            Remotes.ESP_TeleportRequest:FireClient(player, true, message)
        end
    end)
end

return Server