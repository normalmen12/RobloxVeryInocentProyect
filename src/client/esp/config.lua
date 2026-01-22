-- src/client/esp/config.lua
local Config = {}

-- Configuración de ESP
Config.ESP = {
    HighlightColor = Color3.new(1, 0, 0),  -- Rojo
    HighlightTransparency = 0.3,
    OutlineColor = Color3.new(1, 1, 1),  -- Blanco
    OutlineTransparency = 0,
    
    BoxColor = Color3.new(0, 1, 0),  -- Verde
    BoxTransparency = 0.5,
    BoxSizeOffset = Vector3.new(0.5, 0.5, 0.5),
    
    IDTextColor = Color3.new(1, 1, 1),  -- Blanco
    IDTextStrokeColor = Color3.new(0, 0, 0),  -- Negro
    IDTextSize = 20,
    IDOffset = Vector3.new(0, 3, 0),  -- 3 studs arriba de la cabeza
}

-- Configuración de Teleporte
Config.Teleport = {
    CooldownTime = 3,  -- segundos
    Offset = Vector3.new(0, 5, 0),  -- 5 studs arriba del objetivo
}

-- Configuración de UI
Config.UI = {
    ToggleKey = Enum.KeyCode.F,
    MainFrameSize = UDim2.new(0, 400, 0, 300),
    MainFramePosition = UDim2.new(0.5, -200, 0.5, -150),
    MainFrameColor = Color3.new(0.1, 0.1, 0.1),
}

return Config