local module: table = require(script.Parent:WaitChild("Module"))
local getCharacterMap: table = module.getCharacterMap
local updateCharacterPosition = module.updateCharacterPosition

local player: Player = Players.LocalPlayer
local character: CharacterModel = player.Character
local customAvatarFolder: Folder = Players.LocalPlayer:WaitChild("CustomAvatarV2")

local map: table = getCharacterMap(customAvatarFolder)

local connection: PTSignalConnection
connection = Hooks.Updated:Connect(function (delta)
    for _, data in ipairs(map) do
        if not updateCharacterPosition(character, data) then
            connection:Disconnect()
        end
    end
end)