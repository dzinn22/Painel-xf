-- Criado Pietro/Snow

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer

-- Configurações Globais
local PanelVisible = true
local AimbotEnabled = false
local ESPEnabled = false
local NoRecoilEnabled = false
local InfiniteAmmoEnabled = false
local RapidFireEnabled = false
local NoSpreadEnabled = false
local GameOptimized = false
local ShowFPS = false
local CurrentFOV = Camera.FieldOfView

-- UI Elements
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AdvancedFPSPanel"
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 350, 0, 550) -- Aumentado para acomodar mais opções
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -275)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 15)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(0, 200, 255)
UIStroke.Thickness = 2
UIStroke.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "FPS HACK PANEL"
Title.TextColor3 = Color3.fromRGB(0, 200, 255)
Title.Font = Enum.Font.SciFi
Title.TextSize = 28
Title.Parent = MainFrame

local Credits = Instance.new("TextLabel")
Credits.Name = "Credits"
Credits.Size = UDim2.new(1, 0, 0, 20)
Credits.Position = UDim2.new(0, 0, 0, 40)
Credits.BackgroundTransparency = 1
Credits.Text = "Créditos: Pietro/Snow"
Credits.TextColor3 = Color3.fromRGB(150, 150, 150)
Credits.Font = Enum.Font.Gotham
Credits.TextSize = 14
Credits.Parent = MainFrame

-- Botão para esconder/mostrar o painel
local TogglePanelButton = Instance.new("TextButton")
TogglePanelButton.Name = "TogglePanelButton"
TogglePanelButton.Size = UDim2.new(0, 30, 0, 30)
TogglePanelButton.Position = UDim2.new(1, -35, 0, 5)
TogglePanelButton.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
TogglePanelButton.Text = "X"
TogglePanelButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TogglePanelButton.Font = Enum.Font.GothamBold
TogglePanelButton.TextSize = 20
TogglePanelButton.Parent = MainFrame

TogglePanelButton.MouseButton1Click:Connect(function()
    PanelVisible = not PanelVisible
    MainFrame.Visible = PanelVisible
end)

-- Frame para os botões de categoria (Aimbot, ESP, Weapon Mods, Optimization)
local CategoryFrame = Instance.new("Frame")
CategoryFrame.Name = "CategoryFrame"
CategoryFrame.Size = UDim2.new(0.25, 0, 1, -60)
CategoryFrame.Position = UDim2.new(0, 0, 0, 60)
CategoryFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
CategoryFrame.BorderSizePixel = 0
CategoryFrame.Parent = MainFrame

local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(0.75, 0, 1, -60)
ContentFrame.Position = UDim2.new(0.25, 0, 0, 60)
ContentFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
ContentFrame.BorderSizePixel = 0
ContentFrame.Parent = MainFrame

local UIListLayoutCategories = Instance.new("UIListLayout")
UIListLayoutCategories.FillDirection = Enum.FillDirection.Vertical
UIListLayoutCategories.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayoutCategories.VerticalAlignment = Enum.VerticalAlignment.Top
UIListLayoutCategories.Padding = UDim.new(0, 5)
UIListLayoutCategories.Parent = CategoryFrame

local UIListLayoutContent = Instance.new("UIListLayout")
UIListLayoutContent.FillDirection = Enum.FillDirection.Vertical
UIListLayoutContent.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayoutContent.VerticalAlignment = Enum.VerticalAlignment.Top
UIListLayoutContent.Padding = UDim.new(0, 5)
UIListLayoutContent.Parent = ContentFrame

local currentCategory = nil

local function createCategoryButton(name, frameToToggle)
    local Button = Instance.new("TextButton")
    Button.Name = name .. "Category"
    Button.Size = UDim2.new(0.9, 0, 0, 40)
    Button.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    Button.Text = name
    Button.TextColor3 = Color3.fromRGB(200, 200, 200)
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 16
    Button.Parent = CategoryFrame
    
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 8)
    BtnCorner.Parent = Button
    
    Button.MouseButton1Click:Connect(function()
        if currentCategory then
            currentCategory.Visible = false
        end
        frameToToggle.Visible = true
        currentCategory = frameToToggle
    end)
    return Button
end

