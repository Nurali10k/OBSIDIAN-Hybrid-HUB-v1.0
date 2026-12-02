-- Client UI and input. All gameplay-changing requests are validated on the server.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Config = require(ReplicatedStorage:WaitForChild("Obsidian"):WaitForChild("Config"))
local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild(Config.RemoteFolderName)
local request, notice = remotes:WaitForChild("Request"), remotes:WaitForChild("Notice")
local language, lite, selected = "en", Config.LiteDefault, nil
local gui, statusLabel, characterList, transformButton, abilityButton

local function text(key) return Config.Text[language][key] or key end
local function invoke(action, value)
    local ok, success, result = pcall(function() return request:InvokeServer(action, value) end)
    if not ok then return false, "network" end
    return success, result
end
local function style(instance, color, radius)
    instance.BackgroundColor3 = color
    instance.BorderSizePixel = 0
    if radius then local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(0, radius); corner.Parent = instance end
end
local function label(parent, name, value, size, position, color, fontSize)
    local item = Instance.new("TextLabel")
    item.Name, item.Text = name, value
    item.Size, item.Position = size, position
    item.BackgroundTransparency = 1
    item.TextColor3, item.Font, item.TextSize = color or Color3.fromRGB(245, 235, 235), Enum.Font.Gotham, fontSize or 14
    item.TextWrapped = true
    item.Parent = parent
    return item
end
local function button(parent, name, value, position, size, callback)
    local item = Instance.new("TextButton")
    item.Name, item.Text = name, value
    item.Position, item.Size = position, size
    item.TextColor3, item.Font, item.TextSize = Color3.fromRGB(255, 240, 240), Enum.Font.GothamSemibold, 13
    item.AutoButtonColor = true
    style(item, Color3.fromRGB(66, 21, 29), 9)
    item.Parent = parent
    item.Activated:Connect(callback)
    return item
end
local function status(message, good)
    if statusLabel then
        statusLabel.Text = message
        statusLabel.TextColor3 = good and Color3.fromRGB(233, 185, 190) or Color3.fromRGB(255, 125, 125)
    end
end
local function send(action, value)
    local ok, result = invoke(action, value)
    if not ok then status(result == "cooldown" and "Wait for cooldown" or text("error"), false) end
    return ok, result
