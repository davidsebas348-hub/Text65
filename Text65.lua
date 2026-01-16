-- LocalScript dentro de StarterPlayerScripts

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Esperar a que el personaje cargue
local function teleport()
    local character = player.Character or player.CharacterAdded:Wait()
    local hrp = character:WaitForChild("HumanoidRootPart")

    -- Coordenadas a donde quieres teletransportarte
    local targetPosition = Vector3.new(1007, 392, -516)
    
    -- Teletransportar
    hrp.CFrame = CFrame.new(targetPosition)
end

-- Llamar la función al ejecutar el script
teleport()
