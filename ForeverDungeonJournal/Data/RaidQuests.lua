-- Raid quest overlays (AtlasLoot raid import ships quests = {}).
-- Head turn-ins + legendary starters verified against Questie RavenPack.
local ADDON_NAME, FDJ = ...
FDJ = FDJ or _G.ForeverDungeonJournal_NS
FDJ.DB = FDJ.DB or {}

local function EnsureQuests(page, list)
    local d = page and FDJ.DB[page]
    if not d then return end
    if type(d.quests) ~= "table" then d.quests = {} end
    if #d.quests > 0 then return end
    d.quests = list
end

-- Onyxia head turn-ins (item starts quest). Follow-ups stay in Questie chains.
EnsureQuests("Onyxia's Lair", {
    {
        id = 7495,
        name = "Victory for the Alliance",
        faction = "Alliance",
        level = 60,
        requires = 60,
        objective = "Take the Head of Onyxia to Highlord Bolvar Fordragon in Stormwind.",
        pickup = "Head of Onyxia (Alliance) — drops from Onyxia",
        turnin = "Highlord Bolvar Fordragon, Stormwind Keep",
        note = "Item start: Head of Onyxia. Continues to Celebrating Good Times (7496).",
        noteItem = {18423, "Head of Onyxia", 4, "Dropped by: Onyxia"},
        rewardSummary = "Onyxia hide rewards / celebration follow-up",
    },
    {
        id = 7490,
        name = "Victory for the Horde",
        faction = "Horde",
        level = 60,
        requires = 60,
        objective = "Take the Head of Onyxia to Thrall in Orgrimmar.",
        pickup = "Head of Onyxia (Horde) — drops from Onyxia",
        turnin = "Thrall, Orgrimmar",
        note = "Item start: Head of Onyxia. Continues to For All To See (7491).",
        noteItem = {18422, "Head of Onyxia", 4, "Dropped by: Onyxia"},
        rewardSummary = "Onyxia hide rewards / celebration follow-up",
    },
    {
        id = 7509,
        name = "The Forging of Quel'Serrar",
        faction = "Both",
        level = 60,
        requires = 60,
        objective = "Get Onyxia to breathe on the Unfired Ancient Blade, then drive the heated blade into her corpse.",
        pickup = "Lorekeeper Lydros, Dire Maul (after Unforged Seal of Ascension chain)",
        turnin = "Lorekeeper Lydros, Dire Maul",
        note = "Legendary sword quest finished inside Onyxia's Lair. Starts from Dire Maul Shen'dralar.",
        rewardSummary = "Quel'Serrar",
    },
})

-- Nefarian head turn-ins
EnsureQuests("Blackwing Lair", {
    {
        id = 7781,
        name = "The Lord of Blackrock",
        faction = "Alliance",
        level = 60,
        requires = 60,
        objective = "Return the Head of Nefarian to Highlord Bolvar Fordragon in Stormwind.",
        pickup = "Head of Nefarian (Alliance) — drops from Nefarian",
        turnin = "Highlord Bolvar Fordragon, Stormwind Keep",
        note = "Item start. Continues to Field Marshal Afrasiabi (7782).",
        noteItem = {19003, "Head of Nefarian", 4, "Dropped by: Nefarian"},
        rewardSummary = "Nefarian head celebration rewards",
    },
    {
        id = 7783,
        name = "The Lord of Blackrock",
        faction = "Horde",
        level = 60,
        requires = 60,
        objective = "Return the Head of Nefarian to Thrall in Orgrimmar.",
        pickup = "Head of Nefarian (Horde) — drops from Nefarian",
        turnin = "Thrall, Orgrimmar",
        note = "Item start. Continues to Overlord Runthak / celebration follow-up (7784).",
        noteItem = {19002, "Head of Nefarian", 4, "Dropped by: Nefarian"},
        rewardSummary = "Nefarian head celebration rewards",
    },
})

-- Legendary: Thunderfury (bindings drop in MC; vessel quest is outdoor)
EnsureQuests("Molten Core", {
    {
        id = 7785,
        name = "Examine the Vessel",
        faction = "Both",
        level = 60,
        requires = 60,
        objective = "Examine the Vessel of Rebirth and return it to Highlord Demitrian.",
        pickup = "Vessel of Rebirth — from Highlord Demitrian (Silithus) after both Bindings of the Windseeker",
        turnin = "Highlord Demitrian, Silithus",
        note = "Legendary Thunderfury chain. Bindings of the Windseeker drop from Garr and Baron Geddon in Molten Core.",
        rewardSummary = "Leads to Thunderfury, Blessed Blade of the Windseeker",
    },
    {
        id = 7787,
        name = "Rise, Thunderfury!",
        faction = "Both",
        level = 60,
        requires = 60,
        objective = "Present the Dormant Wind Kissed Blade to Highlord Demitrian.",
        pickup = "Dormant Wind Kissed Blade — after Elemental Lords / Demitrian chain",
        turnin = "Highlord Demitrian, Silithus",
        note = "Final step of Thunderfury. Eye of Sulfuras (Sulfuras legendary hammer) is a Ragnaros loot craft, not a quest.",
        rewardSummary = "Thunderfury, Blessed Blade of the Windseeker",
    },
})

-- Legendary: Atiesh (splinters in Naxx)
EnsureQuests("Naxxramas", {
    {
        id = 9250,
        name = "Frame of Atiesh",
        faction = "Both",
        level = 60,
        requires = 60,
        objective = "Find someone who will help recover the last pieces of the staff and cleanse it.",
        pickup = "Frame of Atiesh — after combining 40 Splinters of Atiesh from Naxxramas",
        turnin = "Anachronos / Caverns of Time chain",
        note = "Legendary Atiesh chain. Splinters of Atiesh drop from Naxx bosses; Base/Staff Head finish the staff.",
        noteItem = {22727, "Frame of Atiesh", 5, "Combined from Splinters of Atiesh"},
        rewardSummary = "Leads to Atiesh, Greatstaff of the Guardian",
    },
})
