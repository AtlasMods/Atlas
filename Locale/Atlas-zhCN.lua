--[[

	Atlas, a World of Warcraft instance map browser
	Copyright 2005 ~ 2010 - Dan Gilbert <dan.b.gilbert at gmail dot com>
	Copyright 2010 - Lothaer <lothayer at gmail dot com>, Atlas Team
	Copyright 2011 ~ 2026 - Arith Hsu, Atlas Team

	This file is part of Atlas.

	Atlas is free software; you can redistribute it and/or modify
	it under the terms of the GNU General Public License as published by
	the Free Software Foundation; either version 2 of the License, or
	(at your option) any later version.

	Atlas is distributed in the hope that it will be useful,
	but WITHOUT ANY WARRANTY; without even the implied warranty of
	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
	GNU General Public License for more details.

	You should have received a copy of the GNU General Public License
	along with Atlas; if not, write to the Free Software
	Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA

--]]
-- Atlas Localization Data (Simplified Chinese)
-- Initial translation by DiabloHu
-- Maintained by DiabloHu, arith, Ananhaid

local AceLocale = LibStub:GetLibrary("AceLocale-3.0")
local L = AceLocale:NewLocale("Atlas", "zhCN", false)

if ( GetLocale() == "zhCN" ) then
-- Define the leading strings to be ignored while sorting
-- Ex: The Stockade
AtlasSortIgnore = {}

-- Syntax: ["real_zone_name"] = "localized map zone name"
AtlasZoneSubstitutions = {
	["Ahn'Qiraj"] = "安其拉神殿",
	["The Temple of Atal'Hakkar"] = "阿塔哈卡神庙",
}
end



if L then
--************************************************
-- UI terms and common strings
--************************************************
L["ATLAS_TITLE"] = "Atlas"

L["BINDING_HEADER_ATLAS_TITLE"] = "Atlas 绑定"
L["BINDING_NAME_ATLAS_TOGGLE"] = "切换 Atlas"
L["BINDING_NAME_ATLAS_OPTIONS"] = "切换选项"
L["BINDING_NAME_ATLAS_AUTOSEL"] = "自动选择"

L["ATLAS_SLASH"] = "/atlas"
L["ATLAS_SLASH_OPTIONS"] = "options"

L["ATLAS_STRING_LOCATION"] = "区域"
L["ATLAS_STRING_LEVELRANGE"] = "等级跨度"
L["ATLAS_STRING_RECLEVELRANGE"] = "建议等级" -- abbrevation and shorten of "Recommended Level Range", the dungeon's recommended level range
L["ATLAS_STRING_PLAYERLIMIT"] = "人数上限"
L["ATLAS_STRING_SELECT_CAT"] = "选择分类"
L["ATLAS_STRING_SELECT_MAP"] = "选择地图"
L["ATLAS_STRING_SEARCH"] = "搜索"
L["ATLAS_STRING_CLEAR"] = "重置"
L["ATLAS_STRING_MINLEVEL"] = "需要等级"
L["ATLAS_STRING_MINGEARLEVEL"] = "最低装备等级"

