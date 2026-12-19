--[[
  Raid attunement pages (real chains only — Questie RavenPack verified).
  Present: MC, Onyxia, BWL, Naxx, Tower of Karazhan, Emerald Sanctum (Into the Dream).
  Absent (no entry attune in pack — do not invent):
    ZG, AQ20, AQ40, World Bosses, LKH, Timbermaw Hold.
  Not entry attunes: ES 42005 "The Rift Calls" (legendary in-raid); 40963/41038 post-boss turn-ins.
]]
local FDJ = _G.ForeverDungeonJournal_NS
if not FDJ then return end

FDJ.RAID_ATTUNE_PAGES = FDJ.RAID_ATTUNE_PAGES or {}
FDJ.RAID_PAGES = FDJ.RAID_PAGES or {}

local MC_PAGE = "Molten Core Attunement"
local BWL_PAGE = "Blackwing Lair Attunement"
local NAXX_PAGE = "Naxxramas Attunement"
local TOWER_PAGE = "Tower of Karazhan Attunement"
local ES_PAGE = "Emerald Sanctum Attunement"
FDJ.MC_ATTUNE_PAGE = MC_PAGE
FDJ.BWL_ATTUNE_PAGE = BWL_PAGE
FDJ.NAXX_ATTUNE_PAGE = NAXX_PAGE
FDJ.TOWER_ATTUNE_PAGE = TOWER_PAGE
FDJ.ES_ATTUNE_PAGE = ES_PAGE
FDJ.MC_ATTUNE_QUEST = 7848
FDJ.BWL_ATTUNE_QUEST = 7761
FDJ.NAXX_ATTUNE_QUEST = 9123
FDJ.TOWER_ATTUNE_QUEST = 40829
FDJ.ES_ATTUNE_QUEST = 40962
FDJ.RAID_ATTUNE_PAGES[MC_PAGE] = true
FDJ.RAID_ATTUNE_PAGES[BWL_PAGE] = true
FDJ.RAID_ATTUNE_PAGES[NAXX_PAGE] = true
FDJ.RAID_ATTUNE_PAGES[TOWER_PAGE] = true
FDJ.RAID_ATTUNE_PAGES[ES_PAGE] = true
if FDJ.ONYXIA_PAGE then FDJ.RAID_ATTUNE_PAGES[FDJ.ONYXIA_PAGE] = true end

-- Locale strings (English UI only for new keys; match OnyxiaAttunement pattern)
do
    local strings = {
        enUS = {
            ATTUNE_MOLTEN_CORE = "Molten Core Attunement",
            ATTUNE_MOLTEN_CORE_TIP = "Attunement to the Core — unlocks Lothos Riftwaker's teleport into Molten Core.",
            ATTUNE_BWL = "Blackwing Lair Attunement",
            ATTUNE_BWL_TIP = "Blackhand's Command — Mark of Drakkisath unlocks the Orb of Command to Blackwing Lair.",
            ATTUNE_NAXX = "Naxxramas Attunement",
            ATTUNE_NAXX_TIP = "The Dread Citadel — Arcane Cloaking from Angela Dosantos at Light's Hope Chapel.",
            ATTUNE_TOWER = "Tower of Karazhan Attunement",
            ATTUNE_TOWER_TIP = "The Key to Karazhan — reforges the Key to the Upper Chambers (starts at Lord Ebonlocke).",
            ATTUNE_ES = "Emerald Sanctum Attunement",
            ATTUNE_ES_TIP = "Into the Dream — Hyjal chain from Ralathius in Nordanaar (Charge of Ysera).",
            RAIDS_VIEW = "Raids",
            RAIDS_VIEW_TIP = "Show raid instances and attunement pages (Onyxia, Molten Core).",
            RAIDS_VIEW_OFF = "Show all dungeons",
            COMING_SOON = "Coming soon",
        },
    }
    for locale, entries in pairs(strings) do
        local t = FDJ.Locales and FDJ.Locales[locale]
        if t then
            for k, v in pairs(entries) do
                if t[k] == nil then t[k] = v end
            end
        end
    end
end

local function L(key)
    return FDJ.L and FDJ.L(key) or key
end

