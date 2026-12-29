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

local AceLocale = LibStub:GetLibrary("AceLocale-3.0")
local L = AceLocale:NewLocale("Atlas", "ruRU", false)

-- Atlas Russian Localization
-- Compiled by Eugene Filatov, bigoblin, StingerSoft

if ( GetLocale() == "ruRU" ) then
-- Define the leading strings to be ignored while sorting
-- Ex: The Stockade
AtlasSortIgnore = {"(.+)"}

-- Syntax: ["real_zone_name"] = "localized map zone name"
AtlasZoneSubstitutions = {
	["Ahn'Qiraj"] = "Ан'Кираж",
	["The Temple of Atal'Hakkar"] = "Храм Атал'Хаккара",
--	["Throne of Tides"] = "Бездонная пучина: Трон Приливов",
}
end


if L then
--************************************************
-- UI terms and common strings
--************************************************
L["ATLAS_TITLE"] = "Atlas"

L["BINDING_HEADER_ATLAS_TITLE"] = "Сопоставления кнопок"
L["BINDING_NAME_ATLAS_TOGGLE"] = "Atlas"
L["BINDING_NAME_ATLAS_OPTIONS"] = "Настройки Atlas"
L["BINDING_NAME_ATLAS_AUTOSEL"] = "Авто-выбор подземелья"

L["ATLAS_SLASH"] = "/atlas"
L["ATLAS_SLASH_OPTIONS"] = "options"

L["ATLAS_STRING_LOCATION"] = "Расположение"
L["ATLAS_STRING_LEVELRANGE"] = "Уровень"
L["ATLAS_STRING_RECLEVELRANGE"] = "Реком. уровень"
L["ATLAS_STRING_PLAYERLIMIT"] = "Лимит игроков"
L["ATLAS_STRING_SELECT_CAT"] = "Выбор категории"
L["ATLAS_STRING_SELECT_MAP"] = "Выбор карты"
L["ATLAS_STRING_SEARCH"] = "Поиск"
L["ATLAS_STRING_CLEAR"] = "Сбросить"
L["ATLAS_STRING_MINLEVEL"] = "Минимальный уровень"
L["ATLAS_STRING_MINGEARLEVEL"] = "Минимальный уровень вещей"

