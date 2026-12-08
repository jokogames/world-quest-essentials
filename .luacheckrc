-- Luacheck configuration: the WoW client runs Lua 5.1, and every game global the
-- addon touches is declared below, so that a typo or a leaked global is a warning.

std = "lua51"
-- Translations are single strings that cannot be wrapped; StyLua sets the width of code.
max_line_length = false
exclude_files = { ".git/", ".github/", "art/", "Media/" }

-- Globals the addon writes: its saved variables and what the client reads by name.
globals = {
    "WorldQuestEssentialsDB",
    "SLASH_WORLDQUESTESSENTIALS1",
    "SLASH_WORLDQUESTESSENTIALS2",
    "SlashCmdList",
}

-- The game API the addon reads.
read_globals = {
    -- Lua extensions of the client
    "strtrim",

    -- Namespaces and mixins
    "C_CurrencyInfo",
    "C_Item",
    "C_MajorFactions",
    "C_Map",
    "C_QuestLog",
    "C_Reputation",
    "C_SuperTrack",
    "C_TaskQuest",
    "C_Timer",
    "Enum",
    "ScrollBoxConstants",
    "ScrollUtil",

    -- Functions
    "CreateDataProvider",
    "CreateFrame",
    "CreateScrollBoxListLinearView",
    "GameTooltip_AddQuestRewardsToTooltip",
    "GetLocale",
    "GetMoneyString",
    "GetNumQuestLogRewards",
    "GetQuestExpansion",
    "GetQuestLogRewardInfo",
    "GetQuestLogRewardMoney",
    "GetServerExpansionLevel",
    "GetTime",
    "HaveQuestRewardData",
    "IsShiftKeyDown",

    -- Frames and tables
    "GameTooltip",
    "UIParent",
    "WORLD_QUEST_QUALITY_COLORS",
    "WorldMapFrame",

    -- Constants and game strings
    "LE_EXPANSION_LEVEL_CURRENT",
    "RETRIEVING_DATA",
    "TOOLTIP_QUEST_REWARDS_STYLE_WORLD_QUEST",
}

-- The tests run the addon in a fake client they build through _G.
files["tests/"] = {
    globals = {
        "_G",
    },
}
