-- Raven custom dungeon stubs for ForeverDungeonJournal (merged into FDJ.DB).
-- Generated from AtlasLootClassic_DungeonsAndRaids/data-raven.lua + NITZones MapIDs.
local ADDON_NAME, FDJ = ...
FDJ = FDJ or _G.ForeverDungeonJournal_NS
FDJ.DB = FDJ.DB or {}
FDJ.RAVEN_DUNGEONS = FDJ.RAVEN_DUNGEONS or {}

FDJ.RAVEN_DUNGEONS["Frostmane Hollow"] = true
if not FDJ.DB["Frostmane Hollow"] then
  FDJ.DB["Frostmane Hollow"] = {
    level = "16",
    location = "Dun Morogh",
    description = "RavenCraft instance (MapID 822). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 822,
    quests = {},
    bosses = {
      {
        name = "Tan'sha the Sleek",
        aliases = { "Tan'sha the Sleek" },
        loot = {},
      },
      {
        name = "Kan'za the Seer",
        aliases = { "Kan'za the Seer" },
        loot = {
          {205, "Item 205", "", 3},
        },
      },
      {
        name = "Battlemaster Ubukaz",
        aliases = { "Battlemaster Ubukaz" },
        loot = {
          {134, "Item 134", "", 3},
        },
      },
      {
        name = "Hailar the Frigid",
        aliases = { "Hailar the Frigid" },
        loot = {
          {110, "Item 110", "", 3},
        },
      },
    },
  }
end

FDJ.RAVEN_DUNGEONS["Windhorn Canyon"] = true
if not FDJ.DB["Windhorn Canyon"] then
  FDJ.DB["Windhorn Canyon"] = {
    level = "24-29",
    location = "Thousand Needles",
    description = "RavenCraft instance (MapID 820). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 820,
    quests = {},
    bosses = {
      {
        name = "Pathun Duskhide",
        aliases = { "Pathun Duskhide" },
        loot = {},
      },
      {
        name = "Ahgk'tos the Pure",
        aliases = { "Ahgk'tos the Pure" },
        loot = {
          {33024, "Item 33024", "", 3},
        },
      },
      {
        name = "Ambassador Vortalus",
        aliases = { "Ambassador Vortalus" },
        loot = {
          {33029, "Item 33029", "", 3},
        },
      },
      {
        name = "Walgan Bloodcaller",
        aliases = { "Walgan Bloodcaller" },
        loot = {
          {33082, "Item 33082", "", 3},
        },
      },
      {
        name = "Bonespeaker Narlgom",
        aliases = { "Bonespeaker Narlgom" },
        loot = {
          {33038, "Item 33038", "", 3},
        },
      },
      {
        name = "Prophet Stormhoof",
        aliases = { "Prophet Stormhoof" },
        loot = {
          {33041, "Item 33041", "", 3},
        },
      },
      {
        name = "Chieftain Shalk Blackwind",
        aliases = { "Chieftain Shalk Blackwind" },
        loot = {
          {42277, "Item 42277", "", 3},
        },
      },
    },
  }
end