L["ATLAS_OPTIONS_BUTTON"] = "Настройки"
L["ATLAS_OPTIONS_SHOWBUT"] = "Показывать кнопку возле миникарты"
L["ATLAS_OPTIONS_SHOWBUT_TIP"] = "Показывает кнопку Atlas возле миникарты."
L["ATLAS_OPTIONS_SHOWWMBUT"] = "Показать кнопку в окне карты мира."
L["ATLAS_OPTIONS_AUTOSEL"] = "Автоматически выбирать подземелья"
L["ATLAS_OPTIONS_AUTOSEL_TIP"] = "Atlas определит ваше местоположение, чтобы выбрать подходящую карту подземелья."
L["ATLAS_OPTIONS_BUTPOS"] = "Расположение кнопки"
L["ATLAS_OPTIONS_LOCK"] = "Закрепить окно Atlas"
L["ATLAS_OPTIONS_LOCK_TIP"] = "Закрепляет / освобождает окно Atlas."
L["ATLAS_OPTIONS_TRANS"] = "Прозрачность"
L["ATLAS_OPTIONS_RCLICK"] = "[ПКМ] для показа карты мира"
L["ATLAS_OPTIONS_RCLICK_TIP"] = "Включает показ карты мира при нажатии правой кнопки мыши в окне Atlas."
L["ATLAS_OPTIONS_RESETPOS"] = "Сбросить положение"
L["ATLAS_OPTIONS_ACRONYMS"] = "Сокращать названия"
L["ATLAS_OPTIONS_ACRONYMS_TIP"] = "Показывает сокращённые названия подземелий в сведениях о карте."
L["ATLAS_OPTIONS_FRAME"] = "Окно Atlas"
L["ATLAS_OPTIONS_FRAME_SMALL"] = "Малое окно Atlas"
L["ATLAS_OPTIONS_FRAME_LARGE"] = "Большое окно Atlas"
L["ATLAS_OPTIONS_SCALE"] = "Размер"
L["ATLAS_OPTIONS_BOSS_DESC"] = "Показать описание босса (если доступно)"
L["ATLAS_OPTIONS_BOSS_POTRAIT"] = "Показывать портрет босса, когда возможно"
L["ATLAS_OPTIONS_BOSS_DESC_TIP"] = "При наведении курсора на номер босса, будет показано описание босса, если эта информация доступна."
L["ATLAS_OPTIONS_BOSS_DESC_SCALE"] = "Размер подсказки описания босса на карте"
L["ATLAS_OPTIONS_BUTRAD"] = "Радиус расположения кнопки"
L["ATLAS_OPTIONS_CLAMPED"] = "Не заходить за пределы экрана"
L["ATLAS_OPTIONS_CLAMPED_TIP"] = "Помещает окно Atlas в пределах, отключение позволит перемещать окно за пределы игрового экрана."
L["ATLAS_OPTIONS_CTRL"] = "Удерживать клавишу Ctrl для подсказок"
L["ATLAS_OPTIONS_CTRL_TIP"] = "Включает/отключает показ подсказки при удерживании клавиши Ctrl и наведении курсора на информационной карте. Полезно, когда текст слишком длинный для показа в окне."
L["ATLAS_OPTIONS_DONTSHOWAGAIN"] = "Не показывать одну и ту же информацию повторно."
L["ATLAS_OPTIONS_CHECKMODULE"] = "Напоминать об отсутствующих модулях / плагинах."
L["ATLAS_OPTIONS_CHECKMODULE_TIP"] = "Выполнение проверки после загрузки WoW, на наличие отсутствующих модулей / плагинов Atlas."
L["ATLAS_OPTIONS_COLORINGDROPDOWN"] = "Показать подземелья в выпадающим цветах"
L["ATLAS_OPTIONS_COLORINGDROPDOWN_TIP"] = "Основываясь на подземелий, рекомендуемого минимального уровня, и уровня игрока, чтобы показать подземелье с цветами сложности."
L["ATLAS_OPTIONS_HEADER_DISPLAY"] = "Параметры отображения"
L["ATLAS_OPTIONS_HEADER_ADDONCONFIG"] = "Конфигурации аддона"
L["ATLAS_OPTIONS_MAXMENUITEMS"] = "Максимальное число пунктов меню"
L["ATLAS_OPTIONS_MAXMENUITEMS_TIP"] = "Настройте максимальное количество выпадающих меню, которые будут отображаться перед разбиением на другую категорию меню."
L["ATLAS_NO_MODULE_OR_PLUGIN"] = "|cffff66ffОшибка:|r\nAtlas не может обнаружить какой-либо модуль карты\nили плагин установлен и включен.\nОтметим, что сам Atlas представляет собой браузер карты \nвам придется устанавливать как минимум один \nкартографический модуль или плагин, чтобы просматривать карты."
L["ATLAS_NO_MODULE_OR_PLUGIN_NEW"] = "|cffffd200Для Atlas нужен набор карт|r\n\nAtlas — это средство просмотра карт, которое само по себе не содержит карт. Включённые наборы карт или плагины не обнаружены.\n\nДля просмотра карт Калимдора и Восточных королевств установите отдельное дополнение:\n|cff66ccffAtlas Kalimdor & Eastern Kingdoms|r\n\nНазвания наборов карт указывают на содержащиеся в них карты, а не на поддерживаемый клиент WoW. Выберите файл для своей версии WoW.\n\nЕсли набор карт уже установлен, убедитесь, что и Atlas, и набор карт включены в списке модификаций вашего персонажа."
--L["ATLAS_MAP_PACK_GUIDE"] = "Map Pack Guide"
L["ATLAS_MAP_PACK_GUIDE_TEXT"] = "|cffffd2001. Выберите набор карт|r\n\nAtlas — это средство просмотра карт, которое само по себе не содержит карт. Для просмотра карт установите хотя бы один набор карт или совместимый плагин.\n\nПерейдите на страницу «Atlas Map Packs and Plugins» по указанному ниже адресу. На ней вы найдёте ссылки для скачивания доступных пакетов, инструкции по установке и советы по устранению неполадок.\n\nДля просмотра карт Калимдора и Восточных королевств выберите:\n|cff66ccffAtlas Kalimdor & Eastern Kingdoms|r\nРанее этот набор карт назывался Atlas Classic WoW.\n\n|cffffd2002. Выберите файл для своей версии WoW|r\n\nНазвания наборов карт указывают на содержащиеся в них карты, а не на поддерживаемый клиент WoW. Просмотрите доступные файлы каждого проекта и выберите файл, совместимый с вашим клиентом и версией игры.\n\nУстанавливайте только те пакеты, которые содержат нужные вам карты.\n\n|cffffd2003. Включите Atlas и набор карт|r\n\nЕсли WoW запущен во время установки, перезапустите игру после её завершения. Убедитесь, что и Atlas, и набор карт включены в списке модификаций вашего персонажа.\n\n|cffffd200Карты всё ещё не отображаются?|r\n\nОзнакомьтесь с разделом устранения неполадок на странице «Atlas Map Packs and Plugins». При сообщении о проблеме укажите версию WoW, версию Atlas, названия и версии установленных наборов карт, а также любые сообщения об ошибках Lua."
L["ATLAS_MAP_PACK_GUIDE_URL_LABEL"] = "Ссылки на наборы карт и инструкция по установке:"
L["ATLAS_MAP_PACK_GUIDE_COPY_HINT"] = "Щёлкните по адресу, чтобы выделить его, затем скопируйте и вставьте в браузер."
L["ATLAS_BUTTON_CLOSE"] = "Закрыть"
L["ATLAS_LDB_HINT"] = "[ЛКМ] - открывает Atlas.\n[ПКМ] - открывает настройки Atlas."
L["ATLAS_MINIMAPLDB_HINT"] = "[ЛКМ] - открывает Atlas.\n[ПКМ] + открывает настройки Atlas.\n[ЛКМ] + [перемещение] - изменяет положение кнопки."