L["ATLAS_OPTIONS_BUTTON"] = "选项"
L["ATLAS_OPTIONS_SHOWBUT"] = "在小地图周围显示图标"
L["ATLAS_OPTIONS_SHOWBUT_TIP"] = "在小地图旁显示 Atlas 按钮。"
--L["ATLAS_OPTIONS_SHOWWMBUT"] = "Show Button on World Map window."
L["ATLAS_OPTIONS_AUTOSEL"] = "自动选择副本地图"
L["ATLAS_OPTIONS_AUTOSEL_TIP"] = "Atlas 可侦测您目前所在的副区域以判定您所在的副本，开启 Atlas 时将会自动选择到该副本地图。"
L["ATLAS_OPTIONS_BUTPOS"] = "图标位置"
L["ATLAS_OPTIONS_LOCK"] = "锁定 Atlas 窗口"
L["ATLAS_OPTIONS_LOCK_TIP"] = "切换锁定/解锁 Atlas 窗口。"
L["ATLAS_OPTIONS_TRANS"] = "透明度"
L["ATLAS_OPTIONS_RCLICK"] = "右击打开世界地图"
L["ATLAS_OPTIONS_RCLICK_TIP"] = "在 Atlas 窗口中右击自动切换到魔兽的世界地图。"
L["ATLAS_OPTIONS_RESETPOS"] = "重置位置"
L["ATLAS_OPTIONS_ACRONYMS"] = "显示简称"
L["ATLAS_OPTIONS_ACRONYMS_TIP"] = "在地图的详尽叙述中显示副本的缩写。"
L["ATLAS_OPTIONS_FRAME"] = "Atlas 窗口"
L["ATLAS_OPTIONS_FRAME_SMALL"] = "小型 Atlas 窗口"
L["ATLAS_OPTIONS_FRAME_LARGE"] = "大型 Atlas 窗口"
L["ATLAS_OPTIONS_SCALE"] = "缩放"
L["ATLAS_OPTIONS_BOSS_DESC"] = "当首领信息可获取时, 显示该信息"
L["ATLAS_OPTIONS_BOSS_POTRAIT"] = "当可用时显示首领头像"
L["ATLAS_OPTIONS_BOSS_DESC_TIP"] = "当鼠标光标移动到地图上首领的标号时, 并且首领信息可获取时, 显示该首领的相关信息."
L["ATLAS_OPTIONS_BOSS_DESC_SCALE"] = "首领信息提示窗口大小比率"
L["ATLAS_OPTIONS_BUTRAD"] = "图标半径"
L["ATLAS_OPTIONS_CLAMPED"] = "不超出游戏画面"
L["ATLAS_OPTIONS_CLAMPED_TIP"] = "使 Atlas 窗口被拖曳时不会超出游戏主画面的边界, 关闭此选项则可将 Atlas 窗口拖曳并超出游戏画面边界。"
L["ATLAS_OPTIONS_CTRL"] = "按下 Ctrl 显示弹出工具说明"
L["ATLAS_OPTIONS_CTRL_TIP"] = "勾选后当鼠标移到地图信息字段时，按下 Ctrl 控制键，则会将信息的完整信息以提示型态显示。当信息过长而被截断时很有用。"
L["ATLAS_OPTIONS_DONTSHOWAGAIN"] = "不再显示相同信息。"
L["ATLAS_OPTIONS_CHECKMODULE"] = "提醒我是否有遗失的模块或插件"
L["ATLAS_OPTIONS_CHECKMODULE_TIP"] = "勾选以在每次登入 WoW 时检查是否有遗失的 Atlas 模块或插件。"
L["ATLAS_OPTIONS_COLORINGDROPDOWN"] = "副本列表以难易度色彩显示"
L["ATLAS_OPTIONS_COLORINGDROPDOWN_TIP"] = "依据副本建议的最低进入等级、以及玩家现今等级的差异，将副本列表以难易度色彩显示。"
L["ATLAS_OPTIONS_HEADER_DISPLAY"] = "显示选项"
L["ATLAS_OPTIONS_HEADER_ADDONCONFIG"] = "插件配置"
L["ATLAS_OPTIONS_MAXMENUITEMS"] = "菜单物品最大值"
L["ATLAS_OPTIONS_MAXMENUITEMS_TIP"] = "配置下拉菜单可显示的最大数量，超过限制的会分离到下一个菜单类别。"
L["ATLAS_NO_MODULE_OR_PLUGIN"] = "|cffff66ff错误：|r\nAtlas 不能侦测到安装或启用任何\n地图模块或插件。\n请注意 Atlas 自身是地图浏览器，\n需要安装至少一个地图模块或插\n件才能浏览地图。"
L["ATLAS_NO_MODULE_OR_PLUGIN_NEW"] = "|cffffd200Atlas 需要地图包|r\n\nAtlas 是地图浏览器，本身不包含地图。目前未检测到任何已启用的地图包或插件。\n\n如需浏览卡利姆多和东部王国的地图，请单独安装以下插件：\n|cff66ccffAtlas Kalimdor & Eastern Kingdoms|r\n\n地图包名称描述的是收录的地图内容，而非支持的 WoW 客户端版本。下载时，请选择适合你当前 WoW 版本的文件。\n\n如果你已安装地图包，请确认 Atlas 和地图包都已在当前角色的插件列表中启用。"
--L["ATLAS_MAP_PACK_GUIDE"] = "Map Pack Guide"
L["ATLAS_MAP_PACK_GUIDE_TEXT"] = "|cffffd2001. 选择地图包|r\n\nAtlas 是地图浏览器，本身不包含地图。请单独安装至少一个地图包或兼容插件，才能浏览地图。\n\n请使用下方网址访问 Atlas 地图包与插件指南页面，查看可用软件包的下载链接、安装步骤和疑难解答。\n\n如需浏览卡利姆多和东部王国的地图，请选择：\n|cff66ccffAtlas Kalimdor & Eastern Kingdoms|r\n此地图包原名为 Atlas Classic WoW。\n\n|cffffd2002. 选择适合当前 WoW 版本的下载文件|r\n\n地图包名称描述的是收录的地图内容，而非支持的 WoW 客户端。请查看各项目提供的文件，选择与当前客户端及游戏版本兼容的下载文件。\n\n你只需安装包含所需地图的软件包，无需全部安装。\n\n|cffffd2003. 启用 Atlas 和地图包|r\n\n安装完成后，如果 WoW 正在运行，请重新启动游戏。在当前角色的插件列表中，确认 Atlas 和地图包均已启用。\n\n|cffffd200仍然看不到地图？|r\n\n请查看 Atlas 地图包与插件指南页面的疑难解答部分。报告问题时，请提供 WoW 版本、Atlas 版本、已安装地图包的名称与版本，以及任何 Lua 错误信息。"
L["ATLAS_MAP_PACK_GUIDE_URL_LABEL"] = "地图包下载链接与安装指南："
L["ATLAS_MAP_PACK_GUIDE_COPY_HINT"] = "点击网址即可选中，再复制并粘贴到浏览器。"
L["ATLAS_BUTTON_CLOSE"] = "关闭"
L["ATLAS_LDB_HINT"] = "单击打开 Atlas。\n右击打开 Atlas 选项。"
L["ATLAS_MINIMAPLDB_HINT"] = "单击打开 Atlas。\n右击打开 Atlas 选项。\n单击並拖拉可移动这个按钮。"

