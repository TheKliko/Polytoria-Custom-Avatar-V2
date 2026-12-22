local module = {}

-- module.characterPivotOffsets = {
--     Vector3.New(0.6, 0, 0),  -- LeftArm. Up and Right are swapped, because the attachment is rotated
--     Vector3.New(0.6, 0, 0),  -- RightArm. Up and Right are swapped, because the attachment is rotated
--     Vector3.New(0.1, -0.15, 0),  -- LeftLeg
--     Vector3.New(-0.1, -0.15, 0)  -- RightLeg
-- }

module.getCharacterMap = function (customAvatarFolder: Folder): table
    return {
        {
            part = customAvatarFolder:WaitChild("HeadPivot"),
            enum = Enums.CharacterAttachment.Head,
            offset = Vector3.New(0, 0.35, 0)
        },
        {
            part = customAvatarFolder:WaitChild("TorsoPivot"),
            enum = Enums.CharacterAttachment.UpperTorso,
            offset = Vector3.New(0, 0.3, 0)
        },
        {
            part = customAvatarFolder:WaitChild("LeftArmPivot"),
            enum = Enums.CharacterAttachment.ShoulderLeft,
            offset = Vector3.New(0.6, 0.25, 0)
        },
        {
            part = customAvatarFolder:WaitChild("RightArmPivot"),
            enum = Enums.CharacterAttachment.ShoulderRight,
            offset = Vector3.New(-0.6, 0.25, 0)
        },
        {
            part = customAvatarFolder:WaitChild("LeftLegPivot"),
            enum = Enums.CharacterAttachment.LegLeft,
            offset = Vector3.New(0.1, -0.15, 0)
        },
        {
            part = customAvatarFolder:WaitChild("RightLegPivot"),
            enum = Enums.CharacterAttachment.LegRight,
            offset = Vector3.New(-0.1, -0.15, 0)
        }
    }
end

module.updateCharacterPosition = function (character: CharacterModel, data: table): boolean
    local part: Part = data.part
    local enum = data.enum
    local offset: Vector3 = data.offset

    local attachment: Dynamic = character:GetAttachment(enum)
    if not attachment then
        return false
    end

    part.Position = attachment.Position
      + character.Forward * offset.Z
      + character.Up * offset.Y
      + character.Right * offset.X
    part.Rotation = attachment.Rotation
    return true
end

return module