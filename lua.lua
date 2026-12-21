local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local SoundService = game:GetService("SoundService")

-- ============================================================
-- СПИСОК ТРЕКОВ (только недавно проверенные ID)
-- ============================================================
local PhonkTracks = {
    -- Gamerant (обновлено 3 декабря 2026)
    {Name = "Sente a Pressão (Brazilian Phonk) — NEW", ID = "92401027790547"},
    {Name = "Love is a Ghost (Wave/Phonk) — NEW", ID = "122216978959261"},
    {Name = "AURA = ∞ (Brazilian Phonk/Funk)", ID = "76503495566299"},
    {Name = "Lost Phonk", ID = "139266399633943"},
    {Name = "JAZZ METAL PHONK", ID = "135071730662747"},
    {Name = "Chill Phonk (DAMAS)", ID = "136974179670066"},
    {Name = "Infinite", ID = "16190784875"},

    -- rblxdb (статус "Working" на момент проверки)
    {Name = "Da Phonk (15 V1)", ID = "88505668670805"},
    {Name = "Phonkcloud", ID = "125401742253467"},
    {Name = "PhonkX — Track 1", ID = "135708003478846"},
    {Name = "PhonkX — Track 2", ID = "100905620565420"},
    {Name = "PhonkX — Track 3", ID = "113791253109345"},
    {Name = "PhonkX — Track 4", ID = "118648881569552"},
    {Name = "PhonkX — Track 5", ID = "139662154987135"},
    {Name = "Montagem Santa Marta - Mondek Phonk", ID = "95875264753224"},
    {Name = "Traphouse (Drift Phonk)", ID = "91451793035186"},
}

-- ============================================================
-- ОКНО RAYFIELD
-- ============================================================
local Window = Rayfield:CreateWindow({
    Name = "Phonk Player (проверенные ID)",
    LoadingTitle = "Загрузка...",
    LoadingSubtitle = "Только рабочие треки",
})

local MusicTab = Window:CreateTab("Музыка")

local old = SoundService:FindFirstChild("PhonkMusic")
if old then old:Destroy() end

local sound = Instance.new("Sound")
sound.Name = "PhonkMusic"
sound.Volume = 2          -- Оптимальная громкость (не 10)
sound.Looped = true
sound.Parent = SoundService

local trackNames = {}
for _, track in ipairs(PhonkTracks) do
    table.insert(trackNames, track.Name)
end

MusicTab:CreateDropdown({
    Name = "Выбери трек",
    Options = trackNames,
    CurrentOption = trackNames[1],
    Flag = "TrackDropdown",
    Callback = function(option)
        for _, track in ipairs(PhonkTracks) do
            if track.Name == option then
                -- Сначала сбрасываем и задаём новый ID
                sound:Stop()
                sound.SoundId = "rbxassetid://" .. track.ID

                -- Ждём загрузки (важно!)
                local loaded = sound.Loaded:Wait(5)

                if loaded then
                    sound.TimePosition = 0
                    sound:Play()
                    Rayfield:Notify({
                        Title = "Сейчас играет",
                        Content = track.Name,
                        Duration = 3
                    })
                else
                    Rayfield:Notify({
                        Title = "Ошибка загрузки",
                        Content = "ID " .. track.ID .. " не работает. Выбери другой трек.",
                        Duration = 5
                    })
                end
                break
            end
        end
    end
})

MusicTab:CreateSlider({
    Name = "Громкость",
    Range = {0, 10},
    Increment = 0.1,
    CurrentValue = 2,
    Flag = "VolumeSlider",
    Callback = function(value)
        sound.Volume = value
    end
})

MusicTab:CreateToggle({
    Name = "Повтор трека",
    CurrentValue = true,
    Flag = "LoopToggle",
    Callback = function(value)
        sound.Looped = value
    end
})

MusicTab:CreateButton({
    Name = "▶ Воспроизвести",
    Callback = function()
        if sound.SoundId ~= "" and sound.IsLoaded then
            sound:Play()
        end
    end
})

MusicTab:CreateButton({
    Name = "⏹ Остановить",
    Callback = function()
        sound:Stop()
        sound.TimePosition = 0
    end
})