L["ATLAS_OPTIONS_CATDD"] = "副本地图排序方式："
L["ATLAS_DDL_CONTINENT"] = "所属大陆"

-- Continent
L["ATLAS_DDL_CONTINENT_EASTERN"] = "东部王国副本"
L["ATLAS_DDL_CONTINENT_KALIMDOR"] = "卡利姆多副本"
L["ATLAS_DDL_CONTINENT_OUTLAND"] = "外域副本"
L["ATLAS_DDL_CONTINENT_NORTHREND"] = "诺森德副本"
L["ATLAS_DDL_CONTINENT_DEEPHOLM"] = "深岩之洲副本"
L["ATLAS_DDL_CONTINENT_PANDARIA"] = "潘达利亚副本"
L["ATLAS_DDL_CONTINENT_DRAENOR"] = "德拉诺副本"
L["ATLAS_DDL_CONTINENT_BROKENISLES"] = "破碎群岛副本"
L["ATLAS_DDL_CONTINENT_BROKENISLES1"] = "破碎群岛地下城"
L["ATLAS_DDL_CONTINENT_BROKENISLES2"] = "破碎群岛团队"
L["ATLAS_DDL_CONTINENT_KULTIRAS"] = "库尔提拉斯副本"
L["ATLAS_DDL_CONTINENT_ZANDALAR"] = "赞达拉副本"
L["ATLAS_DDL_CONTINENT_NAZJATAR"] = "纳沙塔尔副本"
--L["ATLAS_DDL_CONTINENT_DRAGONISLES"] = "Dragon Isles Instances"
--L["ATLAS_DDL_CONTINENT_KHAZALGAR"] = "Khaz Algar Instances"

