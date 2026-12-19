--[[
  Raven home strip: 5 navigation tabs
    1 Dungeons | 2 Raids | 3 Attunements | 4 Sets | 5 PvP
  Attune pages are NOT shown under Raids.
  Page chrome backButton label is "Back" (not "Dungeons").
  Also: no Forever export/Discord; Link all beside Track; hide Forever-only quests.
]]
local FDJ = _G.ForeverDungeonJournal_NS
if not FDJ then return end

local MEDIA = "Interface\\AddOns\\ForeverDungeonJournal\\Media\\"
local ATTUNE_ICON = MEDIA .. "TabAttunes"
local TAB_DUNGEONS = MEDIA .. "TabDungeons"
local TAB_RAIDS = MEDIA .. "TabRaids"
local TAB_SETS = MEDIA .. "TabSets"
local TAB_PVP = MEDIA .. "TabPvP"
local MASK = "Interface\\CharacterFrame\\TempPortraitAlphaMask"
local GLOW = MEDIA .. "TickGlow"
local RING = MEDIA .. "TabRing"
local NAV_SIZE = 48

local function ApplyIcon(tex, path)
    if not (tex and path) then return end
    tex:SetTexture(path)
    if tex.SetTexCoord then tex:SetTexCoord(0, 1, 0, 1) end
    if tex.SetDesaturated then tex:SetDesaturated(false) end
    tex:SetAlpha(1)
    tex:SetVertexColor(1, 1, 1, 1)
end

local function ApplyHomeTabIcons(frame)
    if not frame then return end
    local dbtn = frame.foreverFilterButton
    if dbtn and dbtn.icon then
        local db = ForeverDungeonJournalDB
        if not (type(db) == "table" and db.foreverOnly) then
            ApplyIcon(dbtn.icon, TAB_DUNGEONS)
            if dbtn.hl then ApplyIcon(dbtn.hl, TAB_DUNGEONS) end
            -- Undo ForeverFilter press-offset if click left the icon crooked.
            local s = dbtn:GetWidth() or NAV_SIZE
            if s < 1 then s = NAV_SIZE end
            dbtn.icon:ClearAllPoints()
            dbtn.icon:SetPoint("CENTER")
            dbtn.icon:SetSize(s, s)
        end
        if dbtn.glow then dbtn.glow:Hide() end
    end
    if frame.foreverRaidButton and frame.foreverRaidButton.icon then
        ApplyIcon(frame.foreverRaidButton.icon, TAB_RAIDS)
    end
    if frame.attuneButton then
        if frame.attuneButton.icon then ApplyIcon(frame.attuneButton.icon, ATTUNE_ICON) end
        if frame.attuneButton.hl then ApplyIcon(frame.attuneButton.hl, ATTUNE_ICON) end
    end
    if frame.tierButton and frame.tierButton.icon then
        ApplyIcon(frame.tierButton.icon, TAB_SETS)
    end
    if frame.pvpButton and frame.pvpButton.icon then
        ApplyIcon(frame.pvpButton.icon, TAB_PVP)
        if frame.pvpButton.disc then frame.pvpButton.disc:Hide() end
    end
end

FDJ.ApplyHomeTabIcons = ApplyHomeTabIcons

do
    local strings = {
        enUS = {
            ATTUNEMENTS = "Attunements",
            ATTUNEMENTS_TIP = "Raid attunement chains (MC, Onyxia, BWL, Naxx, Tower of Karazhan, Emerald Sanctum).",
            ATTUNE_MOLTEN_CORE = "Molten Core Attunement",
            ATTUNE_ONYXIA = "Onyxia Attunement",
            BACK = "Back",
            BACK_TIP = "Return to the previous list.",
            DUNGEONS = "Dungeons",
            DUNGEONS_TIP = "Classic and Raven dungeon journal.",
            RAIDS_TITLE = "Raids",
            RAIDS_VIEW_TIP = "Raid instances (Molten Core, Onyxia's Lair).",
            RAIDS_VIEW_OFF = "Show all dungeons (right-click also exits Raids view)",
            TIER_TITLE = "Sets",
            TIER_ICON_TIP = "Class set pieces and where they drop.",
            PVP_TITLE = "PvP",
            PVP_ICON_TIP = "Honor rewards and PvP quests.",
        },
    }
    for locale, entries in pairs(strings) do
        local t = FDJ.Locales and FDJ.Locales[locale]
        if t then
            for k, v in pairs(entries) do
                t[k] = v
            end
        end
    end