-- Icons / quest tags
FDJ.ATTUNEMENT_QUEST_ICONS = FDJ.ATTUNEMENT_QUEST_ICONS or {}
FDJ.ATTUNEMENT_QUEST_ICONS.MOLTEN_CORE = "Interface\\Icons\\Spell_Fire_Fire"
FDJ.ATTUNEMENT_QUEST_ICONS.ONYXIA = FDJ.ATTUNEMENT_QUEST_ICONS.ONYXIA
    or "Interface\\AddOns\\ForeverDungeonJournal\\Media\\OnyxiaAttuneIcon"
FDJ.ATTUNEMENT_QUEST_ICONS.BWL = "Interface\\Icons\\INV_Misc_Head_Dragon_Black"
FDJ.ATTUNEMENT_QUEST_ICONS.NAXX = "Interface\\Icons\\INV_Misc_Head_Undead_01"
FDJ.ATTUNEMENT_QUEST_ICONS.TOWER_KARAZHAN = "Interface\\Icons\\INV_Misc_Key_11"
FDJ.ATTUNEMENT_QUEST_ICONS.EMERALD_SANCTUM = "Interface\\Icons\\Spell_Nature_ProtectionformNature"

FDJ.ATTUNEMENT_QUEST_IDS = FDJ.ATTUNEMENT_QUEST_IDS or {}
FDJ.ATTUNEMENT_QUEST_IDS[7848] = "MOLTEN_CORE"
FDJ.ATTUNEMENT_QUEST_IDS[7761] = "BWL"
FDJ.ATTUNEMENT_QUEST_IDS[9123] = "NAXX"
FDJ.ATTUNEMENT_QUEST_IDS[40829] = "TOWER_KARAZHAN"
FDJ.ATTUNEMENT_QUEST_IDS[40962] = "EMERALD_SANCTUM"
FDJ.ATTUNEMENT_QUEST_IDS[40957] = "EMERALD_SANCTUM"
FDJ.ATTUNEMENT_QUEST_IDS[40958] = "EMERALD_SANCTUM"
FDJ.ATTUNEMENT_QUEST_IDS[40959] = "EMERALD_SANCTUM"
FDJ.ATTUNEMENT_QUEST_IDS[40960] = "EMERALD_SANCTUM"
FDJ.ATTUNEMENT_QUEST_IDS[40961] = "EMERALD_SANCTUM"

local function CopyQuest(id)
    local src
    local brd = FDJ.DB and FDJ.DB["Blackrock Depths"]
    for _, q in ipairs((brd and brd.quests) or {}) do
        if type(q) == "table" and q.id == id then src = q break end
    end
    if not src then
        return {
            id = id,
            name = "Attunement to the Core",
            faction = "Both",
            level = 60,
            requires = 55,
            attunement = "MOLTEN_CORE",
            pickup = "Lothos Riftwaker, Blackrock Mountain",
            turnin = "Lothos Riftwaker, Blackrock Mountain",
            objective = "Venture to the Molten Core entry portal in Blackrock Depths and recover a Core Fragment. Return to Lothos Riftwaker in Blackrock Mountain when you have recovered the Core Fragment.",
            note = "The Core Fragment is on the rock beside the Molten Core portal deep inside BRD. Unlocks Lothos's teleport to Molten Core.",
            liveXPFallback = 6600,
        }
    end
    local copy = {}
    for k, v in pairs(src) do copy[k] = v end
    copy.attunement = "MOLTEN_CORE"
    copy.unavailable = nil
    copy.note = "Every raider needs this once. The Core Fragment is next to the Molten Core portal deep in Blackrock Depths; turn it in to Lothos Riftwaker for the teleport."
    return copy
end

local function EnsureMcPage()
    FDJ.DB = FDJ.DB or {}
    FDJ.DB[MC_PAGE] = {
        questChainPage = true,
        isRaidAttune = true,
        noArrow = true,
        level = "55+",
        location = "Blackrock Mountain",
        description = "Attunement to the Core unlocks Lothos Riftwaker's portal into Molten Core.",
        icon = "Interface\\Icons\\Spell_Fire_Fire",
        bosses = {},
        quests = { CopyQuest(7848) },
        parentDungeon = "Blackrock Depths",
    }
end
EnsureMcPage()

