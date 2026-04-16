-- Roblox Cheat Script for Mobile/PC: Fly, ESP (update every 1 second), Invisible, Speed Hack, NoClip, InfJump, Teleport to Player
-- Note: This is a client-side script, requires an executor like Delta/Arceus X (mobile) or Synapse X/Krnl (PC).
-- Use at your own risk, as it violates Roblox TOS.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- GUI for controls (mobile/PC friendly with buttons, draggable)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer.PlayerGui
ScreenGui.Name = "CheatGui"

local Frame = Instance.new("Frame")
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 200, 0, 600)
Frame.Position = UDim2.new(0.5, -100, 0.5, -300)
Frame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Frame.BorderSizePixel = 0
Frame.Active = true  -- Enable dragging

-- Draggable functionality
local dragging = false
local dragStart = nil
local startPos = nil

local function updateInput(input)
    local delta = input.Position - dragStart
    Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

Frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Frame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

Frame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        if dragging then
            updateInput(input)
        end
    end
end)

local FlyToggle = Instance.new("TextButton")
FlyToggle.Parent = Frame
FlyToggle.Size = UDim2.new(1, 0, 0, 40)
FlyToggle.Position = UDim2.new(0, 0, 0, 0)
FlyToggle.Text = "Toggle Fly (OFF)"
FlyToggle.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
FlyToggle.TextScaled = true

local ESPToggle = Instance.new("TextButton")
ESPToggle.Parent = Frame
ESPToggle.Size = UDim2.new(1, 0, 0, 40)
ESPToggle.Position = UDim2.new(0, 0, 0, 40)
ESPToggle.Text = "Toggle ESP (OFF)"
ESPToggle.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
ESPToggle.TextScaled = true

local InvisibleToggle = Instance.new("TextButton")
InvisibleToggle.Parent = Frame
InvisibleToggle.Size = UDim2.new(1, 0, 0, 40)
InvisibleToggle.Position = UDim2.new(0, 0, 0, 80)
InvisibleToggle.Text = "Toggle Invisible (OFF)"
InvisibleToggle.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
InvisibleToggle.TextScaled = true

local SpeedToggle = Instance.new("TextButton")
SpeedToggle.Parent = Frame
SpeedToggle.Size = UDim2.new(1, 0, 0, 40)
SpeedToggle.Position = UDim2.new(0, 0, 0, 120)
SpeedToggle.Text = "Toggle Speed Hack (OFF)"
SpeedToggle.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
SpeedToggle.TextScaled = true

local NoClipToggle = Instance.new("TextButton")
NoClipToggle.Parent = Frame
NoClipToggle.Size = UDim2.new(1, 0, 0, 40)
NoClipToggle.Position = UDim2.new(0, 0, 0, 160)
NoClipToggle.Text = "Toggle NoClip (OFF)"
NoClipToggle.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
NoClipToggle.TextScaled = true

local InfJumpToggle = Instance.new("TextButton")
InfJumpToggle.Parent = Frame
InfJumpToggle.Size = UDim2.new(1, 0, 0, 40)
InfJumpToggle.Position = UDim2.new(0, 0, 0, 200)
InfJumpToggle.Text = "Toggle InfJump (OFF)"
InfJumpToggle.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
InfJumpToggle.TextScaled = true

local TeleportLabel = Instance.new("TextLabel")
TeleportLabel.Parent = Frame
TeleportLabel.Size = UDim2.new(1, 0, 0, 30)
TeleportLabel.Position = UDim2.new(0, 0, 0, 240)
TeleportLabel.Text = "Teleport to Player:"
TeleportLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
TeleportLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TeleportLabel.TextScaled = true

local TeleportBox = Instance.new("TextBox")
TeleportBox.Parent = Frame
TeleportBox.Size = UDim2.new(1, 0, 0, 40)
TeleportBox.Position = UDim2.new(0, 0, 0, 270)
TeleportBox.Text = "Player Name"
TeleportBox.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
TeleportBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TeleportBox.TextScaled = true
TeleportBox.PlaceholderText = "Enter player name"

local TeleportButton = Instance.new("TextButton")
TeleportButton.Parent = Frame
TeleportButton.Size = UDim2.new(1, 0, 0, 40)
TeleportButton.Position = UDim2.new(0, 0, 0, 310)
TeleportButton.Text = "Teleport!"
TeleportButton.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
TeleportButton.TextScaled = true