end

local function L(key)
    return FDJ.L and FDJ.L(key) or key
end

local function Gap(size)
    if size >= 50 then return 14 end
    return size >= 40 and 12 or (size >= 30 and 10 or 8)
end

local function SyncNavSize(b, size)
    if not b then return end
    size = size or NAV_SIZE
    -- Force a square hitbox; SetAllPoints on a non-square parent stretches the medallion.
    b:SetSize(size, size)
    if b.icon then
        b.icon:ClearAllPoints()
        b.icon:SetPoint("CENTER")
        b.icon:SetSize(size, size)
    end
    if b.hl then
        b.hl:ClearAllPoints()
        b.hl:SetPoint("CENTER")
        b.hl:SetSize(size, size)
    end
    if b.disc then
        b.disc:ClearAllPoints()
        b.disc:SetPoint("CENTER")
        b.disc:SetSize(size, size)
    end
    if b.glow then b.glow:Hide() end
end

local function Journal()
    return _G.ForeverDungeonJournalFrame
end

-- --- Strip Forever website export + Discord ---
FDJ.DISCORD_LINK = nil
FDJ.CreateExportButton = function() end
FDJ.ShowExportDialog = function() end
FDJ.OpenExportTab = function() end
FDJ.IsExportButtonHidden = function() return true end
FDJ.SetExportButtonHidden = function() end

do
    local prev = FDJ.CreateBugReportButton
    FDJ.CreateBugReportButton = function(frame, home, anchor)
        if prev then pcall(prev, frame, home, anchor) end
        if frame then
            if frame.exportButton then frame.exportButton:Hide() end
            if frame.bugReportButton then frame.bugReportButton:Hide() end
            if FDJ.PlaceTitleButtons then pcall(FDJ.PlaceTitleButtons, frame) end
        end
    end
end

-- --- Page classifiers ---
function FDJ.IsRaidInstancePage(name)
    return name and FDJ.RAID_PAGES and FDJ.RAID_PAGES[name] and true or false
end

function FDJ.IsAttuneHomePage(name)
    return name and FDJ.RAID_ATTUNE_PAGES and FDJ.RAID_ATTUNE_PAGES[name] and true or false
end

-- Keep IsRaidHomePage for legacy callers, but Raids tab uses instances only.
function FDJ.IsRaidHomePage(name)
    return FDJ.IsRaidInstancePage(name)
end

-- --- Home tab state ---
local function DB()
    ForeverDungeonJournalDB = ForeverDungeonJournalDB or {}
    return ForeverDungeonJournalDB
end

function FDJ.HomeTab()
    if FDJ.IsPvPPageShown and FDJ.IsPvPPageShown() then return "pvp" end
    local f = Journal()
    local tier = _G.ForeverDungeonJournalTierPanel
    if f and tier and tier:IsShown() and f.currentView == "home" then return "tier" end
    local db = ForeverDungeonJournalDB
    if type(db) == "table" then
        if db.homeAttunesOnly then return "attunes" end
        if db.homeRaidsOnly then return "raids" end
        if type(db.homeTab) == "string" then return db.homeTab end
    end
    return "dungeons"
end

local prevActive = FDJ.ActiveHomeTab
FDJ.ActiveHomeTab = function(...)
    local tab = FDJ.HomeTab()
    if tab then return tab end
    if prevActive then return prevActive(...) end
    return "dungeons"
end

local function ShowHomeList()
    local f = Journal()
    if not f then return end
    local tier = _G.ForeverDungeonJournalTierPanel
    if tier and tier:IsShown() then tier:Hide() end
    if FDJ.HidePvPPage then FDJ.HidePvPPage() end
    if f.currentView ~= "home" and f.backButton then
        local back = f.backButton:GetScript("OnClick")
        if back then pcall(back, f.backButton) end
    end
    if f.homeScroll then f.homeScroll:Show() end
    if f.hideDungeonsButton then f.hideDungeonsButton:Show() end
    if FDJ.ShowHomeTop then pcall(FDJ.ShowHomeTop, f) end
end