local function EnsureBwlPage()
    FDJ.DB = FDJ.DB or {}
    local src
    local ubrs = FDJ.DB["Upper Blackrock Spire"]
    for _, q in ipairs((ubrs and ubrs.quests) or {}) do
        if type(q) == "table" and q.id == 7761 then src = q break end
    end
    local quest
    if src then
        quest = {}
        for k, v in pairs(src) do quest[k] = v end
    else
        quest = {
            id = 7761,
            name = "Blackhand's Command",
            faction = "Both",
            level = 60,
            requires = 55,
            pickup = "Blackhand's Command (letter from the Scarshield Quartermaster, Blackrock Mountain)",
            turnin = "Drakkisath's Brand, Upper Blackrock Spire",
            objective = "Find the brand that General Drakkisath guards and gain the Mark of Drakkisath, so you can use the Orb of Command.",
            startItem = {18987, "Blackhand's Command", 1, "Dropped by the Scarshield Quartermaster in the hallway outside the Spire portal"},
            liveXPFallback = 6600,
        }
    end
    quest.unavailable = nil
    quest.attunement = "BWL"
    quest.note = "Starts from the letter dropped by the Scarshield Quartermaster outside the Spire portal. Touch Drakkisath's Brand behind General Drakkisath in UBRS to unlock the Orb of Command teleport into Blackwing Lair."
    FDJ.DB[BWL_PAGE] = {
        questChainPage = true,
        isRaidAttune = true,
        noArrow = true,
        level = "55+",
        location = "Blackrock Mountain",
        description = "Blackhand's Command unlocks the Orb of Command shortcut into Blackwing Lair.",
        icon = "Interface\\Icons\\INV_Misc_Head_Dragon_Black",
        bosses = {},
        quests = { quest },
        parentDungeon = "Upper Blackrock Spire",
    }
end
EnsureBwlPage()

local function EnsureNaxxPage()
    FDJ.DB = FDJ.DB or {}
    -- RavenPack has only 9123 (Exalted, free Arcane Cloaking). Classic 9121/9122 are absent — do not invent.
    FDJ.DB[NAXX_PAGE] = {
        questChainPage = true,
        isRaidAttune = true,
        noArrow = true,
        level = "60",
        location = "Eastern Plaguelands",
        description = "Arcane Cloaking from Archmage Angela Dosantos lets you enter Naxxramas. Raven Questie pack lists the Exalted (free) variant only.",
        icon = "Interface\\Icons\\INV_Misc_Head_Undead_01",
        bosses = {},
        quests = {
            {
                id = 9123,
                name = "The Dread Citadel - Naxxramas",
                faction = "Both",
                level = 60,
                requires = 60,
                attunement = "NAXX",
                pickup = "Archmage Angela Dosantos, Light's Hope Chapel, Eastern Plaguelands",
                turnin = "Archmage Angela Dosantos, Light's Hope Chapel, Eastern Plaguelands",
                objective = "Speak with Archmage Angela Dosantos at Light's Hope Chapel. At Exalted with the Argent Dawn she grants Arcane Cloaking at no cost.",
                note = "Requires Exalted with the Argent Dawn for the free cloak. RavenPack does not include the Honored/Revered material variants (9121/9122).",
                liveXPFallback = 6600,
            },
        },
    }
end
EnsureNaxxPage()