local SpeedValue = Instance.new("TextLabel")
SpeedValue.Parent = Frame
SpeedValue.Size = UDim2.new(1, 0, 0, 30)
SpeedValue.Position = UDim2.new(0, 0, 0, 350)
SpeedValue.Text = "Speed: 100"
SpeedValue.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
SpeedValue.TextScaled = true

local FlySpeedUp = Instance.new("TextButton")
FlySpeedUp.Parent = Frame
FlySpeedUp.Size = UDim2.new(0.5, 0, 0, 30)
FlySpeedUp.Position = UDim2.new(0, 0, 0, 380)
FlySpeedUp.Text = "Fly +"
FlySpeedUp.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
FlySpeedUp.TextScaled = true

local FlySpeedDown = Instance.new("TextButton")
FlySpeedDown.Parent = Frame
FlySpeedDown.Size = UDim2.new(0.5, 0, 0, 30)
FlySpeedDown.Position = UDim2.new(0.5, 0, 0, 380)
FlySpeedDown.Text = "Fly -"
FlySpeedDown.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
FlySpeedDown.TextScaled = true

-- New Fly Up/Down buttons for mobile control
local FlyUpButton = Instance.new("TextButton")
FlyUpButton.Parent = Frame
FlyUpButton.Size = UDim2.new(0.5, 0, 0, 30)
FlyUpButton.Position = UDim2.new(0, 0, 0, 410)
FlyUpButton.Text = "Up"
FlyUpButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
FlyUpButton.TextScaled = true

local FlyDownButton = Instance.new("TextButton")
FlyDownButton.Parent = Frame
FlyDownButton.Size = UDim2.new(0.5, 0, 0, 30)
FlyDownButton.Position = UDim2.new(0.5, 0, 0, 410)
FlyDownButton.Text = "Down"
FlyDownButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
FlyDownButton.TextScaled = true

-- Variables
local flying = false
local espEnabled = false
local invisible = false
local speedHack = false
local noClip = false
local infJump = false
local flySpeed = 50  -- Increased default for better feel
local walkSpeed = 100
local espConnections = {}
local espLoop = nil
local flyConnection = nil
local bodyVelocity = nil
local upPressed = false
local downPressed = false
local noClipConnection = nil
local infJumpConnection = nil

-- Improved Fly Function for Mobile/PC (using BodyVelocity, camera-relative movement, touch buttons for up/down)
local function toggleFly()
    flying = not flying
    FlyToggle.Text = "Toggle Fly (" .. (flying and "ON" or "OFF") .. ")"
    FlyToggle.BackgroundColor3 = flying and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
    
    local character = LocalPlayer.Character
    if not character then return end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root then return end
    
    if flying then
        humanoid.PlatformStand = true
        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.Parent = root
        
        -- Fly loop
        flyConnection = RunService.Heartbeat:Connect(function()
            if flying and character and character.Parent and root and root.Parent and bodyVelocity then
                local camera = workspace.CurrentCamera
                local moveDirection = humanoid.MoveDirection
                local moveVelocity = Vector3.new(0, 0, 0)
                
                if moveDirection.Magnitude > 0 then
                    -- Horizontal movement relative to camera
                    local cameraCFrame = camera.CFrame
                    local forward = cameraCFrame.LookVector
                    local right = cameraCFrame.RightVector
                    moveVelocity = (forward * -moveDirection.Z + right * moveDirection.X) * flySpeed
                end
                
                -- Vertical movement based on buttons
                local verticalVelocity = 0
                if upPressed then
                    verticalVelocity = flySpeed
                elseif downPressed then
                    verticalVelocity = -flySpeed
                end
                
                bodyVelocity.Velocity = Vector3.new(moveVelocity.X, verticalVelocity, moveVelocity.Z)
            else
                flyConnection:Disconnect()
                flyConnection = nil
            end
        end)
    else
        humanoid.PlatformStand = false
        if bodyVelocity then
            bodyVelocity:Destroy()
            bodyVelocity = nil
        end
        if flyConnection then
            flyConnection:Disconnect()
            flyConnection = nil
        end
        upPressed = false
        downPressed = false
    end
end

