-- RecommendedStats :: Locale/zhTW.lua
-- Translation provided by BlueNightSky (三皈依-暗影之月@TW)
-- Loaded after Locale/enUS.lua (see the .toc) and only takes effect for a zhTW client. 

if GetLocale() ~= "zhTW" then return end

RecommendedStats_Locale = RecommendedStats_Locale or {}
local L = RecommendedStats_Locale

--------------------------------------------------------------------------------
-- Shared chrome (tabs, generic fallbacks, "Got it" reused across popups)
--------------------------------------------------------------------------------
L.CHAT_PREFIX     = "|cff33ff99屬性建議|r"
L.ADDON_TITLE     = "屬性建議"
L.TAB_STATS       = "屬性"
L.TAB_BIS         = "最佳裝備"
L.SELECT          = "選擇"
L.GOT_IT          = "知道了"
L.SCHEMA_OUT_OF_DATE = "此插件版本的屬性數據已過時，請更新。"

--------------------------------------------------------------------------------
-- Core.lua — slash command / chat messages (appended to L.CHAT_PREFIX)
--------------------------------------------------------------------------------
L.MSG_CONTENT_SET      = " 內容設定為 %s"
L.MSG_DATA_REFRESHED   = " 屬性目標以及最佳裝備已於 %s 更新（排名前%d的玩家，版本 %s）。"
L.MSG_POSITIONS_RESET  = " 面板位置重置。拖曳面板來重新移動。"
L.MSG_CONTENT_STATUS   = " 內容 = %s  (使用 /rs raid|mythicplus|bis|talents|rotation|link|resetpos|options|skin export|skin import)"

--------------------------------------------------------------------------------
-- UI/CharacterPanel.lua
--------------------------------------------------------------------------------
L.STATUS_UNDER    = "太低"
L.STATUS_ON       = "達標"
L.STATUS_OVER     = "過多"
L.STATUS_SECRET   = "此無法比對"
L.STATUS_UNDER_CB  = "[v] 太低"
L.STATUS_ON_CB     = "[=] 達標"
L.STATUS_OVER_CB   = "[^] 過多"
L.STATUS_SECRET_CB = "[?] 此無法比對"
L.STAT_HASTE       = "加速"
L.STAT_CRIT        = "致命一擊"
L.STAT_MASTERY     = "精通"
L.STAT_VERSATILITY = "臨機應變"
L.STAT_HASTE_SHORT       = "加速"
L.STAT_CRIT_SHORT        = "致命"
L.STAT_MASTERY_SHORT     = "精通"
L.STAT_VERSATILITY_SHORT = "臨機"
-- Classic versions: Hit and Expertise rows show a cap rather than a top-player target.
L.STAT_HIT             = "命中"
L.STAT_SPELLHIT        = "命中"
L.STAT_EXPERTISE       = "熟練"
L.STAT_HIT_SHORT       = "命中"
L.STAT_SPELLHIT_SHORT  = "命中"
L.STAT_EXPERTISE_SHORT = "熟練"
L.CAP_TARGET           = "上限 %d (%.1f%%)"
-- Classic Era / SoD: Hit and Crit as the % your gear's "Equip:" effects give
L.STAT_HIT_GEAR        = "命中 (裝備)"
L.STAT_CRIT_GEAR       = "致命一擊 (裝備)"

L.CONTENT_RAID       = "團隊"
L.CONTENT_MYTHICPLUS = "傳奇+"

L.SIZE_DEFAULT = "預設"
L.SIZE_SMALL   = "小"
L.SIZE_MEDIUM  = "中"
L.SIZE_LARGE   = "大"