-- Level
L["ATLAS_DDL_LEVEL"] = "等级"
-- BCC / prior to new level range
L["ATLAS_DDL_LEVEL_10TO20"] = "10-20 级副本"
L["ATLAS_DDL_LEVEL_20TO40"] = "20-40 级副本"
L["ATLAS_DDL_LEVEL_40TO60"] = "40-60 级副本"
L["ATLAS_DDL_LEVEL_60TO70"] = "60-70 级副本"
L["ATLAS_DDL_LEVEL_70TO80"] = "70-80 级副本"
L["ATLAS_DDL_LEVEL_80TO85"] = "80-85 级副本"
L["ATLAS_DDL_LEVEL_85TO90"] = "85-90 级以副本"
L["ATLAS_DDL_LEVEL_90TO100"] = "90-100 级以副本"
L["ATLAS_DDL_LEVEL_100PLUS"] = "100 级以上副本"
L["ATLAS_DDL_LEVEL_100TO110"] = "100-110 级副本"
L["ATLAS_DDL_LEVEL_110PLUS"] = "110 级以上副本"
L["ATLAS_DDL_LEVEL_110TO120"] = "110-120 级副本"
L["ATLAS_DDL_LEVEL_120PLUS"] = "120 级以上副本"
L["ATLAS_DDL_LEVEL_120TO130"] = "120-130 级副本"
L["ATLAS_DDL_LEVEL_130PLUS"] = "130 级以上副本"
-- Retail / new level range
L["ATLAS_DDL_LEVEL_UNDER30"] = "30 级以下副本"
L["ATLAS_DDL_LEVEL_UNDER45"] = "45 级以下副本"
L["ATLAS_DDL_LEVEL_10TO30"] = "副本等级 10-30"
L["ATLAS_DDL_LEVEL_30TO35"] = "副本等级 30-35"
L["ATLAS_DDL_LEVEL_35TO40"] = "副本等级 35-40"
L["ATLAS_DDL_LEVEL_40TO45"] = "副本等级 40-45"
L["ATLAS_DDL_LEVEL_45TO50"] = "副本等级 45-50"
L["ATLAS_DDL_LEVEL_45TO60"] = "45-60 级副本"
L["ATLAS_DDL_LEVEL_50TO60"] = "副本等级 50-60"
L["ATLAS_DDL_LEVEL_60PLUS"] = "60 级以上副本"
L["ATLAS_DDL_PARTYSIZE"] = "副本规模"
L["ATLAS_DDL_PARTYSIZE_5"] = "5人副本"
L["ATLAS_DDL_PARTYSIZE_10"] = "10人副本"
L["ATLAS_DDL_PARTYSIZE_20TO40"] = "20-40 人副本 1/2"

-- Expansion
L["ATLAS_DDL_EXPANSION"] = "资料片"	-- Sort Instance Maps by: Expansion
L["ATLAS_DDL_EXPANSION_OLD"] = "《经典旧世》副本"
L["ATLAS_DDL_EXPANSION_BC"] = "《燃烧的远征》副本"
L["ATLAS_DDL_EXPANSION_WOTLK"] = "《巫妖王之怒》副本"
L["ATLAS_DDL_EXPANSION_CATA"] = "《大地的裂变》副本"
L["ATLAS_DDL_EXPANSION_MOP"] = "《熊猫人之谜》副本"
L["ATLAS_DDL_EXPANSION_WOD"] = "《德拉诺之王》副本"
L["ATLAS_DDL_EXPANSION_LEGION"] = "《军团再临》副本"
L["ATLAS_DDL_EXPANSION_LEGION1"] = "军团再临地下城"
L["ATLAS_DDL_EXPANSION_LEGION2"] = "军团再临团队"
L["ATLAS_DDL_EXPANSION_BFA"] = "《争霸艾泽拉斯》副本"
L["ATLAS_DDL_EXPANSION_SHADOWLANDS"] = "《暗影国度》副本"
--L["ATLAS_DDL_EXPANSION_DRAGONFLIGHT"] = "Dragonflight Instances"
--L["ATLAS_DDL_EXPANSION_THEWARWITHIN"] = "The War Within Instances"
--L["ATLAS_DDL_EXPANSION_MIDNIGHT"] = "Midnight Instances"

L["ATLAS_DDL_TYPE"] = "类型"
L["ATLAS_DDL_TYPE_INSTANCE"] = "副本"
L["ATLAS_DDL_TYPE_ENTRANCE"] = "入口"

