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
local L = AceLocale:NewLocale("Atlas", "itIT", false)

-- Atlas Italian Localization
if ( GetLocale() == "itIT" ) then
-- Define the leading strings to be ignored while sorting
-- Ex: The Stockade
AtlasSortIgnore = {
	--"the (.+)",
};

-- Syntax: ["real_zone_name"] = "localized map zone name"
AtlasZoneSubstitutions = {
--	["Ahn'Qiraj"] = "Tempio di Ahn'Qiraj",
--	["The Temple of Atal'Hakkar"] = "Il Tempio di Atal'Hakkar",
--	["Throne of Tides"] = "Fauce Abisal: Trono delle Maree",
}
end


if L then

L["ATLAS_NO_MODULE_OR_PLUGIN_NEW"] = "|cffffd200Atlas richiede un pacchetto di mappe|r\n\n\nAtlas è un visualizzatore di mappe e non include mappe. Non è stato rilevato alcun pacchetto di mappe o plugin attivo.\n\n\nPer consultare le mappe di Kalimdor e dei Regni Orientali, installa separatamente questo addon:\n|cff66ccffAtlas Kalimdor & Eastern Kingdoms|r\n\n\nI nomi dei pacchetti di mappe descrivono le mappe incluse, non il client di WoW supportato. Scegli il file adatto alla tua versione di WoW.\n\n\nSe hai già installato un pacchetto di mappe, assicurati che sia Atlas sia il pacchetto siano attivati nell'elenco degli addon del tuo personaggio."

L["ATLAS_MAP_PACK_GUIDE_TEXT"] = "|cffffd2001. Scegli un pacchetto di mappe|r\n\nAtlas è un visualizzatore di mappe e non include mappe. Installa almeno un pacchetto di mappe o un plugin compatibile per poter consultare le mappe.\n\nVisita la pagina \"Atlas Map Packs and Plugins\" utilizzando l'indirizzo riportato qui sotto. Troverai i link per scaricare i pacchetti disponibili, le istruzioni di installazione e i suggerimenti per la risoluzione dei problemi.\n\nPer consultare le mappe di Kalimdor e dei Regni Orientali, scegli:\n|cff66ccffAtlas Kalimdor & Eastern Kingdoms|r\nQuesto pacchetto di mappe si chiamava precedentemente Atlas Classic WoW.\n\n|cffffd2002. Scegli il download adatto alla tua versione di WoW|r\n\nI nomi dei pacchetti di mappe descrivono le mappe incluse, non il client di WoW supportato. Controlla i file disponibili per ciascun progetto e scegli un download compatibile con il tuo client e la tua versione del gioco.\n\nDevi installare solo i pacchetti contenenti le mappe che desideri utilizzare.\n\n|cffffd2003. Attiva Atlas e il pacchetto di mappe|r\n\nSe WoW è in esecuzione durante l'installazione, riavvia il gioco al termine. Nell'elenco degli addon del tuo personaggio, assicurati che sia Atlas sia il pacchetto di mappe siano attivati.\n\n|cffffd200Non vedi ancora le mappe?|r\n\nConsulta la sezione dedicata alla risoluzione dei problemi nella pagina \"Atlas Map Packs and Plugins\". Se segnali un problema, includi la tua versione di WoW, la versione di Atlas, i nomi e le versioni dei pacchetti di mappe installati e gli eventuali messaggi di errore Lua."

L["ATLAS_MAP_PACK_GUIDE_URL_LABEL"] = "Download dei pacchetti di mappe e guida all'installazione:"

L["ATLAS_MAP_PACK_GUIDE_COPY_HINT"] = "Fai clic sull'indirizzo per selezionarlo, quindi copialo e incollalo nel browser."

L["ATLAS_OPTIONS_FRAME"] = "Finestra di Atlas"
L["ATLAS_OPTIONS_FRAME_SMALL"] = "Finestra piccola di Atlas"
L["ATLAS_OPTIONS_FRAME_LARGE"] = "Finestra grande di Atlas"

L["About"] = "Informazioni"
L["Options"] = "Opzioni"
L["Addon Info"] = "Informazioni sull'addon"
L["CREDITS"] = "Riconoscimenti"
L["CREDIT_DESC"] = "Un ringraziamento speciale ai seguenti collaboratori, inclusi i nostri precedenti autori, traduttori, artisti e tutti gli altri sostenitori."
L["EXT_RES"] = "Risorse esterne"
L["GITHUB"] = "GitHub"
L["GITHUB_DESC"] = "Codice sorgente di Atlas"
L["ISSUE_TRACKER"] = "Segnalazioni"
L["ISSUE_TRACKER_DESC"] = "Segnalate bug, suggerimenti per miglioramenti o domande qui:"
L["WEBSITE"] = "Sito web"
L["WEBSITE_DESC"] = "Per assistenza sull'installazione, guide e risoluzione dei problemi, visita il sito web di Atlas"

L["Item: "] = "Oggetto: "

-- What's New notification (Modules/WhatsNew.lua, Data/WhatsNew.lua)
L["WHATSNEW_TITLE"] = "Novità di Atlas"
L["WHATSNEW_STATUS"] = "Versione di Atlas: %s"
L["WHATSNEW_DONT_SHOW_AGAIN"] = "Non mostrare più"
L["WHATSNEW_REMIND_LATER"] = "Ricordamelo più tardi"
L["WHATSNEW_REOPEN_HINT"] = "Puoi riaprire questa finestra dalla pagina di Atlas nelle impostazioni degli addon."
L["WHATSNEW_NOTHING"] = "Non ci sono note di rilascio per il tuo client di gioco."
L["WHATSNEW_OPTIONS_ENABLE"] = "Mostra le novità dopo gli aggiornamenti di Atlas"
L["WHATSNEW_OPTIONS_ENABLE_TIP"] = "Mostra una volta le nuove funzionalità quando accedi con una nuova versione di Atlas."
L["WHATSNEW_OPTIONS_SHOW_TIP"] = "Mostra le note di rilascio relative al tuo client di gioco."
-- Notice "2026-12-map-modules" (Atlas v1.55.01), see Data/WhatsNew.lua
L["WHATSNEW_2026_12_TITLE"] = "Aggiornamento di dicembre 2026"
L["WHATSNEW_2026_12_RELEASE_NOTES"] = "Atlas ora mostra una finestra delle novità dopo un aggiornamento. Scegli \"Non mostrare più\" per nascondere le note di questa versione, oppure \"Ricordamelo più tardi\" per rivederle al prossimo accesso."
L["WHATSNEW_2026_12_NEW_MAP_MODULES"] = "Abbiamo pubblicato nuovi moduli delle mappe per le espansioni Shadowlands, Dragonflight, The War Within e Midnight.\nCerca su CurseForge i seguenti nomi degli addon e installali per accedere alle nuove mappe:\n* Atlas Shadowlands\n* Atlas Dragonflight\n* Atlas The War Within\n* Atlas Midnight"
end
