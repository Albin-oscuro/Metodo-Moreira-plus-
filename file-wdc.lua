-- GUI Demo: "METODO MOREIRA PLUS ++"
-- LocalScript -> StarterGui

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Colores (ajusta RGB si quieres otro tono)
local purple = Color3.fromRGB(138, 43, 226) -- morado
local darkBg = Color3.fromRGB(28,28,28)
local inputBg = Color3.fromRGB(60,60,60)
local blueBtn = Color3.fromRGB(0,122,255)
local orangeBtn = Color3.fromRGB(255,165,0)

-- Helper para crear Instancias
local function new(class, props)
    local obj = Instance.new(class)
    if props then
        for k,v in pairs(props) do obj[k] = v end
    end
    return obj
end

-- ScreenGui
local screenGui = new("ScreenGui", {
    Name = "MetodoMoreiraGui",
    ResetOnSpawn = false,
    Parent = playerGui
})

-- Frame principal (centrado)
local main = new("Frame", {
    Parent = screenGui,
    Name = "MainFrame",
    AnchorPoint = Vector2.new(0.5,0.5),
    Position = UDim2.new(0.5,0,0.5,0),
    Size = UDim2.new(0,700,0,320),
    BackgroundColor3 = darkBg,
    BorderSizePixel = 0,
    ZIndex = 2
})
new("UICorner", {Parent = main, CornerRadius = UDim.new(0,16)})

-- Borde morado alrededor del frame
new("UIStroke", {
    Parent = main,
    Color = purple,
    Thickness = 4,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
})

-- Emojis de fantasma en las esquinas
local ghostEmoji = "👻"
local topLeftGhost = new("TextLabel", {
    Parent = main,
    Position = UDim2.new(0, 10, 0, 10),
    Size = UDim2.new(0, 50, 0, 50),
    BackgroundTransparency = 1,
    Text = ghostEmoji,
    TextScaled = true,
    Font = Enum.Font.Gotham,
    TextColor3 = Color3.new(1,1,1), -- blanco
    TextStrokeColor3 = purple,      -- borde morado en letras
    TextStrokeTransparency = 0,     -- mostrar stroke
    ZIndex = 3
})

local topRightGhost = new("TextLabel", {
    Parent = main,
    Position = UDim2.new(1, -60, 0, 10),
    Size = UDim2.new(0, 50, 0, 50),
    BackgroundTransparency = 1,
    Text = ghostEmoji,
    TextScaled = true,
    Font = Enum.Font.Gotham,
    TextColor3 = Color3.new(1,1,1), -- blanco
    TextStrokeColor3 = purple,      -- borde morado en letras
    TextStrokeTransparency = 0,     -- mostrar stroke
    ZIndex = 3
})

local bottomLeftGhost = new("TextLabel", {
    Parent = main,
    Position = UDim2.new(0, 10, 1, -60),
    Size = UDim2.new(0, 50, 0, 50),
    BackgroundTransparency = 1,
    Text = ghostEmoji,
    TextScaled = true,
    Font = Enum.Font.Gotham,
    TextColor3 = Color3.new(1,1,1), -- blanco
    TextStrokeColor3 = purple,      -- borde morado en letras
    TextStrokeTransparency = 0,     -- mostrar stroke
    ZIndex = 3
})

local bottomRightGhost = new("TextLabel", {
    Parent = main,
    Position = UDim2.new(1, -60, 1, -60),
    Size = UDim2.new(0, 50, 0, 50),
    BackgroundTransparency = 1,
    Text = ghostEmoji,
    TextScaled = true,
    Font = Enum.Font.Gotham,
    TextColor3 = Color3.new(1,1,1), -- blanco
    TextStrokeColor3 = purple,      -- borde morado en letras
    TextStrokeTransparency = 0,     -- mostrar stroke
    ZIndex = 3
})

-- Título
local title = new("TextLabel", {
    Parent = main,
    Name = "Title",
    AnchorPoint = Vector2.new(0.5,0),
    Position = UDim2.new(0.5,0,0.05,0),
    Size = UDim2.new(0.9,0,0.16,0),
    BackgroundTransparency = 1,
    Text = "METODO MOREIRA PLUS ++",
    TextScaled = true,
    Font = Enum.Font.GothamBlack,
    TextColor3 = Color3.new(1,1,1), -- blanco
    TextStrokeColor3 = purple,      -- borde morado en letras
    TextStrokeTransparency = 0,     -- mostrar stroke
    TextWrapped = true,
    ZIndex = 3
})

-- Subtítulo
local subtitle = new("TextLabel", {
    Parent = main,
    Name = "Subtitle",
    AnchorPoint = Vector2.new(0.5,0),
    Position = UDim2.new(0.5,0,0.18,0),
    Size = UDim2.new(0.9,0,0.1,0),
    BackgroundTransparency = 1,
    Text = "Key System",
    TextScaled = true,
    Font = Enum.Font.Gotham,
    TextColor3 = Color3.fromRGB(200,200,200),
    TextStrokeTransparency = 1,
    ZIndex = 3
})