L.NO_TARGETS_YET = "您目前的專精+內容還沒有屬性目標。"
L.FOOTER_SAMPLE_OF_TARGET = "%d的%d玩家"
L.FOOTER_TOP_N            = "頂尖的%d玩家"
L.FOOTER_LINE             = "目標: %s \194\183 %s \194\183 已更新於 %s"
L.FOOTER_MAYBE_STALE      = "，已超過一週：請更新插件"
L.AGE_TODAY               = "今天"
L.AGE_YESTERDAY           = "昨天"
L.AGE_DAYS                = "%d 天前"
L.CURRENT_VALUE           = "%.1f%%"
L.CURRENT_VALUE_WITH_RATING = "%d (%.1f%%)"
L.TARGET_INLINE           = "目標 %.0f%%"
L.TARGET_WITH_RATING      = "目標 %.0f (%.0f%%)"
L.TARGET_WITH_HIGH        = "目標 %.0f%% \194\183 頂尖 %.0f%%"
L.TARGET_WITH_RATING_AND_HIGH = "目標 %.0f (%.0f%%) \194\183 頂尖 %.0f%%"
L.DELTA_FROM_TARGET       = "%+.1f%% 目標差距"
L.DELTA_FROM_TARGET_WITH_RATING = "%+.0f (%+.1f%%) 目標差距"
L.PRIORITY_LINE           = "最優先: %s"
L.PRIORITY_TOOLTIP        = "根據每個屬性數據的頂級玩家值聚集程度來排名，而非模擬戰鬥值。首先顯示大多數玩家關注的屬性數據；最後顯示的是分佈廣泛的一個。"
L.TREND_SINCE_LOGIN       = "自上次登入以來 (%s): %+.1f%%"

--------------------------------------------------------------------------------
-- UI/BiSWindow.lua
--------------------------------------------------------------------------------

L.SLOT_HEAD      = "頭"
L.SLOT_NECK      = "項鍊"
L.SLOT_SHOULDER  = "肩"
L.SLOT_BACK      = "披風"
L.SLOT_CHEST     = "胸"
L.SLOT_WRIST     = "手腕"
L.SLOT_HANDS     = "手"
L.SLOT_WAIST     = "腰"
L.SLOT_LEGS      = "腿"
L.SLOT_FEET      = "腳"
L.SLOT_FINGER_1  = "戒指 1"
L.SLOT_FINGER_2  = "戒指 2"
L.SLOT_TRINKET_1 = "飾品 1"
L.SLOT_TRINKET_2 = "飾品 2"
L.SLOT_MAIN_HAND = "主手"
L.SLOT_OFF_HAND  = "副手"
L.SLOT_RANGED    = "遠程"

L.DIFFICULTY_HEROIC = "英雄"
L.DIFFICULTY_NORMAL = "普通"

L.NEW_TAG = "NEW"
L.NO_BIS_DATA_YET = "您目前的專精+內容還沒有最佳裝備數據。"
L.BIS_PCT_FALLBACK   = "頂尖的 %d %% \194\183 %s (尚未有傳奇紀錄)"
L.BIS_PCT_LOW_SAMPLE = "頂尖的 %d %% (比平常少)"
L.BIS_PCT_PLAIN      = "頂尖的 %d %%"
L.BIS_TIER_LINE      = "套裝: %d/4 \194\183 %d%% 運行四件"
L.BIS_WINDOW_TITLE   = "最佳裝備 | %s"
L.BIS_WINDOW_HINT    = "Shift-點擊: 在聊天中連結 \194\183 Ctrl-點擊: 預覽"
L.BIS_SOURCE_PREFIX  = "來源: "
L.BIS_SOURCE_WITH_DIFFICULTY = "%s (%s)"
L.BIS_ENCHANT_LABEL = "附魔 "
L.BIS_GEM_LABEL     = "寶石 "
L.RATING_WITH_PCT = "+%d %s (%.1f%%)"
L.RATING_NO_PCT   = "+%d %s"

--------------------------------------------------------------------------------
-- UI/OptionsPanel.lua
--------------------------------------------------------------------------------
L.OPTIONS_WINDOW_POSITION  = "視窗位置"
L.ATTACH_MODE_ATTACHED = "與角色視窗連動"
L.ATTACH_MODE_FREE     = "不連動 (自由移動)"
L.OPTIONS_SHOW_STATS_TAB   = "顯示 \"屬性建議\" 標籤"
L.OPTIONS_SHOW_BIS_TAB     = "顯示 \"最佳裝備\" 按鈕"

