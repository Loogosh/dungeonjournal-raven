





local FDJ = _G.ForeverDungeonJournal_NS
if not FDJ then return end

-- Raven: custom round home-tab medallions. Forever-only keeps alternate art.
local ICON = "Interface\\AddOns\\ForeverDungeonJournal\\Media\\TabDungeons"
local ICON_ONLY = "Interface\\AddOns\\ForeverDungeonJournal\\Media\\ForeverOnlyIcon"
local MASK = "Interface\\CharacterFrame\\TempPortraitAlphaMask"
local NAV_SIZE = 48
do
    local strings = {
        enUS = { "Forever Only View", "Right-click to disable" },
        deDE = { "Nur-Forever-Ansicht", "Rechtsklick zum Ausschalten" },
        frFR = { "Vue Forever uniquement", "Clic droit pour désactiver" },
        esES = { "Vista solo Forever", "Clic derecho para desactivar" },
        itIT = { "Vista solo Forever", "Clic destro per disattivare" },
        ptBR = { "Visão só Forever", "Clique com o botão direito para desativar" },
        ruRU = { "Только подземелья Forever", "Щелкните правой кнопкой, чтобы отключить" },
        koKR = { "Forever 전용 보기", "우클릭하여 끄기" },
        zhCN = { "仅Forever视图", "右键点击关闭" },
        zhTW = { "僅Forever檢視", "右鍵點擊關閉" },
    }
    strings.esMX = strings.esES
    for locale, pair in pairs(strings) do
        local t = FDJ.Locales and FDJ.Locales[locale]
        if t then
            if t.FOREVER_ONLY_VIEW == nil then t.FOREVER_ONLY_VIEW = pair[1] end
            if t.FOREVER_ONLY_RCLICK == nil then t.FOREVER_ONLY_RCLICK = pair[2] end
        end
    end
end


FDJ.FOREVER_DUNGEONS = {
    ["Hall of Thanes"] = true,
    ["Ruins of Lordaeron"] = true,
    ["Excavation Site: Wetlands"] = true,
    ["City of Dalaran"] = true,
    ["The Drowned City"] = true,
    ["Krol'dok Stronghold"] = true,
    ["Alcaz Prison"] = true,
    ["Blackmaw Hold"] = true,
    ["Shaper's Terrace"] = true,
}

local function L(key, ...)
    if FDJ.L then return FDJ.L(key, ...) end
    return key
end

local function Active()
    return ForeverDungeonJournalDB and ForeverDungeonJournalDB.foreverOnly and true or false
end



function FDJ.IsForeverOnly()
    return Active()
end

function FDJ.SetForeverOnly(on)
    ForeverDungeonJournalDB = ForeverDungeonJournalDB or {}
    ForeverDungeonJournalDB.foreverOnly = on and true or nil
    if FDJ.RefreshSettingsChecks then pcall(FDJ.RefreshSettingsChecks) end
end









do
    local f = CreateFrame("Frame")
    f:RegisterEvent("ADDON_LOADED")
    f:SetScript("OnEvent", function(self, _, name)
        if name ~= "ForeverDungeonJournal" then return end
        self:UnregisterEvent("ADDON_LOADED")
        ForeverDungeonJournalDB = ForeverDungeonJournalDB or {}
        if not ForeverDungeonJournalDB.foreverOnlyReset then
            ForeverDungeonJournalDB.foreverOnly = nil
            ForeverDungeonJournalDB.foreverOnlyReset = 1
        end
        -- Raven 1.14.2: prefer Classic + Raven customs over Forever-only instances.
        if FDJ.IS_RAVEN and ForeverDungeonJournalDB.ravenOnly == nil then
            ForeverDungeonJournalDB.ravenOnly = true
        end
    end)
end


function FDJ.HomeFilterHides(dungeonName)
    if FDJ.ShouldShowDungeon and not FDJ.ShouldShowDungeon(dungeonName) then
        return true
    end
    if Active() then
        return not FDJ.FOREVER_DUNGEONS[dungeonName]
    end
    -- Raven client default: hide Forever-only customs that are not on Raven.
    local db = ForeverDungeonJournalDB
    if type(db) == "table" and db.ravenOnly then
        if FDJ.FOREVER_DUNGEONS and FDJ.FOREVER_DUNGEONS[dungeonName]
            and not (FDJ.RAVEN_DUNGEONS and FDJ.RAVEN_DUNGEONS[dungeonName]) then
            return true
        end
    end
    return false
end



