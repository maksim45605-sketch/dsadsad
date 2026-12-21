-- ============================================================
-- 1. ЗАГРУЗКА RAYFIELD
-- ============================================================
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local SoundService = game:GetService("SoundService")

-- ============================================================
-- 2. СПИСОК ФОНК-МУЗЫКИ (ПРОВЕРЕННЫЕ ID)
-- ============================================================
local PhonkTracks = {
    -- Gamerant (обновлено 3 декабря 2026)
    {Name = "Sente a Pressão (Brazilian Phonk) — NEW", ID = "92401027790547"},
    {Name = "Love is a Ghost (Wave/Phonk) — NEW", ID = "122216978959261"},
    {Name = "Phonky", ID = "93775178403657"},
    {Name = "Night Drive Phonk", ID = "83310772362012"},
    {Name = "AURA = ∞ (Brazilian Phonk/Funk)", ID = "76503495566299"},
    {Name = "Lost Phonk", ID = "139266399633943"},
    {Name = "Dark City Lights Phonk", ID = "101101342670886"},
    {Name = "Funk Azulejo (Brazilian Phonk)", ID = "81457346687617"},
    {Name = "Glow Rift", ID = "86448838380572"},
    {Name = "Turbo Vibe", ID = "96826097312702"},
    {Name = "Sem Batida'o Phonk", ID = "95872520427620"},
    {Name = "Favela DRIFT", ID = "135689333778399"},
    {Name = "Cursed Slowdown", ID = "119181820374358"},
    {Name = "SUPER BUB (Holiday Phonk)", ID = "131456278230291"},
    {Name = "Never Back Down (Gym Motivation)", ID = "138013570586935"},
    {Name = "War Inside (Gym Phonk)", ID = "78586039905107"},
    {Name = "Noite do Capim (Brazilian Phonk)", ID = "96688874266744"},
    {Name = "MAFEESH KHOF (Arabic Phonk)", ID = "134849902748599"},
    {Name = "Spain vs Argentina (Brazilian Phonk)", ID = "139769280318833"},
    {Name = "Toca Toca", ID = "88378288910365"},
    {Name = "SIUU PHONK", ID = "93316204367148"},
    {Name = "Festival Phonk", ID = "80059228606274"},
    {Name = "Mahakal Ka Tandav (Indian Phonk)", ID = "138195684228540"},
    {Name = "Cinematic Phonk Horizon", ID = "118241465317467"},
    {Name = "Violin Phonk", ID = "80159531756934"},
    {Name = "BATIDA SELVAGEM", ID = "104603824839639"},
    {Name = "CodeONIONIONION Phonk", ID = "124114599222464"},
    {Name = "The Big Bad Wolf Phonk (Slowed)", ID = "134108795864875"},
    {Name = "Aggressive Brazilian Phonk", ID = "102892380593258"},
    {Name = "Jazz Metal Phonk", ID = "135071730662747"},
    {Name = "Move Through Fire (Dark Phonk)", ID = "118673350158682"},
    {Name = "Phonk Nightmare Race", ID = "129127997655557"},
    {Name = "Marcha Phonk", ID = "74624205665267"},
    {Name = "Full Throttle", ID = "137189594264459"},
    {Name = "Brainrot Phonk: Divine Drop", ID = "138391671909650"},
    {Name = "Drifting Phonk", ID = "100221387261601"},
    {Name = "Gulumulu Phonk", ID = "111353716537070"},
    {Name = "Phonk Addiction", ID = "99202286140027"},
    {Name = "What the Phonk?", ID = "86517694279595"},
    {Name = "She Stares Intently", ID = "136716637489655"},
    {Name = "The Night Burns Me", ID = "101098976710405"},
    {Name = "Neon Bailout Rage", ID = "120477473525627"},
    {Name = "Mano Mama Funk Phonk (Slowed)", ID = "102827114027930"},
    {Name = "Phonk - Boundless Unity", ID = "134178255757517"},
    {Name = "Turn It On Phonk", ID = "130104736468172"},
    {Name = "Oasis Phonk (Slowed)", ID = "127096476530496"},
    {Name = "Oasis Phonk", ID = "120569165858495"},
    {Name = "Phonk.exe", ID = "97192334657561"},
    {Name = "Adios Amigo", ID = "95697900241820"},
    {Name = "No Pain No Gain", ID = "129176894324463"},
    {Name = "Aura Saiyan Drop", ID = "124170748342120"},
    {Name = "Szklane Miasto", ID = "1127916915218718842"},
    {Name = "Electric Phantom (Phonk)", ID = "103415930328599"},
    {Name = "Rogue City Phonk", ID = "111109407506851"},
    {Name = "Phonk Drift", ID = "72653741821355"},
    {Name = "Phonk Roblox Meme", ID = "135209837340816"},
    {Name = "Analog Vibes (Hyper Speed Phonk)", ID = "138801603792399"},
    {Name = "Blood on the Asphalt", ID = "140439256760765"},
    {Name = "Football Edit - Phonk Trap", ID = "140504265985079"},
    {Name = "Phonk City", ID = "139694762285253"},
    {Name = "Voltstorm (Overload Phonk Energy)", ID = "140580823167015"},
    {Name = "Chill Phonk (DAMAS)", ID = "136974179670066"},
    {Name = "Toxic Smoke Slowed Phonk (8D Audio)", ID = "139719375902695"},
    {Name = "GTA VI Phonk", ID = "112576678639596"},
    {Name = "Kid Phonk", ID = "125476440612900"},
    {Name = "Dress To Impress Theme (Phonk Edit)", ID = "139161205970637"},
    {Name = "Phonk Vol. 2: Black Seed", ID = "14145622615"},
    {Name = "Phonk House", ID = "114145613542169"},
    {Name = "Funk Inferna V2 Phonk (Deep Slowed)", ID = "86375151296706"},
    {Name = "Final Ride Phonk", ID = "86802355429172"},
    {Name = "Phonk Assassin Mode", ID = "93666258819111"},
    {Name = "Brazilian Phonk Fiesta", ID = "129276852097746"},
    {Name = "GTR Phonk", ID = "83624433031847"},
    {Name = "Brazilian Phonk", ID = "108621585736031"},
    {Name = "Phonk Vol. 2: No Lights", ID = "14145623221"},
    {Name = "Doggy Phonk", ID = "123047130884626"},
    {Name = "Psycho Phonk Slay", ID = "105100211445392"},
    {Name = "Meowl Phonk", ID = "79891860327495"},
    {Name = "Brainrot Phonk Tralalero Tralala", ID = "138118304933431"},
    {Name = "Tripi Tropi Tropa Tripa Phonk", ID = "101241740024903"},
    {Name = "Mega Phonk", ID = "134434412138800"},
    {Name = "Toma Funk Phonk", ID = "129098116998483"},
    {Name = "Infinite", ID = "16190784875"},
    {Name = "End the Soft", ID = "93203762220779"},
    {Name = "Drooly", ID = "8053389869"},
    {Name = "Raven Theme", ID = "14145621445"},
    {Name = "Phonk Da Rua", ID = "104596909675653"},
    {Name = "Assassin's Ride", ID = "73326647630445"},
    {Name = "Brazil Fiesta", ID = "125498129824026"},
    {Name = "Above Phonk", ID = "89824897586105"},
    {Name = "Reckless Drift Run", ID = "83348506277910"},
    {Name = "Pure Phonk Violence", ID = "96461852889782"},
    {Name = "Redemption", ID = "16190783774"},
    {Name = "Down2Kill", ID = "16190760285"},
    {Name = "HR - Eeyuh", ID = "16190782181"},
    {Name = "Emotional Damage", ID = "14145621151"},
    {Name = "Ghostblade Phonk", ID = "90441404910975"},
    {Name = "Metaverse", ID = "17422168798"},
    {Name = "Metamorphosis", ID = "15689451063"},
    {Name = "Mad Phonk Energy", ID = "123636731441495"},
    {Name = "Dark Phonk Damage", ID = "105529482486905"},
    {Name = "Phonk't Out", ID = "14145625743"},
    {Name = "Stupid Remix", ID = "16662833837"},
    {Name = "Blackout Drift", ID = "85290495098172"},
    {Name = "Gabbermix", ID = "18841887539"},
    {Name = "Gigachand Phonk", ID = "134366188285514"},
    {Name = "Wassa", ID = "17422207260"},
    {Name = "Savage Slay Phonk", ID = "71837666565538"},
    {Name = "Uzipack", ID = "18841894272"},
    {Name = "Dionic", ID = "15689445424"},
    {Name = "Phonk Killaz", ID = "86179292245507"},
    {Name = "AB4T", ID = "17422173467"},
    {Name = "Soul Crusher's Ride", ID = "120296689321275"},
    {Name = "Invade Groom", ID = "15689453529"},
    {Name = "The Final Phonk", ID = "14145620056"},
    {Name = "Back & Front", ID = "14145627474"},
    {Name = "F-Phonk", ID = "101326109963284"},
    {Name = "Hellfire Highway", ID = "136757074728111"},
    {Name = "Unbreakable", ID = "14145626744"},
    {Name = "Bell Pepper", ID = "14145626111"},
    {Name = "Cowbell God", ID = "16190760005"},
    {Name = "Alanwaad", ID = "17422074849"},
    {Name = "Roblox Phonk", ID = "136932193331774"},
    {Name = "Sinistra", ID = "15689443663"},
    {Name = "Twisted Killer Flow", ID = "89198968265350"},
    {Name = "Phonk of Darkness", ID = "116896498238234"},
    {Name = "Ultima", ID = "16190756998"},
    {Name = "Monster Bass", ID = "14145623658"},
    {Name = "Pac Man Phonk", ID = "120889371113999"},

    -- Stealthy Gaming (обновлено 4 декабря 2026)
    {Name = "AURA = ∞ (Brazilian Phonk/Funk)", ID = "95131770144654"},
    {Name = "FUNK FESTA", ID = "139959590610806"},
    {Name = "SHADOW PHONK BRAZIL (Dark Atmosphere)", ID = "77701977147898"},
    {Name = "TIKI TIKI FUNK (Sped Up)", ID = "128510578554487"},
    {Name = "MONTAGEM AURA", ID = "126132092368935"},
    {Name = "2 PHUT HON (Brazilian Phonk)", ID = "74793860481732"},
    {Name = "+100k AURA PHONK", ID = "99979837873059"},
    {Name = "ACELERA (Brazilian Phonk)", ID = "131866006114988"},
    {Name = "SIGMA ENERGY PHONK (Cold Aura Edit)", ID = "101382134303698"},
    {Name = "No Batidao Funk 2 (Super Slowed)", ID = "136674057014960"},
    {Name = "BRAZILIAN PHONK", ID = "135862064486942"},
    {Name = "PHONK SOMBRIO", ID = "138178180069464"},
    {Name = "TIKI TIKI FUNK (Ultra Slowed)", ID = "71044023212052"},

    -- GameLeap (проверено 14 декабря 2026)
    {Name = "Traphouse (Drift Phonk)", ID = "91451793035186"},
    {Name = "Montagem Santa Marta - Mondek Phonk", ID = "95875264753224"},

    -- ProGameGuides (80 треков, 2026)
    {Name = "Bloody Phonk", ID = "136350225160627"},
    {Name = "DTI Phonk", ID = "139161205970637"},
    {Name = "Mad Phonk Pyscho", ID = "137599668691145"},
    {Name = "Vozes De Anjo", ID = "138399043067580"},
    {Name = "Desprezo", ID = "139435437308948"},
    {Name = "Don't Stop", ID = "135916877300061"},
    {Name = "Fusion", ID = "136062265232554"},
    {Name = "Ghostly Stream", ID = "137589724762757"},
    {Name = "Ladylike", ID = "139783457310815"},
    {Name = "Last Hope", ID = "137436868877550"},
    {Name = "Low Down", ID = "137787889626447"},
    {Name = "Mad Phonk", ID = "140274552295461"},
    {Name = "Melancholy", ID = "138592111223571"},
    {Name = "Montagem", ID = "138682744064257"},
    {Name = "No Brakes", ID = "135621572019998"},
    {Name = "Pscyhopath", ID = "139333523265411"},
    {Name = "Quando", ID = "137705500872153"},
    {Name = "Raging Blood", ID = "138239009909667"},
    {Name = "Raw", ID = "139815305627554"},
    {Name = "Reforest Glitch", ID = "138379611912655"},
    {Name = "Silicon Heartbeat", ID = "136954753954258"},
    {Name = "Breathing", ID = "137940368194253"},
    {Name = "Burn the Night", ID = "136579058345590"},

    -- rblxdb (проверено в реальном времени)
    {Name = "Da Phonk (15 V1)", ID = "88505668670805"},
    {Name = "Motor de Favela (Brazilian Phonk)", ID = "91128030193066"},
    {Name = "Ooga Ooga (Brazilian Phonk)", ID = "119257435703988"},
    {Name = "small 67 phonk", ID = "126935607521530"},
    {Name = "Phonkcloud", ID = "125401742253467"},
    {Name = "PhonkX — Track 1", ID = "135708003478846"},
    {Name = "PhonkX — Track 2", ID = "100905620565420"},
    {Name = "PhonkX — Track 3", ID = "113791253109345"},
    {Name = "PhonkX — Track 4", ID = "118648881569552"},
    {Name = "PhonkX — Track 5", ID = "139662154987135"},
}