FDJ.RAVEN_DUNGEONS["Dragonmaw Retreat"] = true
if not FDJ.DB["Dragonmaw Retreat"] then
  FDJ.DB["Dragonmaw Retreat"] = {
    level = "27-32",
    location = "Wetlands",
    description = "RavenCraft instance (MapID 816). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 816,
    quests = {},
    bosses = {
      {
        name = "Gowlfang",
        aliases = { "Gowlfang" },
        loot = {},
      },
      {
        name = "Cavernweb Broodmother",
        aliases = { "Cavernweb Broodmother" },
        loot = {
          {58039, "Item 58039", "", 3},
        },
      },
      {
        name = "Web Master Torkon",
        aliases = { "Web Master Torkon" },
        loot = {
          {41566, "Item 41566", "", 3},
        },
      },
      {
        name = "Garlok Flamekeeper",
        aliases = { "Garlok Flamekeeper" },
        loot = {
          {41578, "Item 41578", "", 3},
        },
      },
      {
        name = "Halgan Redbrand",
        aliases = { "Halgan Redbrand" },
        loot = {
          {58044, "Item 58044", "", 3},
        },
      },
      {
        name = "Slagfist Destroyer",
        aliases = { "Slagfist Destroyer" },
        loot = {
          {41560, "Item 41560", "", 3},
        },
      },
      {
        name = "Overlord Blackheart",
        aliases = { "Overlord Blackheart" },
        loot = {
          {41726, "Item 41726", "", 3},
        },
      },
      {
        name = "Elder Hollowblood",
        aliases = { "Elder Hollowblood" },
        loot = {
          {41721, "Item 41721", "", 3},
        },
      },
      {
        name = "Searistrasz",
        aliases = { "Searistrasz" },
        loot = {
          {41561, "Item 41561", "", 3},
        },
      },
      {
        name = "Zuluhed the Whacked",
        aliases = { "Zuluhed the Whacked" },
        loot = {
          {58099, "Item 58099", "", 3},
        },
      },
      {
        name = "Trash Mobs",
        aliases = { "Trash Mobs" },
        loot = {
          {58103, "Item 58103", "", 3},
        },
      },
    },
  }
end

FDJ.RAVEN_DUNGEONS["Crescent Grove"] = true
if not FDJ.DB["Crescent Grove"] then
  FDJ.DB["Crescent Grove"] = {
    level = "34-38",
    location = "Ashenvale",
    description = "RavenCraft instance (MapID 802). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 802,
    quests = {},
    bosses = {
      {
        name = "Grovetender Engryss",
        aliases = { "Grovetender Engryss" },
        loot = {},
      },
      {
        name = "Keeper Ranathos",
        aliases = { "Keeper Ranathos" },
        loot = {
          {83225, "Item 83225", "", 3},
        },
      },
      {
        name = "High Priestess A'lathea",
        aliases = { "High Priestess A'lathea" },
        loot = {
          {83208, "Item 83208", "", 3},
        },
      },
      {
        name = "Fenektis the Deceiver",
        aliases = { "Fenektis the Deceiver" },
        loot = {
          {83212, "Item 83212", "", 3},
        },
      },
      {
        name = "Master Raxxieth",
        aliases = { "Master Raxxieth" },
        loot = {
          {60258, "Item 60258", "", 3},
        },
      },
      {
        name = "Trash Mobs",
        aliases = { "Trash Mobs" },
        loot = {
          {83203, "Item 83203", "", 3},
        },
      },
    },
  }
end

FDJ.RAVEN_DUNGEONS["Stormwrought Ruins"] = true
if not FDJ.DB["Stormwrought Ruins"] then
  FDJ.DB["Stormwrought Ruins"] = {
    level = "34-38",
    location = "Wetlands",
    description = "RavenCraft instance (MapID 818). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 818,
    quests = {},
    bosses = {
      {
        name = "Oronok Torn-Heart",
        aliases = { "Oronok Torn-Heart" },
        loot = {},
      },
      {
        name = "Dagar the Glutton",
        aliases = { "Dagar the Glutton" },
        loot = {
          {58133, "Item 58133", "", 3},
        },
      },
      {
        name = "Duke Balor the IV",
        aliases = { "Duke Balor the IV" },
        loot = {
          {58143, "Item 58143", "", 3},
        },
      },
      {
        name = "Librarian Theodorus",
        aliases = { "Librarian Theodorus" },
        loot = {
          {58139, "Item 58139", "", 3},
        },
      },
      {
        name = "Chieftain Stormsong",
        aliases = { "Chieftain Stormsong" },
        loot = {
          {58146, "Item 58146", "", 3},
        },
      },
      {
        name = "Deathlord Tidebane",
        aliases = { "Deathlord Tidebane" },
        loot = {
          {58150, "Item 58150", "", 3},
        },
      },
      {
        name = "Subjugator Halthas Shadecrest",
        aliases = { "Subjugator Halthas Shadecrest" },
        loot = {
          {58183, "Item 58183", "", 3},
        },
      },
      {
        name = "Mycellakos",
        aliases = { "Mycellakos" },
        loot = {
          {58182, "Item 58182", "", 3},
        },
      },
      {
        name = "Eldermaw the Primordial",
        aliases = { "Eldermaw the Primordial" },
        loot = {
          {58187, "Item 58187", "", 3},
        },
      },
      {
        name = "Lady Drazare",
        aliases = { "Lady Drazare" },
        loot = {
          {58193, "Item 58193", "", 3},
        },
      },
      {
        name = "Remains of the Innocent",
        aliases = { "Remains of the Innocent" },
        loot = {
          {58195, "Item 58195", "", 3},
        },
      },
      {
        name = "Mergothid",
        aliases = { "Mergothid" },
        loot = {
          {58203, "Item 58203", "", 3},
        },
      },
      {
        name = "Trash Mobs",
        aliases = { "Trash Mobs" },
        loot = {
          {2262, "Item 2262", "", 3},
        },
      },
    },
  }
