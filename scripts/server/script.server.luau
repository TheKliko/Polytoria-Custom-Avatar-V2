PlayerDefaults.AutoLoadAppearance = false
PlayerDefaults.LoadAppearanceTools = false

Players.PlayerAdded:Connect(function (player)
    player.Respawned:Connect(function ()
        hideDefaultCharacter(player)
    end)
    player:Respawn()
end)

function hideDefaultCharacter(player: Player)
    player:ClearAppearance()
    local character = player.Character
    local COLOR_INVISIBLE = Color.New(0, 0, 0, 0)
    character.HeadColor = COLOR_INVISIBLE
    character.TorsoColor = COLOR_INVISIBLE
    character.LeftArmColor = COLOR_INVISIBLE
    character.RightArmColor = COLOR_INVISIBLE
    character.LeftLegColor = COLOR_INVISIBLE
    character.RightLegColor = COLOR_INVISIBLE
end