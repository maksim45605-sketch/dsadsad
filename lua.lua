-- ============================================================
-- 1. ЗАГРУЗКА RAYFIELD
-- ============================================================
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local SoundService = game:GetService("SoundService")
local LocalPlayer = game:GetService("Players").LocalPlayer

-- ============================================================
-- 2. СПИСОК МУЗЫКИ (ID и названия с allthings.how)
-- ============================================================
local PhonkTracks = {
    {Name = "TOMA FUNK PHONK — Symphonk", ID = "129098116998483"},
    {Name = "ROBLOX PHONK — Misutra", ID = "136932193331774"},
    {Name = "FUNK FESTA — Killing Spree Beatz", ID = "103409297553965"},
    {Name = "67 KID PHONK — DRIFTGØD", ID = "125476440612900"},
    {Name = "DRIFT NIGHT PHONK (Car Motion Edit) — AT Musica", ID = "85735197482652"},
    {Name = "Rat Dance Phonk — RickyPedia", ID = "119598380829349"},
    {Name = "Lost Phonk — Swintro", ID = "139266399633943"},
    {Name = "SHADOW PHONK BRAZIL (Dark Atmosphere Edit) — AT Musica", ID = "77701977147898"},
    {Name = "TIKI TIKI FUNK (Sped Up) — PHONK G1RL", ID = "128510578554487"},
    {Name = "Miguel Phonk — Majestic Violin", ID = "92299938059573"},
    {Name = "Electronic, Drift Phonk, mix — Neon Driverx", ID = "76283967091256"},
    {Name = "Bouncy Trap House — Oro Loco", ID = "140158652733698"},
    {Name = "Silly Cat Vibes — Oro Loco", ID = "137296865428573"},
    {Name = "Tung Tung Tung Sahur Phonk — COWBELL REAPER", ID = "128438366056581"},
    {Name = "Football Edit – Phonk Trap — Love Sleep Repeat", ID = "140504265985079"},
    {Name = "MONTAGEM AURA — Menina de Brazil", ID = "126132092368935"},
    {Name = "Plants vs Zombies Phonk (Slowed) — Checo´s", ID = "108154450229025"},
    {Name = "Electronic, Drift Phonk, Agressive — Neon Driverx", ID = "102520218856474"},
    {Name = "MEGAPHONK — Lowifer", ID = "134434412138800"},
    {Name = "+100k AURA PHONK — SHAKA LE TIGRE", ID = "99979837873059"},
    {Name = "Yara Yara Ya Phonk — Beaver Boys", ID = "71659730326072"},
    {Name = "Eclipse Drift — SynthWavesZ", ID = "140215257631273"},
    {Name = "SIGMA ENERGY PHONK (Cold Aura Edit) — AT Musica", ID = "101382134303698"},
    {Name = "ACELERA (Brazilian Phonk) — FLEXUS", ID = "131866006114988"},
    {Name = "Funny Dance — Oro Loco", ID = "138915681911522"},
    {Name = "#phonkmusic — PHONK ROYALTY FREE", ID = "139777823649977"},
    {Name = "PHONK SOMBRIO — NOXDRIFT", ID = "138178180069464"},
    {Name = "No Batidao Funk 2 (Super Slowed) — DeshoDesh", ID = "136674057014960"},
    {Name = "BRAZILIAN PHONK — Maxlow", ID = "135862064486942"},
    {Name = "Goofy Song — Oro Loco", ID = "128598190743578"},
    {Name = "つるのおと (Tsuru no Oto) — WA-GIRL FUNK", ID = "129794577122360"},
    {Name = "Brainrot carnival song (brazilian phonk) — RocViBabot", ID = "71551309767068"},
    {Name = "MONTAGEM MIAU — Penelope Speed", ID = "118659968747915"},
    {Name = "HYDERABADI PHONK (MARFA STYLE) — Dj Nikhil Martyn", ID = "140691985128867"},
    {Name = "TIKI TIKI FUNK — PHONK G1RL", ID = "127741614429245"},
    {Name = "TIKI TIKI FUNK (Ultra Slowed) — PHONK G1RL", ID = "71044023212052"},
    {Name = "Aura Phonk — Young Kapusta", ID = "134289279929880"},
    {Name = "ROBLOX GIGACHAD PHONK — Misutra", ID = "134366188285514"},
    {Name = "BASS BOOSTED DRIVE — Oro Loco", ID = "118959016267248"},
    {Name = "MOG PHONK — SHAKA LE TIGRE", ID = "135822443550596"},
    {Name = "Viral Football Edit Phonk — Love Sleep Repeat", ID = "133872159686728"},
    {Name = "Katseye Phonk Song — BENJIxScarlett", ID = "95924518033822"},
    {Name = "Urban Mirage – Night Drive Edit — Phonkon", ID = "139904111224548"},
    {Name = "Polish Cow Phonk — Gaff", ID = "73460666355457"},
    {Name = "GYM PHONK — NOXDRIFT", ID = "125080074540092"},
    {Name = "TUFF Kai Interruption Phonk — TFM", ID = "81870732518336"},
    {Name = "SIXSEVEN 67 PHONK ANTHEM (BROOKHAVEN) — Ondas Elétricas", ID = "101554751678049"},
    {Name = "Tiki Tiki Phonk — Beaver Boys", ID = "79809540018497"},
    {Name = "BRAINROT DISCO FUNK — R1R2 Phonk", ID = "114525275626826"},
    {Name = "EMOTIONAL PHONK BRAZIL (Sad Mood Edit) — AT Musica", ID = "79029575185337"},
    {Name = "The Final Phonk — Perfect Time Music", ID = "14145620056"},
    {Name = "STREET PHONK BRAZIL (Urban Edit Vibe) — AT Musica", ID = "108607548201778"},
    {Name = "TACA TACA — DJ OSSx", ID = "101629015659662"},
    {Name = "SIGMA BOY PHONK — Oro Loco", ID = "84911925564617"},
    {Name = "Cat Dance — Oro Loco", ID = "133761848795389"},
    {Name = "Blackhole Drift — SynthWavesZ", ID = "108699856930457"},
    {Name = "BLOODY! FUNK — Phonkholic", ID = "136350225160627"},
    {Name = "MONTAGEM TOKYOKAI — AKAZAKO", ID = "94766137797144"},
    {Name = "VERITY PHONK (ESPAÑOL) — Disan Beat", ID = "76085172292001"},
    {Name = "Breakcore Phonky — Kiddo Senshi", ID = "73432582424998"},
    {Name = "THE AURA FARMER PHONK (SPEDUP) — FXZL", ID = "87887037671976"},
    {Name = "Gym Football Phonk Motivation — Love Sleep Repeat", ID = "129870811738706"},
    {Name = "Blood on the Asphalt — Aero Phonk", ID = "140439256760765"},
    {Name = "Montagem Abnormal Phonk Funk — WorldViber", ID = "101084171048004"},
    {Name = "Keys O Algo Phonk — Los Enchilosos", ID = "86796660054616"},
    {Name = "Ghost Lane — Khai GOD", ID = "114788894326738"},
    {Name = "Bateu no Chão — Khai GOD", ID = "135308245173695"},
    {Name = "GOOD GIRL FUNK (Nightcore) — Phonkholic", ID = "116709346800322"},
    {Name = "ともしび (Tomoshibi) — WA-GIRL FUNK", ID = "131871007077936"},
    {Name = "Goosebumps All Over (Brazilian phonk & Phonk) — Lil Rapjoke", ID = "132045045896336"},
    {Name = "WXLF FUNK — Phonkholic", ID = "114286364643729"},
    {Name = "Shadow Drive (Super Slowed) — JG Solanki", ID = "106898034862737"},
    {Name = "Montagem Brazilian Funk — Phonkholic", ID = "137032467545645"},
    {Name = "Animal Dance — Oro Loco", ID = "138595535774575"},
    {Name = "Montagem Supersonic — Z City Phonk", ID = "134653609966867"},
    {Name = "HUSS HUSS HUSS PHONK (funk) — BENJIxScarlett", ID = "89458424805724"},
    {Name = "Looksmaxxing Phonk — Viral Media International", ID = "109193526741389"},
    {Name = "Brr Brr Patapim Phonk (Nightcore edit) — COWBELL REAPER", ID = "114036997185404"},
    {Name = "REVENGE MODE PHONK (Comeback Energy Edit) — AT Musica", ID = "123808416160601"},
    {Name = "LOSER — Lowifer", ID = "87617522673082"},
    {Name = "Cangaceiro Phonk — The Mood Menu", ID = "114379147725581"},
    {Name = "COWBELL GLITCH | FUNK BRAZIL | DRIFT PHONK — Kellee Viren", ID = "98318844733089"},
    {Name = "DRILL TRAP PHONK RAP — ViralStation", ID = "134727517541596"},
    {Name = "(Phonk)Korean Team USA world Cup Victory song — DJ OSSx", ID = "110827417177309"},
    {Name = "Football Skills Edit with Phonk — Love Sleep Repeat", ID = "126617625293761"},
    {Name = "Love Me (chill phonk) — CensorWorldRecord", ID = "120807241118295"},
    {Name = "HUSS HUSS HUSS PHONK — GX NITIN", ID = "90398999402771"},
    {Name = "No Batidao Phonk 2 (Ultra Slowed) — DeshoDesh", ID = "92040177250773"},
    {Name = "GTA VI PHONK — DRIFTGØD", ID = "138379169654146"},
    {Name = "Jolly Old Saint Nick PHONK — BENJIxScarlett", ID = "118568655999628"},
    {Name = "DOMINA O CHÃO — CAMISA 7 (Brazilian Phonk Edit) — T0XYNE", ID = "134963769179342"},
    {Name = "PHONKGINE 22 (Cyber Pulse Theme) — BLACKHOLE", ID = "109662743902778"},
    {Name = "Phonky (Sped Up) — Dj Cutman", ID = "97629730101921"},
    {Name = "Noite do Capim (Brazilian Phonk) — Officer Phonk", ID = "96688874266744"},
}

