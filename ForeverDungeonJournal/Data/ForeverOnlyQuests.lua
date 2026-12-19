-- Forever-only quest IDs that are not on RavenCraft (404 / absent from database.ravencraft.io).
-- Sleeping Bag + Deadmines Forever story confirmed missing; more Nowhere IDs from VERIFY_PLAN pass2b.
-- Do not auto-dump every ID missing from Questie — Raven customs may also be absent from the pack.
local ADDON_NAME, FDJ = ...
FDJ = FDJ or _G.ForeverDungeonJournal_NS

FDJ.FOREVER_ONLY_QUESTS = {
    -- Cozy Sleeping Bag (Forever seasonal / SoD-style chain)
    [79007] = true,
    [79008] = true,
    [79192] = true,
    [79974] = true,
    [79975] = true,
    [79976] = true,
    [79980] = true,
    -- Forever Deadmines storyline (not in RavenPack)
    [92742] = true,
    [92744] = true,
    [92745] = true,
    [92747] = true,
    [92748] = true,
    [92749] = true,
    [92750] = true,
    [92751] = true,
    [92752] = true,
    [92753] = true,
    [92819] = true,
    -- Rogue "C" Dead Drop jobs (Shadowfang / Scarlet) — nowhere on Raven
    [78261] = true,
    [78307] = true,
    [78676] = true,
    [78699] = true,
    -- An Alarming Request / Dalaran Forever intros
    [92432] = true,
    [92434] = true,
    [92457] = true,
    [92458] = true,
    [93680] = true,
    -- Rear Guard Patrol elite follow-up
    [92422] = true,
    [99156] = true,
    -- Shaman Tempest weapons (Horde 79442 + Alliance 96016 chain steps)
    [79442] = true,
    [79358] = true,
    [79360] = true,
    [79364] = true,
    [96016] = true,
    [96135] = true,
    [96264] = true,
    -- Agamaggan / Razorfen Downs Forever chain (Maraudon step)
    [92914] = true,
    [93016] = true,
    [93341] = true,
    [93394] = true,
    [93404] = true,
    [93594] = true,
    [93601] = true,
    [93604] = true,
    [96010] = true,
    [96018] = true,
    -- Old Ironforge / Underground Map Forever
    [96391] = true,
    [96393] = true,
    [96394] = true,
    [96395] = true,
}

function FDJ.IsForeverOnlyQuest(questID)
    questID = tonumber(questID)
    return questID and FDJ.FOREVER_ONLY_QUESTS and FDJ.FOREVER_ONLY_QUESTS[questID] and true or false
end
