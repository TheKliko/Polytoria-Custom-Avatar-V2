local characterPivotOffsets: table = require(script.Parent:WaitChild("Module")).characterPivotOffsets

PlayerDefaults.AutoLoadAppearance = false
PlayerDefaults.LoadAppearanceTools = false

Players.PlayerAdded:Connect(function (player)
    player.Respawned:Connect(function ()
        hideDefaultCharacter(player)
    end)
    player:Respawn()
    loadCustomCharacter(player)
end)

function hideDefaultCharacter(player: Player)
    player:ClearAppearance()
    local character: CharacterModel = player.Character
    local COLOR_INVISIBLE: Color = Color.New(0, 0, 0, 0.5)
    character.HeadColor = COLOR_INVISIBLE
    character.TorsoColor = COLOR_INVISIBLE
    character.LeftArmColor = COLOR_INVISIBLE
    character.RightArmColor = COLOR_INVISIBLE
    character.LeftLegColor = COLOR_INVISIBLE
    character.RightLegColor = COLOR_INVISIBLE
end

function loadCustomCharacter(player: Player)
    local customAvatarFolderHidden: Folder = Hidden:WaitChild("CustomAvatarV2")
    local customAvatarFolderPlayer: Folder = customAvatarFolderHidden:Clone(player)
    local map: table = {
        {
            part = customAvatarFolderPlayer:WaitChild("HeadPivot"),
            enum = Enums.CharacterAttachment.Head
        },
        {
            part = customAvatarFolderPlayer:WaitChild("TorsoPivot"),
            enum = Enums.CharacterAttachment.UpperTorso
        },
        {
            part = customAvatarFolderPlayer:WaitChild("LeftArmPivot"),
            enum = Enums.CharacterAttachment.ShoulderLeft
        },
        {
            part = customAvatarFolderPlayer:WaitChild("RightArmPivot"),
            enum = Enums.CharacterAttachment.ShoulderRight
        },
        {
            part = customAvatarFolderPlayer:WaitChild("LeftLegPivot"),
            enum = Enums.CharacterAttachment.LegLeft
        },
        {
            part = customAvatarFolderPlayer:WaitChild("RightLegPivot"),
            enum = Enums.CharacterAttachment.LegRight
        },
    }
    for k, v in ipairs(map) do
        initCharacterPart(player.Character, v. characterPivotOffsets[k])
    end
end

function initCharacterPart(character: CharacterModel, data: table, pivotOffset: Vector3)
    local part: Part = data.part
    local enum = data.enum

    part.LocalPosition = Vector3.Zero
    part.LocalRotation = Vector3.Zero

    local connection: PTSignalConnection
    connection = Hooks.Updated:Connect(function (delta)
        local attachment: Dynamic = character:GetAttachment(enum)
        if not attachment then
            connection:Disconnect()
            return
        end
        part.Position = attachment.Position
          + attachment.Forward * pivotOffset.Z
          + attachment.Up * pivotOffset.Y
          + attachment.Right * pivotOffset.X
        part.Rotation = attachment.Rotation
    end)
end