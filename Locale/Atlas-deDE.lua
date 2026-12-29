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
local L = AceLocale:NewLocale("Atlas", "deDE", false)
-- Localize file must set above to false

-- Deutsche Lokalisierung (German, deDE)
-- Letztes Update: 29.10.2014

if ( GetLocale() == "deDE" ) then
-- Define the leading strings to be ignored while sorting
-- Ex: The Stockade
AtlasSortIgnore = {
	"der (.+)",
	"die (.+)",
	"das (.+)"
}

-- Syntax: ["real_zone_name"] = "localized map zone name"
AtlasZoneSubstitutions = {
	["Ahn'Qiraj"] = "Tempel von Ahn'Qiraj",
	["Der Tempel von Atal'Hakkar"] = "Versunkener Tempel",
--	["Throne of Tides"] = "The Abyssal Maw: Throne of the Tides",
}
end


if L then
--************************************************
-- UI terms and common strings
--************************************************
L["ATLAS_TITLE"] = "Atlas"

L["BINDING_HEADER_ATLAS_TITLE"] = "Atlas Tastaturbelegungen"
L["BINDING_NAME_ATLAS_TOGGLE"] = "Atlas an/aus"
L["BINDING_NAME_ATLAS_OPTIONS"] = "Optionen an/aus"
L["BINDING_NAME_ATLAS_AUTOSEL"] = "Automatische Auswahl"

L["ATLAS_SLASH"] = "/atlas"
L["ATLAS_SLASH_OPTIONS"] = "Optionen"

L["ATLAS_STRING_LOCATION"] = "Region"
L["ATLAS_STRING_LEVELRANGE"] = "Stufe"
L["ATLAS_STRING_RECLEVELRANGE"] = "Empf. Stufe"
L["ATLAS_STRING_PLAYERLIMIT"] = "Max. Spielerzahl"
L["ATLAS_STRING_SELECT_CAT"] = "Kategorie wählen"
L["ATLAS_STRING_SELECT_MAP"] = "Karte wählen"
L["ATLAS_STRING_SEARCH"] = "Suchen"
L["ATLAS_STRING_CLEAR"] = "Leeren"
L["ATLAS_STRING_MINLEVEL"] = "Minimale Stufe"
L["ATLAS_STRING_MINGEARLEVEL"] = "Minimale Ausrüstungsstufe"

