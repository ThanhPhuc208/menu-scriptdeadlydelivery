-- [[ THANHPHUC DEADLY PRO - MOBILE OK FIXED ]]

local Library = {}
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ThanhPhucDeadlyPro"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Size = UDim2.new(0, 45, 0, 45)
ToggleButton.Position = UDim2.new(0, 10, 0, 150)
ToggleButton.BackgroundColor3 = Color3.fromRGB(30, 144, 255)
ToggleButton.Text = "P"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 24
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.Parent = ScreenGui

local UICorner_Btn = Instance.new("UICorner")
UICorner_Btn.CornerRadius = UDim.new(1, 0)
UICorner_Btn.Parent = ToggleButton

local draggingToggle, dragInputToggle, dragStartToggle, startPosToggle
ToggleButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingToggle = true
        dragStartToggle = input.Position
        startPosToggle = ToggleButton.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then draggingToggle = false end
        end)
    end
end)
ToggleButton.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInputToggle = input end
end)
RunService.RenderStepped:Connect(function()
    if draggingToggle and dragInputToggle then
        local delta = dragInputToggle.Position - dragStartToggle
        ToggleButton.Position = UDim2.new(startPosToggle.X.Scale, startPosToggle.X.Offset + delta.X, startPosToggle.Y.Scale, startPosToggle.Y.Offset + delta.Y)
    end
end)

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 350, 0, 250)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -125)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.Visible = true
MainFrame.Parent = ScreenGui

local UICorner_Main = Instance.new("UICorner")
UICorner_Main.CornerRadius = UDim.new(0, 10)
UICorner_Main.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Title.Text = "ThanhPhuc Deadly Pro - Fixed"
Title.TextColor3 = Color3.fromRGB(255, 215, 0)
Title.TextSize = 18
Title.Font = Enum.Font.SourceSansBold
Title.Parent = MainFrame

local dragging, dragInput, dragStart, startPos
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)
MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
RunService.RenderStepped:Connect(function()
    if dragging and dragInput then
        local delta = dragInput.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

ToggleButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

local Layout = Instance.new("UIListLayout")
Layout.Parent = MainFrame
Layout.Padding = UDim.new(0, 5)
Layout.SortOrder = Enum.SortOrder.LayoutOrder

local Spacer = Instance.new("Frame")
Spacer.Size = UDim2.new(1, 0, 0, 40)
Spacer.BackgroundTransparency = 1
Spacer.LayoutOrder = 0
Spacer.Parent = MainFrame

local Flags = { GodMode = false, AutoItems = false, AntiMonsters = false }

local function CreateToggle(text, order, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, -20, 0, 40)
    Btn.Position = UDim2.new(0, 10, 0, 0)
    Btn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    Btn.Text = text .. ": OFF"
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.SourceSans
    Btn.TextSize = 16
    Btn.LayoutOrder = order
    Btn.Parent = MainFrame
    
    local state = false
    Btn.MouseButton1Click:Connect(function()
        state = not state
        if state then
            Btn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
            Btn.Text = text .. ": ON"
        else
            Btn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
            Btn.Text = text .. ": OFF"
        end
        callback(state)
    end)
end

CreateToggle("God Mode (Bất Tử)", 1, function(val)
    Flags.GodMode = val
    if val then
        task.spawn(function()
            while Flags.GodMode do
                local char = LocalPlayer.Character
                if char then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.MaxHealth = math.huge
                        hum.Health = math.huge
                    end
                    for _, v in pairs(char:GetChildren()) do
                        if v:IsA("Script") or v:IsA("LocalScript") and (v.Name:lower():find("kill") or v.Name:lower():find("damage")) then
                            v:Destroy()
                        end
                    end
                end
                task.wait(0.1)
            end
        end)
    end
end)

CreateToggle("Auto Bring & Pick Items", 2, function(val)
    Flags.AutoItems = val
    if val then
        task.spawn(function()
            while Flags.AutoItems do
                local char = LocalPlayer.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                
                local DeliveryZone = Workspace:FindFirstChild("Elevator") or Workspace:FindFirstChild("DeliveryZone") or Workspace:FindFirstChild("Goal")
                if not DeliveryZone then
                    for _, obj in pairs(Workspace:GetDescendants()) do
                        if obj:IsA("TouchTransmitter") and (obj.Parent.Name:lower():find("elevator") or obj.Parent.Name:lower():find("drop") or obj.Parent.Name:lower():find("delivery")) then
                            DeliveryZone = obj.Parent
                            break
                        end
                    end
                end

                if root then
                    for _, item in pairs(Workspace:GetDescendants()) do
                        if item:IsA("TouchTransmitter") and item.Parent and not item.Parent:IsDescendantOf(char) then
                            local itemPart = item.Parent
                            if not itemPart.Name:lower():find("monster") and not itemPart.Name:lower():find("kill") then
                                
                                firetouchinterest(root, itemPart, 0)
                                task.wait(0.05)
                                firetouchinterest(root, itemPart, 1)
                                
                                if DeliveryZone and DeliveryZone:IsA("BasePart") then
                                    firetouchinterest(DeliveryZone, itemPart, 0)
                                    task.wait(0.05)
                                    firetouchinterest(DeliveryZone, itemPart, 1)
                                end
                            end
                        end
                    end
                end
                task.wait(0.5)
            end
        end)
    end
end)

CreateToggle("Auto Delete Monsters", 3, function(val)
    Flags.AntiMonsters = val
    if val then
        task.spawn(function()
            while Flags.AntiMonsters do
                for _, obj in pairs(Workspace:GetChildren()) do
                    if obj:IsA("Model") and (obj.Name:lower():find("monster") or obj.Name:lower():find("bot") or obj.Name:lower():find("killer") or obj:FindFirstChild("Humanoid") and obj.Name ~= LocalPlayer.Name) then
                        obj:Destroy()
                    end
                end
                task.wait(0.3)
            end
        end)
    end
end)

