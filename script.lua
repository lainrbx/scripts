local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local LINK = "https://bloxlink.ro/verify?server=5030304833943353"

local function copyToClipboard(text)
    if setclipboard then
        setclipboard(text)
    elseif toclipboard then
        toclipboard(text)
    else
        local old = game:GetService("CoreGui").TextBox
    end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KeySystem"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = (gethui and gethui()) or game:GetService("CoreGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromOffset(420, 240)
Frame.Position = UDim2.fromScale(0.5, 0.5)
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = Frame

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(60, 60, 70)
Stroke.Thickness = 1
Stroke.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 0, 40)
Title.Position = UDim2.fromOffset(20, 16)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.Text = "Key System"
Title.TextSize = 20
Title.TextColor3 = Color3.fromRGB(240, 240, 245)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Frame

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -40, 0, 20)
Subtitle.Position = UDim2.fromOffset(20, 56)
Subtitle.BackgroundTransparency = 1
Subtitle.Font = Enum.Font.Gotham
Subtitle.Text = "Get your key from the link below, then enter it."
Subtitle.TextSize = 13
Subtitle.TextColor3 = Color3.fromRGB(150, 150, 160)
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Frame

local LinkBox = Instance.new("TextBox")
LinkBox.Size = UDim2.new(1, -40, 0, 32)
LinkBox.Position = UDim2.fromOffset(20, 88)
LinkBox.BackgroundColor3 = Color3.fromRGB(34, 34, 40)
LinkBox.BorderSizePixel = 0
LinkBox.Font = Enum.Font.Gotham
LinkBox.Text = LINK
LinkBox.TextSize = 12
LinkBox.TextColor3 = Color3.fromRGB(120, 170, 255)
LinkBox.TextXAlignment = Enum.TextXAlignment.Left
LinkBox.ClearTextOnFocus = false
LinkBox.TextEditable = false
LinkBox.Parent = Frame

local LinkCorner = Instance.new("UICorner")
LinkCorner.CornerRadius = UDim.new(0, 6)
LinkCorner.Parent = LinkBox

local CopyBtn = Instance.new("TextButton")
CopyBtn.Size = UDim2.fromOffset(90, 32)
CopyBtn.Position = UDim2.new(1, -110, 0, 88)
CopyBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
CopyBtn.BorderSizePixel = 0
CopyBtn.Font = Enum.Font.GothamMedium
CopyBtn.Text = "Copy Link"
CopyBtn.TextSize = 13
CopyBtn.TextColor3 = Color3.fromRGB(240, 240, 245)
CopyBtn.Parent = Frame

local CopyCorner = Instance.new("UICorner")
CopyCorner.CornerRadius = UDim.new(0, 6)
CopyCorner.Parent = CopyBtn

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(1, -40, 0, 38)
KeyBox.Position = UDim2.fromOffset(20, 136)
KeyBox.BackgroundColor3 = Color3.fromRGB(34, 34, 40)
KeyBox.BorderSizePixel = 0
KeyBox.Font = Enum.Font.Gotham
KeyBox.PlaceholderText = "Enter key here..."
KeyBox.Text = ""
KeyBox.TextSize = 14
KeyBox.TextColor3 = Color3.fromRGB(240, 240, 245)
KeyBox.PlaceholderColor3 = Color3.fromRGB(110, 110, 120)
KeyBox.TextXAlignment = Enum.TextXAlignment.Left
KeyBox.Parent = Frame

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 6)
KeyCorner.Parent = KeyBox

local KeyPad = Instance.new("UIPadding")
KeyPad.PaddingLeft = UDim.new(0, 12)
KeyPad.PaddingRight = UDim.new(0, 12)
KeyPad.Parent = KeyBox

local VerifyBtn = Instance.new("TextButton")
VerifyBtn.Size = UDim2.new(1, -40, 0, 38)
VerifyBtn.Position = UDim2.fromOffset(20, 186)
VerifyBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
VerifyBtn.BorderSizePixel = 0
VerifyBtn.Font = Enum.Font.GothamBold
VerifyBtn.Text = "Verify Key"
VerifyBtn.TextSize = 15
VerifyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
VerifyBtn.Parent = Frame

local VerifyCorner = Instance.new("UICorner")
VerifyCorner.CornerRadius = UDim.new(0, 6)
VerifyCorner.Parent = VerifyBtn

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -40, 0, 18)
Status.Position = UDim2.fromOffset(20, 226)
Status.BackgroundTransparency = 1
Status.Font = Enum.Font.Gotham
Status.Text = ""
Status.TextSize = 12
Status.TextColor3 = Color3.fromRGB(255, 90, 90)
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Frame

CopyBtn.MouseButton1Click:Connect(function()
    copyToClipboard(LINK)
    CopyBtn.Text = "Copied!"
    task.wait(1.5)
    CopyBtn.Text = "Copy Link"
end)

LinkBox.Focused:Connect(function()
    copyToClipboard(LINK)
end)

local dragging, dragInput, dragStart, startPos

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
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local function validateKey(key)
    -- Replace with your key validation endpoint. Example:
    -- local ok, res = pcall(function()
    --     return syn.request({
    --         Url = "https://your.host/verify",
    --         Method = "POST",
    --         Headers = { ["Content-Type"] = "application/json" },
    --         Body = HttpService:JSONEncode({ key = key }),
    --     })
    -- end)
    -- return ok and res.StatusCode == 200
    return #key >= 8
end

VerifyBtn.MouseButton1Click:Connect(function()
    local key = KeyBox.Text
    if key == "" then
        Status.Text = "Enter a key."
        return
    end
    Status.TextColor3 = Color3.fromRGB(150, 150, 160)
    Status.Text = "Verifying..."
    task.wait(0.5)
    if validateKey(key) then
        Status.TextColor3 = Color3.fromRGB(90, 220, 130)
        Status.Text = "Key accepted."
        task.wait(0.7)
        ScreenGui:Destroy()
        -- Continue with your script here.
    else
        Status.TextColor3 = Color3.fromRGB(255, 90, 90)
        Status.Text = "Invalid key."
    end
end)

KeyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        VerifyBtn:Fire("MouseButton1Click")
    end
end)