L["ATLAS_OPTIONS_CATDD"] = "Сортировать подземелья по:"
L["ATLAS_DDL_CONTINENT"] = "Континенту"	-- Sort Instance Maps by: Continent

-- Continent
L["ATLAS_DDL_CONTINENT_EASTERN"] = "Подземелья Восточных королевств"
L["ATLAS_DDL_CONTINENT_KALIMDOR"] = "Подземелья Калимдора"
L["ATLAS_DDL_CONTINENT_OUTLAND"] = "Подземелья Запределья"
L["ATLAS_DDL_CONTINENT_NORTHREND"] = "Подземелья Нордскола"
L["ATLAS_DDL_CONTINENT_DEEPHOLM"] = "Подземелья Подземья"
L["ATLAS_DDL_CONTINENT_PANDARIA"] = "Подземелья Пандарии"
L["ATLAS_DDL_CONTINENT_DRAENOR"] = "Подземелья Дренора"
L["ATLAS_DDL_CONTINENT_BROKENISLES"] = "Подземелья Расколотых островов"
L["ATLAS_DDL_CONTINENT_BROKENISLES1"] = "Подземелья Расколотых островов"
L["ATLAS_DDL_CONTINENT_BROKENISLES2"] = "Рейды Расколотых островов"
L["ATLAS_DDL_CONTINENT_KULTIRAS"] = "Кул-Тирас подземелья"
L["ATLAS_DDL_CONTINENT_ZANDALAR"] = "Зандалар подземелья"
L["ATLAS_DDL_CONTINENT_NAZJATAR"] = "Назжатар подземелья"
--L["ATLAS_DDL_CONTINENT_DRAGONISLES"] = "Dragon Isles Instances"
--L["ATLAS_DDL_CONTINENT_KHAZALGAR"] = "Khaz Algar Instances"