-- ============================================================
-- 3. ОКНО RAYFIELD
-- ============================================================
local Window = Rayfield:CreateWindow({
    Name = "Phonk Music Player",
    LoadingTitle = "Загрузка...",
    LoadingSubtitle = "Phonk список",
})

local MusicTab = Window:CreateTab("Музыка")

-- Создаём Sound объект (один, переиспользуется)
local old = SoundService:FindFirstChild("PhonkMusic")
if old then old:Destroy() end

local sound = Instance.new("Sound")
sound.Name = "PhonkMusic"
sound.Volume = 1
sound.Looped = true
sound.Parent = SoundService

-- Выпадающий список с названиями
local trackNames = {}
for _, track in ipairs(PhonkTracks) do
    table.insert(trackNames, track.Name)
end

local selectedTrack = nil

MusicTab:CreateDropdown({
    Name = "Выбери трек",
    Options = trackNames,
    CurrentOption = trackNames[1],
    Flag = "TrackDropdown",
    Callback = function(option)
        selectedTrack = option
        for _, track in ipairs(PhonkTracks) do
            if track.Name == option then
                sound.SoundId = "rbxassetid://" .. track.ID
                sound:Play()
                Rayfield:Notify({
                    Title = "Сейчас играет",
                    Content = track.Name,
                    Duration = 3
                })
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
    Content = "Выбери трек в выпадающем списке — музыка заиграет.",
    Duration = 5
})
