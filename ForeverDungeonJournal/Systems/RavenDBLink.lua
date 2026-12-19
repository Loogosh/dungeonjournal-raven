local ADDON_NAME, FDJ = ...
FDJ = FDJ or _G.ForeverDungeonJournal_NS

local BASE = "https://database.ravencraft.io"

local function Chat()
    return DEFAULT_CHAT_FRAME
end

local function L(key)
    if type(FDJ.L) == "function" then
        return FDJ.L(key)
    end
    return key
end

function FDJ.RavenDBUrl(kind, id)
    id = tonumber(id)
    if not id or id <= 0 then return nil end
    if kind == "item" then
        return BASE .. "/item/" .. id
    end
    return BASE .. "/quest/" .. id
end

function FDJ.PrintRavenDBLink(kind, id, label)
    local url = FDJ.RavenDBUrl(kind, id)
    if not url then return false end
    local frame = Chat()
    if not frame then return false end
    local text = label or ((kind == "item" and "item " or "quest ") .. tostring(id))
    frame:AddMessage(("|cff79b8ff|Hurl:%s|h[%s]|h|r"):format(url, text))
    return true
end

function FDJ.PrintQuestRavenLink(questID, name)
    questID = tonumber(questID)
    if not questID or questID <= 0 then return false end
    local title = name
    if (not title or title == "") and C_QuestLog and type(C_QuestLog.GetQuestInfo) == "function" then
        local ok, live = pcall(C_QuestLog.GetQuestInfo, questID)
        if ok and type(live) == "string" and live ~= "" then title = live end
    end
    return FDJ.PrintRavenDBLink("quest", questID, title or ("quest " .. questID))
end

function FDJ.PrintItemRavenLink(itemID, name)
    itemID = tonumber(itemID)
    if not itemID or itemID <= 0 then return false end
    return FDJ.PrintRavenDBLink("item", itemID, name or ("item " .. itemID))
end

function FDJ.PrintDungeonQuestLinks(dungeonName, quests)
    local frame = Chat()
    if not frame or type(quests) ~= "table" then return 0 end
    frame:AddMessage("|cffffd100DungeonJournal — " .. tostring(dungeonName or "Quests") .. "|r")
    local n = 0
    for _, quest in ipairs(quests) do
        if type(quest) == "table" and tonumber(quest.id) then
            if FDJ.PrintQuestRavenLink(quest.id, quest.name) then
                n = n + 1
            end
        end
    end
    return n
end

local function PlaceBesideMeta(btn, anchor, metaWidth, wrappedY)
    btn:ClearAllPoints()
    if wrappedY then
        btn:SetPoint("LEFT", anchor, "BOTTOMLEFT", metaWidth + 6, wrappedY)
    else
        btn:SetPoint("LEFT", anchor, "LEFT", metaWidth + 6, 0)
    end
end

function FDJ.SetRowLinkButton(button, show)
    if not button then return nil end
    local link = button.ravenLink
    if not show then
        if link then link:Hide() end
        return nil
    end
    if not link then
        link = CreateFrame("Button", nil, button, "UIPanelButtonTemplate")
        if FDJ.OwnFonts then FDJ.OwnFonts(link) end
        button.ravenLink = link
        link:SetHeight(18)
        link:SetFrameLevel(button:GetFrameLevel() + 6)
        link:RegisterForClicks("LeftButtonUp")
        link:SetNormalFontObject("ForeverDJ_GameFontNormalSmall")
        link:SetHighlightFontObject("ForeverDJ_GameFontHighlightSmall")
        link:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:AddLine(L("LINK"), 1, 0.82, 0.25)
            GameTooltip:AddLine(L("LINK_TIP"), 0.85, 0.85, 0.85, true)
            GameTooltip:Show()
        end)
        link:SetScript("OnLeave", function() GameTooltip:Hide() end)
        link:SetScript("OnClick", function(self)
            local owner = self:GetParent()
            if not owner or not owner.questID then return end
            FDJ.PrintQuestRavenLink(owner.questID, owner.fdjQuestName)
        end)
    end
    link:SetText(L("LINK"))
    local fs = link:GetFontString()
    if fs then fs:SetTextColor(0.47, 0.72, 1.00) end
    link:SetWidth(math.max(36, math.ceil(((fs and fs:GetStringWidth()) or 24) + 14)))

    local metaWidth, wrappedY = 0, nil
    if FDJ.MetaIconSpot and button.meta then
        metaWidth, wrappedY = FDJ.MetaIconSpot(button.meta)
    end
    local chain = FDJ.RowChainControl and FDJ.RowChainControl(button)
    if chain and chain:IsShown() then
        link:ClearAllPoints()
        link:SetPoint("LEFT", chain, "RIGHT", 4, 0)
    else
        PlaceBesideMeta(link, button.meta or button, metaWidth, wrappedY)
    end
    link:Show()
    return link