L["ATLAS_OPTIONS_BUTTON"] = "Optionen"
L["ATLAS_OPTIONS_SHOWBUT"] = "Minimap-Schalter anzeigen"
L["ATLAS_OPTIONS_SHOWBUT_TIP"] = "Atlas Minimap-Schalter an der Minimap anzeigen."
L["ATLAS_OPTIONS_SHOWWMBUT"] = "Button auf dem Weltkartenfenster zeigen."
L["ATLAS_OPTIONS_AUTOSEL"] = "Automatische Karten-Auswahl"
L["ATLAS_OPTIONS_AUTOSEL_TIP"] = "Instanzkarte automatisch auswählen. Atlas wählt je nach aktueller Position die beste Instanzkarte aus."
L["ATLAS_OPTIONS_BUTPOS"] = "Schalterposition"
L["ATLAS_OPTIONS_LOCK"] = "Atlasfenster fixieren"
L["ATLAS_OPTIONS_LOCK_TIP"] = "Atlasfenster fixieren / freigeben."
L["ATLAS_OPTIONS_TRANS"] = "Transparenz"
L["ATLAS_OPTIONS_RCLICK"] = "Rechte Maustaste für Weltkarte drücken"
L["ATLAS_OPTIONS_RCLICK_TIP"] = "Aktiviert das Rechtsklicken im Atlasfenster, um die WoW Weltkarte anzuzeigen."
L["ATLAS_OPTIONS_RESETPOS"] = "Position zurücksetzen"
L["ATLAS_OPTIONS_ACRONYMS"] = "Abkürzungen anzeigen"
L["ATLAS_OPTIONS_ACRONYMS_TIP"] = "Zeigt die Instanz-Abkürzungen in den Kartendetails an."
L["ATLAS_OPTIONS_FRAME"] = "Atlas-Fenster"
L["ATLAS_OPTIONS_FRAME_SMALL"] = "Kleines Atlas-Fenster"
L["ATLAS_OPTIONS_FRAME_LARGE"] = "Großes Atlas-Fenster"
L["ATLAS_OPTIONS_SCALE"] = "Skalierung des Atlas Fensters"
L["ATLAS_OPTIONS_BOSS_DESC"] = "Bossbeschreibungen anzeigen, wenn verfügbar"
L["ATLAS_OPTIONS_BOSS_POTRAIT"] = "Bossportrait, falls verfügbar, anzeigen"
L["ATLAS_OPTIONS_BOSS_DESC_TIP"] = "Beim Überfahren der Bossnummer mit dem Mauszeiger wird, wenn verfügbar, eine Bossbeschreibung angezeigt."
L["ATLAS_OPTIONS_BOSS_DESC_SCALE"] = "Skalierung der Bossbeschreibungen auf der Karte"
L["ATLAS_OPTIONS_BUTRAD"] = "Schalterradius"
L["ATLAS_OPTIONS_CLAMPED"] = "Fenster im Bildschirm festhalten"
L["ATLAS_OPTIONS_CLAMPED_TIP"] = "Atlasfenster im Bildschirm festhalten. Deaktivieren, um das Atlasfenster über den Spielfensterrand hinaus bewegen zu können."
L["ATLAS_OPTIONS_CTRL"] = "Steuerung drücken, um Tooltips anzuzeigen"
L["ATLAS_OPTIONS_CTRL_TIP"] = "Aktivieren, um die Kartendetails beim Drücken der Strg-Taste und Überfahren eines Eintrages anzuzeigen. Nützlich, falls der dargestellte Text länger als das Fenster groß ist."
L["ATLAS_OPTIONS_DONTSHOWAGAIN"] = "Diese Information nicht erneut anzeigen."
L["ATLAS_OPTIONS_CHECKMODULE"] = "Über fehlende Module / Plugins benachrichtigen."
L["ATLAS_OPTIONS_CHECKMODULE_TIP"] = "Aktivieren Sie diese Option, um nach dem Starten von WoW zu prüfen, ob Module / Plugins fehlen."
L["ATLAS_OPTIONS_COLORINGDROPDOWN"] = "Instanzlisten in Stufenfarben anzeigen"
L["ATLAS_OPTIONS_COLORINGDROPDOWN_TIP"] = "Zeigt die Instanzlisten je nach minimaler Stufe und Spielerstufe mit unterschiedlichen Farben zur Indikation des Schwierigkeitsgrades an. "
L["ATLAS_OPTIONS_HEADER_DISPLAY"] = "Anzeigeoptionen"
L["ATLAS_OPTIONS_HEADER_ADDONCONFIG"] = "Addonkonfigurationen"
L["ATLAS_OPTIONS_MAXMENUITEMS"] = "Maximale Zahl Menüeinträge"
L["ATLAS_OPTIONS_MAXMENUITEMS_TIP"] = "Legt die maximale Zahl an Einträgen im Dropdown-Menü fest, bevor die Einträge in eine andere Menükategorie aufgeteilt werden."
L["ATLAS_NO_MODULE_OR_PLUGIN"] = "|cffff66ffError:|r\nAtlas kann kein Kartenmodul oder Plugin \nermitteln was installiert und aktiviert ist. \nBeachte, dass Atlas selbst ein Kartenbrowser ist. \nDu musst mindestens ein Kartenmodul oder ein \nPlugin installieren, um die Karten durchsuchen zu können."
L["ATLAS_NO_MODULE_OR_PLUGIN_NEW"] = "|cffffd200Atlas benötigt ein Kartenpaket|r\n\nAtlas ist ein Kartenbrowser und enthält selbst keine Karten. Es wurden keine aktivierten Kartenpakete oder Plugins erkannt.\n\nFür Karten von Kalimdor und den Östlichen Königreichen installiere dieses separate Addon:\n|cff66ccffAtlas Kalimdor & Eastern Kingdoms|r\n\nDie Namen der Kartenpakete beschreiben die enthaltenen Karten, nicht den unterstützten WoW-Client. Wähle beim Herunterladen die passende Datei für deine WoW-Version.\n\nWenn du bereits ein Kartenpaket installiert hast, stelle sicher, dass sowohl Atlas als auch das Kartenpaket in der Addon-Liste deines Charakters aktiviert sind."
--L["ATLAS_MAP_PACK_GUIDE"] = "Map Pack Guide"
L["ATLAS_MAP_PACK_GUIDE_TEXT"] = "|cffffd2001. Wähle ein Kartenpaket|r\n\nAtlas ist ein Kartenbrowser und enthält selbst keine Karten. Installiere mindestens ein Kartenpaket oder ein kompatibles Plugin, um Karten anzuzeigen.\n\nÖffne die Seite „Atlas Map Packs and Plugins“ über die unten angegebene Adresse. Dort findest du Downloadlinks zu den verfügbaren Paketen, Installationsanweisungen und Tipps zur Fehlerbehebung.\n\nFür Karten von Kalimdor und den Östlichen Königreichen wähle:\n|cff66ccffAtlas Kalimdor & Eastern Kingdoms|r\nDieses Kartenpaket hieß früher Atlas Classic WoW.\n\n|cffffd2002. Wähle den Download für deine WoW-Version|r\n\nDie Namen der Kartenpakete beschreiben die enthaltenen Karten, nicht den unterstützten WoW-Client. Prüfe die verfügbaren Dateien des jeweiligen Projekts und wähle einen Download, der mit deinem Client und deiner Spielversion kompatibel ist.\n\nDu musst nur die Pakete installieren, deren Karten du verwenden möchtest.\n\n|cffffd2003. Aktiviere Atlas und das Kartenpaket|r\n\nFalls WoW während der Installation läuft, starte das Spiel anschließend neu. Stelle in der Addon-Liste deines Charakters sicher, dass sowohl Atlas als auch das Kartenpaket aktiviert sind.\n\n|cffffd200Noch immer keine Karten?|r\n\nLies den Abschnitt zur Fehlerbehebung auf der Seite „Atlas Map Packs and Plugins“. Gib bei einer Problemmeldung deine WoW-Version, die Atlas-Version, die Namen und Versionen der installierten Kartenpakete sowie etwaige Lua-Fehlermeldungen an."
L["ATLAS_MAP_PACK_GUIDE_URL_LABEL"] = "Downloads und Installationsanleitung für Kartenpakete:"
L["ATLAS_MAP_PACK_GUIDE_COPY_HINT"] = "Klicke auf die Adresse, um sie zu markieren. Kopiere sie anschließend und füge sie in deinen Browser ein."
L["ATLAS_BUTTON_CLOSE"] = "Schließen"
L["ATLAS_LDB_HINT"] = "Linke Maustaste drücken, um Atlas zu öffnen.\nRechte Maustaste drücken, um die Atlas Optionen anzuzeigen."
L["ATLAS_MINIMAPLDB_HINT"] = "Linke Maustaste drücken, um Atlas zu öffnen.\nRechte Maustaste drücken, um die Atlas Optionen anzuzeigen.\nLinke Maustaste gedrückt halten, um diesen Schalter zu verschieben."