end

FDJ.RAVEN_DUNGEONS["Gilneas City"] = true
if not FDJ.DB["Gilneas City"] then
  FDJ.DB["Gilneas City"] = {
    level = "44-49",
    location = "Gilneas",
    description = "RavenCraft instance (MapID 815). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 815,
    quests = {},
    bosses = {
      {
        name = "Matthias Holtz",
        aliases = { "Matthias Holtz" },
        loot = {},
      },
      {
        name = "Packmaster Ragetooth",
        aliases = { "Packmaster Ragetooth" },
        loot = {
          {61301, "Item 61301", "", 3},
        },
      },
      {
        name = "Judge Sutherland",
        aliases = { "Judge Sutherland" },
        loot = {
          {61309, "Item 61309", "", 3},
        },
      },
      {
        name = "Dustivan Blackcowl",
        aliases = { "Dustivan Blackcowl" },
        loot = {
          {61331, "Item 61331", "", 3},
        },
      },
      {
        name = "Marshal Magnus Greystone",
        aliases = { "Marshal Magnus Greystone" },
        loot = {
          {61313, "Item 61313", "", 3},
        },
      },
      {
        name = "Horsemaster Levvin",
        aliases = { "Horsemaster Levvin" },
        loot = {
          {61734, "Item 61734", "", 3},
        },
      },
      {
        name = "Harlow Family Chest",
        aliases = { "Harlow Family Chest" },
        loot = {
          {61319, "Item 61319", "", 3},
        },
      },
      {
        name = "Genn Greymane",
        aliases = { "Genn Greymane" },
        loot = {
          {61323, "Item 61323", "", 3},
        },
      },
      {
        name = "Trash Mobs",
        aliases = { "Trash Mobs" },
        loot = {
          {61598, "Item 61598", "", 3},
        },
      },
    },
  }
end

FDJ.RAVEN_DUNGEONS["Hateforge Quarry"] = true
if not FDJ.DB["Hateforge Quarry"] then
  FDJ.DB["Hateforge Quarry"] = {
    level = "52-57",
    location = "Burning Steppes",
    description = "RavenCraft instance (MapID 808). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 808,
    quests = {},
    bosses = {
      {
        name = "High Foreman Bargul Blackhammer",
        aliases = { "High Foreman Bargul Blackhammer" },
        loot = {},
      },
      {
        name = "Engineer Figgles",
        aliases = { "Engineer Figgles" },
        loot = {
          {60540, "Item 60540", "", 3},
        },
      },
      {
        name = "Corrosis",
        aliases = { "Corrosis" },
        loot = {
          {80672, "Item 80672", "", 3},
        },
      },
      {
        name = "Hatereaver Annihilator",
        aliases = { "Hatereaver Annihilator" },
        loot = {
          {60562, "Item 60562", "", 3},
        },
      },
      {
        name = "Har'gesh Doomcaller",
        aliases = { "Har'gesh Doomcaller" },
        loot = {
          {51045, "Item 51045", "", 3},
        },
      },
      {
        name = "Trash Mobs",
        aliases = { "Trash Mobs" },
        loot = {
          {84010, "Item 84010", "", 3},
        },
      },
    },
  }
end

