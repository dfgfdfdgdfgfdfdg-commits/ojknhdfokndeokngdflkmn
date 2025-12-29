local player = game.Players.LocalPlayer
if player.Name ~= "gibthexx" then return end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BotPanel"
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 350, 0, 500)
frame.Position = UDim2.new(0.5, -175, 0.5, -210)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
frame.BorderSizePixel = 0
frame.Parent = ScreenGui

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 40)
topBar.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
topBar.BorderSizePixel = 0
topBar.Parent = frame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 1, 0)
titleLabel.Text = "gibs bot panel"
titleLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
titleLabel.TextSize = 18
titleLabel.Font = Enum.Font.GothamBold
titleLabel.BackgroundTransparency = 1
titleLabel.Parent = topBar

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -35, 0.5, -15)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(220, 220, 220)
closeButton.TextSize = 14
closeButton.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
closeButton.BorderSizePixel = 0
closeButton.Parent = topBar

closeButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local dragging, dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

topBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, -20, 1, -60)
contentFrame.Position = UDim2.new(0, 10, 0, 50)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = frame

local settingsSection = Instance.new("Frame")
settingsSection.Size = UDim2.new(1, 0, 0, 160)
settingsSection.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
settingsSection.BorderSizePixel = 0
settingsSection.Parent = contentFrame

local sectionTitle = Instance.new("TextLabel")
sectionTitle.Size = UDim2.new(1, 0, 0, 30)
sectionTitle.Text = "  bot settings"
sectionTitle.TextColor3 = Color3.fromRGB(180, 180, 180)
sectionTitle.TextSize = 14
sectionTitle.Font = Enum.Font.Gotham
sectionTitle.BackgroundTransparency = 1
sectionTitle.TextXAlignment = Enum.TextXAlignment.Left
sectionTitle.Parent = settingsSection

local numberLabel = Instance.new("TextLabel")
numberLabel.Size = UDim2.new(1, -20, 0, 20)
numberLabel.Position = UDim2.new(0, 10, 0, 30)
numberLabel.Text = "number of bots:"
numberLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
numberLabel.TextSize = 12
numberLabel.Font = Enum.Font.Gotham
numberLabel.BackgroundTransparency = 1
numberLabel.TextXAlignment = Enum.TextXAlignment.Left
numberLabel.Parent = settingsSection

local numberInput = Instance.new("TextBox")
numberInput.Size = UDim2.new(1, -20, 0, 35)
numberInput.Position = UDim2.new(0, 10, 0, 50)
numberInput.PlaceholderText = "enter number..."
numberInput.Text = ""
numberInput.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
numberInput.TextColor3 = Color3.fromRGB(220, 220, 220)
numberInput.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
numberInput.TextSize = 14
numberInput.Font = Enum.Font.Gotham
numberInput.BorderSizePixel = 0
numberInput.Parent = settingsSection

local chatLabel = Instance.new("TextLabel")
chatLabel.Size = UDim2.new(1, -20, 0, 20)
chatLabel.Position = UDim2.new(0, 10, 0, 90)
chatLabel.Text = "chat message:"
chatLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
chatLabel.TextSize = 12
chatLabel.Font = Enum.Font.Gotham
chatLabel.BackgroundTransparency = 1
chatLabel.TextXAlignment = Enum.TextXAlignment.Left
chatLabel.Parent = settingsSection

local chatInput = Instance.new("TextBox")
chatInput.Size = UDim2.new(1, -20, 0, 35)
chatInput.Position = UDim2.new(0, 10, 0, 110)
chatInput.PlaceholderText = "enter chat message..."
chatInput.Text = ""
chatInput.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
chatInput.TextColor3 = Color3.fromRGB(220, 220, 220)
chatInput.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
chatInput.TextSize = 14
chatInput.Font = Enum.Font.Gotham
chatInput.BorderSizePixel = 0
chatInput.Parent = settingsSection

local controlsSection = Instance.new("Frame")
controlsSection.Size = UDim2.new(1, 0, 0, 250)
controlsSection.Position = UDim2.new(0, 0, 0, 170)
controlsSection.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
controlsSection.BorderSizePixel = 0
controlsSection.Parent = contentFrame

local controlsTitle = Instance.new("TextLabel")
controlsTitle.Size = UDim2.new(1, 0, 0, 30)
controlsTitle.Text = "  bot controls"
controlsTitle.TextColor3 = Color3.fromRGB(180, 180, 180)
controlsTitle.TextSize = 14
controlsTitle.Font = Enum.Font.Gotham
controlsTitle.BackgroundTransparency = 1
controlsTitle.TextXAlignment = Enum.TextXAlignment.Left
controlsTitle.Parent = controlsSection

