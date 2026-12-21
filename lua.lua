-- ============================================================
-- 1. ЗАГРУЗКА RAYFIELD
-- ============================================================
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local SoundService = game:GetService("SoundService")

-- Принудительно включаем фильтрацию (важно для SoundService)
pcall(function()
    SoundService.RespectFilteringEnabled = true
end)

-- ============================================================
-- 2. СПИСОК ТРЕКОВ (ТОЛЬКО ПРОВЕРЕННЫЕ ID)
-- ============================================================
local PhonkTracks = {
    -- Gamerant (обновлено 3 декабря 2026)
    {Name = "Sente a Pressão (Brazilian Phonk) — NEW", ID = "92401027790547"},
    {Name = "Love is a Ghost (Wave/Phonk) — NEW", ID = "122216978959261"},
    {Name = "Phonky", ID = "93775178403657"},
    {Name = "Night Drive Phonk", ID = "83310772362012"},
    {Name = "AURA = ∞ (Brazilian Phonk/Funk)", ID = "76503495566299"},
    {Name = "Lost Phonk", ID = "139266399633943"},
    {Name = "JAZZ METAL PHONK", ID = "135071730662747"},
    {Name = "Chill Phonk (DAMAS)", ID = "136974179670066"},
    {Name = "Infinite", ID = "16190784875"},

    -- rblxdb (статус "Working" на момент проверки)
    {Name = "Da Phonk (15 V1)", ID = "88505668670805"},
    {Name = "Motor de Favela (Brazilian Phonk)", ID = "91128030193066"},
    {Name = "Ooga Ooga (Brazilian Phonk)", ID = "119257435703988"},
    {Name = "PhonkX — Track 1", ID = "135708003478846"},
    {Name = "PhonkX — Track 2", ID = "100905620565420"},
    {Name = "PhonkX — Track 3", ID = "113791253109345"},
    {Name = "PhonkX — Track 4", ID = "118648881569552"},
    {Name = "PhonkX — Track 5", ID = "139662154987135"},
    {Name = "PhonkX — Track 6", ID = "124290081801672"},
    {Name = "PhonkX — Track 7", ID = "86735955878824"},
    {Name = "PhonkX — Track 8", ID = "98470886036041"},
}

-- ============================================================
-- 3. ОКНО RAYFIELD
-- ============================================================
local Window = Rayfield:CreateWindow({
    Name = "Phonk Player (исправленный)",
    LoadingTitle = "Загрузка...",
    LoadingSubtitle = "Проверенные ID + диагностика",
})

local MusicTab = Window:CreateTab("Музыка")

-- Создаём Sound объект
local old = SoundService:FindFirstChild("PhonkMusic")
if old then old:Destroy() end

local sound = Instance.new("Sound")
sound.Name = "PhonkMusic"
sound.Volume = 5
sound.Looped = true
sound.Parent = SoundService

-- ============================================================
-- 4. ФУНКЦИЯ ВОСПРОИЗВЕДЕНИЯ С ПРОВЕРКОЙ
-- ============================================================
local function playTrack(track)
    -- Сначала останавливаем и сбрасываем
    sound:Stop()
    sound.TimePosition = 0
    sound.SoundId = "rbxassetid://" .. track.ID

    -- Ждём загрузки (ключевой момент!)
    local loaded = sound.Loaded:Wait(5)

    if loaded then
        sound:Play()
        Rayfield:Notify({
            Title = "▶ Сейчас играет",
            Content = track.Name,
            Duration = 3
        })
        return true
    else
        Rayfield:Notify({
            Title = "❌ Ошибка загрузки",
            Content = "ID " .. track.ID .. " не работает. Выберите другой трек.",
            Duration = 5
        })
        return false
    end
end

-- ============================================================
-- 5. ВЫПАДАЮЩИЙ СПИСОК
-- ============================================================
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
                playTrack(track)
                break
            end
        end
    end
})

-- ============================================================
-- 6. УПРАВЛЕНИЕ
-- ============================================================
MusicTab:CreateSlider({
    Name = "Громкость",
    Range = {0, 10},
    Increment = 0.1,
    CurrentValue = 5,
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
    Name = "▶ Воспроизвести выбранный",
    Callback = function()
        if sound.SoundId ~= "" and sound.IsLoaded then
            sound:Play()
        else
            Rayfield:Notify({
                Title = "Не готово",
                Content = "Сначала выберите трек в списке (он должен загрузиться).",
                Duration = 3
            })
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

-- ============================================================
-- 7. ДИАГНОСТИКА (проверка воспроизведения)
-- ============================================================
MusicTab:CreateButton({
    Name = "🔍 Диагностика: проверить звук",
    Callback = function()
        -- Проверяем, может ли скрипт вообще воспроизвести простой звук
        local testSound = Instance.new("Sound")
        testSound.SoundId = "rbxassetid://91128030193066" -- Motor de Favela (проверенный ID)
        testSound.Volume = 5
        testSound.Parent = SoundService

        local loaded = testSound.Loaded:Wait(5)
        if loaded then
            testSound:Play()
            task.wait(1)
            if testSound.IsPlaying then
                Rayfield:Notify({
                    Title = "✅ Диагностика пройдена",
                    Content = "Звук воспроизводится. Проблема была в конкретных ID или загрузке.",
                    Duration = 5
                })
            else
                Rayfield:Notify({
                    Title = "⚠️ Звук загружен, но не играет",
                    Content = "Проверьте громкость Roblox/системы или настройки игры.",
                    Duration = 5
                })
            end
        else
            Rayfield:Notify({
                Title = "❌ Звук не загрузился",
                Content = "Возможно, аудио-ID заблокированы в вашем регионе или экзекутором.",
                Duration = 5
            })
        end

        task.wait(2)
        testSound:Destroy()
    end
})

-- ============================================================
-- 8. УВЕДОМЛЕНИЕ ПРИ СТАРТЕ
-- ============================================================
Rayfield:Notify({
    Title = "Готово",
    Content = "Выберите трек. Если не играет — нажмите 'Диагностика'.",
    Duration = 5
})
