-- Raven 1.14.2 shims for ForeverDungeonJournal (Interface 16001 → 11402).
-- Load first. Soft-stubs only; missing APIs degrade features, do not error at load.

local ADDON_NAME, FDJ = ...
if type(FDJ) ~= "table" then
	FDJ = _G.ForeverDungeonJournal_NS or {}
end
_G.ForeverDungeonJournal_NS = FDJ
FDJ.ADDON_NAME = ADDON_NAME or "ForeverDungeonJournal"
FDJ.IS_RAVEN = true

-- Forever secret-value API (absent / unused on Raven).
if type(_G.issecretvalue) ~= "function" then
	function _G.issecretvalue(_)
		return false
	end
end

-- C_AddOns.GetAddOnMetadata → GetAddOnMetadata
do
	local C = _G.C_AddOns
	if type(C) ~= "table" then
		C = {}
		_G.C_AddOns = C
	end
	if type(C.GetAddOnMetadata) ~= "function" and type(_G.GetAddOnMetadata) == "function" then
		C.GetAddOnMetadata = _G.GetAddOnMetadata
	end
	if type(C.IsAddOnLoaded) ~= "function" and type(_G.IsAddOnLoaded) == "function" then
		C.IsAddOnLoaded = _G.IsAddOnLoaded
	end
	if type(C.GetAddOnInfo) ~= "function" and type(_G.GetAddOnInfo) == "function" then
		C.GetAddOnInfo = _G.GetAddOnInfo
	end
	if type(C.EnableAddOn) ~= "function" and type(_G.EnableAddOn) == "function" then
		C.EnableAddOn = _G.EnableAddOn
	end
	if type(C.DisableAddOn) ~= "function" and type(_G.DisableAddOn) == "function" then
		C.DisableAddOn = _G.DisableAddOn
	end
end

-- CreateColor (used for themed text); minimal stub.
if type(_G.CreateColor) ~= "function" then
	function _G.CreateColor(r, g, b, a)
		return { r = r or 1, g = g or 1, b = b or 1, a = a or 1, GetRGB = function(self)
			return self.r, self.g, self.b
		end, GetRGBA = function(self)
			return self.r, self.g, self.b, self.a
		end, GenerateHexColor = function(self)
			return string.format("ff%02x%02x%02x", (self.r or 1) * 255, (self.g or 1) * 255, (self.b or 1) * 255)
		end }
	end
end

-- Settings API (retail options) — no-op on Classic Era.
if type(_G.Settings) ~= "table" then
	_G.Settings = {
		RegisterAddOnCategory = function() end,
		RegisterCanvasLayoutCategory = function()
			return {}
		end,
		RegisterVerticalLayoutCategory = function()
			return {}
		end,
		OpenToCategory = function() end,
	}
end

-- ScrollUtil / NineSlice: feature-detect at call sites; empty tables avoid nil index at load.
if type(_G.ScrollUtil) ~= "table" then
	_G.ScrollUtil = {}
end
if type(_G.NineSliceUtil) ~= "table" then
	_G.NineSliceUtil = {}
end

-- C_Texture.GetAtlasInfo soft stub
do
	local T = _G.C_Texture
	if type(T) ~= "table" then
		T = {}
		_G.C_Texture = T
	end
	if type(T.GetAtlasInfo) ~= "function" then
		function T.GetAtlasInfo(_)
			return nil
		end
	end
end

-- C_TooltipInfo soft stub (tooltips fall back to GameTooltip SetItemByID paths in Journal).
if type(_G.C_TooltipInfo) ~= "table" then
	_G.C_TooltipInfo = {
		GetItemByID = function()
			return nil
		end,
		GetHyperlink = function()
			return nil
		end,
	}
end

-- C_Item → classic GetItemInfo*
do
	local I = _G.C_Item
	if type(I) ~= "table" then
		I = {}
		_G.C_Item = I
	end
	if type(I.GetItemInfo) ~= "function" and type(_G.GetItemInfo) == "function" then
		I.GetItemInfo = _G.GetItemInfo
	end
	if type(I.GetItemInfoInstant) ~= "function" and type(_G.GetItemInfoInstant) == "function" then
		I.GetItemInfoInstant = _G.GetItemInfoInstant
	end
	if type(I.GetItemIconByID) ~= "function" then
		I.GetItemIconByID = function(id)
			if type(_G.GetItemIcon) == "function" then
				return _G.GetItemIcon(id)
			end
			local _, _, _, _, _, _, _, _, _, icon = _G.GetItemInfo(id)
			return icon
		end
	end
	if type(I.GetItemQualityColor) ~= "function" and type(_G.GetItemQualityColor) == "function" then
		I.GetItemQualityColor = _G.GetItemQualityColor
	end
	if type(I.GetItemCount) ~= "function" and type(_G.GetItemCount) == "function" then
		I.GetItemCount = _G.GetItemCount
	end
end