L["ATLAS_INSTANCE_BUTTON"] = "副本"
L["ATLAS_ENTRANCE_BUTTON"] = "入口"
L["ATLAS_SEARCH_UNAVAIL"] = "搜索不可用"

L["ATLAS_DEP_MSG1"] = "检测到过期的 Atlas 扩展插件。"
L["ATLAS_DEP_MSG2"] = "这些插件已经被禁用。"
L["ATLAS_DEP_MSG3"] = "请从插件目录（AddOns）中将其删除并安装最新的。\n\n过期扩展/模块/插件列表："
L["ATLAS_DEP_MSG4"] = "每当安一个装最新的，\n别忘了在插件列表里启用它。"
L["ATLAS_DEP_OK"] = "确定"

L["ATLAS_INFO"] = "Atlas 信息"

L["ATLAS_INFO_12200"] = "重要提示：\n\n由于增加插件文件大小的关注，我们\n移出部分地下城地图和内置插件到单\n独模块。\n\n用户可以从各大知名的游戏站点下载\n我们的插件可能只包含了 Atlas 核心\n功能以及大灾变地图。　　　　　　\n\n用户如果想下载全部旧地下城地图和\n全部我们制作的 Atlas 其他模块需要\n单独下载。\n\n阅读更多信息在下面的论坛主题：\nhttps://atlasmods.github.io/zh-cn/map-packs/"
L["ATLAS_INFO_12201"] = "我们最近新增了一个新的 Atlas 插件 - |cff6666ffAtlas 情景战役|cffffffff，用以提供 WoW 5.0 \n起新增的情景战役的地图。\n\n请详见我们的网站以取得更详细的信息，并请记得分别下载并安装此插件。\n|cff6666ffhttps://atlasmods.github.io/|cffffffff"

L["ATLAS_MISSING_MODULE"] = "Atlas 已侦测到遗失的模块/插件："
L["ATLAS_OPEN_ADDON_LIST"] = "打开插件列表"

L["ATLAS_OPEN_ACHIEVEMENT"] = "点击打开成就详情。"
L["ATLAS_OPEN_ADVENTURE"] = "点击打开冒险指南窗口。"
L["ATLAS_CLICK_TO_OPEN"] = "点击打开 Atlas 地图窗口。"
L["ATLAS_OPEN_WOWMAP_WINDOW"] = "点击打开冒险指南地图窗口。"
L["ATLAS_OPEN_ATLASLOOT_WINDOW"] = "点击打开 AtlasLoot 窗口。"
L["ATLAS_ROPEN_ATLASLOOT_WINDOW"] = "右键点击打开 AtlasLoot 窗口。"
L["ATLAS_CLOSE_ATLASLOOT_WINDOW"] = "右键点击关闭 AtlasLoot 窗口。"
L["ATLAS_COLLAPSE_BUTTON"] = "点击收起 Atlas 图例面板。"
L["ATLAS_EXPAND_BUTTON"] = "点击展开 Atlas 图例面板。"
L["ATLAS_TOGGLE_LOOT"] = "右键点击显示或隐藏掉落面板。"
L["ATLAS_REOPEN_LOOT_AGAIN"] = "请重新打开掉落窗口以重新加载。"

L["Scale and Transparency"] = "缩放与透明度"

L["Click to open the corresponding World Map"] = "点击打开对应的世界地图"
L["Cannot open the AddOns window during combat."] = "战斗中无法打开插件列表窗口。"
L["AddonList frame is not available."] = "插件列表窗口当前不可用。"

L["About"] = "关于"
L["Authors"] = "作者群"
L["Options"] = "选项"
L["Addon Info"] = "插件信息"
L["CREDITS"] = "鸣谢"
L["CREDIT_DESC"] = "特别感谢以下贡献者，包括我们以前的作者、翻译人员、艺术家以及所有其他支持者。"
L["EXT_RES"] = "外部资源"
L["GITHUB"] = "GitHub"
L["GITHUB_DESC"] = "Atlas 的源代码"
L["ISSUE_TRACKER"] = "问题追踪器"
L["ISSUE_TRACKER_DESC"] = "请在此报告错误、改进建议或问题："
L["WEBSITE"] = "网站"
L["WEBSITE_DESC"] = "如需安装帮助、指南和故障排查，请访问 Atlas 网站"