L["ATLAS_OPTIONS_CATDD"] = "Sortierung der Karten nach:"
L["ATLAS_DDL_CONTINENT"] = "Kontinent"	-- Sort Instance Maps by: Continent

-- Continent
L["ATLAS_DDL_CONTINENT_EASTERN"] = "Instanzen der Östlichen Königreiche"
L["ATLAS_DDL_CONTINENT_KALIMDOR"] = "Instanzen von Kalimdor"
L["ATLAS_DDL_CONTINENT_OUTLAND"] = "Instanzen der Scherbenwelt"
L["ATLAS_DDL_CONTINENT_NORTHREND"] = "Instanzen von Nordend"
L["ATLAS_DDL_CONTINENT_DEEPHOLM"] = "Instanzen in Tiefenheim"
L["ATLAS_DDL_CONTINENT_PANDARIA"] = "Instanzen in Pandaria"
L["ATLAS_DDL_CONTINENT_DRAENOR"] = "Instanzen in Draenor"
L["ATLAS_DDL_CONTINENT_BROKENISLES"] = "Instanzen der Verheerten Inseln"
L["ATLAS_DDL_CONTINENT_BROKENISLES1"] = "Dungeons der Verheerten Inseln"
L["ATLAS_DDL_CONTINENT_BROKENISLES2"] = "Schlachtzüge der Verheerten Inseln"
L["ATLAS_DDL_CONTINENT_KULTIRAS"] = "Instanzen in Kul Tiras"
L["ATLAS_DDL_CONTINENT_ZANDALAR"] = "Instanzen in Zandalar"
L["ATLAS_DDL_CONTINENT_NAZJATAR"] = "Instanzen in Nazjatar"
--L["ATLAS_DDL_CONTINENT_DRAGONISLES"] = "Dragon Isles Instances"
--L["ATLAS_DDL_CONTINENT_KHAZALGAR"] = "Khaz Algar Instances"

