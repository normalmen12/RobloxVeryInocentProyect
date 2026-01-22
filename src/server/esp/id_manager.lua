-- src/server/esp/id_manager.lua
local Players = game:GetService("Players")

local IDManager = {}
local usedIds = {}
local nextId = 1

-- Asigna un ID único a cada jugador
function IDManager.AssignId(player)
    -- Verificar si ya tiene un ID
    if player:GetAttribute("ESP_ID") then
        return player:GetAttribute("ESP_ID")
    end
    
    -- Asignar el menor ID disponible
    local id = nextId
    while usedIds[id] do
        id = id + 1
    end
    
    usedIds[id] = player
    player:SetAttribute("ESP_ID", id)
    
    -- Actualizar el siguiente ID disponible
    if id == nextId then
        nextId = nextId + 1
        while usedIds[nextId] do
            nextId = nextId + 1
        end
    end
    
    return id
end

-- Libera un ID cuando un jugador se va
function IDManager.FreeId(player)
    local id = player:GetAttribute("ESP_ID")
    if id and usedIds[id] then
        usedIds[id] = nil
        
        -- Si el ID liberado es menor que nextId, actualizar nextId
        if id < nextId then
            nextId = id
        end
    end
end

-- Inicializa el sistema de IDs
function IDManager.Initialize()
    Players.PlayerAdded:Connect(function(player)
        IDManager.AssignId(player)
    end)
    
    Players.PlayerRemoving:Connect(function(player)
        IDManager.FreeId(player)
    end)
    
    -- Asignar IDs a jugadores ya en el servidor
    for _, player in pairs(Players:GetPlayers()) do
        IDManager.AssignId(player)
    end
end

return IDManager