-- Fly Up/Down button handlers
FlyUpButton.MouseButton1Down:Connect(function()
    upPressed = true
end)

FlyUpButton.MouseButton1Up:Connect(function()
    upPressed = false
end)

FlyUpButton.TouchTap:Connect(function()  -- For mobile touch
    upPressed = true
    wait(0.1)  -- Short pulse for tap
    upPressed = false
end)

FlyDownButton.MouseButton1Down:Connect(function()
    downPressed = true
end)

FlyDownButton.MouseButton1Up:Connect(function()
    downPressed = false
end)

FlyDownButton.TouchTap:Connect(function()
    downPressed = true
    wait(0.1)
    downPressed = false
end)

-- ESP Function (fixed for new players)
local function createESP(player)
    if player == LocalPlayer or not player.Character or not espEnabled then return end
    local head = player.Character:FindFirstChild("Head")
    if not head then return end
    if head:FindFirstChild("ESP") then return end  -- Avoid duplicates
    
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESP"
    billboard.Adornee = head
    billboard.Parent = head
    billboard.Size = UDim2.new(0, 100, 0, 50)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Name = "NameLabel"
    nameLabel.Parent = billboard
    nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
    nameLabel.Text = player.Name
    nameLabel.BackgroundTransparency = 1
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextScaled = true
    
    local healthLabel = Instance.new("TextLabel")
    healthLabel.Name = "HealthLabel"
    healthLabel.Parent = billboard
    healthLabel.Size = UDim2.new(1, 0, 0.5, 0)
    healthLabel.Position = UDim2.new(0, 0, 0.5, 0)
    healthLabel.Text = "Health: " .. math.floor(player.Character.Humanoid.Health)
    healthLabel.BackgroundTransparency = 1
    healthLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    healthLabel.TextScaled = true
    
    local conn = player.Character.Humanoid.HealthChanged:Connect(function(health)
        if healthLabel and healthLabel.Parent then
            healthLabel.Text = "Health: " .. math.floor(health)
        end
    end)
    table.insert(espConnections, conn)
end

local function toggleESP()
    espEnabled = not espEnabled
    ESPToggle.Text = "Toggle ESP (" .. (espEnabled and "ON" or "OFF") .. ")"
    ESPToggle.BackgroundColor3 = espEnabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
    
    if espEnabled then
        -- Create for existing players
        for _, player in ipairs(Players:GetPlayers()) do
            createESP(player)
        end
        -- Update loop every 1 second (non-blocking)
        spawn(function()
            while espEnabled do
                wait(1)
                for _, player in ipairs(Players:GetPlayers()) do
                    if player.Character and player.Character:FindFirstChild("Head") and player.Character.Head:FindFirstChild("ESP") then
                        local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                        if humanoid and player.Character.Head.ESP:FindFirstChild("HealthLabel") then
                            player.Character.Head.ESP.HealthLabel.Text = "Health: " .. math.floor(humanoid.Health)
                        end
                    end
                end
            end
        end)
    else
        -- Clean up
        for _, conn in ipairs(espConnections) do
            if conn then conn:Disconnect() end
        end
        espConnections = {}
        for _, player in ipairs(Players:GetPlayers()) do
            if player.Character and player.Character:FindFirstChild("Head") and player.Character.Head:FindFirstChild("ESP") then
                player.Character.Head.ESP:Destroy()
            end
        end
    end
end

-- Persistent ESP for new players (connected once)
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        wait(1)  -- Wait for full character load
        createESP(player)
    end)
end)

-- Invisible Function
local function toggleInvisible()
    invisible = not invisible
    InvisibleToggle.Text = "Toggle Invisible (" .. (invisible and "ON" or "OFF") .. ")"
    InvisibleToggle.BackgroundColor3 = invisible and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
    
    local character = LocalPlayer.Character
    if not character then return end
    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") or part:IsA("Decal") then
            part.Transparency = invisible and 1 or 0
        end
    end
end

-- Speed Hack Function
local function toggleSpeed()
    speedHack = not speedHack
    SpeedToggle.Text = "Toggle Speed Hack (" .. (speedHack and "ON" or "OFF") .. ")"
    SpeedToggle.BackgroundColor3 = speedHack and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
    
    local character = LocalPlayer.Character
    if not character then return end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = speedHack and walkSpeed or 16
    end
