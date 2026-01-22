-- src/client/esp/client.lua
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Remotes = require(ReplicatedStorage.Shared.remotes)

local ClientESP = {}
local espEnabled = false
local playerHighlights = {}
local playerBoxes = {}
local playerBillboards = {}

-- Función para crear highlight para un jugador
function ClientESP.CreateHighlight(player)
    local character = player.Character
    if not character then return end
    
    -- Crear highlight
    local highlight = Instance.new("Highlight")
    highlight.FillColor = Color3.new(1, 0, 0)  -- Rojo
    highlight.OutlineColor = Color3.new(1, 1, 1)  -- Blanco
    highlight.FillTransparency = 0.3
    highlight.OutlineTransparency = 0
    highlight.Adornee = character
    highlight.Parent = character
    
    playerHighlights[player] = highlight
    
    -- Crear caja 3D en el torso
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        local torso = nil
        
        if humanoid.RigType == Enum.HumanoidRigType.R6 then
            torso = character:FindFirstChild("Torso")
        else -- R15
            torso = character:FindFirstChild("UpperTorso")
        end
        
        if torso then
            local box = Instance.new("BoxHandleAdornment")
            box.Size = torso.Size + Vector3.new(0.5, 0.5, 0.5)
            box.Color3 = Color3.new(0, 1, 0)  -- Verde
            box.Transparency = 0.5
            box.Adornee = torso
            box.ZIndex = 10
            box.Parent = torso
            
            playerBoxes[player] = box
        end
    end
    
    -- Crear BillboardGui para mostrar ID
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(0, 50, 0, 50)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.Parent = character.Head
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundTransparency = 1
    frame.Parent = billboard
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.new(1, 1, 1)  -- Blanco
    label.TextStrokeTransparency = 0
    label.TextStrokeColor3 = Color3.new(0, 0, 0)  -- Negro
    label.Font = Enum.Font.SourceSansBold
    label.TextSize = 20
    label.Text = tostring(player:GetAttribute("ESP_ID") or "?")
    label.Parent = frame
    
    playerBillboards[player] = {billboard = billboard, label = label}
end

-- Función para eliminar ESP de un jugador
function ClientESP.RemoveESP(player)
    if playerHighlights[player] then
        playerHighlights[player]:Destroy()
        playerHighlights[player] = nil
    end
    
    if playerBoxes[player] then
        playerBoxes[player]:Destroy()
        playerBoxes[player] = nil
    end
    
    if playerBillboards[player] then
        playerBillboards[player].billboard:Destroy()
        playerBillboards[player] = nil
    end
end

-- Función para actualizar ESP de todos los jugadores
function ClientESP.UpdateAllESP()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Players.LocalPlayer then
            -- Eliminar ESP existente
            ClientESP.RemoveESP(player)
            
            -- Crear nuevo ESP si está habilitado
            if espEnabled then
                ClientESP.CreateHighlight(player)
            end
        end
    end
end

-- Función para habilitar/deshabilitar ESP
function ClientESP.ToggleESP(enabled)
    espEnabled = enabled
    ClientESP.UpdateAllESP()
end

-- Inicializa el cliente ESP
function ClientESP.Initialize()
    -- Conectar eventos de jugadores
    Players.PlayerAdded:Connect(function(player)
        if espEnabled then
            ClientESP.CreateHighlight(player)
        end
    end)
    
    Players.PlayerRemoving:Connect(function(player)
        ClientESP.RemoveESP(player)
    end)
    
    -- Conectar evento de cambio de character
    Players.LocalPlayer.CharacterAdded:Connect(function()
        if espEnabled then
            ClientESP.UpdateAllESP()
        end
    end)
    
    -- Actualizar ESP para personajes existentes
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character then
            player.Character:WaitForChild("Humanoid")
            
            player.Character.ChildAdded:Connect(function(child)
                if child:IsA("BodyPartVelocity") or child:IsA("Humanoid") then
                    -- Actualizar ESP cuando cambia el personaje
                    if espEnabled then
                        ClientESP.UpdateAllESP()
                    end
                end
            end)
        end
    end
    
    -- Actualizar IDs cuando cambian
    game:GetService("RunService").Heartbeat:Connect(function()
        if espEnabled then
            for _, player in pairs(Players:GetPlayers()) do
                if playerBillboards[player] then
                    local id = player:GetAttribute("ESP_ID")
                    if id then
                        playerBillboards[player].label.Text = tostring(id)
                    end
                end
            end
        end
    end)
    
    -- ESP inicialmente desactivado
    ClientESP.ToggleESP(false)
end

return ClientESP