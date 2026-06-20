local Functions = {}

function Functions.FullBright()
    local lighting = game:GetService("Lighting")
    lighting.Ambient = Color3.fromRGB(255, 255, 255)
    lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    lighting.Brightness = 2
    lighting.FogEnd = 100000
    lighting.FogStart = 0
    for _, effect in ipairs(lighting:GetChildren()) do
        if effect:IsA("BlurEffect")
        or effect:IsA("ColorCorrectionEffect")
        or effect:IsA("BlackAndWhiteEffect") then
            effect.Enabled = false
        end
    end
end

function Functions.RestoreLighting()
    local lighting = game:GetService("Lighting")
    lighting.Ambient = Color3.fromRGB(0, 0, 0)
    lighting.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
    lighting.Brightness = 1
    lighting.FogEnd = 100000
    lighting.FogStart = 0
end

function Functions.CreateESP(model, color)
    local hl = Instance.new("Highlight")
    hl.Adornee = model
    hl.FillColor = color
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.FillTransparency = 0.4
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = model
end

function Functions.RemoveESP(model)
    for _, v in ipairs(model:GetDescendants()) do
        if v:IsA("Highlight") then v:Destroy() end
    end
end

return Functions
