local characterPivotOffsets: table = require(script.Parent:WaitChild("Module")).characterPivotOffsets

local player: Player = Players.LocalPlayer
local character: CharacterModel = player.Character
local customAvatarFolder: Folder = Players.LocalPlayer:WaitChild("CustomAvatarV2")

local map: table = {
    {
        part = customAvatarFolder:WaitChild("HeadPivot"),
        enum = Enums.CharacterAttachment.Head
    },
    {
        part = customAvatarFolder:WaitChild("TorsoPivot"),
        enum = Enums.CharacterAttachment.UpperTorso
    },
    {
        part = customAvatarFolder:WaitChild("LeftArmPivot"),
        enum = Enums.CharacterAttachment.ShoulderLeft
    },
    {
        part = customAvatarFolder:WaitChild("RightArmPivot"),
        enum = Enums.CharacterAttachment.ShoulderRight
    },
    {
        part = customAvatarFolder:WaitChild("LeftLegPivot"),
        enum = Enums.CharacterAttachment.LegLeft
    },
    {
        part = customAvatarFolder:WaitChild("RightLegPivot"),
        enum = Enums.CharacterAttachment.LegRight
    },
}

local connection: PTSignalConnection
connection = Hooks.Updated:Connect(function (delta)
    for k, v in ipairs(map) do
        local attachment: Dynamic = character:GetAttachment(v.enum)
        if not attachment then
            connection:Disconnect()
            return
        end
        local part: Part = v.part
        local pivotOffset: Vector3 = characterPivotOffsets[k]
        part.Position = attachment.Position
          + attachment.Forward * pivotOffset.Z
          + attachment.Up * pivotOffset.Y
          + attachment.Right * pivotOffset.X
        part.Rotation = attachment.Rotation
    end
end)