local function createToggleButton(parentFrame, name, initialState, callback)
    local Button = Instance.new("TextButton")
    Button.Name = name
    Button.Size = UDim2.new(0.9, 0, 0, 40)
    Button.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    Button.Text = name .. ": " .. (initialState and "ON" or "OFF")
    Button.TextColor3 = initialState and Color3.fromRGB(50, 255, 50) or Color3.fromRGB(255, 50, 50)
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 18
    Button.Parent = parentFrame
    
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 6)
    BtnCorner.Parent = Button
    
    local BtnStroke = Instance.new("UIStroke")
    BtnStroke.Color = initialState and Color3.fromRGB(50, 255, 50) or Color3.fromRGB(255, 50, 50)
    BtnStroke.Thickness = 1
    BtnStroke.Parent = Button
    
    local state = initialState
    
    Button.MouseButton1Click:Connect(function()
        state = not state
        if state then
            Button.Text = name .. ": ON"
            Button.TextColor3 = Color3.fromRGB(50, 255, 50)
            BtnStroke.Color = Color3.fromRGB(50, 255, 50)
        else
            Button.Text = name .. ": OFF"
            Button.TextColor3 = Color3.fromRGB(255, 50, 50)
            BtnStroke.Color = Color3.fromRGB(255, 50, 50)
        end
        callback(state)
    end)
    return Button
end

-- Aimbot Frame
local AimbotFrame = Instance.new("Frame")
AimbotFrame.Name = "AimbotFrame"
AimbotFrame.Size = UDim2.new(1, 0, 1, 0)
AimbotFrame.BackgroundTransparency = 1
AimbotFrame.Parent = ContentFrame
AimbotFrame.Visible = false

local UIListLayoutAimbot = Instance.new("UIListLayout")
UIListLayoutAimbot.FillDirection = Enum.FillDirection.Vertical
UIListLayoutAimbot.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayoutAimbot.VerticalAlignment = Enum.VerticalAlignment.Top
UIListLayoutAimbot.Padding = UDim.new(0, 5)
UIListLayoutAimbot.Parent = AimbotFrame

createToggleButton(AimbotFrame, "Aimbot", AimbotEnabled, function(state)
    AimbotEnabled = state
end)

-- ESP Frame
local ESPFrame = Instance.new("Frame")
ESPFrame.Name = "ESPFrame"
ESPFrame.Size = UDim2.new(1, 0, 1, 0)
ESPFrame.BackgroundTransparency = 1
ESPFrame.Parent = ContentFrame
ESPFrame.Visible = false

local UIListLayoutESP = Instance.new("UIListLayout")
UIListLayoutESP.FillDirection = Enum.FillDirection.Vertical
UIListLayoutESP.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayoutESP.VerticalAlignment = Enum.VerticalAlignment.Top
UIListLayoutESP.Padding = UDim.new(0, 5)
UIListLayoutESP.Parent = ESPFrame

createToggleButton(ESPFrame, "ESP", ESPEnabled, function(state)
    ESPEnabled = state
end)

-- Weapon Mods Frame
local WeaponModsFrame = Instance.new("Frame")
WeaponModsFrame.Name = "WeaponModsFrame"
WeaponModsFrame.Size = UDim2.new(1, 0, 1, 0)
WeaponModsFrame.BackgroundTransparency = 1
WeaponModsFrame.Parent = ContentFrame
WeaponModsFrame.Visible = false

local UIListLayoutWeaponMods = Instance.new("UIListLayout")
UIListLayoutWeaponMods.FillDirection = Enum.FillDirection.Vertical
UIListLayoutWeaponMods.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayoutWeaponMods.VerticalAlignment = Enum.VerticalAlignment.Top
UIListLayoutWeaponMods.Padding = UDim.new(0, 5)
UIListLayoutWeaponMods.Parent = WeaponModsFrame

createToggleButton(WeaponModsFrame, "No Recoil", NoRecoilEnabled, function(state)
    NoRecoilEnabled = state
end)
createToggleButton(WeaponModsFrame, "Infinite Ammo", InfiniteAmmoEnabled, function(state)
    InfiniteAmmoEnabled = state
end)
createToggleButton(WeaponModsFrame, "Rapid Fire", RapidFireEnabled, function(state)
    RapidFireEnabled = state
end)
createToggleButton(WeaponModsFrame, "No Spread", NoSpreadEnabled, function(state)
    NoSpreadEnabled = state
end)