--************************************************
-- Zone Names, Acronyms, and Common Strings
--************************************************

--Common strings
L["East"] = "东"
L["North"] = "北"
L["South"] = "南"
L["West"] = "西"
L["%s Instances"] = "%s副本"
L["%s Dungeons"] = "%s地下城"
L["%s Raids"] = "%s团队"
L[" 1/2"] = "1/2"
L[" 2/2"] = "2/2"
L["Item: "] = "物品："

--World Events, Festival
L["Brewfest"] = "美酒节"
L["Hallow's End"] = "万圣节"
L["Love is in the Air"] = "情人节"
L["Lunar Festival"] = "春节庆典"
L["Midsummer Festival"] = "仲夏火焰节"

--Instance Difficulties
L["Heroic_Symbol"] = "（英雄）"
L["Mythic_Symbol"] = "（史诗）"
--Misc strings
--Symbols
L["Colon"] = "：" -- The colon symbol to be used in string, ex: "Zone: Firelands
L["Semicolon"] = "；"
L["L-Parenthesis"] = "（"
L["R-Parenthesis"] = "）"
L["Comma"] = "，"
L["Period"] = "。"
L["Hyphen"] = " - "
L["Slash"] = " / "
L["L-SBracket"] = "["
L["R-SBracket"] = "]"
L["L-DQuote"] = "“"
L["R-DQuote"] = "”"
L["Adult"] = "成年"
L["AKA"] = "亦作"
L["Arcane Container"] = "奥术容器"
L["Arms Warrior"] = "武器战士"
L["Attunement Required"] = "需要完成入口任务"
L["Back"] = "后门"
L["Basement"] = "底层"
L["Blacksmithing Plans"] = "锻造设计图"
L["Child"] = "幼年"
L["Connection"] = "通道"
L["Elevator"] = "升降梯"
L["End"] = "尾部"
L["Engineer"] = "工程师"
L["Entrance"] = "入口"
L["Event"] = "事件"
L["Exalted"] = "崇拜"
L["Exit"] = "出口"
L["Fourth Stop"] = "第四次止步"
L["Front"] = "前门"
L["Ghost"] = "幽灵"
L["Graveyard"] = "墓地"
L["Heroic"] = "英雄模式"
L["Mythic"] = "（史诗）"
L["Holy Paladin"] = "神圣圣骑士"
L["Holy Priest"] = "神圣牧师"
L["Imp"] = "小鬼"
L["Key"] = "钥匙"
L["Lower"] = "下层"
L["Meeting Stone"] = "集合石"
L["Middle"] = "中间"
L["Moonwell"] = "月亮井"
L["Optional"] = "可跳过"
L["Orange"] = "橙色"
L["Outside"] = "室外"
L["Portal"] = "传送"
L["Portal to %s"] = "传送到%s"
L["Protection Warrior"] = "防护战士"
L["Purple"] = "紫色"
L["Random"] = "随机"
L["Rare"] = "稀有"
L["Repair"] = "修理"
L["Retribution Paladin"] = "惩戒圣骑士"
L["Rewards"] = "奖励"
L["Stairs"] = "楼梯"
L["Stairs to %s"] = "楼梯到%s"
L["Second Stop"] = "第二次止步"
L["Shadow Priest"] = "暗影牧师"
L["Spawn Point"] = "刷新点"
L["Start"] = "起始"
L["Summon"] = "召唤"
L["Teleporter"] = "传送"
L["Teleporter destination"] = "传送目的地"
L["Third Stop"] = "第三次止步"
L["Top"] = "顶层"
L["Tunnel"] = "通道"
L["Underwater"] = "水下"
L["Upper"] = "上层"
L["Upper floor"] = "上层"
L["Varies"] = "多个位置"
L["Wanders"] = "游荡"
L["Wave 5"] = "第5波"
L["Wave 6"] = "第6波"
L["Wave 10"] = "第10波"
L["Wave 12"] = "第12波"
L["Wave 18"] = "第18波"
L["MapsNotFound"] = "当前选定的地下城没有 \n与之相对应的地图图像。 \n\n请确认已经安装 \n相应的 Atlas 地图模块。"
L["PossibleMissingModule"] = "它们可能来自以下模块："
L["Transport"] = "传送点"
L["Profile Options"] = "配置文件选项"
--Map sections
L["MapA"] = " [1]" -- For example: Shado-Pan Monastery [A]
L["MapB"] = " [2]" -- 一, 二, 三...won't work as somehow it will be sorted as 一, 三, 二, 四. so need to change to digits
L["MapC"] = " [3]"
L["MapD"] = " [4]"
L["MapE"] = " [5]"
L["MapF"] = " [6]"
L["MapG"] = " [7]"
L["MapH"] = " [8]"
L["MapI"] = " [9]"
L["MapJ"] = " [10]"