--------------------------------------------------------------------------------
-- UI/TalentsWindow.lua, Talents.lua
--------------------------------------------------------------------------------
L.TALENTS_BUTTON            = "天賦"
L.MISTS_TALENTS_TITLE      = "天賦: %s"
L.MISTS_TALENTS_TIER       = "等級 %d"
L.MISTS_TALENTS_GLYPHS     = "雕像"
L.MISTS_TALENTS_YOURS      = "你的"
L.MISTS_TALENTS_PICK       = "%d%% 的頂尖玩家"
L.MISTS_TALENTS_ALT        = "或 %s (%d%%)"
L.MISTS_TALENTS_SAMPLE     = "來自%d 頂尖玩家的最佳擊殺 (Warcraft Logs)."
L.MISTS_TALENTS_NONE       = "此專精尚無天賦數據。"
-- TBC talents window (UI/TalentsWindowTBC.lua) and spec name
L.TBC_TALENTS_BUILD        = "%d%% 的頂尖玩家"
L.TBC_BEAR                 = "熊"
L.TALENTS_SCOPE_OVERALL     = "整體 (全部首領 / 地下城)"
L.TALENTS_SCOPE_FALLBACK    = "%s (整體構建)"
L.TALENTS_SCOPE_DIFFICULTY  = "%s (%s)"
L.TALENTS_COPY_LONG         = "複製構建字串"
L.TALENTS_SRC_OVERALL       = "來自頂級玩家的專精範圍構建"
L.TALENTS_SRC_RAID          = "%s 此首領擊殺"
L.TALENTS_SRC_RAID_LOWER    = "%s 此首領擊殺 (高難度的擊殺太少)"
L.TALENTS_SRC_DUNGEON       = "此地下城的最佳紀錄"
L.TALENTS_SRC_CURRENT_RAID  = "此首領當前頂尖 %s 解析的構建 (非確切的擊殺構建)"
L.TALENTS_SRC_CURRENT_DUNGEON = "該地下城中頂級玩家當前的構建 (非確切的運行版本)"
L.TALENTS_SRC_FALLBACK      = "目前還沒有足夠的數據，顯示專精範圍內的構建"
L.TALENTS_SAMPLE            = "基於 %d 的玩家，%d 不同的構建"
L.TALENTS_NO_DATA          = "尚無此專精的天賦數據。"
L.TALENTS_NOT_READY         = "尚未提供天賦資訊。稍後再試一次。"
L.TALENTS_DECODE_FAILED     = "無法讀取此天賦資料。它可能適用於不同的遊戲版本。"
L.TALENTS_TREE_TITLE        = "%s | %s"
L.TALENTS_TREE_HINT         = "金色 = 在這個構建中 (最接近大多數玩家的真實構建)。將滑鼠懸停在天賦上可查看選擇率。"
L.TALENTS_PICKED_BY         = "被選擇在 %d%% 的玩家 (%d 之 %d)"
L.TALENTS_OPTION_PICKED_BY  = "%s: %d%%"
L.TALENTS_COPY_TITLE        = "天賦構建"
L.TALENTS_COPY_HINT         = "複製此字串，然後再天賦頁面使用匯入。"
L.TALENTS_DIFFICULTY = { mythic = "傳奇", heroic = "英雄", normal = "普通" }

