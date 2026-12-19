-- Raven mode: highlight / filter RavenCraft instances (parallel to ForeverFilter).
local FDJ = _G.ForeverDungeonJournal_NS
if not FDJ then return end

-- Populated by Data/RavenDungeons.lua; keep a fallback list if that file is skipped.
FDJ.RAVEN_DUNGEONS = FDJ.RAVEN_DUNGEONS or {
	["Stormwind Vault"] = true,
	["The Black Morass"] = true,
	["Karazhan Crypt"] = true,
	["Crescent Grove"] = true,
	["Hateforge Quarry"] = true,
	["Gilneas City"] = true,
	["Dragonmaw Retreat"] = true,
	["Stormwrought Ruins"] = true,
	["Windhorn Canyon"] = true,
	["Frostmane Hollow"] = true,
	["Lower Karazhan Halls"] = true,
	["Emerald Sanctum"] = true,
	["Tower of Karazhan"] = true,
	["Timbermaw Hold"] = true,
}

function FDJ.IsRavenDungeon(name)
	return name and FDJ.RAVEN_DUNGEONS[name] and true or false
end

function FDJ.IsForeverDungeon(name)
	return name and FDJ.FOREVER_DUNGEONS and FDJ.FOREVER_DUNGEONS[name] and true or false
end

-- Forever-only quest-chain pages (not real Raven content). Sleeping Bag 79007/79008 = 404 on Raven DB.
FDJ.FOREVER_ONLY_PAGES = FDJ.FOREVER_ONLY_PAGES or {
	["Cozy Sleeping Bag"] = true,
}

function FDJ.IsForeverOnlyPage(name)
	return name and FDJ.FOREVER_ONLY_PAGES and FDJ.FOREVER_ONLY_PAGES[name] and true or false
end

-- Default on Raven: show Classic + Raven; Forever-only customs stay hidden.
-- foreverOnly filter (upstream) still works if the user enables it.
function FDJ.ShouldShowDungeon(name)
	if not name then return false end
	local db = _G.ForeverDungeonJournalDB
	if type(db) == "table" and db.foreverOnly then
		return FDJ.IsForeverDungeon(name) and true or false
	end
	-- Always hide Forever-exclusive pages that do not exist on RavenCraft.
	if FDJ.IsForeverOnlyPage(name) then
		return false
	end
	if type(db) == "table" and db.ravenOnly then
		-- Classic stock + Raven customs (hide Forever-only dungeons).
		if FDJ.IsForeverDungeon(name) and not FDJ.IsRavenDungeon(name) then
			return false
		end
	end
	return true
end