--************************************************
-- Instance Entrance Maps
--************************************************
--Blackrock Mountain (Entrance)
L["Bodley"] = "伯德雷"
L["Lothos Riftwaker"] = "洛索斯·天痕"
L["Orb of Command"] = "命令宝珠"
L["Scarshield Quartermaster <Scarshield Legion>"] = "裂盾军需官 <裂盾军团>"
L["The Behemoth"] = "贝哈默斯"

--Caverns of Time (Entrance)
L["Steward of Time <Keepers of Time>"] = "时间管理者 <时光守护者>"
L["Alexston Chrome <Tavern of Time>"] = "阿历克斯顿·克罗姆 <时间旅店>"
L["Yarley <Armorer>"] = "亚尔雷 <护甲商>"
L["Bortega <Reagents & Poison Supplies>"] = "波特加 <材料与毒药商>"
L["Alurmi <Keepers of Time Quartermaster>"] = "艾鲁尔米 <时光守护者军需官>"
L["Galgrom <Provisioner>"] = "加尔戈罗姆 <供给商人>"
L["Zaladormu"] = "扎拉多姆"
L["Soridormi <The Scale of Sands>"] = "索莉多米 <流沙之鳞>"
L["Arazmodu <The Scale of Sands>"] = "阿拉兹姆多 <流沙之鳞>"
L["Andormu <Keepers of Time>"] = "安多姆 <时光守护者>"
L["Nozari <Keepers of Time>"] = "诺萨莉 <时光守护者>"
L["Anachronos <Keepers of Time>"] = "阿纳克洛斯 <时光守护者>"

-- What's New notification (Modules/WhatsNew.lua, Data/WhatsNew.lua)
L["WHATSNEW_TITLE"] = "Atlas 新功能"
L["WHATSNEW_STATUS"] = "Atlas 版本：%s"
L["WHATSNEW_DONT_SHOW_AGAIN"] = "不再提醒"
L["WHATSNEW_REMIND_LATER"] = "下次再提醒"
L["WHATSNEW_REOPEN_HINT"] = "之后可以在插件设置的 Atlas 页面重新打开此窗口。"
L["WHATSNEW_NOTHING"] = "当前没有适用于你游戏版本的更新说明。"
L["WHATSNEW_OPTIONS_ENABLE"] = "Atlas 更新后显示新功能说明"
L["WHATSNEW_OPTIONS_ENABLE_TIP"] = "使用新版 Atlas 登录时，显示一次新功能说明。"
L["WHATSNEW_OPTIONS_SHOW_TIP"] = "显示适用于你当前游戏版本的更新说明。"
-- Notice "2026-12-map-modules" (Atlas v1.55.01), see Data/WhatsNew.lua
L["WHATSNEW_2026_12_TITLE"] = "2026 年 12 月更新"
L["WHATSNEW_2026_12_RELEASE_NOTES"] = "Atlas 更新后会显示新功能说明窗口。选择“不再提醒”后，将不再显示本版本的说明；选择“下次再提醒”，下次登录时会再次显示。"
L["WHATSNEW_2026_12_NEW_MAP_MODULES"] = "我们已经发布了《暗影国度》、《巨龙时代》、《地心之战》以及《至暗之夜》扩展的地图模块。\n请在 CurseForge 搜索以下插件名称并安装，以获取新地图：\n* Atlas Shadowlands\n* Atlas Dragonflight\n* Atlas The War Within\n* Atlas Midnight"
end

