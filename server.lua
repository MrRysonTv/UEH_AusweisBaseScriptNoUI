-- ############################################################
-- ## Uhrig ID Card - SERVER (ESX)
-- ## Verantwortlich für: ESX Daten holen, Distanzcheck, Events
-- ############################################################

local ESX = exports['es_extended']:getSharedObject()

-- Debug helper
local function dbg(msg)
    if Config.Debug then
        print(("[UHRIG][IDCARD][SERVER] %s"):format(msg))
    end
end

-- ############################################################
-- ## Helper: Identity Daten aus ESX ziehen
-- ## Hinweis: Je nach ESX Identity (esx_identity) können Felder variieren.
-- ############################################################
local function buildIdentityPayload(xPlayer)
    local data = {}

    -- Name (ESX Legacy: getName() liefert meist Vorname+Nachname)
    local fullName = xPlayer.getName and xPlayer.getName() or nil

    data.fullName = fullName or Config.UnknownValue

    -- Optional: Identity Felder (nur wenn vorhanden)
    local vars = xPlayer.get and xPlayer.get() or {}

    -- Manche ESX identity setzen z.B. "firstName", "lastName", "dateofbirth", "sex", "height"
    data.dateofbirth = vars.dateofbirth or vars.dateOfBirth or Config.UnknownValue
    data.sex = vars.sex or Config.UnknownValue
    data.height = vars.height or Config.UnknownValue

    -- Job
    local job = xPlayer.getJob and xPlayer.getJob() or nil
    if job then
        data.jobLabel = job.label or job.name or Config.UnknownValue
        data.gradeLabel = (job.grade_label or job.gradeLabel or tostring(job.grade or "")) or Config.UnknownValue
    else
        data.jobLabel = Config.UnknownValue
        data.gradeLabel = Config.UnknownValue
    end

    return data
end

-- ############################################################
-- ## Helper: Distanz zwischen zwei Spielern
-- ############################################################
local function getDistance(a, b)
    local pedA = GetPlayerPed(a)
    local pedB = GetPlayerPed(b)
    if not pedA or not pedB then return 9999.0 end

    local ca = GetEntityCoords(pedA)
    local cb = GetEntityCoords(pedB)
    return #(ca - cb)
end

-- ############################################################
-- ## /id -> zeigt Ausweis allen in Nähe
-- ############################################################
RegisterCommand("id", function(source)
    if not Config.EnableScript then return end

    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end

    local payload = buildIdentityPayload(xPlayer)

    -- alle Spieler holen
    local players = ESX.GetPlayers()
    for _, pid in ipairs(players) do
        if pid ~= source then
            if getDistance(source, pid) <= Config.MaxDistance then
                TriggerClientEvent("uhrig_idcard:show", pid, source, payload)
            end
        else
            -- Der Spieler selbst sieht es auch (optional)
            TriggerClientEvent("uhrig_idcard:show", pid, source, payload)
        end
    end
end, false)

-- ############################################################
-- ## /showid [id] -> zeigt Ausweis gezielt einem Spieler
-- ############################################################
RegisterCommand("showid", function(source, args)
    if not (Config.EnableScript and Config.AllowShowIdCommand) then return end

    local target = tonumber(args[1] or "")
    if not target then
        TriggerClientEvent("chat:addMessage", source, { args = { Config.ChatPrefix, "Nutzung: /showid [SpielerID]" } })
        return
    end

    if Config.RequireTargetNearby then
        if getDistance(source, target) > Config.TargetMaxDistance then
            TriggerClientEvent("chat:addMessage", source, { args = { Config.ChatPrefix, "Spieler ist nicht in deiner Nähe." } })
            return
        end
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end

    local payload = buildIdentityPayload(xPlayer)
    TriggerClientEvent("uhrig_idcard:show", target, source, payload)
    TriggerClientEvent("uhrig_idcard:show", source, source, payload)
end, false)
