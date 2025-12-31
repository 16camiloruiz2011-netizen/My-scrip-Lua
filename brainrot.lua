--[[
    BRAINROT HUB v1.0
    Especialmente para: Steal a Brainrot
    Características: Velocidad, Salto, Flotar (Gancho)
]]

local ScreenGui = Instance.new("ScreenGui")
local Main = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local SpeedBtn = Instance.new("TextButton")
local JumpBtn = Instance.new("TextButton")
local FloatBtn = Instance.new("TextButton")
local UIList = Instance.new("UIListLayout")

-- Configuración de la Ventana (CoreGui para que no se borre al morir)
ScreenGui.Parent = game:GetService("CoreGui")
Main.Name = "BrainrotPro"
Main.Parent = ScreenGui
Main.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Main.Position = UDim2.new(0.5, -80, 0.4, 0)
Main.Size = UDim2.new(0, 160, 0, 180)
Main.Active = true
Main.Draggable = true -- Esto permite moverlo con el dedo en iPhone

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)
UIList.Parent = Main
UIList.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList.Padding = UDim.new(0, 8)

-- Título
Title.Parent = Main
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "BRAINROT HUB 🧠"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.BackgroundTransparency = 1

-- Función para Estilo de Botones
local function createBtn(btn, text)
    btn.Parent = Main
    btn.Size = UDim2.new(0.85, 0, 0, 35)
    btn.Text = text
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamSemibold
    Instance.new("UICorner", btn)
end

createBtn(SpeedBtn, "Velocidad: OFF")
createBtn(JumpBtn, "Salto: OFF")
createBtn(FloatBtn, "Flotar: OFF")

-- Lógica de Funciones
local player = game.Players.LocalPlayer
local bv -- Para el flotado del gancho

SpeedBtn.MouseButton1Click:Connect(function()
    local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = (hum.WalkSpeed == 16) and 100 or 16
        SpeedBtn.Text = (hum.WalkSpeed == 100) and "Velocidad: ON" or "Velocidad: OFF"
        SpeedBtn.BackgroundColor3 = (hum.WalkSpeed == 100) and Color3.fromRGB(0, 170, 127) or Color3.fromRGB(45, 45, 45)
    end
end)

JumpBtn.MouseButton1Click:Connect(function()
    local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.JumpPower = (hum.JumpPower == 50) and 120 or 50
        hum.UseJumpPower = true
        JumpBtn.Text = (hum.JumpPower == 120) and "Salto: ON" or "Salto: OFF"
        JumpBtn.BackgroundColor3 = (hum.JumpPower == 120) and Color3.fromRGB(170, 85, 255) or Color3.fromRGB(45, 45, 45)
    end
end)

FloatBtn.MouseButton1Click:Connect(function()
    local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if hrp then
        if not bv then
            bv = Instance.new("BodyVelocity")
            bv.Velocity = Vector3.new(0, 0, 0)
            bv.MaxForce = Vector3.new(0, 4500, 0) -- Fuerza para el gancho
            bv.Parent = hrp
            FloatBtn.Text = "Flotar: ON"
            FloatBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
        else
            bv:Destroy()
            bv = nil
            FloatBtn.Text = "Flotar: OFF"
            FloatBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
        end
    end
end)