-- Level
L["ATLAS_DDL_LEVEL"] = "Уровню"		-- Sort Instance Maps by: Level
-- BCC / prior to new level range
L["ATLAS_DDL_LEVEL_10TO20"] = "Подземелья и рейды 10-20 уровня"
L["ATLAS_DDL_LEVEL_20TO40"] = "Подземелья и рейды 20-40 уровня"
L["ATLAS_DDL_LEVEL_40TO60"] = "Подземелья и рейды 40-60 уровня"
L["ATLAS_DDL_LEVEL_60TO70"] = "Подземелья уровня 60-70"
L["ATLAS_DDL_LEVEL_70TO80"] = "Подземелья уровня 70-80"
L["ATLAS_DDL_LEVEL_80TO85"] = "Подземелья уровня 80-85"
L["ATLAS_DDL_LEVEL_85TO90"] = "Подземелья уровня 85-90"
L["ATLAS_DDL_LEVEL_90TO100"] = "Подземелья уровня 90-100"
L["ATLAS_DDL_LEVEL_100PLUS"] = "Подземелья уровня 100+"
L["ATLAS_DDL_LEVEL_100TO110"] = "Подземелья уровня 100-110"
L["ATLAS_DDL_LEVEL_110PLUS"] = "Подземелья уровня 110+"
L["ATLAS_DDL_LEVEL_110TO120"] = "Уровень подземелья 110-120"
L["ATLAS_DDL_LEVEL_120PLUS"] = "Уровень подземелья 120+"
L["ATLAS_DDL_LEVEL_120TO130"] = "Уровень подземелья 120-130"
L["ATLAS_DDL_LEVEL_130PLUS"] = "Уровень подземелья 130+"
-- Retail / new level range
L["ATLAS_DDL_LEVEL_UNDER30"] = "Подземелья и рейды ниже 30 уровня"
L["ATLAS_DDL_LEVEL_UNDER45"] = "Подземелья уровня ниже 45"
L["ATLAS_DDL_LEVEL_10TO30"] = "Подземелья и рейды 10-30 уровня"
L["ATLAS_DDL_LEVEL_30TO35"] = "Подземелья и рейды 30-35 уровня"
L["ATLAS_DDL_LEVEL_35TO40"] = "Подземелья и рейды 35-40 уровня"
L["ATLAS_DDL_LEVEL_40TO45"] = "Подземелья и рейды 40-45 уровня"
L["ATLAS_DDL_LEVEL_45TO50"] = "Подземелья и рейды 45-50 уровня"
L["ATLAS_DDL_LEVEL_45TO60"] = "Подземелья уровня 45-60"
L["ATLAS_DDL_LEVEL_50TO60"] = "Подземелья и рейды 50-60 уровня"
L["ATLAS_DDL_LEVEL_60PLUS"] = "Подземелья и рейды уровня 60+"

L["ATLAS_DDL_PARTYSIZE"] = "Размер группы"	-- Sort Instance Maps by: Party Size
L["ATLAS_DDL_PARTYSIZE_5"] = "Подземелья на 5 игроков"
L["ATLAS_DDL_PARTYSIZE_10"] = "Подземелья на 10 игроков"
L["ATLAS_DDL_PARTYSIZE_20TO40"] = "Подземелья на 20-40 игроков"