local function Tint(frame)
    local home = frame and frame.homePanel
    if not home then return end
    if Active() then
        home:SetBackdropColor(0.02, 0.16, 0.27, 0.96)
        home:SetBackdropBorderColor(0.23, 0.76, 0.96, 1)
        if frame.homeParchment then frame.homeParchment:SetVertexColor(0.70, 0.90, 1.00) end
        frame.fdjForeverTint = true
    elseif frame.fdjForeverTint then
        home:SetBackdropColor(0.16, 0.12, 0.07, 0.96)
        home:SetBackdropBorderColor(0.47, 0.34, 0.16, 1)
        if frame.homeParchment then frame.homeParchment:SetVertexColor(1.00, 0.95, 0.84) end
        frame.fdjForeverTint = nil
        if FDJ.ApplyDarkHome then FDJ.ApplyDarkHome(frame) end
    end
end
FDJ.TintForeverView = Tint

local function Paint(btn)
    -- Icon/tint only. Selection halo+ring owned by RavenHome.PaintHomeTabs
    -- (do not reset halo here — that killed highlight on tabs 1–3).
    local only = Active()
    if btn.fdjOnly ~= only then
        btn.fdjOnly = only
        btn.icon:SetTexture(only and ICON_ONLY or ICON)
        if btn.hl then btn.hl:SetTexture(only and ICON_ONLY or ICON) end
    end
    Tint(_G.ForeverDungeonJournalFrame)
    if btn.icon then
        if btn.icon.SetDesaturated then btn.icon:SetDesaturated(false) end
        btn.icon:SetAlpha(1)
    end
    if btn.glow then btn.glow:Hide() end
end





local HINT = {
    enUS = "Switch back to full view", deDE = "Zurück zur vollen Ansicht",
    frFR = "Revenir à la vue complète", esES = "Volver a la vista completa", esMX = "Volver a la vista completa",
    itIT = "Torna alla vista completa", ptBR = "Voltar à visão completa",
    ruRU = "Вернуться к полному списку", koKR = "전체 보기로 돌아가기",
    zhCN = "切换回完整视图", zhTW = "切換回完整檢視",
}
local function ShowFullViewHint(btn)
    ForeverDungeonJournalDB = ForeverDungeonJournalDB or {}
    if ForeverDungeonJournalDB.foreverHintShown then return end
    ForeverDungeonJournalDB.foreverHintShown = true
    local h = FDJ.foreverHint
    if not h then
        h = CreateFrame("Frame", nil, UIParent, "BackdropTemplate")
        FDJ.foreverHint = h
        h:SetFrameStrata("FULLSCREEN_DIALOG")
        h:SetSize(240, 32)
        h:SetBackdrop({
            bgFile = "Interface\\Buttons\\WHITE8X8",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            edgeSize = 12,
            insets = { left = 3, right = 3, top = 3, bottom = 3 },
        })
        h:SetBackdropColor(0, 0, 0, 0.92)
        h:SetBackdropBorderColor(0.6, 0.6, 0.6, 1)
        h.arrow = h:CreateTexture(nil, "OVERLAY")
        h.arrow:SetTexture("Interface\\AddOns\\ForeverDungeonJournal\\Media\\QuestNextArrow")
        h.arrow:SetVertexColor(1, 0.12, 0.08)
        h.arrow:SetSize(24, 24)
        h.arrow:SetPoint("RIGHT", -6, 0)
        h.text = h:CreateFontString(nil, "OVERLAY", "ForeverDJ_GameFontHighlightLarge")
        h.text:SetPoint("RIGHT", h.arrow, "LEFT", -6, 0)
        h.text:SetTextColor(1, 1, 1)
        h.text:SetShadowColor(0, 0, 0, 1)
        h.text:SetShadowOffset(1, -1)
        h:SetScript("OnUpdate", function(self, elapsed)
            self.t = (self.t or 0) + elapsed

            self:SetAlpha(0.55 + 0.45 * math.sin(self.t * 4))
            self.arrow:SetPoint("RIGHT", -6 + 3 * math.abs(math.sin(self.t * 4)), 0)
            if not Active() or not (self.fdjTarget and self.fdjTarget:IsVisible()) then self:Hide() end
        end)
    end
    local lang = FDJ.GetLanguage and FDJ.GetLanguage() or "enUS"
    h.text:SetText(HINT[lang] or HINT.enUS)
    h:SetWidth((h.text:GetStringWidth() or 180) + 50)
    h:ClearAllPoints()
    h:SetPoint("RIGHT", btn, "LEFT", -8, 0)
    h.fdjTarget = btn
    h.t = 0
    h:Show()
end

