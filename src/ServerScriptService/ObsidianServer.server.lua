-- Server-owned abilities for the developer's own Roblox experience.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")
local Config = require(ReplicatedStorage:WaitForChild("Obsidian"):WaitForChild("Config"))
local Effects = require(ReplicatedStorage:WaitForChild("Obsidian"):WaitForChild("Effects"))

local remotes = ReplicatedStorage:FindFirstChild(Config.RemoteFolderName) or Instance.new("Folder")
remotes.Name = Config.RemoteFolderName
remotes.Parent = ReplicatedStorage
local request = remotes:FindFirstChild("Request") or Instance.new("RemoteFunction")
request.Name = "Request"
request.Parent = remotes
local notice = remotes:FindFirstChild("Notice") or Instance.new("RemoteEvent")
notice.Name = "Notice"
notice.Parent = remotes

local selected, transformed, cooldowns, settings = {}, {}, {}, {}
local function reply(player, ok, message)
    notice:FireClient(player, ok, message)
end

local function clearPlayer(player)
    local character = player.Character
    if character then
        local visual = character:FindFirstChild("ObsidianVisual")
        if visual then visual:Destroy() end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then humanoid.WalkSpeed = 16 end
    end
    selected[player], transformed[player], cooldowns[player], settings[player] = nil, nil, nil, nil
end

Players.PlayerRemoving:Connect(clearPlayer)
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        task.wait(0.2)
        if transformed[player] and selected[player] then
            local data = Config.Characters[selected[player]]
            if data then`r`n                Effects.decorate(character, data.color, data.accent, settings[player] and settings[player].lite)`r`n                local humanoid = character:FindFirstChildOfClass("Humanoid")`r`n                if humanoid then humanoid.WalkSpeed = 18 end`r`n            end
        end
    end)
end)

request.OnServerInvoke = function(player, action, value)
    if typeof(action) ~= "string" or #action > 24 then return false, "invalid" end
    if action == "Settings" then
        if typeof(value) ~= "table" then return false, "invalid" end
        local language = value.language
        if language ~= "en" and language ~= "ru" and language ~= "kg" then language = "en" end
        settings[player] = { lite = value.lite == true, language = language }
        return true, "settings"
    elseif action == "Select" then
        if typeof(value) ~= "string" or not Config.Characters[value] then return false, "invalid" end
        selected[player] = value
        return true, "selected"
    elseif action == "Transform" then
        if not selected[player] then return false, "select" end
        cooldowns[player] = cooldowns[player] or {}
        local now = os.clock()
        if now - (cooldowns[player].transform or 0) < Config.Cooldowns.Transform then return false, "cooldown" end
        cooldowns[player].transform = now
        transformed[player] = not transformed[player]
        local character = player.Character
        if character then
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid then humanoid.WalkSpeed = transformed[player] and 18 or 16 end
            if transformed[player] then
                local data = Config.Characters[selected[player]]
                Effects.decorate(character, data.color, data.accent, settings[player] and settings[player].lite)
            else
                local visual = character:FindFirstChild("ObsidianVisual")
                if visual then visual:Destroy() end
            end
        end
        reply(player, true, transformed[player] and "transform" or "default")
        return true, "transform"
    elseif action == "Ability" then
        if not selected[player] or not transformed[player] then return false, "transform" end
        cooldowns[player] = cooldowns[player] or {}
        local now = os.clock()
        if now - (cooldowns[player].ability or 0) < Config.Cooldowns.Ability then return false, "cooldown" end
        local character = player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not root then return false, "character" end
        cooldowns[player].ability = now
        local data = Config.Characters[selected[player]]
        Effects.pulse(root.Position, data.accent, Config.AbilityRadius, Config.EffectLifetime)
        local nearby = workspace:GetPartBoundsInRadius(root.Position, Config.AbilityRadius)
        local hit, count = {}, 0
        for _, part in ipairs(nearby) do
            local model = part:FindFirstAncestorOfClass("Model")
            local humanoid = model and model:FindFirstChildOfClass("Humanoid")
            if humanoid and model ~= character and not hit[humanoid] and count < Config.MaxTargetsPerCast then
                local targetRoot = model:FindFirstChild("HumanoidRootPart")
                if targetRoot and (targetRoot.Position - root.Position).Magnitude <= Config.AbilityRange then
                    hit[humanoid] = true
                    count += 1
                    humanoid:TakeDamage(Config.AbilityDamage)
                end
            end
        end
        reply(player, true, "ability")
        return true, "ability"
    end
    return false, "invalid"
end