FDJ.RAVEN_DUNGEONS["Emerald Sanctum"] = true
if not FDJ.DB["Emerald Sanctum"] then
  FDJ.DB["Emerald Sanctum"] = {
    level = "60+",
    location = "Hyjal / Emerald Dream",
    description = "RavenCraft instance (MapID 807). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 807,
    quests = {},
    bosses = {
      {
        name = "Erennius",
        aliases = { "Erennius" },
        loot = {},
      },
      {
        name = "Solnius the Awakener",
        aliases = { "Solnius the Awakener" },
        loot = {
          {61206, "Item 61206", "", 3},
        },
      },
      {
        name = "Favor of Erennius (ES Hard Mode)",
        aliases = { "Favor of Erennius (ES Hard Mode)" },
        loot = {
          {61524, "Item 61524", "", 3},
        },
      },
      {
        name = "Trash Mobs",
        aliases = { "Trash Mobs" },
        loot = {
          {84502, "Item 84502", "", 3},
        },
      },
    },
  }
end

FDJ.RAVEN_DUNGEONS["Timbermaw Hold"] = true
if not FDJ.DB["Timbermaw Hold"] then
  FDJ.DB["Timbermaw Hold"] = {
    level = "60+",
    location = "Felwood",
    description = "RavenCraft instance (MapID 819). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 819,
    quests = {},
    bosses = {
      {
        name = "Karrsh the Sentinel",
        aliases = { "Karrsh the Sentinel" },
        loot = {},
      },
      {
        name = "Rotgrowl",
        aliases = { "Rotgrowl" },
        loot = {
          {33346, "Item 33346", "", 3},
        },
      },
      {
        name = "Loktanag the Vile",
        aliases = { "Loktanag the Vile" },
        loot = {
          {33253, "Item 33253", "", 3},
        },
      },
      {
        name = "Ormanos the Cracked",
        aliases = { "Ormanos the Cracked" },
        loot = {
          {33091, "Item 33091", "", 3},
        },
      },
      {
        name = "Chieftain Partath",
        aliases = { "Chieftain Partath" },
        loot = {
          {33275, "Item 33275", "", 3},
        },
      },
      {
        name = "Archdruid Kronn",
        aliases = { "Archdruid Kronn" },
        loot = {
          {33346, "Item 33346", "", 3},
        },
      },
      {
        name = "Selenaxx Foulheart",
        aliases = { "Selenaxx Foulheart" },
        loot = {
          {33283, "Item 33283", "", 3},
        },
      },
      {
        name = "Trioch the Devourer",
        aliases = { "Trioch the Devourer" },
        loot = {
          {33088, "Item 33088", "", 3},
        },
      },
      {
        name = "Ursol",
        aliases = { "Ursol" },
        loot = {
          {33294, "Item 33294", "", 3},
        },
      },
      {
        name = "Peroth'arn",
        aliases = { "Peroth'arn" },
        loot = {
          {33306, "Item 33306", "", 3},
        },
      },
    },
  }
end

FDJ.RAVEN_DUNGEONS["Tower of Karazhan"] = true
if not FDJ.DB["Tower of Karazhan"] then
  FDJ.DB["Tower of Karazhan"] = {
    level = "60+",
    location = "Deadwind Pass",
    description = "RavenCraft instance (MapID 814). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 814,
    quests = {},
    bosses = {
      {
        name = "Keeper Gnarlmoon",
        aliases = { "Keeper Gnarlmoon" },
        loot = {},
      },
      {
        name = "Ley-Watcher Incantagos",
        aliases = { "Ley-Watcher Incantagos" },
        loot = {
          {55086, "Item 55086", "", 3},
        },
      },
      {
        name = "Anomalus",
        aliases = { "Anomalus" },
        loot = {
          {55092, "Item 55092", "", 3},
        },
      },
      {
        name = "Echo of Medivh",
        aliases = { "Echo of Medivh" },
        loot = {
          {55108, "Item 55108", "", 3},
        },
      },
      {
        name = "King (Chess fight)",
        aliases = { "King (Chess fight)" },
        loot = {
          {55088, "Item 55088", "", 3},
        },
      },
      {
        name = "Sanv Tas'dal",
        aliases = { "Sanv Tas'dal" },
        loot = {
          {55113, "Item 55113", "", 3},
        },
      },
      {
        name = "Rupturan the Broken",
        aliases = { "Rupturan the Broken" },
        loot = {
          {55120, "Item 55120", "", 3},
        },
      },
      {
        name = "Kruul",
        aliases = { "Kruul" },
        loot = {
          {55127, "Item 55127", "", 3},
        },
      },
      {
        name = "Mephistroth",
        aliases = { "Mephistroth" },
        loot = {
          {55351, "Item 55351", "", 3},
        },
      },
      {
        name = "Trash Mobs",
        aliases = { "Trash Mobs" },
        loot = {
          {55275, "Item 55275", "", 3},
        },
      },
    },
  }