-- Optimization Frame
local OptimizationFrame = Instance.new("Frame")
OptimizationFrame.Name = "OptimizationFrame"
OptimizationFrame.Size = UDim2.new(1, 0, 1, 0)
OptimizationFrame.BackgroundTransparency = 1
OptimizationFrame.Parent = ContentFrame
OptimizationFrame.Visible = false

local UIListLayoutOptimization = Instance.new("UIListLayout")
UIListLayoutOptimization.FillDirection = Enum.FillDirection.Vertical
UIListLayoutOptimization.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayoutOptimization.VerticalAlignment = Enum.VerticalAlignment.Top
UIListLayoutOptimization.Padding = UDim.new(0, 5)
UIListLayoutOptimization.Parent = OptimizationFrame

createToggleButton(OptimizationFrame, "Otimizar Jogo", GameOptimized, function(state)
    GameOptimized = state
    if state then
        -- Otimização básica: desativar sombras, reduzir qualidade gráfica
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000 -- Aumentar para simular remoção de neblina
        Lighting.Brightness = 0 -- Pode ajudar em alguns casos
        game.Workspace.FilteringEnabled = true -- Já deve ser true, mas garante
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 -- Qualidade mínima
        
        -- Tentar remover partículas e decals (pode ser agressivo)
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Decal") then
                v.Transparency = 1
            end
        end
    else
        -- Resetar para valores padrão (ou tentar)
        Lighting.GlobalShadows = true
        Lighting.FogEnd = 0 -- Ou valor padrão do jogo
        Lighting.Brightness = 2 -- Ou valor padrão do jogo
        settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic -- Voltar ao automático
        
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Decal") then
                v.Transparency = 0 -- Ou valor original
            end
        end
    end
end)

createToggleButton(OptimizationFrame, "Mostrar FPS", ShowFPS, function(state)
    ShowFPS = state
    if state then
        FPSLabel.Visible = true
    else
        FPSLabel.Visible = false
    end
end)

-- FOV Slider
local FOVLabel = Instance.new("TextLabel")
FOVLabel.Name = "FOVLabel"
FOVLabel.Size = UDim2.new(0.9, 0, 0, 20)
FOVLabel.BackgroundTransparency = 1
FOVLabel.Text = "FOV: " .. math.floor(CurrentFOV)
FOVLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
FOVLabel.Font = Enum.Font.GothamBold
FOVLabel.TextSize = 16
FOVLabel.Parent = OptimizationFrame

local FOVSliderFrame = Instance.new("Frame")
FOVSliderFrame.Name = "FOVSliderFrame"
FOVSliderFrame.Size = UDim2.new(0.9, 0, 0, 20)
FOVSliderFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
FOVSliderFrame.BorderSizePixel = 0
FOVSliderFrame.Parent = OptimizationFrame

local FOVSlider = Instance.new("Frame")
FOVSlider.Name = "FOVSlider"
FOVSlider.Size = UDim2.new((CurrentFOV - 30) / (120 - 30), 0, 1, 0)
FOVSlider.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
FOVSlider.BorderSizePixel = 0
FOVSlider.Parent = FOVSliderFrame

local FOVSliderHandle = Instance.new("Frame")
FOVSliderHandle.Name = "FOVSliderHandle"
FOVSliderHandle.Size = UDim2.new(0, 10, 1, 0)
FOVSliderHandle.Position = UDim2.new(1, -5, 0, 0)
FOVSliderHandle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
FOVSliderHandle.BorderSizePixel = 0
FOVSliderHandle.Parent = FOVSlider

local isDraggingFOV = false
FOVSliderFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDraggingFOV = true
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDraggingFOV = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if isDraggingFOV and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local mouseX = input.Position.X
        local frameX = FOVSliderFrame.AbsolutePosition.X
        local frameWidth = FOVSliderFrame.AbsoluteSize.X
        
        local relativeX = math.clamp((mouseX - frameX) / frameWidth, 0, 1)
        
        local minFOV = 30
        local maxFOV = 120
        CurrentFOV = minFOV + (maxFOV - minFOV) * relativeX
        Camera.FieldOfView = CurrentFOV
        FOVLabel.Text = "FOV: " .. math.floor(CurrentFOV)
        FOVSlider.Size = UDim2.new(relativeX, 0, 1, 0)
    end
end)

-- Create Category Buttons
local AimbotCategoryBtn = createCategoryButton("Aimbot", AimbotFrame)
local ESPCategoryBtn = createCategoryButton("ESP", ESPFrame)
local WeaponModsCategoryBtn = createCategoryButton("Armas", WeaponModsFrame)
local OptimizationCategoryBtn = createCategoryButton("Otimização", OptimizationFrame)

