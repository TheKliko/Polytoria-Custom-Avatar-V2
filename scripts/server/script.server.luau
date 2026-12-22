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

    -- Custom commands for this game specifically
    player.Chatted:Connect(function (message)
        if message:sub(1, 1) ~= "!" then return end
        local spaceIndex: number = message:find(" ")
        if not spaceIndex then return end
        local command: string = message:sub(1, spaceIndex - 1)
        local data: string = message:sub(spaceIndex + 1)

        if command == "!setFace" then
            pcall(function ()
                player.CustomAvatarV2.HeadPivot.Head.GUI3D.UILabel.Text = data
            end)
        elseif command == "!setFaceRotation" then
            pcall(function ()
                player.CustomAvatarV2.HeadPivot.Head.GUI3D.UILabel.Rotation = data
            end)
        elseif command == "!setPaulyOpacity" then
            pcall(function ()
                setPlayerOpacity(player, data)
            end)
        elseif command == "!setColor" then
            local dataSpaceIndex: number = data:find(" ")
            if not dataSpaceIndex then return end
            local target: string = data:sub(1, dataSpaceIndex - 1)
            local color: string = data:sub(dataSpaceIndex + 1)
            if target == "Face" then
                pcall(function ()
                    player.CustomAvatarV2.HeadPivot.Head.GUI3D.UILabel.TextColor = Color.FromHex(color)
                end)
            else
                pcall(function ()
                    player.CustomAvatarV2[target.."Pivot"][target].Color = Color.FromHex(color)
                end)
            end
        end
    end)
end)

function hideDefaultCharacter(player: Player)
    player:ClearAppearance()
    setPlayerOpacity(player, 0)
end

function setPlayerOpacity(player: Player, opacity: number)
    local character: CharacterModel = player.Character
    local newColor: Color = Color.New(1, 0, 0, opacity)
    character.HeadColor = newColor
    character.TorsoColor = newColor
    character.LeftArmColor = newColor
    character.RightArmColor = newColor
    character.LeftLegColor = newColor
    character.RightLegColor = newColor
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