end

FDJ.RAVEN_DUNGEONS["Karazhan Crypt"] = true
if not FDJ.DB["Karazhan Crypt"] then
  FDJ.DB["Karazhan Crypt"] = {
    level = "61-62",
    location = "Deadwind Pass",
    description = "RavenCraft instance (MapID 800). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 800,
    quests = {},
    bosses = {
      {
        name = "Marrowspike",
        aliases = { "Marrowspike" },
        loot = {},
      },
      {
        name = "Hivaxxis",
        aliases = { "Hivaxxis" },
        loot = {
          {83447, "Item 83447", "", 3},
        },
      },
      {
        name = "Corpsemuncher",
        aliases = { "Corpsemuncher" },
        loot = {
          {70057, "Item 70057", "", 3},
        },
      },
      {
        name = "Guard Captain Gort",
        aliases = { "Guard Captain Gort" },
        loot = {
          {60792, "Item 60792", "", 3},
        },
      },
      {
        name = "Archlich Enkhraz",
        aliases = { "Archlich Enkhraz" },
        loot = {
          {83453, "Item 83453", "", 3},
        },
      },
      {
        name = "Commander Andreon",
        aliases = { "Commander Andreon" },
        loot = {
          {50188, "Item 50188", "", 3},
        },
      },
      {
        name = "Alarus",
        aliases = { "Alarus" },
        loot = {
          {83465, "Item 83465", "", 3},
        },
      },
      {
        name = "Half-Buried Treasure Chest",
        aliases = { "Half-Buried Treasure Chest" },
        loot = {
          {5823, "Item 5823", "", 3},
        },
      },
      {
        name = "Trash Mobs",
        aliases = { "Trash Mobs" },
        loot = {
          {60803, "Item 60803", "", 3},
        },
      },
    },
  }
end

FDJ.RAVEN_DUNGEONS["Stormwind Vault"] = true
if not FDJ.DB["Stormwind Vault"] then
  FDJ.DB["Stormwind Vault"] = {
    level = "62",
    location = "Stormwind City",
    description = "RavenCraft instance (MapID 35). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 35,
    quests = {},
    bosses = {
      {
        name = "Aszosh Grimflame",
        aliases = { "Aszosh Grimflame" },
        loot = {},
      },
      {
        name = "Tham'Grarr",
        aliases = { "Tham'Grarr" },
        loot = {
          {60502, "Item 60502", "", 3},
        },
      },
      {
        name = "Black Bride",
        aliases = { "Black Bride" },
        loot = {
          {60408, "Item 60408", "", 3},
        },
      },
      {
        name = "Damian",
        aliases = { "Damian" },
        loot = {
          {60421, "Item 60421", "", 3},
        },
      },
      {
        name = "Volkan Cruelblade",
        aliases = { "Volkan Cruelblade" },
        loot = {
          {60412, "Item 60412", "", 3},
        },
      },
      {
        name = "Arc'tiras",
        aliases = { "Arc'tiras" },
        loot = {
          {40003, "Item 40003", "", 3},
        },
      },
      {
        name = "Trash Mobs",
        aliases = { "Trash Mobs" },
        loot = {
          {61592, "Item 61592", "", 3},
        },
      },
    },
  }
end