local function EnsureTowerPage()
    FDJ.DB = FDJ.DB or {}
    -- Key to Karazhan I–X (40817–40829). Alliance III–V: 40819 / 41136 / 41137. Horde III–V: 40822 / 40823 / 40824.
    local quests = {
        {
            id = 40817,
            name = "The Key to Karazhan I",
            faction = "Both",
            level = 60,
            requires = 58,
            attunement = "TOWER_KARAZHAN",
            pickup = "Lord Ebonlocke, Deadwind Pass",
            turnin = "Lord Ebonlocke, Deadwind Pass",
            objective = "Listen to the story of Lord Ebonlocke.",
            note = "Starts the Key to the Upper Chambers chain for Tower of Karazhan.",
            leadsToQuestLink = { id = 40818, name = "The Key to Karazhan II" },
        },
        {
            id = 40818,
            name = "The Key to Karazhan II",
            faction = "Both",
            level = 60,
            requires = 58,
            attunement = "TOWER_KARAZHAN",
            pickup = "Lord Ebonlocke, Deadwind Pass",
            turnin = "Lord Ebonlocke, Deadwind Pass",
            objective = "Kill Moroes in Lower Karazhan Halls and retrieve the Key to the Upper Chambers.",
            note = "Moroes is inside Lower Karazhan Halls (LKH). LKH itself has no separate entry attunement.",
            startQuestLink = { id = 40817, name = "The Key to Karazhan I" },
            leadsToQuestLink = { id = 40819, name = "The Key to Karazhan III" },
        },
        {
            id = 40819,
            name = "The Key to Karazhan III",
            faction = "Alliance",
            level = 60,
            requires = 58,
            attunement = "TOWER_KARAZHAN",
            pickup = "Lord Ebonlocke, Deadwind Pass",
            turnin = "Kirin Tor contact, Dalaran",
            objective = "Find someone from the Kirin Tor who might know something about Vandol. Dalaran could be a good place to start.",
            note = "Alliance branch. Horde uses quest 40822 instead.",
            leadsToQuestLink = { id = 41136, name = "The Key to Karazhan IV" },
        },
        {
            id = 41136,
            name = "The Key to Karazhan IV",
            faction = "Alliance",
            level = 60,
            requires = 58,
            attunement = "TOWER_KARAZHAN",
            pickup = "Kirin Tor, Dalaran",
            turnin = "Magus Hallister, Theramore",
            objective = "Ask Magus Hallister in Theramore for the whereabouts of Vandol.",
            leadsToQuestLink = { id = 41137, name = "The Key to Karazhan V" },
        },
        {
            id = 41137,
            name = "The Key to Karazhan V",
            faction = "Alliance",
            level = 60,
            requires = 58,
            attunement = "TOWER_KARAZHAN",
            pickup = "Magus Hallister, Theramore",
            turnin = "Vandol (Dolvan), east coast of Kalimdor south of Theramore",
            objective = "Find Vandol living somewhere on the eastern coast of Kalimdor, south of Theramore.",
            leadsToQuestLink = { id = 40825, name = "The Key to Karazhan VI" },
        },
        {
            id = 40822,
            name = "The Key to Karazhan III",
            faction = "Horde",
            level = 60,
            requires = 58,
            attunement = "TOWER_KARAZHAN",
            pickup = "Lord Ebonlocke, Deadwind Pass",
            turnin = "Kirin Tor contact, Undercity",
            objective = "Find someone from the Kirin Tor who might know something about Vandol. Undercity could be a good place to start.",
            note = "Horde branch. Alliance uses quest 40819 instead.",
            leadsToQuestLink = { id = 40823, name = "The Key to Karazhan IV" },
        },
        {
            id = 40823,
            name = "The Key to Karazhan IV",
            faction = "Horde",
            level = 60,
            requires = 58,
            attunement = "TOWER_KARAZHAN",
            pickup = "Kirin Tor, Undercity",
            turnin = "Brackenwall Village, Dustwallow Marsh",
            objective = "Ask someone in Brackenwall Village about the whereabouts of Vandol.",
            leadsToQuestLink = { id = 40824, name = "The Key to Karazhan V" },
        },
        {
            id = 40824,
            name = "The Key to Karazhan V",
            faction = "Horde",
            level = 60,
            requires = 58,
            attunement = "TOWER_KARAZHAN",
            pickup = "Brackenwall Village, Dustwallow Marsh",
            turnin = "Vandol (Dolvan), east coast of Kalimdor south of Theramore",
            objective = "Find Vandol living somewhere on the eastern coast of Kalimdor, south of Theramore.",
            leadsToQuestLink = { id = 40825, name = "The Key to Karazhan VI" },
        },
        {
            id = 40825,
            name = "The Key to Karazhan VI",
            faction = "Both",
            level = 60,
            requires = 58,
            attunement = "TOWER_KARAZHAN",
            pickup = "Vandol (Dolvan), Kalimdor coast south of Theramore",
            turnin = "Vandol (Dolvan), Kalimdor coast south of Theramore",
            objective = "Listen to Vandol's story.",
            leadsToQuestLink = { id = 40826, name = "The Key to Karazhan VII" },
        },
        {
            id = 40826,
            name = "The Key to Karazhan VII",
            faction = "Both",
            level = 60,
            requires = 58,
            attunement = "TOWER_KARAZHAN",
            pickup = "Vandol (Dolvan)",
            turnin = "Vandol (Dolvan)",
            objective = "Find four Echoes of Medivh in places of great significance for the mage, then return to Dolvan with the key.",
            leadsToQuestLink = { id = 40827, name = "The Key to Karazhan VIII" },
        },
        {
            id = 40827,
            name = "The Key to Karazhan VIII",
            faction = "Both",
            level = 60,
            requires = 58,
            attunement = "TOWER_KARAZHAN",
            pickup = "Vandol (Dolvan)",
            turnin = "Vandol (Dolvan)",
            objective = "Slay Immol'thar in Dire Maul, retrieve gems from his skin, and return to Vandol.",
            leadsToQuestLink = { id = 40828, name = "The Key to Karazhan IX" },
        },
        {
            id = 40828,
            name = "The Key to Karazhan IX",
            faction = "Both",
            level = 60,
            requires = 58,
            attunement = "TOWER_KARAZHAN",
            pickup = "Vandol (Dolvan)",
            turnin = "Vandol (Dolvan)",
            objective = "Find \"Treatise on Magical Locks and Keys\" (rumored to be kept in Blackwing Lair) and bring it back to Vandol.",
            leadsToQuestLink = { id = 40829, name = "The Key to Karazhan X" },
        },
        {
            id = 40829,
            name = "The Key to Karazhan X",
            faction = "Both",
            level = 60,
            requires = 58,
            attunement = "TOWER_KARAZHAN",
            pickup = "Vandol (Dolvan)",
            turnin = "Vandol (Dolvan)",
            objective = "Witness the reforging of the Key to the Upper Chambers.",
            note = "Completes the Tower of Karazhan entry key. Separate Medivh Scepter chain (41369+) exists in Questie but is not treated as this entry attune.",
        },
    }
    FDJ.DB[TOWER_PAGE] = {
        questChainPage = true,
        isRaidAttune = true,
        noArrow = true,
        level = "58+",
        location = "Deadwind Pass",
        description = "The Key to Karazhan reforges the Key to the Upper Chambers for Tower of Karazhan. Step II requires Lower Karazhan Halls (Moroes).",
        icon = "Interface\\Icons\\INV_Misc_Key_11",
        bosses = {},
        quests = quests,
        parentDungeon = "Lower Karazhan Halls",
    }