-- C_Spell → GetSpellInfo
do
	local S = _G.C_Spell
	if type(S) ~= "table" then
		S = {}
		_G.C_Spell = S
	end
	if type(S.GetSpellName) ~= "function" then
		S.GetSpellName = function(id)
			if type(_G.GetSpellInfo) == "function" then
				return (_G.GetSpellInfo(id))
			end
		end
	end
	if type(S.GetSpellInfo) ~= "function" and type(_G.GetSpellInfo) == "function" then
		S.GetSpellInfo = function(id)
			local name, rank, icon, castTime, minRange, maxRange, spellId = _G.GetSpellInfo(id)
			if not name then return nil end
			return {
				name = name,
				rank = rank,
				iconID = icon,
				castTime = castTime,
				minRange = minRange,
				maxRange = maxRange,
				spellID = spellId or id,
			}
		end
	end
end

-- C_QuestLog — classic quest log fallbacks (partial; missing APIs stay nil-safe via pcall in Journal).
do
	local Q = _G.C_QuestLog
	if type(Q) ~= "table" then
		Q = {}
		_G.C_QuestLog = Q
	end
	if type(Q.GetLogIndexForQuestID) ~= "function" and type(_G.GetQuestLogIndexByID) == "function" then
		Q.GetLogIndexForQuestID = _G.GetQuestLogIndexByID
	end
	if type(Q.IsQuestFlaggedCompleted) ~= "function" and type(_G.IsQuestFlaggedCompleted) == "function" then
		Q.IsQuestFlaggedCompleted = _G.IsQuestFlaggedCompleted
	end
	if type(Q.IsComplete) ~= "function" then
		Q.IsComplete = function(questID)
			local idx = Q.GetLogIndexForQuestID and Q.GetLogIndexForQuestID(questID)
			if type(idx) ~= "number" or idx <= 0 then return false end
			if type(_G.GetQuestLogTitle) == "function" then
				local _, _, _, _, _, isComplete = _G.GetQuestLogTitle(idx)
				return isComplete == 1 or isComplete == true
			end
			return false
		end
	end
	if type(Q.IsPushableQuest) ~= "function" and type(_G.GetQuestLogPushable) == "function" then
		Q.IsPushableQuest = function(questID)
			local idx = Q.GetLogIndexForQuestID and Q.GetLogIndexForQuestID(questID)
			if type(idx) ~= "number" or idx <= 0 then return false end
			_G.SelectQuestLogEntry(idx)
			return _G.GetQuestLogPushable() and true or false
		end
	end
	if type(Q.SetSelectedQuest) ~= "function" then
		Q.SetSelectedQuest = function(questID)
			local idx = Q.GetLogIndexForQuestID and Q.GetLogIndexForQuestID(questID)
			if type(idx) == "number" and idx > 0 and type(_G.SelectQuestLogEntry) == "function" then
				_G.SelectQuestLogEntry(idx)
			end
		end
	end
	if type(Q.SetAbandonQuest) ~= "function" and type(_G.SetAbandonQuest) == "function" then
		Q.SetAbandonQuest = _G.SetAbandonQuest
	end
	if type(Q.RequestLoadQuestByID) ~= "function" then
		Q.RequestLoadQuestByID = function() end
	end
end

-- C_Container → classic bag APIs
do
	local C = _G.C_Container
	if type(C) ~= "table" then
		C = {}
		_G.C_Container = C
	end
	if type(C.GetContainerNumSlots) ~= "function" and type(_G.GetContainerNumSlots) == "function" then
		C.GetContainerNumSlots = _G.GetContainerNumSlots
	end
	if type(C.GetContainerItemLink) ~= "function" and type(_G.GetContainerItemLink) == "function" then
		C.GetContainerItemLink = _G.GetContainerItemLink
	end
	if type(C.GetContainerItemInfo) ~= "function" and type(_G.GetContainerItemInfo) == "function" then
		C.GetContainerItemInfo = function(bag, slot)
			local texture, count, locked, quality, readable, lootable, link, isFiltered, noValue, itemID =
				_G.GetContainerItemInfo(bag, slot)
			if not texture and not link and not itemID then return nil end
			return {
				iconFileID = texture,
				stackCount = count,
				isLocked = locked,
				quality = quality,
				isReadable = readable,
				hasLoot = lootable,
				hyperlink = link,
				isFiltered = isFiltered,
				hasNoValue = noValue,
				itemID = itemID,
			}
		end
	end
end

-- Addon compartment (retail bag menu) — globals referenced from TOC; define no-ops.
function ForeverDungeonJournal_OnAddonCompartmentClick()
	if FDJ.ToggleJournal then
		FDJ.ToggleJournal()
	elseif _G.SlashCmdList and _G.SlashCmdList.FOREVERDUNGEONJOURNAL then
		_G.SlashCmdList.FOREVERDUNGEONJOURNAL("")
	end
end
function ForeverDungeonJournal_OnAddonCompartmentEnter() end
function ForeverDungeonJournal_OnAddonCompartmentLeave() end