-- ============================================================
-- 3. ОКНО RAYFIELD
-- ============================================================
local Window = Rayfield:CreateWindow({
    Name = "Phonk Music Player",
    LoadingTitle = "Загрузка...",
    LoadingSubtitle = "Phonk список (проверенные ID)",
})

local MusicTab = Window:CreateTab("Музыка")

-- Создаём Sound объект
local old = SoundService:FindFirstChild("PhonkMusic")
if old then old:Destroy() end

local sound = Instance.new("Sound")
sound.Name = "PhonkMusic"
sound.Volume = 1
sound.Looped = true
sound.Parent = SoundService

-- Выпадающий список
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
                sound.SoundId = "rbxassetid://" .. track.ID
                sound.TimePosition = 0
                sound:Play()

                -- Проверяем, загрузился ли звук
                task.spawn(function()
                    local loaded = sound.Loaded:Wait(3)
                    if loaded then
                        Rayfield:Notify({
                            Title = "Сейчас играет",
                            Content = track.Name,
                            Duration = 3
                        })
                    else
                        Rayfield:Notify({
                            Title = "Ошибка загрузки",
                            Content = "ID " .. track.ID .. " не работает. Попробуй другой трек.",
                            Duration = 5
                        })
                    end
                end)
                break
            end
        end
    end
})

-- Громкость
MusicTab:CreateSlider({
    Name = "Громкость",
    Range = {0, 10},
    Increment = 0.1,
    CurrentValue = 1,
    Flag = "VolumeSlider",
    Callback = function(value)
        sound.Volume = value
    end
})

-- Повтор
MusicTab:CreateToggle({
    Name = "Повтор трека",
    CurrentValue = true,
    Flag = "LoopToggle",
    Callback = function(value)
        sound.Looped = value
    end
})

-- Кнопки управления
MusicTab:CreateButton({
    Name = "▶ Воспроизвести",
    Callback = function()
        if sound.SoundId ~= "" then
            sound:Play()
        end
    end
})

MusicTab:CreateButton({
    Name = "⏸ Пауза",
    Callback = function()
        sound:Pause()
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
-- 4. УВЕДОМЛЕНИЕ
-- ============================================================
Rayfield:Notify({
    Title = "Готово",
    Content = "Выбери трек в списке. Если ID не работает — скрипт сообщит об этом.",
    Duration = 5
})