end
local function build()
    if gui then gui:Destroy() end
    gui = Instance.new("ScreenGui")
    gui.Name, gui.ResetOnSpawn, gui.IgnoreGuiInset = "ObsidianHybridHub", false, false
    gui.Parent = player:WaitForChild("PlayerGui")
    local panel = Instance.new("Frame")
    panel.Name, panel.Size, panel.Position = "Panel", UDim2.fromOffset(360, 470), UDim2.new(0, 18, 0.5, -235)
    style(panel, Color3.fromRGB(21, 17, 20), 14)
    panel.Parent = gui
    local stroke = Instance.new("UIStroke"); stroke.Color = Color3.fromRGB(128, 36, 49); stroke.Transparency = 0.25; stroke.Thickness = 1.5; stroke.Parent = panel
    label(panel, "Title", text("title"), UDim2.new(1, -60, 0, 32), UDim2.fromOffset(18, 12), Color3.fromRGB(240, 224, 226), 22).Font = Enum.Font.GothamBlack
    label(panel, "Subtitle", text("subtitle"), UDim2.new(1, -36, 0, 24), UDim2.fromOffset(19, 45), Color3.fromRGB(193, 147, 153), 10)
    button(panel, "Close", "×", UDim2.new(1, -48, 0, 12), UDim2.fromOffset(32, 30), function() panel.Visible = not panel.Visible end)
    label(panel, "SelectHeader", text("select"), UDim2.new(1, -32, 0, 24), UDim2.fromOffset(18, 78), nil, 12)
    local scroll = Instance.new("ScrollingFrame")
    scroll.Name, scroll.Position, scroll.Size = "Characters", UDim2.fromOffset(18, 105), UDim2.new(1, -36, 0, 208)
    scroll.BackgroundTransparency, scroll.BorderSizePixel, scroll.ScrollBarThickness = 1, 0, 4
    scroll.CanvasSize, scroll.AutomaticCanvasSize = UDim2.new(), Enum.AutomaticSize.Y
    scroll.Parent = panel
    local grid = Instance.new("UIGridLayout"); grid.CellSize = UDim2.new(0.5, -6, 0, 38); grid.CellPadding = UDim2.fromOffset(8, 7); grid.Parent = scroll
    characterList = {}
    for key, data in pairs(Config.Characters) do
        local item = button(scroll, key, data.title[language], UDim2.new(), UDim2.new(), function()
            if send("Select", key) then selected = key; status(data.title[language] .. " selected", true) end
        end)
        item.BackgroundColor3 = data.color
        characterList[key] = item
    end
    transformButton = button(panel, "Transform", text("transform"), UDim2.fromOffset(18, 328), UDim2.new(0.5, -23, 0, 42), function() send("Transform") end)
    abilityButton = button(panel, "Ability", text("ability"), UDim2.new(0.5, 5, 0, 328), UDim2.new(0.5, -23, 0, 42), function() send("Ability") end)
    label(panel, "SettingsHeader", text("settings"), UDim2.new(1, -36, 0, 22), UDim2.fromOffset(18, 380), nil, 12)
    button(panel, "Lite", text("lite") .. (lite and "  ✓" or "  ○"), UDim2.fromOffset(18, 408), UDim2.new(0.5, -24, 0, 32), function()
        lite = not lite; send("Settings", { lite = lite, language = language }); build()
    end)
    local langButton = button(panel, "Language", text("language") .. ": " .. string.upper(language), UDim2.new(0.5, 6, 0, 408), UDim2.new(0.5, -24, 0, 32), function()
        language = language == "en" and "ru" or (language == "ru" and "kg" or "en")
        send("Settings", { lite = lite, language = language }); build()
    end)
    langButton.Name = "Language"
    statusLabel = label(panel, "Status", text("status"), UDim2.new(1, -36, 0, 19), UDim2.fromOffset(18, 443), Color3.fromRGB(205, 165, 170), 11)
    label(panel, "Help", text("help"), UDim2.new(1, -36, 0, 32), UDim2.new(0, 18, 1, 8), Color3.fromRGB(150, 135, 140), 10)
end

notice.OnClientEvent:Connect(function(ok, message)
    local messages = { transform = text("transformed"), default = text("default"), ability = "Ability cast" }
    status(messages[message] or (ok and text("status") or text("error")), ok)
end)
local function keyInput(input, processed)
    if processed or UserInputService:GetFocusedTextBox() then return end
    if input.KeyCode == Enum.KeyCode.Q then send("Transform") elseif input.KeyCode == Enum.KeyCode.E then send("Ability") end
end
UserInputService.InputBegan:Connect(keyInput)
UserInputService.InputBegan:Connect(function(input, processed)
    if processed or input.KeyCode ~= Enum.KeyCode.RightShift or not gui then return end
    local panel = gui:FindFirstChild("Panel")
    if panel then panel.Visible = not panel.Visible end
end)
local function touchButtons()
    if not UserInputService.TouchEnabled or not gui then return end
    local root = gui:FindFirstChild("Panel")
    if not root then return end
    local mobile = Instance.new("Frame"); mobile.Name = "MobileActions"; mobile.BackgroundTransparency = 1; mobile.Size = UDim2.fromOffset(150, 96); mobile.Position = UDim2.new(1, -165, 1, -125); mobile.Parent = gui
    button(mobile, "MobileTransform", "FORM", UDim2.new(), UDim2.new(1, 0, 0, 42), function() send("Transform") end)
    button(mobile, "MobileAbility", "CAST", UDim2.new(0, 0, 0, 50), UDim2.new(1, 0, 0, 42), function() send("Ability") end)
end
build()
send("Settings", { lite = lite, language = language })
touchButtons()