-- Level
L["ATLAS_DDL_LEVEL"] = "Stufe"
-- BCC / prior to new level range
L["ATLAS_DDL_LEVEL_10TO20"] = "Instanzen Stufe 10-20"
L["ATLAS_DDL_LEVEL_20TO40"] = "Instanzen Stufe 20-40"
L["ATLAS_DDL_LEVEL_40TO60"] = "Instanzen Stufe 40-60"
L["ATLAS_DDL_LEVEL_60TO70"] = "Instanzen Stufe 60-70"
L["ATLAS_DDL_LEVEL_70TO80"] = "Instanzen Stufe 70-80"
L["ATLAS_DDL_LEVEL_80TO85"] = "Instanzen Stufe 80-85"
L["ATLAS_DDL_LEVEL_85TO90"] = "Instanzen Stufe 85-90"
L["ATLAS_DDL_LEVEL_90TO100"] = "Instanzen Stufe 90-100"
L["ATLAS_DDL_LEVEL_100PLUS"] = "Instanzen Stufe 100+"
L["ATLAS_DDL_LEVEL_100TO110"] = "Instanzen Stufe 100-110"
L["ATLAS_DDL_LEVEL_110PLUS"] = "Instanzen Stufe 110+"
L["ATLAS_DDL_LEVEL_110TO120"] = "Instanzen Stufe 110-120"
L["ATLAS_DDL_LEVEL_120PLUS"] = "Instanzen Stufe 120+"
L["ATLAS_DDL_LEVEL_120TO130"] = "Instanzen Stufe 120-130"
L["ATLAS_DDL_LEVEL_130PLUS"] = "Instanzen Stufe 130+"
-- Retail / new level range
L["ATLAS_DDL_LEVEL_UNDER30"] = "Instanzen unter Stufe 30"
L["ATLAS_DDL_LEVEL_UNDER45"] = "Instanzen unter Stufe 45"
L["ATLAS_DDL_LEVEL_10TO30"] = "Instanzen Stufe 10-30"
L["ATLAS_DDL_LEVEL_30TO35"] = "Instanzen Stufe 30-35"
L["ATLAS_DDL_LEVEL_35TO40"] = "Instanzen Stufe 35-40"
L["ATLAS_DDL_LEVEL_40TO45"] = "Instanzen Stufe 40-45"
L["ATLAS_DDL_LEVEL_45TO50"] = "Instanzen Stufe 45-50"
L["ATLAS_DDL_LEVEL_45TO60"] = "Instanzen Stufe 45-60"
L["ATLAS_DDL_LEVEL_50TO60"] = "Instanzen Stufe 50-60"
L["ATLAS_DDL_LEVEL_60PLUS"] = "Instanzen Stufe 60+"

