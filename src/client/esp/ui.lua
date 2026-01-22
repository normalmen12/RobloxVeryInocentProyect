-- src/client/esp/ui.lua
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Remotes = require(ReplicatedStorage.Shared.remotes)
local ClientESP = require(script.Parent.client)

local ClientUI = {}
local screenGui = nil
local espSection = nil
local teleportSection = nil
local espToggle = nil
local playerInput = nil
local teleportButton = nil
local isUIVisible = false

-- Función para crear la UI
function ClientUI.CreateUI()
    -- Verificar si ya existe la UI
    screenGui = Players.LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("ESP_UI")
    if not screenGui then
        screenGui = Instance.new("ScreenGui")
        screenGui.Name = "ESP_UI"
        screenGui.ResetOnSpawn = false
        screenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
    end
    
    -- Frame principal
    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Size = UDim2.new(0, 400, 0, 300)
    mainFrame.Position = UDim2.new(0.5, -200, 0.5, -150)
    mainFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
    mainFrame.BorderSizePixel = 0
    mainFrame.Parent = screenGui
    
    -- Hacer el frame arrastrable
    local dragging = false
    local dragStart = nil
    local startPos = nil
    
    mainFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = mainFrame.Position
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            mainFrame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

        UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    -- Título
    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, 0, 0, 30)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
    title.BorderSizePixel = 0
    title.Text = "Sistema ESP y Teleporte"
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 18
    title.Parent = mainFrame
    
    -- Sección ESP
    espSection = Instance.new("Frame")
    espSection.Name = "ESPSection"
    espSection.Size = UDim2.new(1, -10, 0, 100)
    espSection.Position = UDim2.new(0, 5, 0, 40)
    espSection.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
    espSection.BorderSizePixel = 0
    espSection.Parent = mainFrame
    
    -- Título de sección ESP
    local espTitle = Instance.new("TextLabel")
    espTitle.Name = "ESPTitle"
    espTitle.Size = UDim2.new(1, 0, 0, 25)
    espTitle.Position = UDim2.new(0, 0, 0, 0)
    espTitle.BackgroundColor3 = Color3.new(0, 0, 0)
    espTitle.BorderSizePixel = 0
    espTitle.Text = "ESP Settings"
    espTitle.TextColor3 = Color3.new(1, 1, 1)
    espTitle.Font = Enum.Font.SourceSans
    espTitle.TextSize = 14
    espTitle.Parent = espSection
    
    -- Toggle para ESP
    espToggle = Instance.new("TextButton")
    espToggle.Name = "ESPToggle"
    espToggle.Size = UDim2.new(0, 100, 0, 30)
    espToggle.Position = UDim2.new(0, 10, 0, 35)
    espToggle.BackgroundColor3 = Color3.new(0.5, 0.1, 0.1)
    espToggle.BorderSizePixel = 0
    espToggle.Text = "ESP: OFF"
    espToggle.TextColor3 = Color3.new(1, 1, 1)
    espToggle.Font = Enum.Font.SourceSansBold
    espToggle.TextSize = 14
    espToggle.Parent = espSection
    
    -- Sección Teleporte
    teleportSection = Instance.new("Frame")
    teleportSection.Name = "TeleportSection"
    teleportSection.Size = UDim2.new(1, -10, 0, 100)
    teleportSection.Position = UDim2.new(0, 5, 0, 150)
    teleportSection.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
    teleportSection.BorderSizePixel = 0
    teleportSection.Parent = mainFrame
    
    -- Título de sección Teleporte
    local teleportTitle = Instance.new("TextLabel")
    teleportTitle.Name = "TeleportTitle"
    teleportTitle.Size = UDim2.new(1, 0, 0, 25)
    teleportTitle.Position = UDim2.new(0, 0, 0, 0)
    teleportTitle.BackgroundColor3 = Color3.new(0, 0, 0)
    teleportTitle.BorderSizePixel = 0
    teleportTitle.Text = "Teleport Settings"
    teleportTitle.TextColor3 = Color3.new(1, 1, 1)
    teleportTitle.Font = Enum.Font.SourceSans
    teleportTitle.TextSize = 14
    teleportTitle.Parent = teleportSection
    
    -- Input para ID de jugador
    playerInput = Instance.new("TextBox")
    playerInput.Name = "PlayerInput"
    playerInput.Size = UDim2.new(0, 150, 0, 30)
    playerInput.Position = UDim2.new(0, 10, 0, 35)
    playerInput.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
    playerInput.BorderSizePixel = 0
    playerInput.PlaceholderText = "ID del Jugador"
    playerInput.Text = ""
    playerInput.TextColor3 = Color3.new(1, 1, 1)
    playerInput.Font = Enum.Font.SourceSans
    playerInput.TextSize = 14
    playerInput.Parent = teleportSection
    
    -- Botón de teleporte
    teleportButton = Instance.new("TextButton")
    teleportButton.Name = "TeleportButton"
    teleportButton.Size = UDim2.new(0, 100, 0, 30)
    teleportButton.Position = UDim2.new(0, 170, 0, 35)
    teleportButton.BackgroundColor3 = Color3.new(0.1, 0.5, 0.1)
    teleportButton.BorderSizePixel = 0
    teleportButton.Text = "TELEPORT"
    teleportButton.TextColor3 = Color3.new(1, 1, 1)
    teleportButton.Font = Enum.Font.SourceSansBold
    teleportButton.TextSize = 14
    teleportButton.Parent = teleportSection
    
    -- Mensaje de estado
    local statusLabel = Instance.new("TextLabel")
    statusLabel.Name = "StatusLabel"
    statusLabel.Size = UDim2.new(1, 0, 0, 20)
    statusLabel.Position = UDim2.new(0, 0, 0, 70)
    statusLabel.BackgroundColor3 = Color3.new(0, 0, 0)
    statusLabel.BorderSizePixel = 0
    statusLabel.Text = ""
    statusLabel.TextColor3 = Color3.new(1, 1, 1)
    statusLabel.Font = Enum.Font.SourceSans
    statusLabel.TextSize = 12
    statusLabel.Parent = teleportSection
    
    -- Configurar eventos
    espToggle.MouseButton1Click:Connect(function()
        local currentState = espToggle.Text == "ESP: ON"
        ClientESP.ToggleESP(not currentState)
        espToggle.Text = currentState and "ESP: OFF" or "ESP: ON"
        espToggle.BackgroundColor3 = currentState and Color3.new(0.5, 0.1, 0.1) or Color3.new(0.1, 0.5, 0.1)
    end)
    
    teleportButton.MouseButton1Click:Connect(function()
        local targetId = tonumber(playerInput.Text)
        if not targetId then
            statusLabel.Text = "ID inválido"
            return
        end
        
        Remotes.ESP_TeleportRequest:FireServer(targetId)
        statusLabel.Text = "Enviando solicitud..."
        
        -- Configurar respuesta del servidor
        local connection
        connection = Remotes.ESP_TeleportRequest.OnClientEvent:Connect(function(success, message)
            if success then
                statusLabel.Text = message
                playerInput.Text = ""
            else
                statusLabel.Text = "Error: " .. message
            end
            
            -- Limpiar conexión después de recibir respuesta
            if connection then
                connection:Disconnect()
                connection = nil
            end
        end)
    end)
    
    -- Inicialmente invisible
    mainFrame.Visible = false
    isUIVisible = false
    
    return mainFrame
end

-- Función para alternar visibilidad de la UI
function ClientUI.ToggleUI()
    if not screenGui then
        ClientUI.CreateUI()
    end
    
    isUIVisible = not isUIVisible
    screenGui.MainFrame.Visible = isUIVisible
end

-- Inicializa la UI del cliente
function ClientUI.Initialize()
    -- Crear la UI
    ClientUI.CreateUI()
    
    -- Atajo de teclado para mostrar/ocultar UI (tecla F)
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if input.KeyCode == Enum.KeyCode.F and not gameProcessed then
            ClientUI.ToggleUI()
        end
    end)
end

return ClientUI