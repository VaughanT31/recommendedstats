-- RecommendedStats :: Flavor/Forever.lua
-- The version layer for WoW Forever (1.60.x), loaded by RecommendedStats_Forever.toc (shipped in the
-- Forever zip as RecommendedStats.toc) in place of Flavor/Retail.lua. Built like Flavor/TBC.lua:
--   - Stats are Crit and Haste RATINGS, read as melee, ranged or spell rating depending on the spec.
--     Hit isn't tracked yet: the logs Forever's targets come from don't record it.
--   - One specialization per class, so the spec is the talent tree with the most points. Forever's
--     talents use the modern trait system: the three trees are trait groups, read the way
--     Blizzard's own Forever talent frame reads them (C_Traits.GetGroupDisplayInfoByTreeID and
--     C_Traits.GetGroupCurrencyInfo), sorted by group ID, which is tab order. GetTalentTabInfo is
--     used instead if the client has it. Feral is Feral (cat) or Guardian (bear) by form.
--   - Raid only, no Analyzer link, no secret values, and a ranged slot in the BiS window.
-- ⚠ Not yet checked in a Forever client. For testers: that the spec follows a respec, the tree
--   order matches the talent frame, and the Crit/Haste numbers match the character sheet.

RecommendedStats = RecommendedStats or {}
local RS = RecommendedStats
local L = RecommendedStats_Locale

local F = { id = "Forever" }
RS.Flavor = F

F.CONTENTS = { "RAID" }
F.TARGET_UNIT = "rating"
F.MAX_ROWS = 2
F.HAS_ANALYZER = false
F.RANGED_SLOT = true
F.IsSecret = function() return false end

F.STATS = { "crit", "haste" }

--------------------------------------------------------------------------------
-- Spec: the tree with the most points
--------------------------------------------------------------------------------
-- Talent trees in the game's order, per class.
local TREES = {
    WARRIOR = { "ARMS", "FURY", "PROTECTION" },
    PALADIN = { "HOLY", "PROTECTION", "RETRIBUTION" },
    HUNTER  = { "BEASTMASTERY", "MARKSMANSHIP", "SURVIVAL" },
    ROGUE   = { "ASSASSINATION", "COMBAT", "SUBTLETY" },
    PRIEST  = { "DISCIPLINE", "HOLY", "SHADOW" },
    SHAMAN  = { "ELEMENTAL", "ENHANCEMENT", "RESTORATION" },
    MAGE    = { "ARCANE", "FIRE", "FROST" },
    WARLOCK = { "AFFLICTION", "DEMONOLOGY", "DESTRUCTION" },
    DRUID   = { "BALANCE", "FERAL", "RESTORATION" },
}

-- Which rating each spec's stats read: "spell", "ranged" or "melee".
local SPELL_SPECS = {
    MAGE_ARCANE = true, MAGE_FIRE = true, MAGE_FROST = true,
    WARLOCK_AFFLICTION = true, WARLOCK_DEMONOLOGY = true, WARLOCK_DESTRUCTION = true,
    PRIEST_DISCIPLINE = true, PRIEST_HOLY = true, PRIEST_SHADOW = true,
    DRUID_BALANCE = true, DRUID_RESTORATION = true,
    SHAMAN_ELEMENTAL = true, SHAMAN_RESTORATION = true, PALADIN_HOLY = true,
}

-- The class's talent tree (trait tree) and the active config.
local function TraitTree()
    if not (C_ClassTalents and C_ClassTalents.GetActiveConfigID) then return nil end
    local configID = C_ClassTalents.GetActiveConfigID()
    if not configID then return nil end
    local treeID
    local SI = C_SpecializationInfo
    if SI and SI.GetSpecialization and SI.GetSpecializationInfo and C_ClassTalents.GetTraitTreeForSpec then
        local index = SI.GetSpecialization()
        local specID = index and SI.GetSpecializationInfo(index)
        treeID = specID and C_ClassTalents.GetTraitTreeForSpec(specID)
    end
    if not treeID and C_Traits and C_Traits.GetConfigInfo then
        local info = C_Traits.GetConfigInfo(configID)
        treeID = info and info.treeIDs and info.treeIDs[1]
    end
    return treeID, configID