--------------------------------------------------------------------------------
-- UI/RotationWindow.lua
--------------------------------------------------------------------------------
L.ROTATION_BUTTON          = "優先級"
L.ROTATION_TITLE           = "%s | 優先級"
L.ROTATION_TITLE_TREE      = "%s | 優先級 | %s"
L.ROTATION_SUBTITLE        = "頂尖玩家使用的內容，來自 %d名玩家的 %d %s團隊擊殺，所有首領的匯集。"
L.ROTATION_SUBTITLE_BOSS   = "頂尖玩家使用的 %s 內容，讀取 %d %s擊殺來自 %d名玩家。"
L.ROTATION_BOSS_OVERALL    = "整體 (全部首領)"
L.ROTATION_MPLUS_BOSSES    = "傳奇+: 首領"
L.ROTATION_MPLUS_TRASH     = "傳奇: 打小怪 (AoE)"
L.ROTATION_SUBTITLE_MPLUS  = "頂尖玩家使用的 %s 內容，來自 %d 名玩家的 %d 傳奇+紀錄。"
L.ROTATION_HINT            = "排名依據是頂級玩家在每個法術就緒後使用速度的快慢，其次是高消費玩家，最後是其他玩家。將滑鼠懸停在法術圖示上，即可查看頂級玩家如何使用該法術。"
L.ROTATION_DRAG            = "拖曳到你的快捷列。"
L.ROTATION_DRAG_COMBAT     = "離開戰鬥後才能拖曳到快捷列。"
L.ROTATION_DRAG_UNKNOWN    = "不在你的法術書中，無法放到快捷列。"
L.ROTATION_DATA_AGE        = "讀取在版本 %s，%s。"
L.ROTATION_NO_DATA         = "此專精尚無技能優先數據。"
L.ROTATION_OTHER_TREE      = "太少頂尖玩家運行 %s 來讀取輸出循環，所以此為 %s。"
L.ROTATION_COL_OPENER      = "開場"
L.ROTATION_COL_CORE        = "中場輸出循環"
L.ROTATION_COL_PRIORITY    = "優先級"
L.ROTATION_PRIO_PROC       = "%s 觸發時"
L.ROTATION_PRIO_STACKS     = "(%d層時)"
L.ROTATION_PRIO_FILLER     = "填充: 以上技能都沒準備好時施放"
L.ROTATION_COL_FILLER      = "填充"
L.ROTATION_COL_CDS         = "何時使用冷卻"
L.ROTATION_SECTION_PRESSES = "輸出循環是建立在什麼之上的"
L.ROTATION_SECTION_PROCS   = "什麼接什麼"
L.ROTATION_SHARES          = "%d%% 的使用，%d%% 傷害"
L.ROTATION_SHARES_HEALER   = "%d%% 的使用，%d%% 治療"
L.ROTATION_HEALER_OPENER   = "治療沒有固定的開場。從開怪的需求開始。"
L.ROTATION_HEALER_CDS      = "治療冷卻時間跟隨首領的傷害而定，而不是固定的時間，因此無法從日誌中讀取並每場比賽都計劃好。"
L.ROTATION_KIND_COOLDOWN   = "使用冷卻時間，大約每隔%%s"
L.ROTATION_KIND_SPENDER    = "消耗"
L.ROTATION_KIND_SPENDER_AT = "消耗，通常以 %s 堆積使用"
L.ROTATION_KIND_PROC       = "僅與 %s 一起"
L.ROTATION_READY_NOW       = "準備好後立即按下"
L.ROTATION_READY_WAIT      = "準備好後約 %s 秒按下按鈕"
L.ROTATION_EMPOWER_RANK    = "解鎖於等級 %s"
L.ROTATION_PROC_FROM       = "%s 來自 %s。" -- buff, then the press or presses that give it
L.ROTATION_AND             = " 以及 "
L.ROTATION_PROC_RANDOM     = "%s 自行觸發。"
L.ROTATION_PROC_BY         = "和%s一起消耗。"
L.ROTATION_PROC_STACKS     = "首先建構 %d 個層數。"
L.ROTATION_FILLER_HINT     = "當沒有其他東西準備好時使用。"
L.ROTATION_FILLER_NONE     = "沒有真正的填充。保持中場輸出循環滾動。"
L.ROTATION_CDS_NONE        = "此輸出循環中沒有長冷卻時間。"
L.ROTATION_CD_ON_PULL      = "在開怪途中"
L.ROTATION_CD_FIRST_AT     = "首先大約 %s"
L.ROTATION_CD_TIMING       = "%s，然後大約每 %s"
L.ROTATION_CD_TIMING_ONCE  = "%s，每戰鬥一次"
L.ROTATION_CD_TOGETHER     = "與以下一起使用:"
L.ROTATION_CD_INSIDE       = "除了冷卻窗口期:"
L.ROTATION_ITEMS_OPENER    = "藥水和使用的飾品會隨著你的冷卻時間而改變。"
L.ROTATION_ITEMS_CD        = "藥水和使用飾品放在這裡。"
L.ROTATION_SECONDS         = "%d 秒"
L.ROTATION_MINUTES         = "%s 分"
L.ROTATION_TIP_OPENER      = "%d%% 的頂尖玩家在此使用。"
L.ROTATION_TIP_BUFF        = "戰鬥最高到 %d%%，一場戰鬥花費了大約 %d 次。"
L.ROTATION_TIP_CD          = "頂尖玩家在一場戰鬥中使用它大約 %s 次。"
L.OPTIONS_SHOW_MINIMAP     = "顯示小地圖按鈕"
L.OPTIONS_COLORBLIND       = "色盲友善的圖示"
L.OPTIONS_ROW_SIZE         = "屬性建議行列大小"
L.OPTIONS_SKIN             = "外觀"
L.SKIN_DEFAULT = "預設"
L.SKIN_CLASS   = "職業顏色"
L.SKIN_CUSTOM  = "自訂顏色"
L.OPTIONS_EXPORT_SKIN = "匯出外觀"
L.OPTIONS_IMPORT_SKIN = "匯入外觀"
L.OPTIONS_DISCLAIMER = "屬性建議本身不會讓你獲得更多DPS \226\128\148 它只是幫助您達到適合您專精的正確屬性權重。"