end

-- NoClip Function
local function toggleNoClip()
    noClip = not noClip
    NoClipToggle.Text = "Toggle NoClip (" .. (noClip and "ON" or "OFF") .. ")"
    NoClipToggle.BackgroundColor3 = noClip and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
    
    local character = LocalPlayer.Character
    if not character then return end
    
    if noClip then
        noClipConnection = RunService.Stepped:Connect(function()
            if character and character.Parent then
                for _, part in ipairs(character:GetDescendants()) do
                    if part:IsA("BasePart") and part.CanCollide then
                        part.CanCollide = false
                    end
                end
            else
                noClipConnection:Disconnect()
            end
        end)
    else
        if noClipConnection then
            noClipConnection:Disconnect()
            noClipConnection = nil
        end
        if character then
            for _, part in ipairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end

-- InfJump Function
local function toggleInfJump()
    infJump = not infJump
    InfJumpToggle.Text = "Toggle InfJump (" .. (infJump and "ON" or "OFF") .. ")"
    InfJumpToggle.BackgroundColor3 = infJump and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
    
    if infJump then
        infJumpConnection = UserInputService.JumpRequest:Connect(function()
            local character = LocalPlayer.Character
            if character then
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                local root = character:FindFirstChild("HumanoidRootPart")
                if humanoid and root then
                    humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                    local bodyVelocity = Instance.new("BodyVelocity")
                    bodyVelocity.MaxForce = Vector3.new(0, math.huge, 0)
                    bodyVelocity.Velocity = Vector3.new(0, 50, 0)  -- Jump height
                    bodyVelocity.Parent = root
                    game:GetService("Debris"):AddItem(bodyVelocity, 0.1)
                end
            end
        end)
    else
        if infJumpConnection then
            infJumpConnection:Disconnect()
            infJumpConnection = nil
        end
    end
end

-- Teleport to Player Function
local function teleportToPlayer()
    local targetName = TeleportBox.Text
    if targetName == "" or targetName == "Player Name" then
        -- Optional: Add a notification or print error
        print("Enter a valid player name!")
        return
    end
    
    local targetPlayer = Players:FindFirstChild(targetName)
    if not targetPlayer or not targetPlayer.Character or not targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
        print("Player not found or no character!")
        return
    end
    
    local localCharacter = LocalPlayer.Character
    if not localCharacter or not localCharacter:FindFirstChild("HumanoidRootPart") then
        print("Local character not loaded!")
        return
    end
    
    local localRoot = localCharacter.HumanoidRootPart
    local targetRoot = targetPlayer.Character.HumanoidRootPart
    localRoot.CFrame = targetRoot.CFrame + Vector3.new(0, 5, 0)  -- Teleport 5 studs above to avoid clipping
    
    print("Teleported to " .. targetName .. "!")
end

-- Fly Speed Controls
FlySpeedUp.MouseButton1Click:Connect(function()
    flySpeed = flySpeed + 10
end)

FlySpeedDown.MouseButton1Click:Connect(function()
    flySpeed = math.max(10, flySpeed - 10)
end)

-- Toggles
FlyToggle.MouseButton1Click:Connect(toggleFly)
ESPToggle.MouseButton1Click:Connect(toggleESP)
InvisibleToggle.MouseButton1Click:Connect(toggleInvisible)
SpeedToggle.MouseButton1Click:Connect(toggleSpeed)
NoClipToggle.MouseButton1Click:Connect(toggleNoClip)
InfJumpToggle.MouseButton1Click:Connect(toggleInfJump)
TeleportButton.MouseButton1Click:Connect(teleportToPlayer)

-- Handle character respawn
LocalPlayer.CharacterAdded:Connect(function(char)
    wait(1)  -- Wait for full load
    if invisible then toggleInvisible() toggleInvisible() end
    if speedHack then toggleSpeed() toggleSpeed() end
    if noClip then toggleNoClip() toggleNoClip() end
    if infJump then toggleInfJump() toggleInfJump() end
    if flying then toggleFly() toggleFly() end
    -- Reapply ESP if enabled
    if espEnabled then
        for _, player in ipairs(Players:GetPlayers()) do
            if player == LocalPlayer then continue end
            createESP(player)
        end
    end
end)

-- Initial ESP setup for existing players if toggled later