-- Caja de entrada (solo visual)
local inputFrame = new("Frame", {
    Parent = main,
    Name = "InputFrame",
    AnchorPoint = Vector2.new(0.5,0),
    Position = UDim2.new(0.5,0,0.34,0),
    Size = UDim2.new(0.9,0,0.18,0),
    BackgroundColor3 = inputBg,
    BorderSizePixel = 0,
    ZIndex = 3
})
new("UICorner", {Parent = inputFrame, CornerRadius = UDim.new(0,10)})
new("UIStroke", {Parent = inputFrame, Color = purple, Thickness = 2})

local textBox = new("TextBox", {
    Parent = inputFrame,
    Name = "KeyTextBox",
    AnchorPoint = Vector2.new(0.5,0.5),
    Position = UDim2.new(0.5,0,0.5,0),
    Size = UDim2.new(0.98,0,0.9,0),
    BackgroundTransparency = 1,
    Text = "",
    PlaceholderText = "Insert key here...",
    TextColor3 = Color3.new(1,1,1),
    TextScaled = true,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false,
    ZIndex = 4
})
textBox.PlaceholderColor3 = Color3.fromRGB(170,170,170)

-- Botones
local buttons = new("Frame", {
    Parent = main,
    Name = "Buttons",
    AnchorPoint = Vector2.new(0.5,0),
    Position = UDim2.new(0.5,0,0.62,0),
    Size = UDim2.new(0.9,0,0.28,0),
    BackgroundTransparency = 1,
    ZIndex = 3
})

local btnLeft = new("TextButton", {
    Parent = buttons,
    Name = "GetKeyBtn",
    Position = UDim2.new(0,0,0,0),
    Size = UDim2.new(0.48,0,1,0),
    BackgroundColor3 = blueBtn,
    Text = "Get Key",
    Font = Enum.Font.GothamBold,
    TextScaled = true,
    TextColor3 = Color3.new(1,1,1),
    BorderSizePixel = 0,
    ZIndex = 4
})
new("UICorner", {Parent = btnLeft, CornerRadius = UDim.new(0,10)})
new("UIStroke", {Parent = btnLeft, Color = purple, Thickness = 2})

local btnRight = new("TextButton", {
    Parent = buttons,
    Name = "VerifyBtn",
    Position = UDim2.new(0.52,0,0,0),
    Size = UDim2.new(0.48,0,1,0),
    BackgroundColor3 = orangeBtn,
    Text = "Verify Key",
    Font = Enum.Font.GothamBold,
    TextScaled = true,
    TextColor3 = Color3.new(1,1,0.5),
    BorderSizePixel = 0,
    ZIndex = 4
})
new("UICorner", {Parent = btnRight, CornerRadius = UDim.new(0,10)})
new("UIStroke", {Parent = btnRight, Color = purple, Thickness = 2})

-- Mensajes (solo demo)
local msg = new("TextLabel", {
    Parent = main,
    Name = "Message",
    AnchorPoint = Vector2.new(0.5,0),
    Position = UDim2.new(0.5,0,0.92,0),
    Size = UDim2.new(0.9,0,0.08,0),
    BackgroundTransparency = 1,
    Text = "",
    TextScaled = true,
    Font = Enum.Font.Gotham,
    TextColor3 = Color3.fromRGB(220,220,220),
    ZIndex = 4
})

-- Función para copiar texto al portapapeles
local function copyToClipboard(text)
    setclipboard(text)
end

-- Comportamiento del botón "Get Key"
btnLeft.MouseButton1Click:Connect(function()
    local url = "https://www.roblox.com/share?code=81c5fba1686aed47b4d3f6d116e7835a&type=Server"
    copyToClipboard(url)
    msg.Text = "Link copiado al portapapeles."
end)

btnRight.MouseButton1Click:Connect(function()
    local v = textBox.Text or ""
    if v == "" then
        msg.Text = "Ingresa una key primero."
        return
    end
    if string.find(v, "DEMO") then
        msg.Text = "Key válida (demo). ✔"
    else
        msg.Text = "Key inválida. ✖"
    end
end)

-- Función para desplegar el cuadro completo
local function deployFullGui()
    title.Text = "METODO MOREIRA PLUS ++"
    subtitle.Visible = true
    inputFrame.Visible = true
    buttons.Visible = true
    msg.Visible = true
end

-- Desplegar el cuadro completo después de 1 segundo
wait(1)
deployFullGui()

-- Toggle con Esc (opcional)
local UserInputService = game:GetService("UserInputService")
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.Escape then
        screenGui.Enabled = not screenGui.Enabled
    end
end)