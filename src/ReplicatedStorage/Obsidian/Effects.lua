-- Original, non-graphic procedural visual effects; no third-party assets required.
local Debris = game:GetService("Debris")
local Effects = {}

function Effects.decorate(character, color, accent, lite)
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local old = character:FindFirstChild("ObsidianVisual")
    if old then old:Destroy() end
    local folder = Instance.new("Folder")
    folder.Name = "ObsidianVisual"
    folder.Parent = character

    local highlight = Instance.new("Highlight")
    highlight.Name = "Aura"
    highlight.FillColor = color
    highlight.OutlineColor = accent
    highlight.FillTransparency = lite and 0.88 or 0.76
    highlight.OutlineTransparency = 0.2
    highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    highlight.Parent = folder
    highlight.Adornee = character

    if lite then return end
    local attachment = Instance.new("Attachment")
    attachment.Name = "ObsidianAttachment"
    attachment.Parent = root
    local emitter = Instance.new("ParticleEmitter")
    emitter.Name = "AuraMotes"
    emitter.Color = ColorSequence.new(color, accent)
    emitter.LightEmission = 0.45
    emitter.Rate = 8
    emitter.Lifetime = NumberRange.new(0.35, 0.8)
    emitter.Speed = NumberRange.new(0.3, 1.1)
    emitter.SpreadAngle = Vector2.new(180, 180)
    emitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.12), NumberSequenceKeypoint.new(1, 0) })
    emitter.Transparency = NumberSequence.new(0.15, 1)
    emitter.Parent = attachment
end

function Effects.pulse(position, color, radius, lifetime)
    local orb = Instance.new("Part")
    orb.Name = "ObsidianPulse"
    orb.Shape = Enum.PartType.Ball
    orb.Material = Enum.Material.Neon
    orb.Color = color
    orb.Transparency = 0.45
    orb.Anchored = true
    orb.CanCollide = false
    orb.CanTouch = false
    orb.CanQuery = false
    orb.Size = Vector3.new(1, 1, 1)
    orb.CFrame = CFrame.new(position)
    orb.Parent = workspace
    local mesh = Instance.new("SpecialMesh")
    mesh.MeshType = Enum.MeshType.Sphere
    mesh.Parent = orb
    local tween = game:GetService("TweenService"):Create(orb, TweenInfo.new(lifetime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = Vector3.new(radius * 2, radius * 2, radius * 2), Transparency = 1 })
    tween:Play()
    Debris:AddItem(orb, lifetime + 0.15)
end

return Effects