end
EnsureTowerPage()

local function EnsureEsPage()
    FDJ.DB = FDJ.DB or {}
    -- Into the Dream I–VI (40957–40962). Post-raid 40963/41038 stay off this page.
    local quests = {
        {
            id = 40957,
            name = "Into the Dream I",
            faction = "Both",
            level = 60,
            requires = 58,
            attunement = "EMERALD_SANCTUM",
            pickup = "Ralathius, Nordanaar, Hyjal",
            turnin = "Ralathius, Nordanaar, Hyjal",
            objective = "Listen to the story of Ralathius.",
            note = "Starts the Emerald Sanctum / Hyjal entry chain (Into the Dream).",
            leadsToQuestLink = { id = 40958, name = "Into the Dream II" },
        },
        {
            id = 40958,
            name = "Into the Dream II",
            faction = "Both",
            level = 60,
            requires = 58,
            attunement = "EMERALD_SANCTUM",
            pickup = "Ralathius, Nordanaar, Hyjal",
            turnin = "Ralathius, Nordanaar, Hyjal",
            objective = "Bring three Nightmare Effigies to Ralathius in Nordanaar.",
            leadsToQuestLink = { id = 40959, name = "Into the Dream III" },
        },
        {
            id = 40959,
            name = "Into the Dream III",
            faction = "Both",
            level = 60,
            requires = 58,
            attunement = "EMERALD_SANCTUM",
            pickup = "Ralathius, Nordanaar, Hyjal",
            turnin = "Itharius, Swamp of Sorrows",
            objective = "Gather a Binding Fragment from Cliff Breakers in Azshara, an Overloaded Arcane Prism from Arcane Torrents in Dire Maul West, and a Slumberer's Shard from Weaver in the Sunken Temple. Report to Itharius in the Swamp of Sorrows.",
            leadsToQuestLink = { id = 40960, name = "Into the Dream IV" },
        },
        {
            id = 40960,
            name = "Into the Dream IV",
            faction = "Both",
            level = 60,
            requires = 58,
            attunement = "EMERALD_SANCTUM",
            pickup = "Itharius, Swamp of Sorrows",
            turnin = "Ralathius, Nordanaar, Hyjal",
            objective = "Bring Itharius' Command to Ralathius at Nordanaar in Hyjal.",
            leadsToQuestLink = { id = 40961, name = "Into the Dream V" },
        },
        {
            id = 40961,
            name = "Into the Dream V",
            faction = "Both",
            level = 60,
            requires = 58,
            attunement = "EMERALD_SANCTUM",
            pickup = "Ralathius, Nordanaar, Hyjal",
            turnin = "Ralathius, Nordanaar, Hyjal",
            objective = "Wait until the ritual is finished.",
            leadsToQuestLink = { id = 40962, name = "Into the Dream VI" },
        },
        {
            id = 40962,
            name = "Into the Dream VI",
            faction = "Both",
            level = 60,
            requires = 58,
            attunement = "EMERALD_SANCTUM",
            pickup = "Ralathius, Nordanaar, Hyjal",
            turnin = "Ralathius, Nordanaar, Hyjal",
            objective = "Slay Larannikus and retrieve the Charge of Ysera for Ralathius at Nordanaar in Hyjal.",
            note = "Completes Emerald Sanctum entry (Charge of Ysera). Head of Solnius / Claw of Erennius are separate post-boss turn-ins.",
        },
    }
    FDJ.DB[ES_PAGE] = {
        questChainPage = true,
        isRaidAttune = true,
        noArrow = true,
        level = "58+",
        location = "Hyjal (Nordanaar)",
        description = "Into the Dream — Hyjal chain from Ralathius in Nordanaar. Finishes with the Charge of Ysera for Emerald Sanctum access.",
        icon = "Interface\\Icons\\Spell_Nature_ProtectionformNature",
        bosses = {},
        quests = quests,
        parentDungeon = "Emerald Sanctum",
    }
