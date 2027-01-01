--[[--
    Map configuration: spawns, build budgets and objective positions.

    Every map is a table keyed by game type, merged over `TPG.Maps.Default`, so
    a map only has to state what differs. A map with no block for a given game
    type gets no objectives for it -- which in most modes is a round that can
    never end, so either cover the maps or gate the roll. Adding a mode means
    adding a `[GAMEMODE_X]` block here as well as to the default;
    `ARCHITECTURE.md` covers the full sequence.

    A map config holds:

        spawns          [TEAM_GREEN] / [TEAM_RED], swapped each round
        limits          weight (tons), props, points -- the team build budget
        safezoneRadius  spawn protection radius
        winsToMapVote   optional; rounds before the map vote opens (falls back to TPG.Config.winsToMapVote)
        dupeGracePeriod optional; grace seconds after a paste (see TPG.Duplication.GetGracePeriod)
        displayName     optional; the map's name on the vote screen
        ctfFlag         optional; a fixed home for the CTF flag (see TPG.CTF.RollFlagPoint)
        [GAMEMODE_X]    capMultiplier, and a list of objective positions

    `safezoneRadius` is read through @{TPG.Maps.GetSafezoneRadius}, which falls
    back to `TPG.Config.safezoneRadius`. It was authored in every map block
    below and read by nothing for a long while, which is worth knowing if you
    are reading old comments about it.
    `dupeGracePeriod` is deliberately absent from `TPG.Maps.Default` -- it
    falls through to `TPG.Config` unless a map states it, which is what makes
    the override real (see `TPG.Duplication.GetGracePeriod`). A key added to
    the Default table can never fall through to the config, so anything that
    wants a config fallback must be omitted there.

    Budgets are authored per map and then scaled by `TPG.Maps.LimitMult` at load
    time, so the numbers written below are not the numbers in play. The
    balance intent behind them is 150 ACE points per ton of weight limit.

    Shared, because the map-vote screen shows the same budgets the server
    enforces. A layout built in game with the map editor is overlaid on top at
    load time, server-side only; see `maps/sv_custom_points.lua`. The editor's
    Export writes a block in this file's format.

    @module tpg.maps
    @realm shared
]]

TPG.Maps = TPG.Maps or {}

-- Default map configuration (used as fallback)
TPG.Maps.Default = {
    spawns = {
        [TEAM_GREEN] = Vector(0, 500, 100),
        [TEAM_RED]   = Vector(0, -500, 100),
    },
    limits = {
        weight = 200,
        props = 750,      -- Was 500, now 1.5x
        points = 30000,   -- 200t × 150 = 30000
    },
    safezoneRadius = 750,

    [GAMEMODE_CP] = {
        capMultiplier = 0.02,
        objectives = {
            { pos = Vector(0, 0, 100), name = "Center Point" },
        },
    },
    [GAMEMODE_KOTH] = {
        capMultiplier = 0.15,
        objectives = {
            { pos = Vector(0, 0, 100), name = "The Hill" },
        },
    },
    [GAMEMODE_DM] = {
        capMultiplier = 0,
        objectives = {},
    },
}