end

-- { { points, name }, ... } per tree in tab order, or nil when the game doesn't say yet.
local function TraitTreePoints()
    if not (C_Traits and C_Traits.GetGroupDisplayInfoByTreeID and C_Traits.GetGroupCurrencyInfo) then return nil end
    local treeID, configID = TraitTree()
    if not treeID then return nil end
    local displays = C_Traits.GetGroupDisplayInfoByTreeID(treeID)
    if type(displays) ~= "table" or #displays == 0 then return nil end
    local sorted = {}
    for _, d in ipairs(displays) do sorted[#sorted + 1] = d end
    table.sort(sorted, function(a, b) return (a.groupID or 0) < (b.groupID or 0) end)
    local ids = {}
    for i, d in ipairs(sorted) do ids[i] = d.groupID end
    local spent = {}
    for _, g in ipairs(C_Traits.GetGroupCurrencyInfo(configID, ids) or {}) do
        local c = g.currencyInfos and g.currencyInfos[1]
        spent[g.traitNodeGroupID] = c and c.spent or 0
    end
    local out = {}
    for i, d in ipairs(sorted) do out[i] = { points = spent[d.groupID] or 0, name = d.displayName or ("#" .. i) } end
    return out
end

-- The same from GetTalentTabInfo, if this client has it (older returns name, icon, points; newer
-- id, name, description, icon, points).
local function TabTreePoints()
    if not GetTalentTabInfo then return nil end
    local out = {}
    for i = 1, 3 do
        local ok, a, b, c, d, e = pcall(GetTalentTabInfo, i)
        if not ok then return nil end
        if type(a) == "string" then out[i] = { points = c or 0, name = a }
        else out[i] = { points = e or 0, name = b or ("#" .. i) } end
    end
    return out
end

local function TreePoints()
    local ok, trees = pcall(TraitTreePoints)
    if ok and trees then return trees end
    return TabTreePoints()
end

local BEAR_FORMS = { [5] = true, [8] = true } -- Bear Form, Dire Bear Form

-- The tree index with the most points and its name, or nil before talents load.
local function MainTree()
    local trees = TreePoints()
    if not trees then return nil end
    local best, bestPoints, bestName = nil, 0, nil
    for i = 1, math.min(3, #trees) do
        local t = trees[i]
        if t.points > bestPoints then best, bestPoints, bestName = i, t.points, t.name end
    end
    return best, bestName
end

function F.GetSpecToken()
    local _, class = UnitClass("player")
    local tree = MainTree()
    local token = tree and TREES[class] and TREES[class][tree]
    if token == "FERAL" and GetShapeshiftFormID and BEAR_FORMS[GetShapeshiftFormID() or 0] then
        return "GUARDIAN"
    end
    return token
end

function F.GetSpec()
    local tree, name = MainTree()
    return tree, name
end

function F.GetSpecName()
    local _, name = MainTree()
    if F.GetSpecToken() == "GUARDIAN" then return (name or "") .. " (" .. L.TBC_BEAR .. ")" end
    return name or ""
end

-- Points in each tree, for the talents window.
function F.GetTreePoints()
    local trees = TreePoints() or {}
    local out = {}
    for i = 1, 3 do out[i] = trees[i] or { points = 0, name = "#" .. i } end
    return out
end

local function RatingKind()
    local _, class = UnitClass("player")
    local spec = F.GetSpecToken()
    if spec and SPELL_SPECS[class .. "_" .. spec] then return "spell" end
    if class == "HUNTER" then return "ranged" end
    return "melee"
end

--------------------------------------------------------------------------------
-- Stats
--------------------------------------------------------------------------------
-- The numbers are the modern client's values, in case Forever doesn't define the names.
local CR = {
    crit  = { melee = CR_CRIT_MELEE or 9,   ranged = CR_CRIT_RANGED or 10,  spell = CR_CRIT_SPELL or 11 },
    haste = { melee = CR_HASTE_MELEE or 18, ranged = CR_HASTE_RANGED or 19, spell = CR_HASTE_SPELL or 20 },
}
-- Rating per 1% at level 60, only used while the player has none of that stat to take the ratio
-- from (or the client can't say): Forever gives 14 Crit Rating where Classic gave +1% crit.
local PER_PCT = {
    crit  = { melee = 14, ranged = 14, spell = 14 },
    haste = { melee = 10, ranged = 10, spell = 10 },
}

local function rating(stat)
    local cr = CR[stat] and CR[stat][RatingKind()]
    if not (GetCombatRating and cr) then return 0 end
    local ok, value = pcall(GetCombatRating, cr)
    return ok and value or 0
end

-- STAT_INFO[stat].rating follows the spec (melee, ranged or spell), so it's looked up on access.
local function StatInfo(stat, label, short, itemKeys)
    local info = { label = label, short = short, itemKeys = itemKeys }
    info.percent = function()
        if GetCombatRatingBonus then
            local ok, value = pcall(GetCombatRatingBonus, CR[stat][RatingKind()])
            if ok and value then return value end
        end
        return rating(stat) / PER_PCT[stat][RatingKind()]
    end
    return setmetatable(info, { __index = function(_, k)
        if k == "rating" then return CR[stat][RatingKind()] end
        if k == "perPct" then return PER_PCT[stat][RatingKind()] end
    end })
end

F.STAT_INFO = {
    crit = StatInfo("crit", L.STAT_CRIT, L.STAT_CRIT_SHORT, { "ITEM_MOD_CRIT_RATING_SHORT", "ITEM_MOD_CRIT_SPELL_RATING_SHORT" }),
    haste = StatInfo("haste", L.STAT_HASTE, L.STAT_HASTE_SHORT, { "ITEM_MOD_HASTE_RATING_SHORT", "ITEM_MOD_HASTE_SPELL_RATING_SHORT" }),
}

function F.ReadStats()
    local out = {}
    for _, stat in ipairs(F.STATS) do out[stat] = F.STAT_INFO[stat].percent() end
    return out
end

function F.ReadRatings()
    local out = {}
    for _, stat in ipairs(F.STATS) do out[stat] = rating(stat) end
    return out
end

function F.RatingToPercent(stat, value)
    local info = F.STAT_INFO[stat]
    local r = rating(stat)
    if r > 0 then return value * info.percent() / r end
    return value / info.perPct
end

function F.StatLabel(stat)
    local info = F.STAT_INFO[stat]
    return info and info.label or stat
end

function F.StatShort(stat)
    local info = F.STAT_INFO[stat]
    return info and info.short or stat
end

--------------------------------------------------------------------------------
-- Items
--------------------------------------------------------------------------------
function F.GetItemLevel(link)
    if not link then return 0 end
    local getter = (C_Item and C_Item.GetDetailedItemLevelInfo) or GetDetailedItemLevelInfo
    local ilvl = getter and getter(link)
    if not ilvl then
        local info = (C_Item and C_Item.GetItemInfo) or GetItemInfo
        ilvl = info and select(4, info(link))
    end
    return ilvl or 0
end

-- Refresh on a respec, a talent change or a form change.
local events = CreateFrame("Frame")
for _, e in ipairs({ "CHARACTER_POINTS_CHANGED", "UPDATE_SHAPESHIFT_FORM", "PLAYER_TALENT_UPDATE",
                     "TRAIT_CONFIG_UPDATED", "ACTIVE_PLAYER_SPECIALIZATION_CHANGED", "PLAYER_SPECIALIZATION_CHANGED" }) do
    pcall(events.RegisterEvent, events, e)
end
events:SetScript("OnEvent", function() if RS.Refresh then RS:Refresh() end end)