-- Expansion
L["ATLAS_DDL_EXPANSION"] = "Дополнению"	-- Sort Instance Maps by: Expansion
L["ATLAS_DDL_EXPANSION_OLD"] = "Подземелья Старого Мира"
L["ATLAS_DDL_EXPANSION_BC"] = "Подземелья Burning Crusade"
L["ATLAS_DDL_EXPANSION_WOTLK"] = "Подземелья Wrath of the Lich King"
L["ATLAS_DDL_EXPANSION_CATA"] = "Подземелья Cataclysm"
L["ATLAS_DDL_EXPANSION_MOP"] = "Подземелья Mists of Pandaria"
L["ATLAS_DDL_EXPANSION_WOD"] = "Подземелья Warlords of Draenor"
L["ATLAS_DDL_EXPANSION_LEGION"] = "Подземелья Legion"
L["ATLAS_DDL_EXPANSION_LEGION1"] = "Подземелья Легиона"
L["ATLAS_DDL_EXPANSION_LEGION2"] = "Рейды Легиона"
L["ATLAS_DDL_EXPANSION_BFA"] = "Битва за Азерот подземелья"
L["ATLAS_DDL_EXPANSION_SHADOWLANDS"] = "Подземелья и рейды Shadowlands"
--L["ATLAS_DDL_EXPANSION_DRAGONFLIGHT"] = "Dragonflight Instances"
--L["ATLAS_DDL_EXPANSION_THEWARWITHIN"] = "The War Within Instances"
--L["ATLAS_DDL_EXPANSION_MIDNIGHT"] = "Midnight Instances"

L["ATLAS_DDL_TYPE"] = "Типу"			-- -- Sort Instance Maps by: Map Type
L["ATLAS_DDL_TYPE_INSTANCE"] = "Подземелья"
L["ATLAS_DDL_TYPE_ENTRANCE"] = "Входы"

L["ATLAS_INSTANCE_BUTTON"] = "Подземелье"
L["ATLAS_ENTRANCE_BUTTON"] = "Вход"
L["ATLAS_SEARCH_UNAVAIL"] = "Поиск недоступен"

L["ATLAS_DEP_MSG1"] = "Atlas обнаружил устаревшие плагин(ы)/модуль(и)/аддон(ы)."
L["ATLAS_DEP_MSG2"] = "Оно / они были отключены для этого персонажа."
L["ATLAS_DEP_MSG3"] = "Удалите это из вашей папки AddOns и установите последнюю версию.\n\nСписок устаревших плагин(ов)/модуль(ей)/аддон(ов):"
L["ATLAS_DEP_MSG4"] = "Если у вас есть последние из установленных,\nне забудьте включить их из списка списка аддонов."
L["ATLAS_DEP_OK"] = "ОК"

L["ATLAS_INFO"] = "Информация об Atlas"

L["ATLAS_INFO_12200"] = "Важное уведомление:\n\nИз-за увеличения размеров файлов модификации, мы разделили\n модификацию на отдельные модули подземелий.\n\nПользователи, которые загружают нашу модификацию с известных веб-сайтов,\n получают только основное ядро, которое включает в себя все\n функции ядра Atlas и карты подземелий Cataclysm.\n\nПользователи, которые хотят загрузить все старые карты подземелий и все\n модули Atlas, сделанные нами, могут их загрузить по отдельности.\n\nДля получения дополнительной информации прочтите следующий топик:\n|cff6666ffhttps://atlasmods.github.io/ru/map-packs/|cffffffff\n\nИли посетите наш сайт, чтобы узнать где загрузить:\n|cff6666ffhttps://atlasmods.github.io/|cffffffff"
L["ATLAS_INFO_12201"] = "Обратите внимание, что мы создали новый плагин - |cff6666ffAtlas Сценарии|cffffffff, который \nобеспечивает картами сценарии, добавленные в 5.0. \n\nДля более подробной информации посетите наш веб-сайт, и не забудьте загрузить / \nустановить его отдельно.\n|cff6666ffhttps://atlasmods.github.io/|cffffffff"

