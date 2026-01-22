# Sistema ESP y Teleporte para Roblox

Este proyecto implementa un sistema completo de ESP y teleporte para Roblox, diseñado para ser utilizado en VS Code con la estructura de Rojo.

## Características

### Sistema ESP
- Aplica ESP a todos los jugadores del servidor (excepto el jugador local)
- Incluye:
  - Highlight en todo el personaje
  - "Cuadrado 3D" en el torso usando BoxHandleAdornment (soporta R6 y R15)
  - Número ID mostrado arriba del jugador con BillboardGui
- El número mostrado corresponde al atributo ESP_ID del jugador

### Sistema de Teleporte
- UI que permite ingresar el ID del jugador
- Botón "TELEPORT" que envía el ID al servidor por RemoteEvent
- El servidor teletransporta al jugador local al objetivo (cerca del HumanoidRootPart con offset)
- Cooldown de 3 segundos para evitar spam

## Instalación

1. Clona este repositorio en tu directorio de proyectos de Roblox
2. Abre el proyecto en VS Code
3. Asegúrate de tener instalada la extensión de Roblox y Rojo
4. Conecta al servidor de Roblox Studio usando el comando `rojo serve` en la terminal de VS Code
5. En Roblox Studio, instala el plugin de Rojo y conéctate al servidor

## Uso

### Activar/Desactivar ESP
1. Presiona la tecla `F` para mostrar/ocultar la interfaz
2. Haz clic en el botón "ESP: OFF" para activar el ESP
3. El ESP se aplicará a todos los jugadores visibles en el servidor

### Teletransportarse a un jugador
1. Presiona la tecla `F` para mostrar/ocultar la interfaz
2. En la sección "Teleport Settings", ingresa el ID del jugador al que quieres teletransportarte
3. Haz clic en el botón "TELEPORT"
4. El sistema te teletransportará cerca del jugador objetivo

## Estructura del Proyecto

El proyecto sigue una estructura modular compatible con Rojo:
roblox-esp-teleport/
├── default.project.json # Configuración del proyecto para Rojo
├── src/
│ ├── client/ # Scripts del lado del cliente
│ │ ├── esp/ # Módulos relacionados con ESP
│ │ └── init.client.lua
│ ├── server/ # Scripts del lado del servidor
│ │ ├── esp/ # Módulos relacionados con ESP
│ │ └── init.server.lua
│ └── shared/ # Módulos compartidos
└── README.md

## Personalización ### Cambiar colores del ESP En `src/client/esp/client.lua`, modifica las siguientes líneas: ```lua -- Cambiar color del highlight highlight.FillColor = Color3.new(1, 0, 0) -- Rojo (actual) -- Cambiar color de la caja 3D box.Color3 = Color3.new(0, 1, 0) -- Verde (actual)