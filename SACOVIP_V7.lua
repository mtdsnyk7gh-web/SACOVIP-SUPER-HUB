-- SACOVIP SUPER HUB V7.0
-- LocalScript for a Roblox experience you own or are authorized to edit.
-- Place in StarterPlayer > StarterPlayerScripts in Roblox Studio.
-- This is not an executor exploit or a loader for other people's games.

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local player = Players.LocalPlayer

local oldGui = player:WaitForChild("PlayerGui"):FindFirstChild("SACOVIP_V7")
if oldGui then
    oldGui:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "SACOVIP_V7"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = player.PlayerGui

local panel = Instance.new("Frame")
panel.Name = "Main"
panel.Size = UDim2.fromOffset(340, 390)
panel.Position = UDim2.new(0.5, -170, 0.5, -195)
panel.BackgroundColor3 = Color3.fromRGB(4, 13, 28)
panel.BorderSizePixel = 0
panel.Active = true
panel.Draggable = true
panel.Parent = gui

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 16)
panelCorner.Parent = panel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(0, 170, 255)
panelStroke.Thickness = 2
panelStroke.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -54, 0, 48)
title.Position = UDim2.fromOffset(12, 8)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.Text = "👑 SACOVIP SUPER HUB V7.0"
title.TextColor3 = Color3.fromRGB(60, 210, 255)
title.TextScaled = true
title.Parent = panel

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(34, 34)
close.Position = UDim2.new(1, -43, 0, 12)
close.BackgroundColor3 = Color3.fromRGB(10, 65, 105)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.Font = Enum.Font.GothamBold
close.TextScaled = true
close.Parent = panel
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -24, 0, 28)
subtitle.Position = UDim2.fromOffset(12, 58)
subtitle.BackgroundTransparency = 1
subtitle.Font = Enum.Font.Gotham
subtitle.Text = "TỐI ƯU TRẢI NGHIỆM"
subtitle.TextColor3 = Color3.fromRGB(170, 205, 230)
subtitle.TextSize = 14
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = panel

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -24, 0, 25)
status.Position = UDim2.fromOffset(12, 350)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.Text = "Sẵn sàng"
status.TextColor3 = Color3.fromRGB(120, 220, 255)
status.TextSize = 12
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = panel

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 9)
list.SortOrder = Enum.SortOrder.LayoutOrder

local holder = Instance.new("Frame")
holder.Size = UDim2.new(1, -24, 0, 270)
holder.Position = UDim2.fromOffset(12, 92)
holder.BackgroundTransparency = 1
holder.Parent = panel
list.Parent = holder

local original = {
    GlobalShadows = Lighting.GlobalShadows,
    EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
    EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
}

local effectStates = {}
local function setEffectsReduced(enabled)
    for _, object in ipairs(workspace:GetDescendants()) do
        if object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Beam") then
            if effectStates[object] == nil then
                effectStates[object] = object.Enabled
            end
            object.Enabled = enabled and false or effectStates[object]
        end
    end
end

local function makeToggle(label, description, callback)
    local button = Instance.new("TextButton")
    button.Name = label:gsub("%W", "") .. "Toggle"
    button.Size = UDim2.new(1, 0, 0, 78)
    button.BackgroundColor3 = Color3.fromRGB(8, 34, 58)
    button.BorderSizePixel = 0
    button.AutoButtonColor = true
    button.Text = ""
    button.Parent = holder
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 10)

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(0, 95, 150)
    stroke.Thickness = 1
    stroke.Parent = button

    local name = Instance.new("TextLabel")
    name.Size = UDim2.new(1, -92, 0, 30)
    name.Position = UDim2.fromOffset(12, 8)
    name.BackgroundTransparency = 1
    name.Font = Enum.Font.GothamBold
    name.Text = label
    name.TextColor3 = Color3.fromRGB(235, 248, 255)
    name.TextSize = 16
    name.TextXAlignment = Enum.TextXAlignment.Left
    name.Parent = button

    local info = Instance.new("TextLabel")
    info.Size = UDim2.new(1, -92, 0, 25)
    info.Position = UDim2.fromOffset(12, 39)
    info.BackgroundTransparency = 1
    info.Font = Enum.Font.Gotham
    info.Text = description
    info.TextColor3 = Color3.fromRGB(145, 190, 220)
    info.TextSize = 12
    info.TextXAlignment = Enum.TextXAlignment.Left
    info.Parent = button

    local switch = Instance.new("TextLabel")
    switch.Size = UDim2.fromOffset(62, 32)
    switch.Position = UDim2.new(1, -74, 0.5, -16)
    switch.BackgroundColor3 = Color3.fromRGB(55, 70, 85)
    switch.Text = "OFF"
    switch.TextColor3 = Color3.new(1, 1, 1)
    switch.Font = Enum.Font.GothamBold
    switch.TextSize = 12
    switch.Parent = button
    Instance.new("UICorner", switch).CornerRadius = UDim.new(1, 0)

    local enabled = false
    button.Activated:Connect(function()
        enabled = not enabled
        switch.Text = enabled and "ON" or "OFF"
        switch.BackgroundColor3 = enabled
            and Color3.fromRGB(0, 155, 245)
            or Color3.fromRGB(55, 70, 85)
        callback(enabled)
        status.Text = label .. (enabled and " đã bật" or " đã tắt")
    end)
end

makeToggle("FPS BOOST", "Tắt bóng đổ để giảm tải hiển thị", function(enabled)
    Lighting.GlobalShadows = not enabled and original.GlobalShadows or false
end)

makeToggle("FIX LAG", "Giảm một số hiệu ứng ánh sáng", function(enabled)
    Lighting.EnvironmentDiffuseScale = enabled and 0 or original.EnvironmentDiffuseScale
    Lighting.EnvironmentSpecularScale = enabled and 0 or original.EnvironmentSpecularScale
end)

makeToggle("REDUCE EFFECTS", "Ẩn hạt, tia và vệt hiệu ứng trong Workspace", function(enabled)
    setEffectsReduced(enabled)
end)

local restore = Instance.new("TextButton")
restore.Size = UDim2.new(1, 0, 0, 42)
restore.BackgroundColor3 = Color3.fromRGB(0, 105, 75)
restore.Text = "↻  KHÔI PHỤC THIẾT LẬP"
restore.TextColor3 = Color3.new(1, 1, 1)
restore.Font = Enum.Font.GothamBold
restore.TextSize = 14
restore.LayoutOrder = 10
restore.Parent = holder
Instance.new("UICorner", restore).CornerRadius = UDim.new(0, 9)

restore.Activated:Connect(function()
    Lighting.GlobalShadows = original.GlobalShadows
    Lighting.EnvironmentDiffuseScale = original.EnvironmentDiffuseScale
    Lighting.EnvironmentSpecularScale = original.EnvironmentSpecularScale

    for object, wasEnabled in pairs(effectStates) do
        if object.Parent then
            object.Enabled = wasEnabled
        end
    end
    effectStates = {}
    status.Text = "Đã khôi phục thiết lập"
end)

close.Activated:Connect(function()
    gui:Destroy()
end)
