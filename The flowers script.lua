local Players = game:GetService("Players")

local function spamWhistle(player)
    local character = player.Character or player.CharacterAdded:Wait()
    local humanoid = character:FindFirstChildOfClass("Humanoid")

    for i = 1, 5 do
        player:Chat("Do you hear the whistle?")
        wait(1)
    end

    -- Transform into tall black figure
    if humanoid then
        local tallFigure = Instance.new("Model")
        tallFigure.Name = player.Name .. "_TallBlackFigure"

        local head = Instance.new("Part")
        head.Size = Vector3.new(2, 1, 1)
        head.Color = Color3.fromRGB(0, 0, 0)
        head.Anchored = true
        head.Position = character.Head.Position + Vector3.new(0, 5, 0)
        head.Parent = tallFigure

        for _, part in ipairs(character:GetChildren()) do
            if part:IsA("Part") then
                part:Destroy()
            end
        end
        tallFigure.Parent = workspace
        character:Destroy()
    end
end

for _, player in ipairs(Players:GetPlayers()) do
    spamWhistle(player)
end

Players.PlayerAdded:Connect(spamWhistle)