-- Default to Aimbot category visible
AimbotFrame.Visible = true
currentCategory = AimbotFrame

-- FPS Counter Display
local FPSLabel = Instance.new("TextLabel")
FPSLabel.Name = "FPSCounter"
FPSLabel.Size = UDim2.new(0, 100, 0, 30)
FPSLabel.Position = UDim2.new(0, 10, 0, 10)
FPSLabel.BackgroundTransparency = 1
FPSLabel.Text = "FPS: 0"
FPSLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
FPSLabel.Font = Enum.Font.GothamBold
FPSLabel.TextSize = 18
FPSLabel.TextXAlignment = Enum.TextXAlignment.Left
FPSLabel.Visible = false
FPSLabel.Parent = ScreenGui

local lastFrameTime = tick()
RunService.RenderStepped:Connect(function()
    local currentTime = tick()
    local deltaTime = currentTime - lastFrameTime
    lastFrameTime = currentTime
    
    if ShowFPS then
        local fps = math.floor(1 / deltaTime)
        FPSLabel.Text = "FPS: " .. fps
    end

    if AimbotEnabled then
        local target = getClosestPlayer()
        if target and target.Character and target.Character:FindFirstChild("Head") then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Character.Head.Position)
        end
    end

    updateESP()
end)

-- Lógica do Aimbot
local function getClosestPlayer()
    local closestPlayer = nil
    local shortestDistance = math.huge
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local pos, onScreen = Camera:WorldToViewportPoint(player.Character.Head.Position)
            if onScreen then
                local mouseLocation = UserInputService:GetMouseLocation()
                local distance = (Vector2.new(pos.X, pos.Y) - mouseLocation).Magnitude
                if distance < shortestDistance then
                    closestPlayer = player
                    shortestDistance = distance
                end
            end
        end
    end
    return closestPlayer
end

-- Lógica do ESP
local espObjects = {}

local function createESP(player)
    if player == LocalPlayer then return end
    
    local espFolder = Instance.new("Folder")
    espFolder.Name = player.Name .. "_ESP"
    espFolder.Parent = CoreGui
    
    -- Caixa
    local box = Drawing.new("Square")
    box.Visible = false
    box.Color = Color3.fromRGB(0, 255, 255)
    box.Thickness = 1
    box.Transparency = 1
    box.Filled = false
    
    -- Nome
    local nameText = Drawing.new("Text")
    nameText.Visible = false
    nameText.Color = Color3.fromRGB(255, 255, 255)
    nameText.Size = 16
    nameText.Center = true
    nameText.Outline = true
    
    -- Barra de Vida
    local healthBar = Drawing.new("Square")
    healthBar.Visible = false
    healthBar.Color = Color3.fromRGB(0, 255, 0)
    healthBar.Thickness = 1
    healthBar.Filled = true
    
    local healthBarBg = Drawing.new("Square")
    healthBarBg.Visible = false
    healthBarBg.Color = Color3.fromRGB(0, 0, 0)
    healthBarBg.Thickness = 1
    healthBarBg.Filled = true

    -- Distância
    local distanceText = Drawing.new("Text")
    distanceText.Visible = false
    distanceText.Color = Color3.fromRGB(255, 255, 255)
    distanceText.Size = 12
    distanceText.Center = true
    distanceText.Outline = true
    
    espObjects[player] = {
        Folder = espFolder,
        Box = box,
        Name = nameText,
        HealthBar = healthBar,
        HealthBarBg = healthBarBg,
        Distance = distanceText
    }
end