function FDJ.SetHomeTab(tab)
    tab = tab or "dungeons"
    local db = DB()
    db.homeTab = tab
    db.homeRaidsOnly = (tab == "raids") or nil
    db.homeAttunesOnly = (tab == "attunes") or nil

    if tab == "tier" then
        if FDJ.OpenTierPage then FDJ.OpenTierPage() end
    elseif tab == "pvp" then
        if FDJ.OpenPvPPage then FDJ.OpenPvPPage() end
    else
        ShowHomeList()
        if FDJ.RefreshHomeCards then pcall(FDJ.RefreshHomeCards) end
    end
    if FDJ.PaintHomeTabs then pcall(FDJ.PaintHomeTabs) end
    if FDJ.PaintForeverEmblem then pcall(FDJ.PaintForeverEmblem) end
    if FDJ.PaintRaidEmblem then pcall(FDJ.PaintRaidEmblem) end
end

-- Raids API used by ForeverFilter raid button — redirect to SetHomeTab.
function FDJ.RaidsViewActive()
    return FDJ.HomeTab() == "raids"
end

function FDJ.SetRaidsView(on)
    if on then
        FDJ.SetHomeTab("raids")
    else
        FDJ.SetHomeTab("dungeons")
    end
end

function FDJ.ToggleRaidsView()
    FDJ.SetHomeTab(FDJ.HomeTab() == "raids" and "dungeons" or "raids")
end

-- Dungeons tab must clear raid/attune filters.
do
    local prev = FDJ.ShowDungeonsTab
    FDJ.ShowDungeonsTab = function(...)
        local db = DB()
        db.homeTab = "dungeons"
        db.homeRaidsOnly = nil
        db.homeAttunesOnly = nil
        local result
        if prev then
            result = prev(...)
        else
            ShowHomeList()
            if FDJ.RefreshHomeCards then pcall(FDJ.RefreshHomeCards) end
        end
        if FDJ.PaintHomeTabs then pcall(FDJ.PaintHomeTabs) end
        return result
    end
end

-- Home card filter: dungeons / raids / attunes are mutually exclusive.
-- Replaces RaidAttunements' RaidsViewActive branch (which still counted attunes as raids).
do
    local function BaseHides(dungeonName)
        if FDJ.ShouldShowDungeon and not FDJ.ShouldShowDungeon(dungeonName) then
            return true
        end
        local db = ForeverDungeonJournalDB
        if type(db) == "table" and db.foreverOnly and FDJ.FOREVER_DUNGEONS then
            return not FDJ.FOREVER_DUNGEONS[dungeonName]
        end
        -- ForeverFilter Active() uses foreverFilter / similar — keep ravenOnly.
        if type(db) == "table" and db.ravenOnly then
            if FDJ.FOREVER_DUNGEONS and FDJ.FOREVER_DUNGEONS[dungeonName]
                and not (FDJ.RAVEN_DUNGEONS and FDJ.RAVEN_DUNGEONS[dungeonName]) then
                return true
            end
        end
        return false
    end

    FDJ.HomeFilterHides = function(dungeonName)
        local tab = FDJ.HomeTab()
        local data = FDJ.DB and FDJ.DB[dungeonName]
        local isRaidInst = FDJ.IsRaidInstancePage(dungeonName)
            or (data and data.isRaid and not data.isRaidAttune) or false
        local isAttune = FDJ.IsAttuneHomePage(dungeonName)
            or (data and data.isRaidAttune) or false

        if tab == "raids" then
            return not isRaidInst
        end
        if tab == "attunes" then
            return not isAttune
        end
        if tab == "dungeons" then
            if isRaidInst or isAttune then return true end
            return BaseHides(dungeonName)
        end
        return BaseHides(dungeonName)
    end
end