L["ATLAS_MISSING_MODULE"] = "Atlas обнаружил отсутствующие модули / плагины: \n\nВозможно, у вас установлены устаревшие модули / плагины, которые Atlas отключил. \nЕсли вы установили свежие версии, убедитесь, что они включены в списке модификаций. \n\nЕсли вы уверены, что не нуждаетесь в этих \"отсутствующих\" модулях / плагинах, и не хотите больше видеть это сообщение, то отключите уведомление в панели настроек. \n\nСписок отсутствующих модулей / плагинов: "
L["ATLAS_OPEN_ADDON_LIST"] = "Открыть список аддона"

L["ATLAS_OPEN_ACHIEVEMENT"] = "Щелкните, чтобы открыть подробную информацию о достижениях."
L["ATLAS_OPEN_ADVENTURE"] = "[ЛКМ] - открывает журнал подземелий."
L["ATLAS_CLICK_TO_OPEN"] = "[ЛКМ] - открывает карту Atlas."
L["ATLAS_OPEN_WOWMAP_WINDOW"] = "[ЛКМ] - открывает карту из журнала подземелий."
L["ATLAS_OPEN_ATLASLOOT_WINDOW"] = "Щелкните, чтобы открыть окно AtlasLoot."
L["ATLAS_ROPEN_ATLASLOOT_WINDOW"] = "Щелкните правой кнопкой мыши, чтобы открыть окно AtlasLoot."
L["ATLAS_CLOSE_ATLASLOOT_WINDOW"] = "Щелкните правой кнопкой мыши, чтобы закрыть окно AtlasLoot."
L["ATLAS_COLLAPSE_BUTTON"] = "Кликните, чтобы закрыть окно подсказок"
L["ATLAS_EXPAND_BUTTON"] = "Кликните, чтобы открыть окно подсказок"
L["ATLAS_TOGGLE_LOOT"] = "Щелкните правой кнопкой мыши для переключения на панель добычи."
L["ATLAS_REOPEN_LOOT_AGAIN"] = "Пожалуйста, откройте заново окно добычи для перезагрузки."

L["Scale and Transparency"] = "Масштаб и прозрачность"

L["Click to open the corresponding World Map"] = "Нажмите, чтобы открыть соответствующую карту мира"
--L["Cannot open the AddOns window during combat."] = "Cannot open the AddOns window during combat."
--L["AddonList frame is not available."] = "AddonList frame is not available."

L["About"] = "Об аддоне"
L["Authors"] = "Авторы"
L["Options"] = "Настройки"
L["Addon Info"] = "Информация об аддоне"
L["CREDITS"] = "Благодарности"
L["CREDIT_DESC"] = "Особая благодарность следующим участникам, включая наших бывших авторов, переводчиков, художников и всех остальных, кто нас поддерживал."
L["EXT_RES"] = "Внешние ресурсы"
L["GITHUB"] = "GitHub"
L["GITHUB_DESC"] = "Исходный код Atlas"
L["ISSUE_TRACKER"] = "Трекер ошибок"
L["ISSUE_TRACKER_DESC"] = "Сообщайте об ошибках, предлагайте улучшения или задавайте вопросы здесь:"
L["WEBSITE"] = "Веб-сайт"
L["WEBSITE_DESC"] = "Для справки по установке, руководств и устранения неполадок посетите веб-сайт Atlas"

--************************************************
-- Zone Names, Acronyms, and Common Strings
--************************************************

--Common strings
L["East"] = "Восток"
L["North"] = "Север"
L["South"] = "Юг"
L["West"] = "Запад"
L["%s Instances"] = "%s подземелья" 	-- Legion Instances
L["%s Dungeons"] = "%s подземелья"	-- Legion Dungeons
L["%s Raids"] = "%s рейды"		-- Legion Raids
L[" 1/2"] = "1/2"
L[" 2/2"] = "2/2"
L["Item: "] = "Предмет: "

--World Events, Festival
L["Brewfest"] = "Праздника пива"
L["Hallow's End"] = "Тыква"
L["Love is in the Air"] = "Любовная лихорадка"
L["Lunar Festival"] = "Лунный фестиваль"
L["Midsummer Festival"] = "Огненный солнцеворот"