end
EnsureEsPage()

-- Localize attune page titles
do
    local base = FDJ.LocalizeDungeonName
    FDJ.LocalizeDungeonName = function(name, ...)
        if name == MC_PAGE then return L("ATTUNE_MOLTEN_CORE") end
        if name == BWL_PAGE then return L("ATTUNE_BWL") end
        if name == NAXX_PAGE then return L("ATTUNE_NAXX") end
        if name == TOWER_PAGE then return L("ATTUNE_TOWER") end
        if name == ES_PAGE then return L("ATTUNE_ES") end
        if base then return base(name, ...) end
        return name
    end
end

function FDJ.OpenMoltenCoreAttune()
    if not FDJ.OpenQuestChain then return end
    FDJ.OpenQuestChain(MC_PAGE, FDJ.MC_ATTUNE_QUEST, nil)
end

function FDJ.OpenBwlAttune()
    if not FDJ.OpenQuestChain then return end
    FDJ.OpenQuestChain(BWL_PAGE, FDJ.BWL_ATTUNE_QUEST, nil)
end

function FDJ.OpenNaxxAttune()
    if not FDJ.OpenQuestChain then return end
    FDJ.OpenQuestChain(NAXX_PAGE, FDJ.NAXX_ATTUNE_QUEST, nil)
end

function FDJ.OpenTowerAttune()
    if not FDJ.OpenQuestChain then return end
    FDJ.OpenQuestChain(TOWER_PAGE, FDJ.TOWER_ATTUNE_QUEST, nil)
end

function FDJ.OpenEsAttune()
    if not FDJ.OpenQuestChain then return end
    FDJ.OpenQuestChain(ES_PAGE, FDJ.ES_ATTUNE_QUEST, nil)
end

function FDJ.IsRaidHomePage(name)
    if not name then return false end
    if FDJ.RAID_PAGES and FDJ.RAID_PAGES[name] then return true end
    if FDJ.RAID_ATTUNE_PAGES and FDJ.RAID_ATTUNE_PAGES[name] then return true end
    local d = FDJ.DB and FDJ.DB[name]
    return d and (d.isRaid or d.isRaidAttune) and true or false