-- Inline map configurations
TPG.Maps.Configs = {
    ["gm_construct"] = {
        spawns = {
            [TEAM_GREEN] = Vector(727, 548, -143),
            [TEAM_RED]   = Vector(-4970, -3434, 251),
        },
        limits = {
            weight = 120,
            props = 300,      -- Was 200, now 1.5x
            points = 18000,   -- 120t × 150
        },
        safezoneRadius = 750,
        winsToMapVote = 5,

        [GAMEMODE_CP] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(-2563, -1217, 240), name = "Roof" },
                { pos = Vector(-2563, -417, 240),  name = "Roof Side" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(-2563, -1217, 240), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_flatgrass"] = {
        spawns = {
            [TEAM_GREEN] = Vector(0, 2000, -12790),
            [TEAM_RED]   = Vector(0, -2000, -12790),
        },
        limits = {
            weight = 100,
            props = 450,      -- Was 300, now 1.5x
            points = 15000,   -- 100t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(2000, 0, -12790), name = "East Point" },
                { pos = Vector(0, 0, -12278), name = "Center" },
                { pos = Vector(-2000, 0, -12790), name = "West Point" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(0, 0, -12278), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_baik_citycentre_v3"] = {
        spawns = {
            [TEAM_GREEN] = Vector(5280, 4760, 256),
            [TEAM_RED]   = Vector(-5280, -4760, 256),
        },
        limits = {
            weight = 60,
            props = 225,      -- Was 150, now 1.5x
            points = 9000,    -- 60t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(3400, -1928, 16), name = "Green Park" },
                { pos = Vector(-3400, 1928, 16), name = "Red Park" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(0, 0, 16), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_baik_coast_03"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-4678, -5985, 501),
            [TEAM_RED]   = Vector(7312, 4011, 295),
        },
        limits = {
            weight = 120,
            props = 450,      -- Was 300, now 1.5x
            points = 18000,   -- 120t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.025,
            objectives = {
                { pos = Vector(-5137, 3755, 256), name = "Beach House" },
                { pos = Vector(-217, 8201, 62), name = "Docks" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(-6480, 10373, 219), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    -- Night variant of gm_baik_coast_03: identical geometry, so it reuses the
    -- same spawns / limits / objectives.
    ["gm_baik_coast_03_night"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-4678, -5985, 501),
            [TEAM_RED]   = Vector(7312, 4011, 295),
        },
        limits = {
            weight = 120,
            props = 450,      -- Was 300, now 1.5x
            points = 18000,   -- 120t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.025,
            objectives = {
                { pos = Vector(-5137, 3755, 256), name = "Beach House" },
                { pos = Vector(-217, 8201, 62), name = "Docks" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(-6480, 10373, 219), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_baik_construct_draft1"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-3038, 3038, 17),
            [TEAM_RED]   = Vector(3038, -3038, 17),
        },
        limits = {
            weight = 40,
            props = 225,      -- Was 150, now 1.5x
            points = 6000,    -- 40t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(2802, 3016, 4), name = "Parking Lot A" },
                { pos = Vector(0, 0, 424), name = "Parking Garage" },
                { pos = Vector(-2802, -3016, 4), name = "Parking Lot B" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(0, 0, 2), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_de_port_opened_v2"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-1920, 3944, 513),
            [TEAM_RED]   = Vector(2245, -3674, 777),
        },
        limits = {
            weight = 40,
            props = 225,      -- Was 150, now 1.5x
            points = 6000,    -- 40t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(-1022, 137, 512), name = "Warehouse" },
                { pos = Vector(1119, 190, 642), name = "Oil" },
                { pos = Vector(2212, 1339, 512), name = "Coast" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(1119, 190, 642), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_emp_arid"] = {
        spawns = {
            [TEAM_GREEN] = Vector(13127, -11026, 513),
            [TEAM_RED]   = Vector(-11004, 12164, 537),
        },
        limits = {
            weight = 120,
            props = 450,      -- Was 300, now 1.5x
            points = 18000,   -- 120t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(-1065, -12302, 512), name = "Bunker" },
                { pos = Vector(-604, -874, 359), name = "Bridge" },
                { pos = Vector(-4341, 6071, 472), name = "Small Hill" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(-604, -874, 359), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_emp_manticore"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-6670, -3958, 1760),
            [TEAM_RED]   = Vector(10288, 2047, 1761),
        },
        limits = {
            weight = 80,
            props = 375,      -- Was 250, now 1.5x
            points = 12000,   -- 80t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(3897, -4170, 1744), name = "Brick Factory" },
                { pos = Vector(12, 251, 2048), name = "Bridge", noBots = true },
                { pos = Vector(-3988, 4155, 1744), name = "Office" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(12, 251, 2048), name = "The Hill", noBots = true },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_emp_midbridge"] = {
        spawns = {
            [TEAM_GREEN] = Vector(632, -9715, 2081),
            [TEAM_RED]   = Vector(-628, 9755, 2081),
        },
        limits = {
            weight = 160,
            props = 450,      -- Was 300, now 1.5x
            points = 24000,   -- 160t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.01,
            objectives = {
                { pos = Vector(7931, -3408, 32), name = "A Ruins" },
                { pos = Vector(-7909, 3435, 32), name = "B Ruins" },
                { pos = Vector(0, 0, 2048), name = "Hell aBridged" },
                { pos = Vector(0, 0, -255), name = "Under the Bridge" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(0, 0, -255), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_emp_palmbay"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-6577, -8994, -2331),
            [TEAM_RED]   = Vector(8857, 10746, -2331),
        },
        limits = {
            weight = 80,
            props = 375,      -- Was 250, now 1.5x
            points = 12000,   -- 80t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(-7173, 11422, -2884), name = "Island" },
                { pos = Vector(313, -499, -2953), name = "Beach House" },
                { pos = Vector(3801, -9546, -2575), name = "Grassland" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(313, -499, -2953), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_greenchoke"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-9156, 10610, 1038),
            [TEAM_RED]   = Vector(9055, -10722, 1038),
        },
        limits = {
            weight = 100,
            props = 375,      -- Was 250, now 1.5x
            points = 15000,   -- 100t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.01,
            objectives = {
                { pos = Vector(6295, 2018, 1043), name = "Mountain Outpost" },
                { pos = Vector(-5961, 2032, 929), name = "Town Outpost" },
                { pos = Vector(495, -1037, 1184), name = "Bridge" },
                { pos = Vector(-85, 3492, 910), name = "Island A" },
                { pos = Vector(175, -5296, 844), name = "Island B" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(495, -1037, 1184), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_baik_frontline"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-9284, 357, -20),
            [TEAM_RED]   = Vector(6748, 485, -21),
        },
        limits = {
            weight = 60,
            props = 300,      -- Was 200, now 1.5x
            points = 9000,    -- 60t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(1718, 30, -45), name = "No Mans Land A" },
                { pos = Vector(-1260, 409, 79), name = "Fort Center" },
                { pos = Vector(-4932, 142, -49), name = "No Mans Land B" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(-1260, 409, 79), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_baik_stalingrad"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-1360, -8207, 1),
            [TEAM_RED]   = Vector(-1428, 2101, 1),
        },
        limits = {
            weight = 80,
            props = 375,      -- Was 250, now 1.5x
            points = 12000,   -- 80t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(-7549, -2147, 0), name = "Railroad" },
                { pos = Vector(-2254, -2538, -56), name = "Factory Ruins" },
                { pos = Vector(1516, -2438, 448), name = "Office Ruins" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(-2254, -2538, -56), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_baik_trenches"] = {
        spawns = {
            [TEAM_GREEN] = Vector(3852, 0, 102),
            [TEAM_RED]   = Vector(-3852, 0, 102),
        },
        limits = {
            weight = 60,
            props = 300,      -- Was 200, now 1.5x
            points = 9000,    -- 60t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(-2874, 2570, 201), name = "Corner Hill A" },
                { pos = Vector(0, 0, 3), name = "No-Mans Land" },
                { pos = Vector(2647, -2775, 194), name = "Corner Hill B" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(0, 0, 3), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_baik_valley_split"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-6285, -5632, 7),
            [TEAM_RED]   = Vector(6193, 723, 8),
        },
        limits = {
            weight = 80,
            props = 300,      -- Was 200, now 1.5x
            points = 12000,   -- 80t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(6011, -5034, 3), name = "Red Camp" },
                { pos = Vector(0, -2559, 2), name = "The Center" },
                { pos = Vector(-5958, -95, 3), name = "Green Camp" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(0, -2559, 2), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_bigcity_improved"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-10163, 11922, -11136),
            [TEAM_RED]   = Vector(11937, -7932, -11136),
        },
        limits = {
            weight = 120,
            props = 450,      -- Was 300, now 1.5x
            points = 18000,   -- 120t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.025,
            objectives = {
                { pos = Vector(-983, -949, -11140), name = "Park" },
                { pos = Vector(5060, 6094, -11144), name = "Sludge" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(-983, -949, -11140), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_diprip_refinery"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-7754, 6833, 161),
            [TEAM_RED]   = Vector(4141, -5520, 320),
        },
        limits = {
            weight = 120,
            props = 450,      -- Was 300, now 1.5x
            points = 18000,   -- 120t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(5874, 6349, 320), name = "Rail Tunnels" },
                { pos = Vector(128, 128, 480), name = "Shipping and Handling" },
                { pos = Vector(-5389, -5864, 320), name = "Dock Cranes" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(128, 128, 480), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_diprip_village"] = {
        spawns = {
            [TEAM_GREEN] = Vector(5974, 3971, 7),
            [TEAM_RED]   = Vector(-8421, -11827, 185),
        },
        limits = {
            weight = 60,
            props = 300,      -- Was 200, now 1.5x
            points = 9000,    -- 60t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(-9910, -331, 32), name = "Sawmill" },
                { pos = Vector(-449, -3181, 48), name = "Coal Mine" },
                { pos = Vector(5456, -10558, -32), name = "Silos" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(-449, -3181, 48), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_emp_bush"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-11392, -11104, -3333),
            [TEAM_RED]   = Vector(10060, 11788, -3327),
        },
        limits = {
            weight = 160,
            props = 450,      -- Was 300, now 1.5x
            points = 24000,   -- 160t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(-10196, 9406, -3320), name = "Green Field" },
                { pos = Vector(72, -286, -3449), name = "Fort Center", noBots = true },
                { pos = Vector(8196, -8603, -2994), name = "Corner Hill" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(72, -286, -3449), name = "The Hill", noBots = true },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_emp_commandergrad"] = {
        spawns = {
            [TEAM_GREEN] = Vector(3216, 12558, 9),
            [TEAM_RED]   = Vector(-7078, -13608, 9),
        },
        limits = {
            weight = 120,
            props = 375,      -- Was 250, now 1.5x
            points = 18000,   -- 120t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(7137, 4178, 1094), name = "Mansion", noBots = true },
                { pos = Vector(-1574, -714, 624), name = "City Center" },
                { pos = Vector(-10160, -4701, 1112), name = "Haunted House", noBots = true },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(-1574, -714, 624), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_freedom_city"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-10769, 3232, 34),
            [TEAM_RED]   = Vector(6398, 1988, 464),
        },
        limits = {
            weight = 100,
            props = 450,      -- Was 300, now 1.5x
            points = 15000,   -- 100t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(1943, -9289, 21), name = "Trainstop" },
                { pos = Vector(-9000, -3721, 33), name = "City Trainstop" },
                { pos = Vector(-2534, -434, 21), name = "The Crossroad" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(166, -4929, 33), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_greenland"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-3461, -10270, 2),
            [TEAM_RED]   = Vector(3461, 10270, 2),
        },
        limits = {
            weight = 120,
            props = 450,      -- Was 300, now 1.5x
            points = 18000,   -- 120t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(-3429, 8739, 183), name = "Oil Well" },
                { pos = Vector(78, 2053, 576), name = "Railroad Tracks" },
                { pos = Vector(3694, -5634, 192), name = "The Forest" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(78, 2053, 576), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_islandrain_v3"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-3831, 10741, -1200),
            [TEAM_RED]   = Vector(8391, -9920, -1175),
        },
        limits = {
            weight = 80,
            props = 300,      -- Was 200, now 1.5x
            points = 12000,   -- 80t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(-10637, -10705, -1161), name = "Beach" },
                { pos = Vector(6302, 4246, 1122), name = "The Mountain" },
                { pos = Vector(9443, 9233, -981), name = "Waterside Cliff" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(6302, 4246, 1122), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_pacific_island_a3"] = {
        spawns = {
            [TEAM_GREEN] = Vector(13995, 8546, -10539),
            [TEAM_RED]   = Vector(636, 13393, -10612),
        },
        limits = {
            weight = 60,
            props = 300,      -- Was 200, now 1.5x
            points = 9000,    -- 60t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(5744, 7011, -10578), name = "Beachside Bunker", noBots = true },
                { pos = Vector(8721, 11872, -9559), name = "The Tower", noBots = true },
                { pos = Vector(13502, 11900, -10752), name = "End of the Line" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(8721, 11872, -9559), name = "The Hill", noBots = true },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_toysoldiers"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-5186, 5086, -383),
            [TEAM_RED]   = Vector(5186, -5086, -383),
        },
        limits = {
            weight = 80,
            props = 450,      -- Was 300, now 1.5x
            points = 12000,   -- 80t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(-5250, -5132, -440), name = "The Darkest Corner" },
                { pos = Vector(4908, 4919, -430), name = "The Lighter Side" },
                { pos = Vector(1787, 790, -430), name = "Confused Boat" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(1787, 790, -430), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },

    ["gm_yanov"] = {
        spawns = {
            [TEAM_GREEN] = Vector(-4246, -4855, 65),
            [TEAM_RED]   = Vector(-3856, 1488, 65),
        },
        limits = {
            weight = 40,
            props = 225,      -- Was 150, now 1.5x
            points = 6000,    -- 40t × 150
        },
        safezoneRadius = 750,

        [GAMEMODE_CP] = {
            capMultiplier = 0.02,
            objectives = {
                { pos = Vector(-1968, -1324, -74), name = "Extremely Confused Boat" },
                { pos = Vector(2609, -2517, 40), name = "Broken Car" },
                { pos = Vector(1728, 918, 64), name = "Garage" },
            },
        },
        [GAMEMODE_KOTH] = {
            capMultiplier = 0.15,
            objectives = {
                { pos = Vector(2173, -763, 72), name = "The Hill" },
            },
        },
        [GAMEMODE_DM] = {
            capMultiplier = 0,
            objectives = {},
        },
    },
}

-- Currently loaded map config
TPG.Maps.Current = nil

-- Global limit multipliers, applied on top of every map's authored values.
-- Reference: ACE's reworked pricing puts a good modern tank at ~6,000 points
-- (it was ~11,000 when the per-map values were authored), so the budgets were
-- silently buying ~2x the tanks they were tuned for.
--   points x0.828 -> x1.656 halved (x5.5k/11k): budgets buy the same NUMBER of
--                    tanks as before the repricing, valuing each slot at 5.5k
--                    (history: x2.0 -> x1.84 -> x1.656 -> x0.828)
--   weight x36    -> tonnage effectively stops being a limit. See below.
--   props  x1.5   -> prop cap raised so it doesn't become the new bottleneck
-- Tune these three numbers to rebalance all maps at once.
--
-- WEIGHT IS BEING RETIRED as a balance metric, and this is the first step: a
-- 20x raise on what was already x1.8. It is not a balance change so much as the
-- removal of one, deliberately -- points are what a build should cost, and the
-- tonnage cap was a second, cruder budget layered on top that decided the answer
-- first on the open maps. Points are UNCHANGED and stay the real limit.
--
-- The multiplier was raised rather than the 28 per-map values, so the authored
-- tonnages still say what each map was judged to hold. That judgement is what
-- SmallMapWeightTons below reads, and it still reads the authored value, so the
-- small-map carve-out keeps working while it lasts.
TPG.Maps.LimitMult = { points = 0.828, weight = 36, props = 1.5 }

-- Small/tight maps take an EXTRA weight cut on top of the global multiplier.
-- On a cramped map a full budget of heavy armour just plugs the lanes: nothing
-- can flank, nothing dies, and the round grinds (a 57-minute Stalingrad KOTH).
-- Only TONNAGE is cut -- points and props are untouched -- so the budget still
-- buys the same value, you just can't spend it all on one immovable wall.
--
-- "Small" is read off the map's own authored weight limit, which is already the
-- size judgement the map authors made (40-80t = the urban/close maps; 100t+ =
-- the open ones). Retunes every tight map at once.
--
-- The multiplier was chosen to CANCEL the global weight bump rather than to be
-- a round number: it was 1.8 * 0.667 = 1.2, exactly what small maps got under
-- the old 1.5 * 0.8. That is no longer what it does. With LimitMult.weight at
-- 36 a small map now lands at 24x its authored tonnage, which is still far above
-- anything a team can field -- the cut is proportional, so it survives the raise
-- without becoming a real limit again.
--
-- Kept rather than deleted because it is the only place the map-size judgement
-- is written down, and points-based crowding control on tight maps will want it
-- back. If tonnage ever matters again, retune this alongside LimitMult.weight so
-- the product lands where you want it.
TPG.Maps.SmallMapWeightTons = 80     -- authored limit at or below this = small
TPG.Maps.SmallMapWeightMult = 0.667  -- net 1.2x on small maps (unchanged)

local function ApplyLimitMult(limits)
    if not limits then return end
    local m = TPG.Maps.LimitMult or {}

    -- Judged on the AUTHORED value, before any multiplier is applied.
    local smallMap = (limits.weight or 0) <= (TPG.Maps.SmallMapWeightTons or 0)
    local sizeMult = smallMap and (TPG.Maps.SmallMapWeightMult or 1) or 1

    limits.points = math.floor((limits.points or 0) * (m.points or 1))
    limits.weight = math.floor((limits.weight or 0) * (m.weight or 1) * sizeMult)
    limits.props  = math.floor((limits.props  or 0) * (m.props  or 1))
end

--[[--
    A map's config as authored: the map's entry merged over
    `TPG.Maps.Default`, with (on the server) the admin layout from
    `data/tpg/points/` laid over that. The budget multipliers are NOT applied,
    so the limits are the numbers written in this file.

    Each call builds a fresh copy, so nothing a caller does to the result can
    leak back into `TPG.Maps.Configs` or `TPG.Maps.Default`.

    @tparam[opt] string mapName Defaults to the running map.
    @tparam[opt=true] boolean withLayout false leaves the admin layout out,
     which is what the map editor shows as the map's built-in points.
    @treturn table
    @realm shared
]]
function TPG.Maps.BuildConfig(mapName, withLayout)
    mapName = mapName or game.GetMap()

    local config = table.Copy(TPG.Maps.Default)
    if TPG.Maps.Configs[mapName] then
        config = table.Merge(config, table.Copy(TPG.Maps.Configs[mapName]))
    end

    if withLayout ~= false and SERVER and TPG.Maps.ApplyCustomPoints then
        TPG.Maps.ApplyCustomPoints(config, mapName)
    end

    return config
end

--- Load a map's config and make it current.
-- @{TPG.Maps.BuildConfig} with the limit multipliers applied. A map with no
-- entry gets the defaults, which are generic enough to be playable but are
-- not tuned for it. Called from @{tpg.rounds.Setup} each round, so editing a
-- map config or its layout and restarting the round is enough to see the
-- change.
-- @tparam[opt] string mapName Defaults to the running map.
-- @treturn table The merged config, also stored as `TPG.Maps.Current`.
-- @realm shared
function TPG.Maps.Load(mapName)
    mapName = mapName or game.GetMap()

    if not TPG.Maps.Configs[mapName] then
        print("[TPG] No config for " .. mapName .. ", using defaults")
    end

    TPG.Maps.Current = TPG.Maps.BuildConfig(mapName)
    ApplyLimitMult(TPG.Maps.Current.limits)

    local limits = TPG.Maps.Current.limits
    print("[TPG] Loaded map config: " .. mapName)
    print("[TPG] Limits - Props: " .. limits.props .. ", Weight: " .. limits.weight .. "T, Points: " .. limits.points)

    return TPG.Maps.Current
end

--- The current map config, loading it on first use.
-- @treturn table
-- @realm shared
function TPG.Maps.Get()
    if not TPG.Maps.Current then
        TPG.Maps.Load()
    end
    return TPG.Maps.Current
end

--[[--
    A team's spawn as written in the map config.

    This is the *authored* spawn, not the one in play: @{tpg.rounds.Setup} swaps
    the two sides each round and publishes the result to `TPG.State`. To find
    out where a team actually spawns this round, use @{tpg.state.GetSpawn}.

    Note the fallback is `Vector(0, 0, 0)`, never nil, so a missing spawn reads
    as the map origin -- which is truthy, and on most maps is inside the world
    or under it. That is an out-of-world death god mode does not stop.
    @{tpg.state.GetSpawn} exists to reject exactly this value; do not paper over
    a missing spawn by calling here instead.

    @tparam number teamId TEAM_GREEN or TEAM_RED.
    @treturn Vector The authored spawn, or the map origin if there isn't one.
    @realm shared
]]
function TPG.Maps.GetSpawn(teamId)
    local config = TPG.Maps.Get()
    return config.spawns[teamId] or Vector(0, 0, 0)
end

--- The current map's objective positions for a game type.
-- Returns an empty list when the map has no block for that mode, which is why
-- a new mode can appear to run but never end. Fed straight to
-- @{tpg.objectives.SpawnAll}.
-- @tparam number gameType A `GAMEMODE_*` constant.
-- @treturn table List of `{ pos = Vector, name = string }`; empty, never nil.
-- @realm shared
function TPG.Maps.GetObjectives(gameType)
    local config = TPG.Maps.Get()
    local gtConfig = config[gameType]

    if gtConfig and gtConfig.objectives then
        return gtConfig.objectives
    end

    return {}
end

--- The current map's build budget, after the limit multipliers.
-- @treturn table `{ weight (tons), props, points }`.
-- @realm shared
function TPG.Maps.GetLimits()
    local config = TPG.Maps.Get()
    return config.limits
end

--- The current map's spawn-protection radius.
-- Every map block below authors `safezoneRadius`, and until this existed
-- nothing read it -- all four consumers went straight to
-- `TPG.Config.safezoneRadius`, so the per-map value was a knob that turned
-- nothing. Every authored value happens to equal the global default, so wiring
-- it up changes no map's behaviour today; it just means editing one starts
-- working.
-- @treturn number Units.
-- @realm shared
function TPG.Maps.GetSafezoneRadius()
    local config = TPG.Maps.Get()
    return (config and config.safezoneRadius) or TPG.Config.safezoneRadius
end

-- The config for any map with the limit multipliers applied, for read-only
-- queries like the vote screen. Does not disturb the loaded Current.
local function mergedConfig(mapName)
    local cfg = TPG.Maps.BuildConfig(mapName)
    ApplyLimitMult(cfg.limits)
    return cfg
end

local function prettifyMapName(mapName)
    local s = mapName:gsub("^gm_", ""):gsub("_", " ")
    return s:gsub("(%a)([%w']*)", function(a, b) return a:upper() .. b end)
end

--- Display name and budgets for any map, for the map-vote screen.
-- Works on maps other than the running one and does not disturb the loaded
-- config. The objective count reported is the CP-mode one, as a stand-in for
-- how big the map plays.
-- @tparam string mapName
-- @treturn table `{ map, displayName, points, weight, props, objectives }`.
--  `displayName` falls back to the map name tidied up.
-- @realm shared
function TPG.Maps.GetVoteInfo(mapName)
    local cfg = mergedConfig(mapName)
    local limits = cfg.limits or {}
    local cp = cfg[GAMEMODE_CP]
    return {
        map         = mapName,
        displayName = cfg.displayName or prettifyMapName(mapName),
        points      = math.floor(limits.points or 0),
        weight      = math.floor(limits.weight or 0),   -- tons
        props       = math.floor(limits.props or 0),
        objectives  = (cp and cp.objectives and #cp.objectives) or 0,
    }
end