--Instance Difficulties
L["Heroic_Symbol"] = "(Героик)"
L["Mythic_Symbol"] = "(Мифик)"
--Misc strings
--Symbols
L["Colon"] = ": " -- The colon symbol to be used in string, ex: "Zone: Firelands
L["Semicolon"] = "; "
L["L-Parenthesis"] = " ("
L["R-Parenthesis"] = ") "
L["Comma"] = ", "
L["Period"] = ". "
L["Hyphen"] = " - "
L["Slash"] = " / "
L["L-SBracket"] = "["
L["R-SBracket"] = "]"
L["L-DQuote"] = "\""
L["R-DQuote"] = "\""
L["Adult"] = "Взрослый"
L["AKA"] = "ИК" -- As Known As
L["Arcane Container"] = "Волшебный контейнер"
L["Arms Warrior"] = "Воин-Оружия"
L["Attunement Required"] = "Необходима подготовка"
L["Back"] = "Назад"
L["Basement"] = "Подвал"
L["Blacksmithing Plans"] = "Чертежи кузнечного дела"
L["Child"] = "Ребенок"
L["Connection"] = "Связан"
L["Elevator"] = "Лифт"
L["End"] = "Конец"
L["Engineer"] = "Инженер"
L["Entrance"] = "Вход"
L["Event"] = "Событие"
L["Exalted"] = "Превознесение"
L["Exit"] = "Выход"
L["Fourth Stop"] = "Четвертая остановка"
L["Front"] = "Передний"
L["Ghost"] = "Призрак"
L["Graveyard"] = "Кладбище"
L["Heroic"] = "Героический"
L["Mythic"] = "Эпохальный"
L["Holy Paladin"] = "Паладин-Света"
L["Holy Priest"] = "Жрец-Света"
L["Imp"] = "Бес"
L["Key"] = "Ключ"
L["Lower"] = "Нижний"
L["Meeting Stone"] = "Камень встреч"
L["Middle"] = "Центр"
L["Moonwell"] = "Лунный колодец"
L["Optional"] = "Необяз."
L["Orange"] = "Оранжевый"
L["Outside"] = "Снаружи"
L["Portal"] = "Портал"
L["Portal to %s"] = "Портал на %s"
L["Protection Warrior"] = "Воин-Защиты"
L["Purple"] = "Пурпурный"
L["Random"] = "Случайный"
L["Rare"] = "Редкий"
L["Repair"] = "Починка"
L["Retribution Paladin"] = "Паладин-Возмездия"
L["Rewards"] = "Награды"
L["Stairs"] = "Лестница"
L["Stairs to %s"] = "Лестница на %s"
L["Second Stop"] = "Вторая остановка"
L["Shadow Priest"] = "Жрец-Темной магии"
L["Spawn Point"] = "Точка рождения"
L["Start"] = "Начало"
L["Summon"] = "Вызов"
L["Teleporter"] = "Телепорт"
L["Teleporter destination"] = "Назначение телепорта"
L["Third Stop"] = "Третья остановка"
L["Top"] = "Верхний"
L["Tunnel"] = "Туннель"
L["Underwater"] = "Подводный"
L["Upper"] = "Верхний"
L["Upper floor"] = "Верхний этаж"
L["Varies"] = "Изменяется"
L["Wanders"] = "Странник"
L["Wave 5"] = "5-ая волна"
L["Wave 6"] = "6-ая волна"
L["Wave 10"] = "10-ая волна"
L["Wave 12"] = "12-ая волна"
L["Wave 18"] = "18-ая волна"
L["MapsNotFound"] = "Текущее выбранное подземелье не имеет \nсвязанные с соответствующее изображения карты. \n\nПожалуйста, убедитесь, что у вас установлены\nсоответствующие модуль(и) карт Atlas."
L["PossibleMissingModule"] = "Вполне вероятно, что эта карта из этого модуля: "
L["Transport"] = "Транспорт"
L["Profile Options"] = "Настройки профиля"

