-- Shared configuration. Replace asset IDs only with assets you own or may use.
local Config = {}

Config.Version = "1.0.0"
Config.RemoteFolderName = "ObsidianRemotes"
Config.LiteDefault = false
Config.Cooldowns = { Transform = 2, Ability = 5 }
Config.AbilityRange = 70
Config.AbilityDamage = 12 -- deliberately modest, server controlled
Config.AbilityRadius = 10
Config.MaxTargetsPerCast = 8
Config.EffectLifetime = 0.55

-- Empty IDs are intentional; set IDs in Studio only after confirming rights.
Config.Assets = {
    Sounds = { Transform = "", Ability = "", Ambient = "" },
    Animations = { Walk = "", Transform = "", Ability = "" },
}

Config.Characters = {
    Venom = { color = Color3.fromRGB(25, 28, 30), accent = Color3.fromRGB(190, 205, 210), title = { en = "Venom", ru = "Веном", kg = "Веном" }, ability = { en = "Symbiote pulse", ru = "Импульс симбиота", kg = "Симбиот импульсу" } },
    Carnage = { color = Color3.fromRGB(100, 15, 25), accent = Color3.fromRGB(255, 70, 82), title = { en = "Carnage", ru = "Карнаж", kg = "Карнаж" }, ability = { en = "Crimson burst", ru = "Багровый импульс", kg = "Кыпкызыл толкун" } },
    ShadowDemon = { color = Color3.fromRGB(30, 20, 48), accent = Color3.fromRGB(160, 95, 235), title = { en = "Shadow Demon", ru = "Теневой демон", kg = "Көлөкө жини" }, ability = { en = "Shadow wave", ru = "Волна тени", kg = "Көлөкө толкуну" } },
    TheEye = { color = Color3.fromRGB(18, 35, 44), accent = Color3.fromRGB(65, 210, 225), title = { en = "The Eye", ru = "Глаз", kg = "Көз" }, ability = { en = "Vision pulse", ru = "Импульс зрения", kg = "Көрүү импульсу" } },
    BackroomsEntity = { color = Color3.fromRGB(82, 75, 40), accent = Color3.fromRGB(220, 202, 105), title = { en = "Backrooms Entity", ru = "Сущность закулисья", kg = "Арткы бөлмөнүн жандыгы" }, ability = { en = "Dread pulse", ru = "Импульс тревоги", kg = "Коркунуч толкуну" } },
    GhostRider = { color = Color3.fromRGB(48, 28, 22), accent = Color3.fromRGB(255, 125, 40), title = { en = "Ghost Rider", ru = "Призрачный гонщик", kg = "Арбак чабандес" }, ability = { en = "Spirit flare", ru = "Духовная вспышка", kg = "Рух жалыны" } },
    Slenderman = { color = Color3.fromRGB(30, 40, 36), accent = Color3.fromRGB(125, 190, 150), title = { en = "Slenderman", ru = "Слендермен", kg = "Слендермен" }, ability = { en = "Mist pulse", ru = "Импульс тумана", kg = "Туман импульсу" } },
    VoidGod = { color = Color3.fromRGB(24, 17, 43), accent = Color3.fromRGB(120, 95, 255), title = { en = "Void God", ru = "Бог пустоты", kg = "Боштуктун кудайы" }, ability = { en = "Void pulse", ru = "Импульс пустоты", kg = "Боштук импульсу" } },
}

Config.Text = {
    en = { title = "OBSIDIAN", subtitle = "HYBRID HUB  •  CREATOR MODE", select = "CHARACTERS", transform = "TRANSFORM", ability = "CAST ABILITY", settings = "SETTINGS", lite = "Lite effects", language = "Language", close = "Close", status = "Ready", transformed = "Transformed", default = "Default form", error = "Action unavailable", help = "Q transform  •  E ability  •  Mobile buttons below" },
    ru = { title = "ОБСИДИАН", subtitle = "ГИБРИДНАЯ ПАНЕЛЬ  •  РЕЖИМ СОЗДАТЕЛЯ", select = "ПЕРСОНАЖИ", transform = "ПРЕОБРАЖЕНИЕ", ability = "СПОСОБНОСТЬ", settings = "НАСТРОЙКИ", lite = "Лёгкие эффекты", language = "Язык", close = "Закрыть", status = "Готово", transformed = "Форма изменена", default = "Обычная форма", error = "Действие недоступно", help = "Q — форма  •  E — способность  •  Кнопки для телефона ниже" },
    kg = { title = "ОБСИДИАН", subtitle = "ГИБРИД ПАНЕЛИ  •  ЖАРАТУУЧУ РЕЖИМИ", select = "КААРМАНДАР", transform = "ӨЗГӨРҮҮ", ability = "ЖӨНДӨМ", settings = "ЖӨНДӨӨЛӨР", lite = "Жеңил эффекттер", language = "Тил", close = "Жабуу", status = "Даяр", transformed = "Форма өзгөрдү", default = "Кадимки форма", error = "Аракет жеткиликсиз", help = "Q — форма  •  E — жөндөм  •  Телефон баскычтары төмөндө" },
}

return Config