-- Selection language matches Sets/PvP exactly (TierSets Light): TickGlow halo + ring.
do
    local function RoundMask(owner, tex)
        if not (owner and tex and owner.CreateMaskTexture and tex.AddMaskTexture) then return end
        if tex.fdjRoundMasked then return end
        local mask = owner:CreateMaskTexture()
        mask:SetTexture(MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(tex)
        tex:AddMaskTexture(mask)
        tex.fdjRoundMasked = true
    end

    local function EnsureChrome(b)
        if not b then return end
        if b.glow then
            b.glow:Hide()
            b.glow:SetTexture(nil)
        end
        if not b.halo then
            b.halo = b:CreateTexture(nil, "BACKGROUND", nil, -1)
            b.halo:SetTexture(GLOW)
            b.halo:SetBlendMode("ADD")
            b.halo:SetVertexColor(1, 0.82, 0.35)
            b.halo:SetPoint("CENTER")
            b.halo:SetAlpha(0.75)
        end
        if b.icon then RoundMask(b, b.icon) end
        if b.hl then RoundMask(b, b.hl) end
        if not b.fdjTabRing then
            -- Soft circular TickGlow (TabRing TGA often draws as a square without alpha).
            b.fdjTabRing = b:CreateTexture(nil, "BACKGROUND", nil, -2)
            b.fdjTabRing:SetBlendMode("ADD")
            b.fdjTabRing:SetPoint("CENTER")
        end
        b.fdjTabRing:SetTexture(GLOW)
        b.fdjTabRing:SetVertexColor(1, 0.82, 0.3, 0.95)
    end

    local function Light(b, on)
        if not b then return end
        EnsureChrome(b)
        if b.icon then
            if b.icon.SetDesaturated then b.icon:SetDesaturated(false) end
            b.icon:SetAlpha(1)
        end
        local w = b:GetWidth() or NAV_SIZE
        if w < 1 then w = NAV_SIZE end
        local ring = math.floor(w * 1.92 + 0.5)
        b.fdjTabRing:SetSize(ring, ring)
        b.fdjTabRing:SetShown(on)
        if b.halo and not b.fdjPulseUntil then
            local halo = math.floor(w * (on and 2.15 or 1.92) + 0.5)
            b.halo:SetSize(halo, halo)
            b.halo:SetAlpha(on and 1 or 0.75)
            b.halo:Show()
        end
    end

    FDJ.PaintHomeTabs = function()
        local f = Journal()
        if not f then return end
        ApplyHomeTabIcons(f)
        local tab = FDJ.HomeTab()
        Light(f.foreverFilterButton, tab == "dungeons")
        Light(f.foreverRaidButton, tab == "raids")
        Light(f.attuneButton, tab == "attunes")
        Light(f.tierButton, tab == "tier")
        Light(f.pvpButton, tab == "pvp")
    end
end

-- --- Attunements tab button (home cards, not a dropdown) ---
local function BuildAttuneButton(frame)
    local home = frame.homePanel
    local b = CreateFrame("Button", nil, home)
    b:SetSize(NAV_SIZE, NAV_SIZE)
    b:SetFrameLevel(home:GetFrameLevel() + 5)

    local halo = b:CreateTexture(nil, "BACKGROUND", nil, -1)
    halo:SetTexture(GLOW)
    halo:SetBlendMode("ADD")
    halo:SetVertexColor(1, 0.82, 0.35)
    halo:SetPoint("CENTER")
    halo:SetAlpha(0.75)
    b.halo = halo

    local icon = b:CreateTexture(nil, "ARTWORK")
    icon:SetTexture(ATTUNE_ICON)
    icon:SetPoint("CENTER")
    icon:SetSize(NAV_SIZE, NAV_SIZE)
    if b.CreateMaskTexture and icon.AddMaskTexture then
        local mask = b:CreateMaskTexture()
        mask:SetTexture(MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(icon)
        icon:AddMaskTexture(mask)
        icon.fdjRoundMasked = true
    end
    b.icon = icon

    local hl = b:CreateTexture(nil, "HIGHLIGHT")
    hl:SetTexture(ATTUNE_ICON)
    hl:SetPoint("CENTER")
    hl:SetSize(NAV_SIZE, NAV_SIZE)
    hl:SetBlendMode("ADD")
    hl:SetAlpha(0.35)
    if b.CreateMaskTexture and hl.AddMaskTexture then
        local mask = b:CreateMaskTexture()
        mask:SetTexture(MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(hl)
        hl:AddMaskTexture(mask)
        hl.fdjRoundMasked = true
    end
    b.hl = hl

    b:RegisterForClicks("LeftButtonUp")
    b:SetScript("OnClick", function()
        if PlaySound then pcall(PlaySound, (SOUNDKIT and SOUNDKIT.IG_ABILITY_PAGE_TURN) or 836) end
        FDJ.SetHomeTab("attunes")
    end)
    b:SetScript("OnEnter", function(self)
        if self.halo then self.halo:SetAlpha(1) end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L("ATTUNEMENTS"), 1, 0.82, 0)
        GameTooltip:AddLine(L("ATTUNEMENTS_TIP"), 1, 1, 1, true)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function(self)
        GameTooltip:Hide()
        if FDJ.PaintHomeTabs then pcall(FDJ.PaintHomeTabs) end
    end)
    frame.attuneButton = b
    return b
end

local function RelayoutTrail(frame, size)
    size = size or NAV_SIZE
    local gap = Gap(size)
    local anchor = frame.attuneButton
    if not (anchor and anchor:IsShown()) then return end
    SyncNavSize(anchor, size)

    if frame.tierButton then
        SyncNavSize(frame.tierButton, size)
        frame.tierButton:Show()
        frame.tierButton:ClearAllPoints()
        frame.tierButton:SetPoint("LEFT", anchor, "RIGHT", gap, 0)
        anchor = frame.tierButton
    end
    if frame.pvpButton then
        SyncNavSize(frame.pvpButton, size)
        frame.pvpButton:Show()
        frame.pvpButton:ClearAllPoints()
        frame.pvpButton:SetPoint("LEFT", anchor, "RIGHT", gap, 0)
    end
end

local function PlaceAttune(frame, raid, size)
    if not frame or not frame.homePanel or not raid then return end
    local b = frame.attuneButton or BuildAttuneButton(frame)
    size = size or NAV_SIZE
    SyncNavSize(b, size)
    if frame.foreverFilterButton then SyncNavSize(frame.foreverFilterButton, size) end
    if frame.foreverRaidButton then SyncNavSize(frame.foreverRaidButton, size) end
    b:ClearAllPoints()
    b:SetPoint("LEFT", raid, "RIGHT", Gap(size), 0)
    b:Show()

    if frame.sleepingBagButton then
        frame.sleepingBagButton:Hide()
        frame.sleepingBagButton.fdjPlaced = nil
    end
    if frame.onyxiaButton then
        frame.onyxiaButton:Hide()
    end
    RelayoutTrail(frame, size)
end

local function HookNav(frame)
    if not frame then return end
    local d = frame.foreverFilterButton
    if d and not d.fdjRavenNav then
        d.fdjRavenNav = true
        d:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        d:SetScript("OnClick", function(self, mouseButton)
            if mouseButton == "RightButton" then
                if ForeverDungeonJournalDB and ForeverDungeonJournalDB.foreverOnly then
                    if FDJ.SetForeverOnly then FDJ.SetForeverOnly(false) end
                    if FDJ.RefreshHomeCards then pcall(FDJ.RefreshHomeCards) end
                    if FDJ.PaintForeverEmblem then pcall(FDJ.PaintForeverEmblem) end
                    if self:IsMouseOver() and self:GetScript("OnEnter") then self:GetScript("OnEnter")(self) end
                end
                return
            end
            if PlaySound then pcall(PlaySound, (SOUNDKIT and SOUNDKIT.IG_ABILITY_PAGE_TURN) or 836) end
            FDJ.SetHomeTab("dungeons")
        end)
        d:SetScript("OnEnter", function(self)
            if self.halo then self.halo:SetAlpha(1) end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            if ForeverDungeonJournalDB and ForeverDungeonJournalDB.foreverOnly then
                GameTooltip:SetText(L("FOREVER_ONLY_VIEW"), 0.36, 0.82, 1)
                GameTooltip:AddLine(L("FOREVER_ONLY_RCLICK"), 1, 1, 1)
            else
                GameTooltip:SetText(L("DUNGEONS"), 1, 0.82, 0)
                GameTooltip:AddLine(L("DUNGEONS_TIP"), 1, 1, 1, true)
            end
            GameTooltip:Show()
        end)
        d:SetScript("OnLeave", function(self)
            GameTooltip:Hide()
            if FDJ.PaintHomeTabs then pcall(FDJ.PaintHomeTabs) end
        end)
    end
    local r = frame.foreverRaidButton
    if r and not r.fdjRavenNav then
        r.fdjRavenNav = true
        r:SetScript("OnClick", function(self, mouseButton)
            if mouseButton == "RightButton" then return end
            if PlaySound then pcall(PlaySound, (SOUNDKIT and SOUNDKIT.IG_ABILITY_PAGE_TURN) or 836) end
            FDJ.SetHomeTab("raids")
        end)
        r:SetScript("OnEnter", function(self)
            if self.icon then self.icon:SetAlpha(1) end
            if self.halo then self.halo:SetAlpha(1) end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(L("RAIDS_TITLE"), 1, 0.82, 0)
            GameTooltip:AddLine(L("RAIDS_VIEW_TIP"), 1, 1, 1, true)
            GameTooltip:Show()
        end)
        r:SetScript("OnLeave", function(self)
            GameTooltip:Hide()
            if FDJ.PaintHomeTabs then pcall(FDJ.PaintHomeTabs) end
        end)
    end
    local t = frame.tierButton
    if t and not t.fdjRavenNav then
        t.fdjRavenNav = true
        t:SetScript("OnClick", function(self, button)
            if button == "RightButton" then return end
            if GameTooltip then GameTooltip:Hide() end
            if PlaySound then pcall(PlaySound, (SOUNDKIT and SOUNDKIT.IG_ABILITY_PAGE_TURN) or 836) end
            FDJ.SetHomeTab("tier")
        end)
    end
    local p = frame.pvpButton
    if p and not p.fdjRavenNav then
        p.fdjRavenNav = true
        p:SetScript("OnClick", function(self, button)
            if button == "RightButton" then return end
            if GameTooltip then GameTooltip:Hide() end
            if PlaySound then pcall(PlaySound, (SOUNDKIT and SOUNDKIT.IG_ABILITY_PAGE_TURN) or 836) end
            FDJ.SetHomeTab("pvp")
        end)
    end
end

do
    local prevPlace = FDJ.PlaceSleepingBagButton
    FDJ.PlaceSleepingBagButton = function(frame, raid, size, ...)
        size = size or NAV_SIZE
        if prevPlace then pcall(prevPlace, frame, raid, size, ...) end
        PlaceAttune(frame, raid, size)
        HookNav(frame)
        ApplyHomeTabIcons(frame)
        if FDJ.PaintHomeTabs then pcall(FDJ.PaintHomeTabs) end
    end
end

FDJ.IsOnyxiaIconShown = function()
    return false
end

-- Force Sets / PvP icons visible as nav (ignore Forever level gates).
FDJ.IsTierIconHidden = function() return false end
FDJ.IsPvPIconHidden = function() return false end

-- TierSets calls local PaintTabs() after OpenTierPage — re-paint our five tabs.
do
    local prev = FDJ.OpenTierPage
    if prev then
        FDJ.OpenTierPage = function(...)
            local db = DB()
            db.homeTab = "tier"
            db.homeRaidsOnly = nil
            db.homeAttunesOnly = nil
            local result = prev(...)
            if FDJ.PaintHomeTabs then pcall(FDJ.PaintHomeTabs) end
            return result
        end
    end
end

do
    local prev = FDJ.OpenPvPPage
    if prev then
        FDJ.OpenPvPPage = function(...)
            local db = DB()
            db.homeTab = "pvp"
            db.homeRaidsOnly = nil
            db.homeAttunesOnly = nil
            local result = prev(...)
            if FDJ.PaintHomeTabs then pcall(FDJ.PaintHomeTabs) end
            return result
        end
    end
end

-- --- Link all beside Track ---
do
    local prev = FDJ.UpdateQuestTrackButton
    FDJ.UpdateQuestTrackButton = function(name, ...)
        if prev then prev(name, ...) end
        local journal = Journal()
        local quests = name and FDJ.DB and FDJ.DB[name] and FDJ.DB[name].quests
        if FDJ.PlaceQuestListLinkAll then
            FDJ.PlaceQuestListLinkAll(journal, name, quests)
        end
    end
end

-- --- Hide Forever-only quests ---
local function StripForeverOnlyQuests()
    if type(FDJ.DB) ~= "table" or type(FDJ.FOREVER_ONLY_QUESTS) ~= "table" then return end
    for _, dungeon in pairs(FDJ.DB) do
        if type(dungeon) == "table" and type(dungeon.quests) == "table" then
            for _, quest in ipairs(dungeon.quests) do
                if type(quest) == "table" and FDJ.IsForeverOnlyQuest and FDJ.IsForeverOnlyQuest(quest.id) then
                    quest.hideFromMainList = true
                    quest.foreverOnly = true
                end
            end
        end
    end
    if type(FDJ.ORDER) == "table" and FDJ.FOREVER_ONLY_PAGES then
        for i = #FDJ.ORDER, 1, -1 do
            if FDJ.FOREVER_ONLY_PAGES[FDJ.ORDER[i]] then
                table.remove(FDJ.ORDER, i)
            end
        end
    end
end
StripForeverOnlyQuests()

if FDJ.SLEEPING_BAG_PAGE and FDJ.DB then
    FDJ.DB[FDJ.SLEEPING_BAG_PAGE] = nil
end
FDJ.SLEEPING_BAG_PAGE = nil
FDJ.IsSleepingBagHidden = function() return true end
