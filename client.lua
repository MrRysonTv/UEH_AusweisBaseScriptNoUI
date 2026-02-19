-- ############################################################
-- ## Uhrig ID Card - CLIENT
-- ## Verantwortlich für: Darstellung (Chat) + Cooldown
-- ############################################################

local lastShownAt = 0

local function dbg(msg)
    if Config.Debug then
        print(("[UHRIG][IDCARD][CLIENT] %s"):format(msg))
    end
end

-- ############################################################
-- ## Helper: Chat Nachricht senden
-- ############################################################
local function chatLine(text)
    TriggerEvent("chat:addMessage", {
        args = { Config.ChatPrefix, text }
    })
end

-- ############################################################
-- ## Event: Ausweis anzeigen
-- ############################################################
RegisterNetEvent("uhrig_idcard:show", function(fromServerId, payload)
    if not Config.EnableScript then return end

    -- Anti-Spam Cooldown
    local now = GetGameTimer()
    if now - lastShownAt < (Config.DisplayCooldownMs or 2500) then
        return
    end
    lastShownAt = now

    local name = payload.fullName or Config.UnknownValue

    chatLine(("--- %s ---"):format(Config.Title))
    chatLine(("👤 Name: %s"):format(name))

    if Config.ShowDateOfBirth then
        chatLine(("🎂 Geburtsdatum: %s"):format(payload.dateofbirth or Config.UnknownValue))
    end

    if Config.ShowSex then
        chatLine(("⚧ Geschlecht: %s"):format(payload.sex or Config.UnknownValue))
    end

    if Config.ShowHeight then
        chatLine(("📏 Größe: %s"):format(payload.height or Config.UnknownValue))
    end

    if Config.ShowJob then
        if Config.ShowJobGrade then
            chatLine(("💼 Job: %s (%s)"):format(payload.jobLabel or Config.UnknownValue, payload.gradeLabel or Config.UnknownValue))
        else
            chatLine(("💼 Job: %s"):format(payload.jobLabel or Config.UnknownValue))
        end
    end

    chatLine(("Ausgestellt von Spieler: %s"):format(fromServerId))
end)
