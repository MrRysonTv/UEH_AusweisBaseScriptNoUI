Config = {}

-- ############################################################
-- ## Allgemein
-- ############################################################
Config.Debug = false
Config.EnableScript = true

-- ############################################################
-- ## Anzeige Einstellungen
-- ############################################################
Config.DisplayMode = "chat"        -- "chat" (später erweiterbar: "3d" oder "nui")
Config.MaxDistance = 10.0          -- Distanz für /id (Nearby Broadcast)
Config.DisplayCooldownMs = 2500    -- Cooldown pro Spieler

-- ############################################################
-- ## Welche Felder sollen angezeigt werden?
-- ############################################################
Config.ShowFirstLastName = true
Config.ShowDateOfBirth = true
Config.ShowSex = true             -- abhängig von deiner ESX identity implementation
Config.ShowHeight = false         -- optional
Config.ShowJob = true
Config.ShowJobGrade = true

-- ############################################################
-- ## Texte / Format
-- ############################################################
Config.Title = "🪪 Ausweis"
Config.ChatPrefix = "^3[ID]^7"     -- GTA Chat Colors (optional)
Config.UnknownValue = "unbekannt"

-- ############################################################
-- ## Sicherheit / Anti-Spam
-- ############################################################
Config.AllowShowIdCommand = true  -- /showid erlauben?
Config.RequireTargetNearby = true -- Ziel muss nahe sein
Config.TargetMaxDistance = 4.0    -- Distanz für /showid