local function Build(frame)
    local home = frame.homePanel
    local btn = CreateFrame("Button", nil, home)
    btn:SetSize(NAV_SIZE, NAV_SIZE)
    btn:SetFrameLevel(home:GetFrameLevel() + 5)

    local halo = btn:CreateTexture(nil, "BACKGROUND", nil, -1)
    halo:SetTexture("Interface\\AddOns\\ForeverDungeonJournal\\Media\\TickGlow")
    halo:SetBlendMode("ADD")
    halo:SetVertexColor(1, 0.82, 0.35)
    halo:SetPoint("CENTER")
    halo:SetAlpha(0.75)
    btn.halo = halo

    local icon = btn:CreateTexture(nil, "ARTWORK")
    icon:SetTexture(ICON)
    icon:SetPoint("CENTER")
    icon:SetSize(NAV_SIZE, NAV_SIZE)
    if btn.CreateMaskTexture and icon.AddMaskTexture then
        local mask = btn:CreateMaskTexture()
        mask:SetTexture(MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(icon)
        icon:AddMaskTexture(mask)
        icon.fdjRoundMasked = true
    end
    btn.icon = icon

    local hl = btn:CreateTexture(nil, "HIGHLIGHT")
    hl:SetTexture(ICON)
    hl:SetPoint("CENTER")
    hl:SetSize(NAV_SIZE, NAV_SIZE)
    hl:SetBlendMode("ADD")
    hl:SetAlpha(0.35)
    if btn.CreateMaskTexture and hl.AddMaskTexture then
        local mask = btn:CreateMaskTexture()
        mask:SetTexture(MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(hl)
        hl:AddMaskTexture(mask)
        hl.fdjRoundMasked = true
    end
    btn.hl = hl

    btn:SetScript("OnMouseDown", function()
        local s = btn:GetWidth() or NAV_SIZE
        if s < 1 then s = NAV_SIZE end
        icon:ClearAllPoints()
        icon:SetPoint("CENTER", 1, -1)
        icon:SetSize(s, s)
    end)
    btn:SetScript("OnMouseUp", function()
        local s = btn:GetWidth() or NAV_SIZE
        if s < 1 then s = NAV_SIZE end
        icon:ClearAllPoints()
        icon:SetPoint("CENTER")
        icon:SetSize(s, s)
    end)
    btn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    btn:SetScript("OnClick", function(self, mouseButton)
        if mouseButton == "RightButton" then
            if Active() then
                FDJ.SetForeverOnly(false)
                if FDJ.RefreshHomeCards then pcall(FDJ.RefreshHomeCards) end
                Paint(self)
                if self:IsMouseOver() and self:GetScript("OnEnter") then self:GetScript("OnEnter")(self) end
            end
            return
        end
        if PlaySound then pcall(PlaySound, (SOUNDKIT and SOUNDKIT.IG_ABILITY_PAGE_TURN) or 836) end
        if FDJ.ShowDungeonsTab then FDJ.ShowDungeonsTab() end
        if FDJ.PaintHomeTabs then pcall(FDJ.PaintHomeTabs) end
    end)
    btn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        if Active() then
            GameTooltip:SetText(L("FOREVER_ONLY_VIEW"), 0.36, 0.82, 1)
            GameTooltip:AddLine(L("FOREVER_ONLY_RCLICK"), 1, 1, 1)
        else
            GameTooltip:SetText(L("DUNGEONS"), 1, 0.82, 0)
            GameTooltip:AddLine(L("DUNGEONS_TIP"), 1, 1, 1, true)
        end
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    frame.foreverFilterButton = btn
    return btn
end


function FDJ.PaintForeverEmblem()
    local frame = _G.ForeverDungeonJournalFrame
    if frame and frame.foreverFilterButton then Paint(frame.foreverFilterButton) end
    if FDJ.PaintHomeTabs then pcall(FDJ.PaintHomeTabs) end
end


-- Raven: custom round raids medallion.
local RAID_ICON = "Interface\\AddOns\\ForeverDungeonJournal\\Media\\TabRaids"
local function PaintRaid(btn)
    -- Nav icons stay fully colored; selection is ring/halo only (RavenHome).
    if not btn or not btn.icon then return end
    if btn.icon.SetDesaturated then btn.icon:SetDesaturated(false) end
    btn.icon:SetAlpha(1)
end
FDJ.PaintRaidEmblem = function()
    local frame = _G.ForeverDungeonJournalFrame
    if frame and frame.foreverRaidButton then PaintRaid(frame.foreverRaidButton) end
end
local function BuildRaid(frame)
    local home = frame.homePanel
    local btn = CreateFrame("Button", nil, home)
    btn:SetSize(NAV_SIZE, NAV_SIZE)
    btn:SetFrameLevel(home:GetFrameLevel() + 5)

    local halo = btn:CreateTexture(nil, "BACKGROUND", nil, -1)
    halo:SetTexture("Interface\\AddOns\\ForeverDungeonJournal\\Media\\TickGlow")
    halo:SetBlendMode("ADD")
    halo:SetVertexColor(1, 0.82, 0.35)
    halo:SetPoint("CENTER")
    halo:SetAlpha(0.75)
    btn.halo = halo

    local icon = btn:CreateTexture(nil, "ARTWORK")
    icon:SetTexture(RAID_ICON)
    icon:SetPoint("CENTER")
    icon:SetSize(NAV_SIZE, NAV_SIZE)
    if btn.CreateMaskTexture and icon.AddMaskTexture then
        local mask = btn:CreateMaskTexture()
        mask:SetTexture(MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(icon)
        icon:AddMaskTexture(mask)
        icon.fdjRoundMasked = true
    end
    btn.icon = icon
    PaintRaid(btn)
    btn:RegisterForClicks("LeftButtonUp")
    btn:SetScript("OnClick", function(self, mouseButton)
        if mouseButton == "RightButton" then return end
        if PlaySound then pcall(PlaySound, (SOUNDKIT and SOUNDKIT.IG_ABILITY_PAGE_TURN) or 836) end
        if FDJ.SetHomeTab then FDJ.SetHomeTab("raids") else
            if FDJ.ToggleRaidsView then FDJ.ToggleRaidsView() end
        end
        if FDJ.PaintHomeTabs then pcall(FDJ.PaintHomeTabs) end
    end)
    btn:SetScript("OnEnter", function(self)
        if self.icon then self.icon:SetAlpha(1) end
        if self.halo then self.halo:SetAlpha(1) end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L("RAIDS_TITLE"), 1, 0.82, 0)
        GameTooltip:AddLine(L("RAIDS_VIEW_TIP"), 1, 1, 1, true)
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function(self)
        PaintRaid(self)
        GameTooltip:Hide()
        if FDJ.PaintHomeTabs then pcall(FDJ.PaintHomeTabs) end
    end)
    frame.foreverRaidButton = btn
    return btn
end

local function PlaceRaid(frame, emblem, size)
    local btn = frame.foreverRaidButton or BuildRaid(frame)
    size = size or NAV_SIZE
    btn:SetSize(size, size)
    if btn.icon then
        btn.icon:ClearAllPoints()
        btn.icon:SetPoint("CENTER")
        btn.icon:SetSize(size, size)
    end
    btn:ClearAllPoints()
    btn:SetPoint("LEFT", emblem, "RIGHT", 12, 0)
    btn:Show()
end

local function Place(frame)
    local home = frame and frame.homePanel
    if not home then return end
    local btn = frame.foreverFilterButton or Build(frame)
    btn:ClearAllPoints()
    local rpg = FDJ.IsRPGMode and FDJ.IsRPGMode()
    local emblemSize = NAV_SIZE
    if rpg and frame.rpgBar and frame.rpgBar:IsShown() then
        frame.rpgBar:ClearAllPoints()
        frame.rpgBar:SetPoint("TOPLEFT", home, "TOPLEFT", 26, -(FDJ.RPG_BAR_Y or 37))
        emblemSize = 44
        btn:SetSize(emblemSize, emblemSize)
        btn:SetPoint("BOTTOMLEFT", frame.rpgBar, "TOPLEFT", 2, 2)
    else
        if frame.homeTitle then frame.homeTitle:Hide() end
        if frame.homeSubtitle then frame.homeSubtitle:Hide() end
        btn:SetSize(emblemSize, emblemSize)
        btn:SetPoint("TOPLEFT", home, "TOPLEFT", 18, -8)
    end
    if btn.icon then
        btn.icon:ClearAllPoints()
        btn.icon:SetPoint("CENTER")
        btn.icon:SetSize(emblemSize, emblemSize)
    end
    if btn.hl then
        btn.hl:ClearAllPoints()
        btn.hl:SetPoint("CENTER")
        btn.hl:SetSize(emblemSize, emblemSize)
    end
    Paint(btn)
    btn:Show()
    PlaceRaid(frame, btn, emblemSize)

    if FDJ.PlaceSleepingBagButton and frame.foreverRaidButton then
        pcall(FDJ.PlaceSleepingBagButton, frame, frame.foreverRaidButton, emblemSize)
    end
end



local orig = FDJ.UpdateRPGHeader
FDJ.UpdateRPGHeader = function(frame, ...)
    if orig then pcall(orig, frame, ...) end
    pcall(Place, frame)
end