L["ATLAS_DDL_PARTYSIZE"] = "Gruppengröße"	-- Sort Instance Maps by: Party Size
L["ATLAS_DDL_PARTYSIZE_5"] = "Instanzen für 5 Spieler"
L["ATLAS_DDL_PARTYSIZE_10"] = "Instanzen für 10 Spieler"
L["ATLAS_DDL_PARTYSIZE_20TO40"] = "Instanzen für 20-40 Spieler"

-- Expansion
L["ATLAS_DDL_EXPANSION"] = "Erweiterung"	-- Sort Instance Maps by: Expansion
L["ATLAS_DDL_EXPANSION_OLD"] = "Instanzen der alten Welt"
L["ATLAS_DDL_EXPANSION_BC"] = "Burning Crusade Instanzen"
L["ATLAS_DDL_EXPANSION_WOTLK"] = "Wrath of the Lich King Instanzen"
L["ATLAS_DDL_EXPANSION_CATA"] = "Cataclysm Instanzen"
L["ATLAS_DDL_EXPANSION_MOP"] = "Mists of Pandaria Instanzen"
L["ATLAS_DDL_EXPANSION_WOD"] = "Warlords of Draenor Instanzen"
L["ATLAS_DDL_EXPANSION_LEGION"] = "Instanzen aus Legion"
L["ATLAS_DDL_EXPANSION_LEGION1"] = "Dungeons aus Legion"
L["ATLAS_DDL_EXPANSION_LEGION2"] = "Schlachtzüge aus Legion"
L["ATLAS_DDL_EXPANSION_BFA"] = "Instanzen aus Battle for Azeroth"
L["ATLAS_DDL_EXPANSION_SHADOWLANDS"] = "Instanzen aus Shadowlands"
--L["ATLAS_DDL_EXPANSION_DRAGONFLIGHT"] = "Dragonflight Instances"
--L["ATLAS_DDL_EXPANSION_THEWARWITHIN"] = "The War Within Instances"
--L["ATLAS_DDL_EXPANSION_MIDNIGHT"] = "Midnight Instances"

L["ATLAS_DDL_TYPE"] = "Typ" -- Sort Instance Maps by: Map Type
L["ATLAS_DDL_TYPE_INSTANCE"] = "Instanzen"
L["ATLAS_DDL_TYPE_ENTRANCE"] = "Eingänge"

L["ATLAS_INSTANCE_BUTTON"] = "Instanz"
L["ATLAS_ENTRANCE_BUTTON"] = "Eingang"
L["ATLAS_SEARCH_UNAVAIL"] = "Suche nicht verfügbar"

L["ATLAS_DEP_MSG1"] = "Atlas hat veraltete Module entdeckt."
L["ATLAS_DEP_MSG2"] = "Daher wurden diese Module deaktiviert."
L["ATLAS_DEP_MSG3"] = "Entfernen Sie diese(s) aus Ihrem Verzeichnis AddOns und installiere die neuste Version.\n\nListe veralteter Plugins/Module/Addons:"
L["ATLAS_DEP_MSG4"] = "Sobald Sie die neuesten installiert haben,\nvergessen Sie nicht, sie in der Addon-Liste zu aktivieren."
L["ATLAS_DEP_OK"] = "OK"

L["ATLAS_INFO"] = "Atlas Information"

L["ATLAS_INFO_12200"] = "Wichtiger Hinweis:\n\nDa die Addondatei stets größer wird, wurde ein Teil \nder Instanzkarten in getrennte Module verschoben.\n\nBeim Download des Addons von den bekannten Webseiten \nerhält man daher nun lediglich das Haupt-Addon mit den Kernfunktionen \nund den Instanzkarten von Cataclysm.\n\nWer alle alten Instanzkarten und alle Atlas Plugins benötigt, \nmuss diese seperat herunterladen.\n\nMehr Infos dazu gibt es im Forum:\nhttps://atlasmods.github.io/de/map-packs/"