--Map sections
L["MapA"] = " [A]" -- For example: Shado-Pan Monastery [A]
L["MapB"] = " [B]"
L["MapC"] = " [C]"
L["MapD"] = " [D]"
L["MapE"] = " [E]"
L["MapF"] = " [F]"
L["MapG"] = " [G]"
L["MapH"] = " [H]"
L["MapI"] = " [I]"
L["MapJ"] = " [J]"

--************************************************
-- Instance Entrance Maps
--************************************************
--Blackrock Mountain (Entrance)
L["Bodley"] = "Бодли"
L["Lothos Riftwaker"] = "Лотос Хранитель Портала"
L["Orb of Command"] = "Сфера Приказа"
L["Scarshield Quartermaster <Scarshield Legion>"] = "Интендант из легиона Изрубленного Щита"
L["The Behemoth"] = "Чудище"

--Caverns of Time (Entrance)
L["Steward of Time <Keepers of Time>"] = "Распорядитель времени <Хранители Времени>"
L["Alexston Chrome <Tavern of Time>"] = "Алекстон Хром <Таверна Времени>"
L["Yarley <Armorer>"] = "Ярли <Бронник>"
L["Bortega <Reagents & Poison Supplies>"] = "Бортега <Реагенты и яды>"
L["Alurmi <Keepers of Time Quartermaster>"] = "Алурми <Начальник снабжения Хранителей Времени>"
L["Galgrom <Provisioner>"] = "Гальгром <Поставщик>"
L["Zaladormu"] = "Заладорму"
L["Soridormi <The Scale of Sands>"] = "Соридорми <Песчаная Чешуя>"
L["Arazmodu <The Scale of Sands>"] = "Аразмоду <Песчаная Чешуя>"
L["Andormu <Keepers of Time>"] = "Андорму <Хранители Времени>"
L["Nozari <Keepers of Time>"] = "Нозари <Хранители Времени>"
L["Anachronos <Keepers of Time>"] = "Анахронос <Хранители Времени>"

-- What's New notification (Modules/WhatsNew.lua, Data/WhatsNew.lua)
L["WHATSNEW_TITLE"] = "Что нового в Atlas"
L["WHATSNEW_STATUS"] = "Версия Atlas: %s"
L["WHATSNEW_DONT_SHOW_AGAIN"] = "Больше не показывать"
L["WHATSNEW_REMIND_LATER"] = "Напомнить позже"
L["WHATSNEW_REOPEN_HINT"] = "Это окно можно снова открыть на странице Atlas в настройках аддонов."
L["WHATSNEW_NOTHING"] = "Для вашего игрового клиента нет примечаний к выпуску."
L["WHATSNEW_OPTIONS_ENABLE"] = "Показывать список изменений после обновлений Atlas"
L["WHATSNEW_OPTIONS_ENABLE_TIP"] = "Показывать новые функции один раз при входе с новой версией Atlas."
L["WHATSNEW_OPTIONS_SHOW_TIP"] = "Показывать примечания к выпуску для вашего игрового клиента."
-- Notice "2026-12-map-modules" (Atlas v1.55.01), see Data/WhatsNew.lua
L["WHATSNEW_2026_12_TITLE"] = "Обновление за декабрь 2026 года"
L["WHATSNEW_2026_12_RELEASE_NOTES"] = "Теперь после обновления Atlas показывает окно со списком изменений. Выберите \"Больше не показывать\", чтобы скрыть примечания для этой версии, или \"Напомнить позже\", чтобы снова увидеть их при следующем входе."
L["WHATSNEW_2026_12_NEW_MAP_MODULES"] = "Мы выпустили новые модули карт для дополнений Shadowlands, Dragonflight, The War Within и Midnight.\nНайдите в CurseForge следующие названия аддонов и установите их, чтобы получить доступ к новым картам:\n* Atlas Shadowlands\n* Atlas Dragonflight\n* Atlas The War Within\n* Atlas Midnight"
end