end

function FDJ.RowLinkControl(button)
    if button and button.ravenLink and button.ravenLink:IsShown() then
        return button.ravenLink
    end
    return nil
end

function FDJ.PlaceDetailLinkButtons(parent, quest, cursorY, dungeonQuests, dungeonName)
    if not parent then return cursorY end
    -- Link all lives on the quest list header (beside Track), not in detail.
    if FDJ._detailLinkAllBtn then FDJ._detailLinkAllBtn:Hide() end

    local hasQuest = type(quest) == "table" and tonumber(quest.id)
    if not hasQuest then
        if FDJ._detailLinkBtn then FDJ._detailLinkBtn:Hide() end
        return cursorY
    end

    local link = FDJ._detailLinkBtn
    if not link then
        link = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
        if FDJ.OwnFonts then FDJ.OwnFonts(link) end
        FDJ._detailLinkBtn = link
        link:SetHeight(24)
        link:RegisterForClicks("LeftButtonUp")
        link:SetScript("OnClick", function(self)
            if self.questID then FDJ.PrintQuestRavenLink(self.questID, self.questName) end
        end)
        link:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:AddLine(L("LINK"), 1, 0.82, 0.25)
            GameTooltip:AddLine(L("LINK_TIP"), 0.85, 0.85, 0.85, true)
            GameTooltip:Show()
        end)
        link:SetScript("OnLeave", function() GameTooltip:Hide() end)
    end
    link:SetParent(parent)
    link.questID = quest.id
    link.questName = quest.name
    link:SetText(L("LINK"))
    local fs = link:GetFontString()
    link:SetWidth(math.max(56, math.ceil(((fs and fs:GetStringWidth()) or 28) + 20)))
    link:ClearAllPoints()
    link:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -cursorY)
    link:Show()
    return cursorY + 33
end

--- Place "Link all" beside Track on the quest list header.
function FDJ.PlaceQuestListLinkAll(journal, dungeonName, quests)
    if not journal then return end
    local parent = journal.questLeftPanel or journal.questTrackButton and journal.questTrackButton:GetParent()
    if not parent then return end

    local linkAll = FDJ._listLinkAllBtn
    if not linkAll then
        linkAll = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
        if FDJ.OwnFonts then FDJ.OwnFonts(linkAll) end
        FDJ._listLinkAllBtn = linkAll
        linkAll:SetHeight(22)
        linkAll:RegisterForClicks("LeftButtonUp")
        linkAll:SetScript("OnClick", function(self)
            FDJ.PrintDungeonQuestLinks(self.dungeonName, self.quests)
        end)
        linkAll:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:AddLine(L("LINK_ALL"), 1, 0.82, 0.25)
            GameTooltip:AddLine(L("LINK_ALL_TIP"), 0.85, 0.85, 0.85, true)
            GameTooltip:Show()
        end)
        linkAll:SetScript("OnLeave", function() GameTooltip:Hide() end)
    end

    local list = type(quests) == "table" and quests or nil
    local n = 0
    if list then
        for _, q in ipairs(list) do
            if type(q) == "table" and tonumber(q.id) then n = n + 1 end
        end
    end
    if n == 0 or not dungeonName then
        linkAll:Hide()
        return
    end

    linkAll:SetParent(parent)
    linkAll.quests = list
    linkAll.dungeonName = dungeonName
    linkAll:SetText(L("LINK_ALL"))
    local fsAll = linkAll:GetFontString()
    if linkAll.SetNormalFontObject then linkAll:SetNormalFontObject("ForeverDJ_GameFontNormal") end
    if linkAll.SetHighlightFontObject then linkAll:SetHighlightFontObject("ForeverDJ_GameFontNormal") end
    if fsAll then fsAll:SetTextColor(1.00, 0.82, 0.27) end
    linkAll:SetWidth(math.max(72, math.ceil(((fsAll and fsAll:GetStringWidth()) or 48) + 20)))
    linkAll:ClearAllPoints()
    local track = journal.questTrackButton
    local route = journal.questRouteButton
    if track and track:IsShown() then
        linkAll:SetPoint("LEFT", track, "RIGHT", 4, 0)
    elseif route and route:IsShown() then
        linkAll:SetPoint("LEFT", route, "RIGHT", 4, 0)
    else
        linkAll:SetPoint("TOPLEFT", parent, "TOPLEFT", 10, -30)
    end
    linkAll:Show()
end