--------------------------------------------------------------------------------
-- UI/MinimapButton.lua
--------------------------------------------------------------------------------
L.MINIMAP_TOOLTIP_LEFT  = "左鍵點擊: 顯示/隱藏面板"
L.MINIMAP_TOOLTIP_RIGHT = "右鍵點擊: 選項"

--------------------------------------------------------------------------------
-- UI/CopyPopup.lua (generic fallback defaults — callers usually pass their own)
--------------------------------------------------------------------------------
L.COPY_APPLY            = "套用"
L.COPY_APPLIED          = "已套用。"
L.COPY_SOMETHING_WRONG  = "出了點問題。"

--------------------------------------------------------------------------------
-- UI/SkinShare.lua
--------------------------------------------------------------------------------
L.SKIN_EXPORT_TITLE = "匯出外觀"
L.SKIN_EXPORT_HINT  = "複製此代碼並分享 (Ctrl+A, Ctrl+C):"
L.SKIN_IMPORT_TITLE = "匯入外觀"
L.SKIN_IMPORT_HINT  = "貼上屬性建議的外觀代碼:"
L.SKIN_ERR_NOT_A_CODE   = "非屬性建議的外觀代碼。"
L.SKIN_ERR_BAD_COLOR    = "自訂外觀代碼是缺少/無效的顏色數據。"
L.SKIN_ERR_UNRECOGNIZED = "無法辨識的外觀 \"%s\"."
L.SKIN_APPLIED          = "外觀已套用。"

--------------------------------------------------------------------------------
-- UI/RatingNudge.lua
--------------------------------------------------------------------------------
L.RATING_NUDGE_TITLE = "喜歡屬性建議嗎？"
L.RATING_NUDGE_HINT  = "如果它有用，CurseForge上的評論會有很大幫助:"

--------------------------------------------------------------------------------
-- RecommendedStats Analyzer link (Rotation window "My pulls" button, /rs link)
--------------------------------------------------------------------------------
L.ANALYZER_BUTTON     = "我的戰鬥"
L.ANALYZER_BUTTON_TIP = "在 rs.ctrlshiftzed.com 將你的團隊副本戰鬥與同專精頂尖玩家比較：施法、冷卻與增益，資料來自你的 Warcraft Logs。"
L.ANALYZER_TITLE      = "你的團隊戰鬥與頂尖玩家比較"
L.ANALYZER_HINT       = "按 Ctrl+C 複製，再貼到瀏覽器。你的團隊需要在 Warcraft Logs 上有紀錄。"
