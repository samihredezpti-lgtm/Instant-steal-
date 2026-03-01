-- SIGMA ULTIMATE HUB (Steal + Aim + ESP)
local LP = game:GetService("Players").LocalPlayer
_G.Active = true

-- GUI (Verschiebbar)
local sg = Instance.new("ScreenGui", LP.PlayerGui)
local btn = Instance.new("TextButton", sg)
btn.Size = UDim2.new(0, 160, 0, 50)
btn.Position = UDim2.new(1, -170, 0, 100)
btn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
btn.Text = "SIGMA HUB: AN ✅"
btn.Draggable = true
Instance.new("UICorner", btn)

btn.MouseButton1Click:Connect(function()
    _G.Active = not _G.Active
    btn.Text = _G.Active and "SIGMA HUB: AN ✅" or "SIGMA HUB: AUS ❌"
    btn.BackgroundColor3 = _G.Active and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0)
end)

-- HAUPT-FUNKTIONEN
game:GetService("RunService").RenderStepped:Connect(function()
    if _G.Active then
        -- INSTANT STEAL & ESP
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("ProximityPrompt") then
                v.HoldDuration = 0 -- Sofort klauen
                if (v.Parent.WorldPivot.Position - LP.Character.HumanoidRootPart.Position).Magnitude < 15 then
                    fireproximityprompt(v)
                end
            end
        end
        
        -- AUTO-AIM & SHOOT
        local tool = LP.Character:FindFirstChildOfClass("Tool")
        if tool then tool:Activate() end
    end
end)
