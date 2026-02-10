-- Limpeza de versões anteriores
local Players = game:GetService("Players")
local player = Players.LocalPlayer

if player:WaitForChild("PlayerGui"):FindFirstChild("GK7_System") then
    player.PlayerGui.GK7_System:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GK7_System"
ScreenGui.Parent = player.PlayerGui
ScreenGui.ResetOnSpawn = false

-- Configurações
_G.HitboxSize = 15
_G.Transparency = 0.5
_G.HitboxColor = Color3.fromRGB(255, 0, 0)

---------------------------------------------------
-- BOTÃO GK7 (CIRCULAR)
---------------------------------------------------
-- Botão Flutuante (GK7 PRETO)
local MainButton = Instance.new("TextButton")
MainButton.Parent = ScreenGui
MainButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainButton.BorderSizePixel = 0
MainButton.Position = UDim2.new(0.05, 0, 0.4, 0)
MainButton.Size = UDim2.new(0, 45, 0, 45)
MainButton.Text = "GK7"
MainButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MainButton.Font = Enum.Font.SourceSansBold
MainButton.TextSize = 20
MainButton.Active = true
MainButton.Draggable = true

MainButton.TextStrokeTransparency = 1 -- remove borda do texto

-- 🔵 deixa o botão redondo
local Corner = Instance.new("UICorner")
Corner.Parent = MainButton
Corner.CornerRadius = UDim.new(1, 0)

-- ⚪ borda lisa
local Stroke = Instance.new("UIStroke")
Stroke.Parent = MainButton
Stroke.Color = Color3.fromRGB(255, 255, 255)
Stroke.Thickness = 2
Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

---------------------------------------------------
-- PAINEL PRINCIPAL (MODERNO)
---------------------------------------------------
local MainPanel = Instance.new("Frame")
MainPanel.Parent = ScreenGui
MainPanel.Size = UDim2.new(0, 270, 0, 320)
MainPanel.Position = UDim2.new(0.5, -135, 0.5, -160)
MainPanel.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
MainPanel.Visible = false
MainPanel.Active = true
MainPanel.Draggable = true

local PanelCorner = Instance.new("UICorner", MainPanel)
PanelCorner.CornerRadius = UDim.new(0, 14)

local PanelStroke = Instance.new("UIStroke", MainPanel)
PanelStroke.Color = Color3.fromRGB(80, 80, 80)
PanelStroke.Thickness = 1

---------------------------------------------------
-- HEADER
---------------------------------------------------
local Header = Instance.new("Frame", MainPanel)
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundColor3 = Color3.fromRGB(30, 30, 30)

local HeaderCorner = Instance.new("UICorner", Header)
HeaderCorner.CornerRadius = UDim.new(0, 14)

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(1, -50, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.Text = "⚡ HITBOX MENU"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton", Header)
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0.5, -15)
CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12

local CloseCorner = Instance.new("UICorner", CloseBtn)
CloseCorner.CornerRadius = UDim.new(1, 0)

---------------------------------------------------
-- FUNÇÃO INPUT MODERNO
---------------------------------------------------
local function CreateInput(text, y)
    local box = Instance.new("TextBox", MainPanel)
    box.Size = UDim2.new(0.85, 0, 0, 36)
    box.Position = UDim2.new(0.075, 0, y, 0)
    box.PlaceholderText = text
    box.Text = ""
    box.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.Font = Enum.Font.Gotham
    box.TextSize = 13

    local c = Instance.new("UICorner", box)
    c.CornerRadius = UDim.new(0, 8)

    local s = Instance.new("UIStroke", box)
    s.Color = Color3.fromRGB(90, 90, 90)

    return box
end

local SizeInput = CreateInput("Tamanho do Hitbox (15)", 0.2)
local OpacityInput = CreateInput("Opacidade (1-100)", 0.35)

---------------------------------------------------
-- SELETOR DE CORES MODERNO
---------------------------------------------------
local ColorContainer = Instance.new("Frame", MainPanel)
ColorContainer.Size = UDim2.new(0.85, 0, 0, 50)
ColorContainer.Position = UDim2.new(0.075, 0, 0.55, 0)
ColorContainer.BackgroundTransparency = 1

local function AddColor(color, x)
    local b = Instance.new("TextButton", ColorContainer)
    b.Size = UDim2.new(0, 36, 0, 36)
    b.Position = UDim2.new(0, x, 0, 0)
    b.BackgroundColor3 = color
    b.Text = ""

    local c = Instance.new("UICorner", b)
    c.CornerRadius = UDim.new(1, 0)

    local s = Instance.new("UIStroke", b)
    s.Color = Color3.fromRGB(255, 255, 255)
    s.Thickness = 1

    b.MouseButton1Click:Connect(function()
        _G.HitboxColor = color
    end)
end

AddColor(Color3.fromRGB(255,0,0), 0)
AddColor(Color3.fromRGB(0,255,0), 45)
AddColor(Color3.fromRGB(0,0,255), 90)
AddColor(Color3.fromRGB(255,255,0), 135)
AddColor(Color3.fromRGB(255,255,255), 180)

---------------------------------------------------
-- CRÉDITOS
---------------------------------------------------
local By = Instance.new("TextLabel", MainPanel)
By.Text = "GK7 System • By Geka7"
By.Position = UDim2.new(0, 0, 0.9, 0)
By.Size = UDim2.new(1, 0, 0, 20)
By.TextColor3 = Color3.fromRGB(140, 140, 140)
By.BackgroundTransparency = 1
By.Font = Enum.Font.Gotham
By.TextSize = 15

---------------------------------------------------
-- FUNÇÕES
---------------------------------------------------
MainButton.MouseButton1Click:Connect(function()
    MainPanel.Visible = not MainPanel.Visible
end)

CloseBtn.MouseButton1Click:Connect(function()
    MainPanel.Visible = false
end)

SizeInput.FocusLost:Connect(function()
    local n = tonumber(SizeInput.Text)
    if n then _G.HitboxSize = n end
end)

OpacityInput.FocusLost:Connect(function()
    local n = tonumber(OpacityInput.Text)
    if n then _G.Transparency = 1 - (n/100) end
end)

---------------------------------------------------
-- HITBOX LOOP
---------------------------------------------------
task.spawn(function()
    while task.wait(0.5) do
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local hrp = p.Character.HumanoidRootPart
                hrp.Size = Vector3.new(_G.HitboxSize, _G.HitboxSize, _G.HitboxSize)
                hrp.Transparency = _G.Transparency
                hrp.CanCollide = false

                local esp = hrp:FindFirstChild("GK7_ESP")
                if not esp then
                    esp = Instance.new("BoxHandleAdornment", hrp)
                    esp.Name = "GK7_ESP"
                    esp.Adornee = hrp
                    esp.AlwaysOnTop = true
                    esp.ZIndex = 10
                end

                esp.Size = hrp.Size
                esp.Color3 = _G.HitboxColor
                esp.Transparency = _G.Transparency
            end
        end
    end
end)