L["ATLAS_MISSING_MODULE"] = "Atlas hat fehlende Module/Plugins erkannt.\n\nEs könnte sein, dass du veraltete Module/Plugins verwendest, die von Atlas deaktiviert wurden.\nWenn du jetzt alle aktualisiert hast, öffne deine Addonliste, um nachzusehen, ob alle aktiviert wurden.\n\nWenn du dir sicher bist, dass du diese \"fehlenden\" Module/Plugins nicht benötigst und du daher diese Meldung nicht sehen willst, kannst du die Meldung im Optionsmenü deaktivieren.\n\nListe fehlender Module/Plugins:"
L["ATLAS_OPEN_ADDON_LIST"] = "Addon-Liste öffnen"

L["ATLAS_OPEN_ACHIEVEMENT"] = "Klicken, um das Erfolgsfenster zu öffnen."
L["ATLAS_OPEN_ADVENTURE"] = "Klicken, um den Abenteuerführer zu öffnen."
L["ATLAS_CLICK_TO_OPEN"] = "Klicken, um das Atlas-Kartenfenster zu öffnen."
L["ATLAS_OPEN_WOWMAP_WINDOW"] = "Klicken, um die Karte des Abenteuerführers zu öffnen."
L["ATLAS_OPEN_ATLASLOOT_WINDOW"] = "Klicken, um das AtlasLoot-Fenster zu öffnen."
L["ATLAS_ROPEN_ATLASLOOT_WINDOW"] = "Rechtsklicken, um das AtlasLoot-Fenster zu öffnen."
L["ATLAS_CLOSE_ATLASLOOT_WINDOW"] = "Rechtsklicken, um das AtlasLoot-Fenster zu schließen."
L["ATLAS_COLLAPSE_BUTTON"] = "Klicken, um Atlas' Legende zu schließen."
L["ATLAS_EXPAND_BUTTON"] = "Klicken, um Atlas' Legende zu öffnen."
L["ATLAS_TOGGLE_LOOT"] = "Rechtsklick, um die Beute ein-/auszublenden."
L["ATLAS_REOPEN_LOOT_AGAIN"] = "Bitte öffne das Beutefenster zum Neuladen erneut."

--L["Scale and Transparency"] = "Scale and Transparency"

L["Click to open the corresponding World Map"] = "Klicken, um die entsprechende Weltkarte zu öffnen"
--L["Cannot open the AddOns window during combat."] = "Cannot open the AddOns window during combat."
--L["AddonList frame is not available."] = "AddonList frame is not available."

L["About"] = "Über"
L["Authors"] = "Autoren"
L["Options"] = "Optionen"
L["Addon Info"] = "Addon-Info"
L["CREDITS"] = "Mitwirkende"
L["CREDIT_DESC"] = "Besonderer Dank gilt den folgenden Mitwirkenden, einschließlich unserer früheren Autoren, Übersetzer, Künstler und aller weiteren Unterstützer."
L["EXT_RES"] = "Externe Ressourcen"
L["GITHUB"] = "GitHub"
L["GITHUB_DESC"] = "Atlas' Quellcode"
L["ISSUE_TRACKER"] = "Fehlerbericht"
L["ISSUE_TRACKER_DESC"] = "Bitte melde Fehler, Verbesserungsvorschläge oder Fragen hier:"
L["WEBSITE"] = "Website"
L["WEBSITE_DESC"] = "Besuche die Atlas-Website für Installationshilfe, Anleitungen und zur Fehlerbehebung"

--************************************************
-- Zone Names, Acronyms, and Common Strings
--************************************************

--Common strings
L["East"] = "Osten"
L["North"] = "Norden"
L["South"] = "Süden"
L["West"] = "Westen"
L["%s Instances"] = "%s-Instanzen"
L["%s Dungeons"] = "%s-Dungeons"
L["%s Raids"] = "%s-Schlachtzüge"
L[" 1/2"] = " 1/2"
L[" 2/2"] = " 2/2"
L["Item: "] = "Gegenstand: "

