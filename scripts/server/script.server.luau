local module: table = require(script.Parent:WaitChild("Module"))
local getCharacterMap: table = module.getCharacterMap
local updateCharacterPosition = module.updateCharacterPosition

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
    local COLOR_INVISIBLE: Color = Color.New(0, 0, 0, 0)
    character.HeadColor = COLOR_INVISIBLE
    character.TorsoColor = COLOR_INVISIBLE
    character.LeftArmColor = COLOR_INVISIBLE
    character.RightArmColor = COLOR_INVISIBLE
    character.LeftLegColor = COLOR_INVISIBLE
    character.RightLegColor = COLOR_INVISIBLE
end

function loadCustomCharacter(player: Player)
    local customAvatarFolder: Folder = ServerHidden:WaitChild("CustomAvatarV2"):Clone(player)
    local map: table = getCharacterMap(customAvatarFolder)
    for _, data in ipairs(map) do
        initCharacterPart(player.Character, data)
    end
end

function initCharacterPart(character: CharacterModel, data: table)
    local part: Part = data.part
    part.LocalPosition = Vector3.Zero
    part.LocalRotation = Vector3.Zero

    local connection: PTSignalConnection
    connection = Hooks.Updated:Connect(function (delta)
        if not updateCharacterPosition(character, data) then
            connection:Disconnect()
        end
    end)
end