local function updateESP()
    for player, esp in pairs(espObjects) do
        if ESPEnabled and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local hrp = player.Character.HumanoidRootPart
            local humanoid = player.Character.Humanoid
            
            local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
            
            if onScreen then
                local size = Vector3.new(4, 6, 4)
                local top = Camera:WorldToViewportPoint((hrp.CFrame * CFrame.new(0, size.Y/2, 0)).Position)
                local bottom = Camera:WorldToViewportPoint((hrp.CFrame * CFrame.new(0, -size.Y/2, 0)).Position)
                
                local boxHeight = math.abs(top.Y - bottom.Y)
                local boxWidth = boxHeight * 0.6
                
                -- Atualizar Caixa
                esp.Box.Size = Vector2.new(boxWidth, boxHeight)
                esp.Box.Position = Vector2.new(pos.X - boxWidth/2, pos.Y - boxHeight/2)
                esp.Box.Visible = true
                
                -- Atualizar Nome
                esp.Name.Text = player.Name
                esp.Name.Position = Vector2.new(pos.X, pos.Y - boxHeight/2 - 20)
                esp.Name.Visible = true
                
                -- Atualizar Barra de Vida
                local healthPercent = humanoid.Health / humanoid.MaxHealth
                local barHeight = boxHeight * healthPercent
                
                esp.HealthBarBg.Size = Vector2.new(4, boxHeight)
                esp.HealthBarBg.Position = Vector2.new(pos.X - boxWidth/2 - 6, pos.Y - boxHeight/2)
                esp.HealthBarBg.Visible = true
                
                esp.HealthBar.Size = Vector2.new(2, barHeight)
                esp.HealthBar.Position = Vector2.new(pos.X - boxWidth/2 - 5, pos.Y + boxHeight/2 - barHeight)
                esp.HealthBar.Color = Color3.fromRGB(255 - (healthPercent * 255), healthPercent * 255, 0)
                esp.HealthBar.Visible = true

                -- Atualizar Distância
                local distance = math.floor((LocalPlayer.Character.HumanoidRootPart.Position - hrp.Position).Magnitude)
                esp.Distance.Text = tostring(distance) .. "m"
                esp.Distance.Position = Vector2.new(pos.X, pos.Y + boxHeight/2 + 10)
                esp.Distance.Visible = true
            else
                esp.Box.Visible = false
                esp.Name.Visible = false
                esp.HealthBar.Visible = false
                esp.HealthBarBg.Visible = false
                esp.Distance.Visible = false
            end
        else
            esp.Box.Visible = false
            esp.Name.Visible = false
            esp.HealthBar.Visible = false
            esp.HealthBarBg.Visible = false
            esp.Distance.Visible = false
        end
    end
end

Players.PlayerAdded:Connect(function(player)
    createESP(player)
end)

for _, player in pairs(Players:GetPlayers()) do
    createESP(player)
end

Players.PlayerRemoving:Connect(function(player)
    if espObjects[player] then
        espObjects[player].Box:Remove()
        espObjects[player].Name:Remove()
        espObjects[player].HealthBar:Remove()
        espObjects[player].HealthBarBg:Remove()
        espObjects[player].Distance:Remove()
        espObjects[player].Folder:Destroy()
        espObjects[player] = nil
    end
end)

-- Lógica de Modificadores de Armas (Exemplo - pode variar por jogo)
local function applyWeaponMods()
    local character = LocalPlayer.Character
    if not character then return end

    local tool = character:FindFirstChildOfClass("Tool")
    if not tool then return end

    local weapon = tool:FindFirstChildOfClass("Part") or tool:FindFirstChildOfClass("Model")
    if not weapon then return end

    -- No Recoil (Exemplo: pode precisar de mais engenharia reversa para jogos específicos)
    if NoRecoilEnabled then
        -- Tentar encontrar e modificar propriedades de recoil
        -- Isso é altamente dependente do jogo e pode não funcionar em todos.
        -- Exemplo genérico: weapon.Recoil = 0 ou modificar um script local de recoil
    end

    -- Infinite Ammo (Exemplo: pode precisar de mais engenharia reversa)
    if InfiniteAmmoEnabled then
        -- Tentar encontrar e modificar propriedades de munição
        -- Exemplo genérico: weapon.Ammo = math.huge ou modificar um script local de munição
    end

    -- Rapid Fire (Exemplo: pode precisar de mais engenharia reversa)
    if RapidFireEnabled then
        -- Tentar encontrar e modificar propriedades de tempo de disparo
        -- Exemplo genérico: weapon.FireRate = 0.01 ou modificar um script local de fire rate
    end

    -- No Spread (Exemplo: pode precisar de mais engenharia reversa)
    if NoSpreadEnabled then
        -- Tentar encontrar e modificar propriedades de spread
        -- Exemplo genérico: weapon.Spread = 0 ou modificar um script local de spread
    end
end

RunService.Heartbeat:Connect(function()
    applyWeaponMods()
end)

print("Painel de Hacks de FPS Avançado carregado com sucesso! Créditos: Pietro/Snow")