--World Events, Festival
L["Brewfest"] = "Braufest"
L["Hallow's End"] = "Schlotternächte"
L["Love is in the Air"] = "Liebe liegt in der Luft"
L["Lunar Festival"] = "Mondfest"
L["Midsummer Festival"] = "Sonnenwendfest"

--Instance Difficulties
L["Heroic_Symbol"] = "(H)"
L["Mythic_Symbol"] = "(M)"
--Misc strings
--Symbols
L["Colon"] = ": " -- The colon symbol to be used in string, ex: "Zone: Firelands
L["Semicolon"] = "; "
L["L-Parenthesis"] = " ("
L["R-Parenthesis"] = ") "
L["Comma"] = ", "
L["Period"] = ". "
L["Hyphen"] = " - "
L["Slash"] = " / "
L["L-SBracket"] = "["
L["R-SBracket"] = "]"
L["L-DQuote"] = "\""
L["R-DQuote"] = "\""
L["Adult"] = "Erwachsen"
L["AKA"] = "AKA" -- As Known As
L["Arcane Container"] = "Arkaner Behälter"
L["Arms Warrior"] = "Offensiv Krieger"
L["Attunement Required"] = "Zugangsquest erforderlich"
L["Back"] = "Hinten"
L["Basement"] = "Keller"
L["Blacksmithing Plans"] = "Schmiedekunstpläne"
L["Child"] = "Kind"
L["Connection"] = "Verbindung"
L["Elevator"] = "Aufzug"
L["End"] = "Ende"
L["Engineer"] = "Ingenieur"
L["Entrance"] = "Eingang"
L["Event"] = "Ereignis"
L["Exalted"] = "Ehrfürchtig"
L["Exit"] = "Ausgang"
L["Fourth Stop"] = "Vierter Halt"
L["Front"] = "Vorne"
L["Ghost"] = "Geist"
L["Graveyard"] = "Friedhof"
L["Heroic"] = "Heroisch"
L["Mythic"] = "Mythisch"
L["Holy Paladin"] = "Heilig Paladin"
L["Holy Priest"] = "Heilig Priesterin"
L["Imp"] = "Wichtel"
L["Key"] = "Schlüssel"
L["Lower"] = "Unten"
L["Meeting Stone"] = "Versammlungsstein"
L["Middle"] = "Mitte"
L["Moonwell"] = "Mondbrunnen"
L["Optional"] = "Optional"
L["Orange"] = "Orange"
L["Outside"] = "Außerhalb"
L["Portal"] = "Portal"
L["Portal to %s"] = "Portal zu %s"
L["Protection Warrior"] = "Defensiv Krieger"
L["Purple"] = "Lila"
L["Random"] = "Zufällig"
L["Rare"] = "Selten"
L["Repair"] = "Reparieren"
L["Retribution Paladin"] = "Vergeltungs Paladin"
L["Rewards"] = "Belohnungen"
L["Stairs"] = "Treppe"
L["Stairs to %s"] = "Treppe zu %s"
L["Second Stop"] = "Zweiter Halt"
L["Shadow Priest"] = "Schatten Priesterin"
L["Spawn Point"] = "Spawnpunkt"
L["Start"] = "Anfang"
L["Summon"] = "Beschwörbar"
L["Teleporter"] = "Teleporter"
L["Teleporter destination"] = "Teleportziel"
L["Third Stop"] = "Dritter Halt"
L["Top"] = "Spitze"
L["Tunnel"] = "Tunnel"
L["Underwater"] = "Unter Wasser"
L["Upper"] = "Oben"
L["Upper floor"] = "Obere Etage"
L["Varies"] = "Variiert"
L["Wanders"] = "Wandert"
L["Wave 5"] = "Welle 5"
L["Wave 6"] = "Welle 6"
L["Wave 10"] = "Welle 10"
L["Wave 12"] = "Welle 12"
L["Wave 18"] = "Welle 18"
L["MapsNotFound"] = "Für die gewählte Instanz wurde \nkeine anzuzeigende Karte gefunden. \n\nBitte stellen Sie sicher, dass die erforderlichen \nAtlas-Kartenmodule installiert sind."
L["PossibleMissingModule"] = "Diese Karte ist sehr wahrscheinlich in folgendem Modul enthalten: "
L["Transport"] = "Transport"
L["Profile Options"] = "Profiloptionen"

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
L["Bodley"] = "Bodley"
L["Lothos Riftwaker"] = "Lothos Felsspalter"
L["Orb of Command"] = "Befehlskugel"
L["Scarshield Quartermaster <Scarshield Legion>"] = "Rüstmeister der Schmetterschilde <Schmetterschildlegion>"
L["The Behemoth"] = "Das Ungetüm"

