-- Script de servidor para matar a jugadores con un cuchillo en Roblox

-- Servicio de jugadores
local Players = game:GetService("Players")

-- Función para crear un cuchillo
local function createKnife(player)
    local tool = Instance.new("Tool")
    tool.Name = "Knife"
    tool.ToolTip = "Knife"

    local handle = Instance.new("Part")
    handle.Size = Vector3.new(0.5, 1, 0.1)
    handle.Parent = tool

    local mesh = Instance.new("BlockMesh")
    mesh.Size = Vector3.new(0.5, 1, 0.1)
    mesh.Parent = handle

    tool.Parent = player.Backpack
end

-- Función para manejar el ataque con el cuchillo
local function onKnifeActivate(tool)
    local player = tool.Parent
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid:TakeDamage(50) -- Daño al jugador
    end
end

-- Conexión para detectar cuando un jugador usa el cuchillo
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        local tool = player.Backpack:FindFirstChild("Knife")
        if tool then
            tool.Activated:Connect(function()
                onKnifeActivate(tool)
            end)
        end
    end)
end)

-- Dar cuchillo a todos los jugadores existentes
for _, player in ipairs(Players:GetPlayers()) do
    createKnife(player)
end

-- Dar cuchillo a nuevos jugadores
Players.PlayerAdded:Connect(createKnife)
