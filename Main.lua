
-- GOLDEN TURKEY TRACKER 2026
-- Interfaz visual de seguimiento
-- No recoge objetos automaticamente.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "GoldenTurkeyTracker"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(320, 440)
frame.Position = UDim2.new(0.5, -160, 0.5, -220)
frame.BackgroundColor3 = Color3.fromRGB(8, 12, 10)
frame.Parent = gui

local stroke = Instance.new("UIStroke", frame)
stroke.Color = Color3.fromRGB(0, 255, 100)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 0, 42)
title.BackgroundTransparency = 1
title.Text = ">> GOLDEN TURKEYS"
title.TextColor3 = Color3.fromRGB(0, 255, 100)
title.Font = Enum.Font.Code
title.TextSize = 17
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 30)
close.Position = UDim2.new(1, -40, 0, 5)
close.Text = "X"
close.TextColor3 = Color3.new(1, 0.2, 0.2)
close.BackgroundColor3 = Color3.fromRGB(30, 10, 10)
close.Parent = frame

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35, 30)
minimize.Position = UDim2.new(1, -80, 0, 5)
minimize.Text = "-"
minimize.TextColor3 = Color3.new(0, 1, 0)
minimize.BackgroundColor3 = Color3.fromRGB(15, 25, 15)
minimize.Parent = frame

local counter = Instance.new("TextLabel")
counter.Position = UDim2.fromOffset(10, 48)
counter.Size = UDim2.new(1, -20, 0, 30)
counter.BackgroundTransparency = 1
counter.TextColor3 = Color3.fromRGB(255, 210, 40)
counter.Font = Enum.Font.Code
counter.TextSize = 16
counter.Parent = frame

local list = Instance.new("ScrollingFrame")
list.Position = UDim2.fromOffset(10, 85)
list.Size = UDim2.new(1, -20, 1, -100)
list.BackgroundColor3 = Color3.fromRGB(12, 20, 15)
list.ScrollBarThickness = 5
list.Parent = frame

local layout = Instance.new("UIListLayout", list)
layout.Padding = UDim.new(0, 4)

local locations = {
"Street Race - carpa verde",
"Foxzie's Docks - edificio pequeño",
"Puente elevado - lado izquierdo",
"Rocas detrás de concesionarios",
"Limited Museum - piso superior",
"Airport - arco principal",
"Airport - debajo del puente",
"Stunt Race - debajo del puente",
"Rally Race - carpa negra",
"Roca junto a Rally Race",
"Entre dos pilares gigantes",
"Stunt Race - entre pilares",
"Escuela - cafetería",
"Monster Jam - cafetería",
"Gas Station - tienda",
"Drag Race - edificio amarillo",
"UFO Hangar - interior",
"Entrada del túnel",
"Árbol al salir del túnel",
"Cascada - base del árbol",
"Estanque grande",
"Desert Race - salida",
"Foxzie's Pier - tienda de peces",
"Roca junto a las carpas",
"Canal - debajo del puente",
"Duna grande junto al canal",
"Detrás del edificio azul",
"Blue House - roca pequeña",
"Dune Race - detrás del tablero",
"Duna con tres cactus",
"Árbol en la colina",
"Asphalt Rally - duna",
"Road Race - tablero",
"Road Race - pilares",
"Road Race - junto a la carretera",
"Assembly Line - contenedores",
"Docks Drift Race - cilindros",
"Fusion Foundry - izquierda",
"Airport Circus - Hangout Hangar",
"Airport - entre las escaleras"
}

local found = {}
local buttons = {}

local function update()
    local total = 0

    for i = 1, 40 do
        if found[i] then
            total += 1
        end
    end

    counter.Text = "FOUND: " .. total .. " / 40"
end

for i, location in ipairs(locations) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -8, 0, 34)
    button.BackgroundColor3 = Color3.fromRGB(15, 30, 20)
    button.TextColor3 = Color3.fromRGB(0, 255, 100)
    button.Font = Enum.Font.Code
    button.TextSize = 12
    button.Text = "[ ] #" .. i .. " - " .. location
    button.Parent = list

    buttons[i] = button

    button.MouseButton1Click:Connect(function()
        found[i] = not found[i]

        button.Text = (found[i] and "[X] #" or "[ ] #")
            .. i .. " - " .. location

        button.TextColor3 = found[i]
            and Color3.fromRGB(255, 210, 40)
            or Color3.fromRGB(0, 255, 100)

        update()
    end)
end

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    list.CanvasSize = UDim2.fromOffset(
        0, layout.AbsoluteContentSize.Y + 10
    )
end)

local reopen = Instance.new("TextButton")
reopen.Size = UDim2.fromOffset(100, 35)
reopen.Position = UDim2.new(0, 15, 0.5, 0)
reopen.Text = "OPEN TRACKER"
reopen.TextColor3 = Color3.fromRGB(0, 255, 100)
reopen.BackgroundColor3 = Color3.fromRGB(8, 12, 10)
reopen.Visible = false
reopen.Parent = gui

minimize.MouseButton1Click:Connect(function()
    frame.Visible = false
    reopen.Visible = true
end)

reopen.MouseButton1Click:Connect(function()
    frame.Visible = true
    reopen.Visible = false
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- Arrastrar ventana
local dragging = false
local dragStart, startPos

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

gui.Parent = player:WaitForChild("PlayerGui")
update()
