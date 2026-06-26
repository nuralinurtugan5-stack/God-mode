-- Standard Server Script inside a custom Roblox Studio project
game.Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        local humanoid = character:WaitForChild("Humanoid")
        
        -- Method 1: Setting exceptionally high health parameters
        humanoid.MaxHealth = math.huge
        humanoid.Health = math.huge
        
        -- Method 2: Forcing a permanent health lock
        humanoid.HealthChanged:Connect(function(newHealth)
            if humanoid.Health < humanoid.MaxHealth then
                humanoid.Health = humanoid.MaxHealth
            end
        end)
    end)
end)