local buttonContainer = Instance.new("Frame")
buttonContainer.Size = UDim2.new(1, -20, 1, -40)
buttonContainer.Position = UDim2.new(0, 10, 0, 30)
buttonContainer.BackgroundTransparency = 1
buttonContainer.Parent = controlsSection

local function createButton(text, yPosition)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 45)
    button.Position = UDim2.new(0, 0, 0, yPosition)
    button.Text = text
    button.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    button.TextColor3 = Color3.fromRGB(220, 220, 220)
    button.TextSize = 14
    button.Font = Enum.Font.Gotham
    button.BorderSizePixel = 0
    button.AutoButtonColor = false
    button.MouseEnter:Connect(function()
        if not button:GetAttribute("Active") then
            button.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
        end
    end)
    button.MouseLeave:Connect(function()
        if not button:GetAttribute("Active") then
            button.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
        end
    end)
    return button
end

local followButton = createButton("follow", 0)
followButton.Parent = buttonContainer

local circleButton = createButton("circle", 50)
circleButton.Parent = buttonContainer

local typeChatButton = createButton("send chat", 100)
typeChatButton.Parent = buttonContainer

local stopButton = createButton("panic", 160)
stopButton.BackgroundColor3 = Color3.fromRGB(70, 50, 55)
stopButton.Parent = buttonContainer

local isFollowing = false
local isCircling = false
local isTypingChat = false

local function updateButtonAppearance(button, isActive)
    button:SetAttribute("Active", isActive)
    if isActive then
        button.BackgroundColor3 = Color3.fromRGB(40, 100, 60)
    else
        button.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    end
end

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 6)
corner.Parent = frame

local topBarCorner = Instance.new("UICorner")
topBarCorner.CornerRadius = UDim.new(0, 6)
topBarCorner.Parent = topBar

local sectionCorner = Instance.new("UICorner")
sectionCorner.CornerRadius = UDim.new(0, 4)
sectionCorner.Parent = settingsSection

local controlsCorner = Instance.new("UICorner")
controlsCorner.CornerRadius = UDim.new(0, 4)
controlsCorner.Parent = controlsSection

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 4)
inputCorner.Parent = numberInput

local chatCorner = Instance.new("UICorner")
chatCorner.CornerRadius = UDim.new(0, 4)
chatCorner.Parent = chatInput

local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0, 4)
buttonCorner.Parent = followButton
buttonCorner:Clone().Parent = circleButton
buttonCorner:Clone().Parent = typeChatButton
buttonCorner:Clone().Parent = stopButton

local shadow = Instance.new("ImageLabel")
shadow.Name = "Shadow"
shadow.Image = "rbxassetid://1316045217"
shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
shadow.ImageTransparency = 0.5
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(10, 10, 118, 118)
shadow.Size = UDim2.new(1, 20, 1, 20)
shadow.Position = UDim2.new(0, -10, 0, -10)
shadow.BackgroundTransparency = 1
shadow.ZIndex = -1
shadow.Parent = frame

numberInput.FocusLost:Connect(function()
    local numInstances = tonumber(numberInput.Text)
    if numInstances then
        print("Number of bots set to: " .. numInstances)
        numberInput.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    else
        print("Please enter a valid number.")
        numberInput.BackgroundColor3 = Color3.fromRGB(70, 50, 55)
    end
end)

chatInput.FocusLost:Connect(function()
    local chatContent = chatInput.Text
    if chatContent ~= "" then
        print("Chat message set to: " .. chatContent)
        chatInput.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    else
        chatInput.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    end
end)

followButton.MouseButton1Click:Connect(function()
    isFollowing = not isFollowing
    updateButtonAppearance(followButton, isFollowing)
    print(isFollowing and "Now following leader" or "Stopped following leader")
end)

circleButton.MouseButton1Click:Connect(function()
    isCircling = not isCircling
    updateButtonAppearance(circleButton, isCircling)
    print(isCircling and "Now circling leader" or "Stopped circling leader")
end)

typeChatButton.MouseButton1Click:Connect(function()
    isTypingChat = not isTypingChat
    updateButtonAppearance(typeChatButton, isTypingChat)
    print(isTypingChat and "Ready to type chat" or "Stopped typing chat")
end)

stopButton.MouseButton1Click:Connect(function()
    isFollowing = false
    isCircling = false
    isTypingChat = false
    updateButtonAppearance(followButton, false)
    updateButtonAppearance(circleButton, false)
    updateButtonAppearance(typeChatButton, false)
    print("All actions stopped")
end)

_G.BotPanelUI = {
    followButton = followButton,
    circleButton = circleButton,
    typeChatButton = typeChatButton,
    stopButton = stopButton,
    numberInput = numberInput,
    chatInput = chatInput,
    isFollowing = isFollowing,
    isCircling = isCircling,
    isTypingChat = isTypingChat,
    updateButtonAppearance = updateButtonAppearance
}

print("Bot Panel UI Loaded")
return _G.BotPanelUI