FDJ.RAVEN_DUNGEONS["The Black Morass"] = true
if not FDJ.DB["The Black Morass"] then
  FDJ.DB["The Black Morass"] = {
    level = "62",
    location = "Blasted Lands / Dark Portal",
    description = "RavenCraft instance (MapID 269). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 269,
    quests = {},
    bosses = {
      {
        name = "Chronar",
        aliases = { "Chronar" },
        loot = {},
      },
      {
        name = "Epidamu",
        aliases = { "Epidamu" },
        loot = {
          {50203, "Item 50203", "", 3},
        },
      },
      {
        name = "Drifting Avatar of Sand",
        aliases = { "Drifting Avatar of Sand" },
        loot = {
          {50203, "Item 50203", "", 3},
        },
      },
      {
        name = "Time-Lord Epochronos",
        aliases = { "Time-Lord Epochronos" },
        loot = {
          {50203, "Item 50203", "", 3},
        },
      },
      {
        name = "Mossheart",
        aliases = { "Mossheart" },
        loot = {
          {50203, "Item 50203", "", 3},
        },
      },
      {
        name = "Rotmaw",
        aliases = { "Rotmaw" },
        loot = {
          {50203, "Item 50203", "", 3},
        },
      },
      {
        name = "Antnormi",
        aliases = { "Antnormi" },
        loot = {
          {50203, "Item 50203", "", 3},
        },
      },
      {
        name = "Trash Mobs",
        aliases = { "Trash Mobs" },
        loot = {
          {50203, "Item 50203", "", 3},
        },
      },
    },
  }
end

FDJ.RAVEN_DUNGEONS["Lower Karazhan Halls"] = true
if not FDJ.DB["Lower Karazhan Halls"] then
  FDJ.DB["Lower Karazhan Halls"] = {
    level = "62-63",
    location = "Deadwind Pass",
    description = "RavenCraft instance (MapID 532). Boss loot seeded from AtlasLoot Raven.",
    icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
    ravenMapID = 532,
    quests = {},
    bosses = {
      {
        name = "Master Blacksmith Rolfen",
        aliases = { "Master Blacksmith Rolfen" },
        loot = {},
      },
      {
        name = "Brood Queen Araxxna",
        aliases = { "Brood Queen Araxxna" },
        loot = {
          {61297, "Item 61297", "", 3},
        },
      },
      {
        name = "Grizikil",
        aliases = { "Grizikil" },
        loot = {
          {61291, "Item 61291", "", 3},
        },
      },
      {
        name = "Clawlord Howlfang",
        aliases = { "Clawlord Howlfang" },
        loot = {
          {61281, "Item 61281", "", 3},
        },
      },
      {
        name = "Lord Blackwald II",
        aliases = { "Lord Blackwald II" },
        loot = {
          {61266, "Item 61266", "", 3},
        },
      },
      {
        name = "Moroes",
        aliases = { "Moroes" },
        loot = {
          {61284, "Item 61284", "", 3},
        },
      },
      {
        name = "Trash Mobs",
        aliases = { "Trash Mobs" },
        loot = {
          {51326, "Item 51326", "", 3},
        },
      },
      {
        name = "LKH Enchants",
        aliases = { "LKH Enchants" },
        loot = {
          {92005, "Item 92005", "", 3},
        },
      },
    },
  }
end

-- Raven 5-man pages exist in FDJ.DB but were never appended to FDJ.ORDER,
-- so the home dungeon grid omitted them. Raids (LKH/ES/Tower/TMH) are added by Raids.lua.
do
  local order = FDJ.ORDER
  if type(order) == "table" then
    local have = {}
    for _, n in ipairs(order) do have[n] = true end
    -- Level-ish insert order for 5-mans only (skip pages that are RAID_PAGES).
    local ravenFive = {
      "Frostmane Hollow",
      "Windhorn Canyon",
      "Dragonmaw Retreat",
      "Crescent Grove",
      "Stormwrought Ruins",
      "Gilneas City",
      "Hateforge Quarry",
      "Karazhan Crypt",
      "Stormwind Vault",
      "The Black Morass",
    }
    for _, name in ipairs(ravenFive) do
      if not have[name] and FDJ.DB[name] and not (FDJ.RAID_PAGES and FDJ.RAID_PAGES[name]) then
        order[#order + 1] = name
        have[name] = true
      end
    end
  end
end

