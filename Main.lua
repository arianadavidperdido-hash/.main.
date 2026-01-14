-- [[ DRAGON FLY V1 - SISTEMA DE VOO PROFISSIONAL ]] --
local Player = game:GetService("Players").LocalPlayer
local Mouse = Player:GetMouse()
local RunService = game:GetService("RunService")

local flying = false
local speed = 100 -- Velocidade padrão
local c; local h; local bv; local bg;

-- Limpeza de UI anterior
if Player.PlayerGui:FindFirstChild("DragonFly") then Player.PlayerGui.DragonFly:Destroy() end

local ScreenGui = Instance.new("ScreenGui", Player.PlayerGui)
ScreenGui.Name = "DragonFly"

-- Botão de Minimizar (Usando sua Imagem ID)
local OpenBtn = Instance.new("ImageButton", ScreenGui)
OpenBtn.Name = "Minimizar"
OpenBtn.Size = UDim2.new(0, 60, 0, 60)
OpenBtn.Position = UDim2.new(0, 15, 0.4, 0)
OpenBtn.Image = "rbxassetid://86404437712811" -- SUA IMAGEM
OpenBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 127)
OpenBtn.BackgroundTransparency = 0.2
Instance.new("UICorner", OpenBtn)

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 300, 0, 250)
Main.Position = UDim2.new(0.5, -150, 0.5, -125)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Main.Visible = false
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main)

-- Abrir/Fechar
OpenBtn.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- Título
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "DRAGON FLY SYSTEM"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.BackgroundColor3 = Color3.fromRGB(0, 255, 127)
Title.Font = Enum.Font.GothamBold
Instance.new("UICorner", Title)

-- Botão Ativar Voo
local FlyToggle = Instance.new("TextButton", Main)
FlyToggle.Size = UDim2.new(0, 260, 0, 50)
FlyToggle.Position = UDim2.new(0.07, 0, 0.25, 0)
FlyToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
FlyToggle.Text = "VOO: OFF"
FlyToggle.TextColor3 = Color3.new(1, 1, 1)
FlyToggle.Font = Enum.Font.GothamBold
Instance.new("UICorner", FlyToggle)

-- Input de Velocidade
local SpeedInput = Instance.new("TextBox", Main)
SpeedInput.Size = UDim2.new(0, 260, 0, 40)
SpeedInput.Position = UDim2.new(0.07, 0, 0.55, 0)
SpeedInput.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
SpeedInput.PlaceholderText = "Velocidade (Máx 1000)"
SpeedInput.Text = "100"
SpeedInput.TextColor3 = Color3.new(0, 1, 0)
SpeedInput.Font = Enum.Font.GothamBold
Instance.new("UICorner", SpeedInput)

-- Lógica do Voo (Mobile/Delta Friendly)
FlyToggle.MouseButton1Click:Connect(function()
    flying = not flying
    FlyToggle.Text = flying and "VOO: ON" or "VOO: OFF"
    FlyToggle.BackgroundColor3 = flying and Color3.fromRGB(0, 255, 127) or Color3.fromRGB(40, 40, 40)
    
    speed = tonumber(SpeedInput.Text) or 100
    if speed > 1000 then speed = 1000 end

    if flying then
        local char = Player.Character
        local root = char:WaitForChild("HumanoidRootPart")
        
        bg = Instance.new("BodyGyro", root)
        bg.P = 9e4
        bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
        bg.cframe = root.CFrame
        
        bv = Instance.new("BodyVelocity", root)
        bv.velocity = Vector3.new(0,0.1,0)
        bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
        
        task.spawn(function()
            while flying do
                RunService.RenderStepped:Wait()
                bv.velocity = Mouse.Hit.lookVector * speed
                bg.cframe = CFrame.new(root.Position, Mouse.Hit.p)
            end
        end)
    else
        if bv then bv:Destroy() end
        if bg then bg:Destroy() end
    end
end)

local Label = Instance.new("TextLabel", Main)
Label.Size = UDim2.new(1, 0, 0, 30)
Label.Position = UDim2.new(0, 0, 0.8, 0)
Label.Text = "Direção baseada na Câmera"
Label.TextColor3 = Color3.new(0.6, 0.6, 0.6)
Label.BackgroundTransparency = 1
Label.Font = Enum.Font.Gotham