--Caverns of Time (Entrance)
L["Steward of Time <Keepers of Time>"] = "Ordner der Zeit <Hüter der Zeit>"
L["Alexston Chrome <Tavern of Time>"] = "Alexston Chrom <Taverne der Zeit>"
L["Yarley <Armorer>"] = "Yarley <Rüstungsschmied>"
L["Bortega <Reagents & Poison Supplies>"] = "Bortega <Reagenzien & Gifte>"
L["Alurmi <Keepers of Time Quartermaster>"] = "Alurmi <Rüstmeisterin der Hüter der Zeit>"
L["Galgrom <Provisioner>"] = "Galgrom <Versorger>"
L["Zaladormu"] = "Zaladormu"
L["Soridormi <The Scale of Sands>"] = "Soridormi <Die Wächter der Sande>"
L["Arazmodu <The Scale of Sands>"] = "Arazmodu <Die Wächter der Sande>"
L["Andormu <Keepers of Time>"] = "Andormu <Hüter der Zeit>"
L["Nozari <Keepers of Time>"] = "Nozari <Hüter der Zeit>"
L["Anachronos <Keepers of Time>"] = "Anachronos <Hüter der Zeit>"

-- What's New notification (Modules/WhatsNew.lua, Data/WhatsNew.lua)
L["WHATSNEW_TITLE"] = "Neuigkeiten in Atlas"
L["WHATSNEW_STATUS"] = "Atlas-Version: %s"
L["WHATSNEW_DONT_SHOW_AGAIN"] = "Nicht mehr anzeigen"
L["WHATSNEW_REMIND_LATER"] = "Später erinnern"
L["WHATSNEW_REOPEN_HINT"] = "Du kannst dieses Fenster auf der Atlas-Seite in den Addon-Einstellungen erneut öffnen."
L["WHATSNEW_NOTHING"] = "Für deinen Spielclient gibt es keine Patchnotes."
L["WHATSNEW_OPTIONS_ENABLE"] = "Neuigkeiten nach Atlas-Updates anzeigen"
L["WHATSNEW_OPTIONS_ENABLE_TIP"] = "Zeigt die neuen Funktionen einmal an, wenn du dich mit einer neuen Atlas-Version anmeldest."
L["WHATSNEW_OPTIONS_SHOW_TIP"] = "Zeigt die für deinen Spielclient geltenden Patchnotes an."
-- Notice "2026-12-map-modules" (Atlas v1.55.01), see Data/WhatsNew.lua
L["WHATSNEW_2026_12_TITLE"] = "Update im Dezember 2026"
L["WHATSNEW_2026_12_RELEASE_NOTES"] = "Atlas zeigt jetzt nach einem Update ein Neuigkeiten-Fenster an. Wähle \"Nicht mehr anzeigen\", um die Hinweise für diese Version auszublenden, oder \"Später erinnern\", um sie bei deiner nächsten Anmeldung erneut zu sehen."
L["WHATSNEW_2026_12_NEW_MAP_MODULES"] = "Wir haben neue Kartenmodule für die Erweiterungen Shadowlands, Dragonflight, The War Within und Midnight veröffentlicht.\nSuche in CurseForge nach den folgenden Addon-Namen und installiere sie, um auf die neuen Karten zuzugreifen:\n* Atlas Shadowlands\n* Atlas Dragonflight\n* Atlas The War Within\n* Atlas Midnight"
end

