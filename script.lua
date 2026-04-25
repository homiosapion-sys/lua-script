
misc:Toggle({
    Title = "OG Sniper",
    ...
    Callback = function(state)
        if state then
            ...
            noScopeConn = RunService.Heartbeat:Connect(function()
                local char = localPlayer.Character
                if not char then return end

                local tool = char:FindFirstChild("Sniper")
                if tool then
                    tool:SetAttribute("Scope", false)  
                    tool:SetAttribute("Zoom", 0)
                end
            end)
        end
    end
})
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

RunService.Heartbeat:Connect(function()
    local char = localPlayer.Character
    if not char then return end

    local tool = char:FindFirstChild("Sniper")
    if tool then
        tool:SetAttribute("Scope", false)
    end
end)