end

function FDJ.RaidsViewActive()
    local db = ForeverDungeonJournalDB
    return type(db) == "table" and db.homeRaidsOnly == true
end

function FDJ.SetRaidsView(on)
    ForeverDungeonJournalDB = ForeverDungeonJournalDB or {}
    ForeverDungeonJournalDB.homeRaidsOnly = on and true or nil
    if FDJ.RefreshHomeCards then pcall(FDJ.RefreshHomeCards) end
    if FDJ.PaintRaidEmblem then pcall(FDJ.PaintRaidEmblem) end
end

function FDJ.ToggleRaidsView()
    FDJ.SetRaidsView(not FDJ.RaidsViewActive())
end

-- Append attune + raid pages to ORDER once
do
    local order = FDJ.ORDER
    if type(order) == "table" then
        local have = {}
        for _, n in ipairs(order) do have[n] = true end
        local function add(name)
            if name and not have[name] and FDJ.DB[name] then
                order[#order + 1] = name
                have[name] = true
            end
        end
        if FDJ.RAID_PAGES then
            for name in pairs(FDJ.RAID_PAGES) do add(name) end
        end
        add(MC_PAGE)
        if FDJ.ONYXIA_PAGE then add(FDJ.ONYXIA_PAGE) end
        add(BWL_PAGE)
        add(NAXX_PAGE)
        add(TOWER_PAGE)
        add(ES_PAGE)
    end
end

-- Extend HomeFilterHides for raids-only view
do
    local prev = FDJ.HomeFilterHides
    FDJ.HomeFilterHides = function(dungeonName)
        if prev and prev(dungeonName) then return true end
        if FDJ.RaidsViewActive and FDJ.RaidsViewActive() then
            return not FDJ.IsRaidHomePage(dungeonName)
        end
        return false
    end
end

-- ---------------------------------------------------------------------------
-- Attune completion: Raven Forever quests (40xxx) often never flag via
-- C_QuestLog.IsQuestFlaggedCompleted. Persist QUEST_TURNED_IN and infer earlier
-- steps when a later step is in the log / persisted / flagged.
-- ---------------------------------------------------------------------------
do
    local nextById = {}
    local prevById = {}

    local function HasId(list, id)
        for i = 1, #list do
            if list[i] == id then return true end
        end
        return false
    end

    local function Link(fromId, toId)
        fromId, toId = tonumber(fromId), tonumber(toId)
        if not (fromId and toId) then return end
        local list = nextById[fromId]
        if not list then
            list = {}
            nextById[fromId] = list
        end
        if not HasId(list, toId) then list[#list + 1] = toId end
        local prev = prevById[toId]
        if not prev then
            prev = {}
            prevById[toId] = prev
        end
        if not HasId(prev, fromId) then prev[#prev + 1] = fromId end
    end

    local function ClearMap(map)
        for k in pairs(map) do map[k] = nil end
    end

    local function ApplyManualTowerHordeLinks()
        -- Page data only links 40818 → Alliance 40819; Horde uses 40822–40824.
        Link(40818, 40822)
        Link(40822, 40823)
        Link(40823, 40824)
        Link(40824, 40825)
    end

    local function BuildGraph()
        ClearMap(nextById)
        ClearMap(prevById)
        for pageName in pairs(FDJ.RAID_ATTUNE_PAGES or {}) do
            local page = FDJ.DB and FDJ.DB[pageName]
            for _, quest in ipairs((page and page.quests) or {}) do
                if type(quest) == "table" and quest.id then
                    local leads = quest.leadsToQuestLink
                    if type(leads) == "table" and leads.id then Link(quest.id, leads.id) end
                    local start = quest.startQuestLink
                    if type(start) == "table" and start.id then Link(start.id, quest.id) end
                end
            end
        end
        ApplyManualTowerHordeLinks()
    end
    BuildGraph()

    local function CharDB()
        ForeverDungeonJournalCharacterDB = ForeverDungeonJournalCharacterDB or {}
        local db = ForeverDungeonJournalCharacterDB
        if type(db.turnedInQuests) ~= "table" then db.turnedInQuests = {} end
        return db
    end

    local function MarkTurnedIn(questID)
        questID = tonumber(questID)
        if not questID then return end
        CharDB().turnedInQuests[questID] = true
    end

    local function Persisted(questID)
        local db = ForeverDungeonJournalCharacterDB
        return type(db) == "table" and type(db.turnedInQuests) == "table" and db.turnedInQuests[questID] == true
    end

    local function Flagged(questID)
        if C_QuestLog and type(C_QuestLog.IsQuestFlaggedCompleted) == "function" then
            local ok, value = pcall(C_QuestLog.IsQuestFlaggedCompleted, questID)
            if ok and value == true then return true end
        elseif type(IsQuestFlaggedCompleted) == "function" then
            local ok, value = pcall(IsQuestFlaggedCompleted, questID)
            if ok and value == true then return true end
        end
        return false
    end

    local function InLog(questID)
        if FDJ.IsQuestInLog then
            local ok, value = pcall(FDJ.IsQuestInLog, questID)
            if ok and value then return true end
        end
        if C_QuestLog and type(C_QuestLog.GetLogIndexForQuestID) == "function" then
            local ok, index = pcall(C_QuestLog.GetLogIndexForQuestID, questID)
            return ok and type(index) == "number" and index > 0
        end
        return false
    end

    local function SuccessorActive(questID, seen)
        seen = seen or {}
        if seen[questID] then return false end
        seen[questID] = true
        local list = nextById[questID]
        if not list then return false end
        for i = 1, #list do
            local nxt = list[i]
            if Flagged(nxt) or Persisted(nxt) or InLog(nxt) then return true end
            if SuccessorActive(nxt, seen) then return true end
        end
        return false
    end

    function FDJ.AttuneQuestImpliedDone(questID)
        questID = tonumber(questID)
        if not questID then return false end
        if Persisted(questID) then return true end
        return SuccessorActive(questID)
    end

    local baseTurnedIn = FDJ.QuestTurnedIn
    FDJ.QuestTurnedIn = function(questID)
        questID = tonumber(questID)
        if not questID then return false end
        if Persisted(questID) then return true end
        if baseTurnedIn and baseTurnedIn(questID) then return true end
        if nextById[questID] and SuccessorActive(questID) then
            MarkTurnedIn(questID)
            return true
        end
        return false
    end

    local baseFinished = FDJ.IsQuestFinished
    FDJ.IsQuestFinished = function(questID)
        questID = tonumber(questID)
        if not questID then return false end
        if FDJ.QuestTurnedIn(questID) then return true end
        if baseFinished then return baseFinished(questID) end
        return false
    end

    local function MarkAncestors(questID)
        questID = tonumber(questID)
        if not questID then return end
        local stack = { questID }
        local seen = {}
        while #stack > 0 do
            local id = table.remove(stack)
            if not seen[id] then
                seen[id] = true
                local prev = prevById[id]
                if prev then
                    for i = 1, #prev do
                        MarkTurnedIn(prev[i])
                        stack[#stack + 1] = prev[i]
                    end
                end
            end
        end
    end

    local watch = CreateFrame("Frame")
    watch:RegisterEvent("QUEST_TURNED_IN")
    watch:RegisterEvent("QUEST_ACCEPTED")
    watch:RegisterEvent("PLAYER_LOGIN")
    watch:SetScript("OnEvent", function(_, event, a, b)
        if event == "PLAYER_LOGIN" then
            BuildGraph()
            -- Seed ancestors for attune quests already in the log.
            for pageName in pairs(FDJ.RAID_ATTUNE_PAGES or {}) do
                local page = FDJ.DB and FDJ.DB[pageName]
                for _, quest in ipairs((page and page.quests) or {}) do
                    if type(quest) == "table" and quest.id and InLog(quest.id) then
                        MarkAncestors(quest.id)
                    end
                end
            end
            return
        end
        local questID = tonumber(a) or tonumber(b)
        if not questID then return end
        if not (nextById[questID] or prevById[questID]) then return end
        if event == "QUEST_TURNED_IN" then
            MarkTurnedIn(questID)
            MarkAncestors(questID)
        elseif event == "QUEST_ACCEPTED" then
            MarkAncestors(questID)
        end
        if FDJ.ScheduleQuestRefresh then pcall(FDJ.ScheduleQuestRefresh) end
    end)
end
