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
local L = AceLocale:NewLocale("Atlas", "esES", false)

-- Atlas Spanish Localization
-- Traducido por --> maqjav|Marosth de Tyrande<--
-- maqjav@gmail.com
-- Última Actualización (last update): 05/12/2015

-- Atlas Spanish Localization
if ( GetLocale() == "esES" ) then
-- Define the leading strings to be ignored while sorting
-- Ex: The Stockade
AtlasSortIgnore = {"the (.+)"}

-- Syntax: ["real_zone_name"] = "localized map zone name"
AtlasZoneSubstitutions = {
	["Ahn'Qiraj"] = "Templo de Ahn'Qiraj",
	["The Temple of Atal'Hakkar"] = "El Templo de Atal'Hakkar",
--	["Throne of Tides"] = "Fauce Abisal: Trono de las Mareas"
}
end


if L then
--************************************************
-- UI terms and common strings
--************************************************
L["ATLAS_TITLE"] = "Atlas"

L["BINDING_HEADER_ATLAS_TITLE"] = "Enlaces Atlas"
L["BINDING_NAME_ATLAS_TOGGLE"] = "Barra del Atlas"
L["BINDING_NAME_ATLAS_OPTIONS"] = "Opciones de la Barra"
L["BINDING_NAME_ATLAS_AUTOSEL"] = "Auto-Selecciona"

L["ATLAS_SLASH"] = "/atlas"
L["ATLAS_SLASH_OPTIONS"] = "opciones"

L["ATLAS_STRING_LOCATION"] = "Localización"
L["ATLAS_STRING_LEVELRANGE"] = "Rango de nivel"
L["ATLAS_STRING_RECLEVELRANGE"] = "Rng. nivel" -- abbrevation and shorten of "Recommended Level Range", the dungeon's recommended level range
L["ATLAS_STRING_PLAYERLIMIT"] = "Límite de Jugadores"
L["ATLAS_STRING_SELECT_CAT"] = "Seleccionar Categoría"
L["ATLAS_STRING_SELECT_MAP"] = "Seleccionar Mapa"
L["ATLAS_STRING_SEARCH"] = "Buscar"
L["ATLAS_STRING_CLEAR"] = "Limpiar"
L["ATLAS_STRING_MINLEVEL"] = "Nivel mínimo"
L["ATLAS_STRING_MINGEARLEVEL"] = "Nivel de equipo mínimo"

L["ATLAS_OPTIONS_BUTTON"] = "Opciones"
L["ATLAS_OPTIONS_SHOWBUT"] = "Mostrar botón en el minimapa"
L["ATLAS_OPTIONS_SHOWBUT_TIP"] = "Muestra el botón de Atlas en el minimapa."
L["ATLAS_OPTIONS_SHOWWMBUT"] = "Mostrar botón en la ventana del mapa del mundo."
L["ATLAS_OPTIONS_AUTOSEL"] = "Auto-Seleccionar mazmorra"
L["ATLAS_OPTIONS_AUTOSEL_TIP"] = "Auto seleccionar mapa de mazmorra. Atlas detectará tu posición y elegirá mostrarte el mapa mas idóneo."
L["ATLAS_OPTIONS_BUTPOS"] = "Posición del icono"
L["ATLAS_OPTIONS_LOCK"] = "Bloquea la ventana de Atlas"
L["ATLAS_OPTIONS_LOCK_TIP"] = "Bloquea / desbloquea la ventana de Atlas."
L["ATLAS_OPTIONS_TRANS"] = "Transparencia"
L["ATLAS_OPTIONS_RCLICK"] = "Botón derecho para mapa del mundo"
L["ATLAS_OPTIONS_RCLICK_TIP"] = "Activa clic derecho en la ventana del Atlas para cambiar al mapa del mundo."
L["ATLAS_OPTIONS_RESETPOS"] = "Resetear posición"
L["ATLAS_OPTIONS_ACRONYMS"] = "Mostrar acrónimos"
L["ATLAS_OPTIONS_ACRONYMS_TIP"] = "Muestra el acrónimo de la mazmorra en los detalles del mapa."
L["ATLAS_OPTIONS_FRAME"] = "Ventana de Atlas"
L["ATLAS_OPTIONS_FRAME_SMALL"] = "Ventana pequeña de Atlas"
L["ATLAS_OPTIONS_FRAME_LARGE"] = "Ventana grande de Atlas"
L["ATLAS_OPTIONS_SCALE"] = "Escala"
L["ATLAS_OPTIONS_BOSS_DESC"] = "Muestra la descripción del jefe cuando este disponible"
L["ATLAS_OPTIONS_BOSS_POTRAIT"] = "Mostrar retrato del jefe cuando esté disponible"
L["ATLAS_OPTIONS_BOSS_DESC_TIP"] = "Cuando pasas el ratón por encima del número del jefe, muestra la descripción del jefe si la información está disponible."
L["ATLAS_OPTIONS_BOSS_DESC_SCALE"] = "Escala de las ventanitas con la descripción del jefe en el mapa"
L["ATLAS_OPTIONS_BUTRAD"] = "Radio del botón"
L["ATLAS_OPTIONS_CLAMPED"] = "Ajustar ventana a la pantalla"
L["ATLAS_OPTIONS_CLAMPED_TIP"] = "Fija la ventana de Atlas. Desactiva el poder mover la ventana de Atlas fuera de la pantalla del juego."
L["ATLAS_OPTIONS_CTRL"] = "Pulsar control para ver las herramientas"
L["ATLAS_OPTIONS_CTRL_TIP"] = "Activa mostrar ventanas emergentes de texto mientras pulsas Ctrl y pasas el ratón por encima de la información del mapa. Es util cuando el texto es demasiado largo y no se puede mostrar en la ventana."
L["ATLAS_OPTIONS_DONTSHOWAGAIN"] = "No mostrar la misma información de nuevo."
L["ATLAS_OPTIONS_CHECKMODULE"] = "Recuérdame que módulo(s) / plug-in(s) falta(n)."
L["ATLAS_OPTIONS_CHECKMODULE_TIP"] = "Activar para comprobar si falta algún módulo / plug-in de Atlas después del inicio de WoW."
L["ATLAS_OPTIONS_COLORINGDROPDOWN"] = "Mostrar listado de mazmorras con colores"
L["ATLAS_OPTIONS_COLORINGDROPDOWN_TIP"] = "Muestra con colores el nivel de dificultad de la mazmorra, basándose en el nivel mínimo recomendado de la mazmorra y en el nivel del personaje. "
L["ATLAS_OPTIONS_HEADER_DISPLAY"] = "Opciones de visualización"
L["ATLAS_OPTIONS_HEADER_ADDONCONFIG"] = "Configuraciones de addons"
L["ATLAS_OPTIONS_MAXMENUITEMS"] = "Número máximo de elementos de menú"
L["ATLAS_OPTIONS_MAXMENUITEMS_TIP"] = "Configurar el número máximo de elementos del menú desplegable que se mostrarán antes de dividir a otra categoría de menú."
L["ATLAS_NO_MODULE_OR_PLUGIN"] = "|cffff66ffError:|r Atlas no ha detectado ningún módulo de mapa o plugin instalado y habilitado. Ten en cuenta que Atlas es un explorador de mapas, debes instalar al menos un módulo de mapas o un plugin para explorar los mapas."
L["ATLAS_NO_MODULE_OR_PLUGIN_NEW"] = "|cffffd200Atlas necesita un paquete de mapas|r\n\nAtlas es un visor de mapas y no incluye mapas. No se ha detectado ningún paquete de mapas ni addon de Atlas activado.\n\nPara consultar mapas de Kalimdor y los Reinos del Este, instala este addon por separado:\n|cff66ccffAtlas Kalimdor & Eastern Kingdoms|r\n\nLos nombres de los paquetes de mapas describen los mapas que contienen, no el cliente de WoW con el que son compatibles. Elige el archivo adecuado para tu versión de WoW.\n\nSi ya has instalado un paquete de mapas, comprueba que tanto Atlas como el paquete estén activados en la lista de addons de tu personaje."
L["ATLAS_MAP_PACK_GUIDE"] = "Guía del paquete de mapa"
L["ATLAS_MAP_PACK_GUIDE_TEXT"] = "|cffffd2001. Elige un paquete de mapas|r\n\nAtlas es un visor de mapas y no incluye mapas. Instala al menos un paquete de mapas o un addon compatible para poder consultar mapas.\n\nVisita la página «Atlas Map Packs and Plugins» mediante la dirección que aparece abajo. Allí encontrarás enlaces de descarga de los paquetes disponibles, instrucciones de instalación y consejos para solucionar problemas.\n\nPara consultar mapas de Kalimdor y los Reinos del Este, elige:\n|cff66ccffAtlas Kalimdor & Eastern Kingdoms|r\nEste paquete de mapas se llamaba anteriormente Atlas Classic WoW.\n\n|cffffd2002. Elige la descarga adecuada para tu versión de WoW|r\n\nLos nombres de los paquetes de mapas describen los mapas que contienen, no el cliente de WoW con el que son compatibles. Consulta los archivos disponibles de cada proyecto y elige una descarga compatible con tu cliente y tu versión del juego.\n\nSolo necesitas instalar los paquetes que contengan los mapas que quieras utilizar.\n\n|cffffd2003. Activa Atlas y el paquete de mapas|r\n\nSi WoW está en ejecución durante la instalación, reinicia el juego al terminar. En la lista de addons de tu personaje, comprueba que tanto Atlas como el paquete de mapas estén activados.\n\n|cffffd200¿Sigues sin ver mapas?|r\n\nConsulta la sección de solución de problemas de la página «Atlas Map Packs and Plugins». Si informas de un problema, incluye tu versión de WoW, la versión de Atlas, los nombres y versiones de los paquetes de mapas instalados y cualquier mensaje de error de Lua."
L["ATLAS_MAP_PACK_GUIDE_URL_LABEL"] = "Descargas de paquetes de mapas y guía de instalación:"
L["ATLAS_MAP_PACK_GUIDE_COPY_HINT"] = "Haz clic en la dirección para seleccionarla y, a continuación, cópiala y pégala en tu navegador."
L["ATLAS_BUTTON_CLOSE"] = "Cerrar"
L["ATLAS_LDB_HINT"] = "Haz clic izquierdo para abrir Atlas.\nHaz clic central para opciones.\nHaz clic derecho para mostrar el menú."
L["ATLAS_MINIMAPLDB_HINT"] = "Haz clic izquierdo para abrir Atlas.\nHaz clic derecho para mostrar las opciones.\nHaz clic izquierdo y arrastrar para mover este botón."

L["ATLAS_OPTIONS_CATDD"] = "Ordenar los mapas de mazmorra por:"
L["ATLAS_DDL_CONTINENT"] = "Continente"	-- Sort Instance Maps by: Continent

-- Continent
L["ATLAS_DDL_CONTINENT_EASTERN"] = "Mazmorras de los Reinos del Este"
L["ATLAS_DDL_CONTINENT_KALIMDOR"] = "Mazmorras de Kalimdor"
L["ATLAS_DDL_CONTINENT_OUTLAND"] = "Mazmorras de Terrallende"
L["ATLAS_DDL_CONTINENT_NORTHREND"] = "Mazmorras de Rasganorte"
L["ATLAS_DDL_CONTINENT_DEEPHOLM"] = "Mazmorras de Infralar"
L["ATLAS_DDL_CONTINENT_PANDARIA"] = "Mazmorras de Pandaria"
L["ATLAS_DDL_CONTINENT_DRAENOR"] = "Mazmorras de Draenor"
L["ATLAS_DDL_CONTINENT_BROKENISLES"] = "Mazmorras de las Islas Abruptas"
L["ATLAS_DDL_CONTINENT_BROKENISLES1"] = "Mazmorras de las Islas Quebradas"
L["ATLAS_DDL_CONTINENT_BROKENISLES2"] = "Bandas de las Islas Quebradas"
L["ATLAS_DDL_CONTINENT_KULTIRAS"] = "Mazmorras de Kul Tiras"
L["ATLAS_DDL_CONTINENT_PANDARIA"] = "Mazmorras de Pandaria"
L["ATLAS_DDL_CONTINENT_NAZJATAR"] = "Mazmorras de Nazjatar"
L["ATLAS_DDL_CONTINENT_DRAGONISLES"] = "Mazmorras de Islas Dragón"
L["ATLAS_DDL_CONTINENT_KHAZALGAR"] = "Mazmorras de Khaz Algar"

-- Level
L["ATLAS_DDL_LEVEL"] = "Nivel"		-- Sort Instance Maps by: Level
-- BCC / prior to new level range
L["ATLAS_DDL_LEVEL_10TO20"] = "Mazmorras de nivel 10-20"
L["ATLAS_DDL_LEVEL_20TO40"] = "Mazmorras de nivel 20-40"
L["ATLAS_DDL_LEVEL_40TO60"] = "Mazmorras de nivel 40-60"
L["ATLAS_DDL_LEVEL_60TO70"] = "Mazmorras de nivel 60-70"
L["ATLAS_DDL_LEVEL_70TO80"] = "Mazmorras de nivel 70-80"
L["ATLAS_DDL_LEVEL_80TO85"] = "Mazmorras de nivel 80-85"
L["ATLAS_DDL_LEVEL_85TO90"] = "Mazmorras de nivel 85-90"
L["ATLAS_DDL_LEVEL_90TO100"] = "Mazmorras de nivel 90-100"
L["ATLAS_DDL_LEVEL_100PLUS"] = "Mazmorras de nivel 100+"
L["ATLAS_DDL_LEVEL_100TO110"] = "Mazmorras de nivel 100-110"
L["ATLAS_DDL_LEVEL_110PLUS"] = "Mazmorras de nivel 110+"
L["ATLAS_DDL_LEVEL_110TO120"] = "Mazmorras de nivel 110-120"
L["ATLAS_DDL_LEVEL_120PLUS"] = "Mazmorras de nivel 120+"
L["ATLAS_DDL_LEVEL_120TO130"] = "Mazmorras de nivel 120-130"
L["ATLAS_DDL_LEVEL_130PLUS"] = "Mazmorras de nivel 130+"
-- Retail / new level range
L["ATLAS_DDL_LEVEL_UNDER30"] = "Mazmorras de nivel inferior a 30"
L["ATLAS_DDL_LEVEL_UNDER45"] = "Mazmorras de nivel inferior a 45"
L["ATLAS_DDL_LEVEL_10TO30"] = "Mazmorras de nivel 10-30"
L["ATLAS_DDL_LEVEL_30TO35"] = "Mazmorras de nivel 30-35"
L["ATLAS_DDL_LEVEL_35TO40"] = "Mazmorras de nivel 35-40"
L["ATLAS_DDL_LEVEL_40TO45"] = "Mazmorras de nivel 40-45"
L["ATLAS_DDL_LEVEL_45TO50"] = "Mazmorras de nivel 45-50"
L["ATLAS_DDL_LEVEL_45TO60"] = "Mazmorras de nivel 45-60"
L["ATLAS_DDL_LEVEL_50TO60"] = "Mazmorras de nivel 50-60"
L["ATLAS_DDL_LEVEL_60PLUS"] = "Mazmorras de nivel 60+"

L["ATLAS_DDL_PARTYSIZE"] = "Tamaño del grupo"	-- Sort Instance Maps by: Party Size
L["ATLAS_DDL_PARTYSIZE_5"] = "Mazmorras para 5 jugadores"
L["ATLAS_DDL_PARTYSIZE_10"] = "Mazmorras para 10 jugadores"
L["ATLAS_DDL_PARTYSIZE_20TO40"] = "Mazmorras para 20-40 jugadores"

-- Expansion
L["ATLAS_DDL_EXPANSION"] = "Expansión"	-- Sort Instance Maps by: Expansion
L["ATLAS_DDL_EXPANSION_OLD"] = "Antiguas Mazmorras"
L["ATLAS_DDL_EXPANSION_BC"] = "Mazmorras de Burning Crusade"
L["ATLAS_DDL_EXPANSION_WOTLK"] = "Mazmorras Wrath of the Lich King"
L["ATLAS_DDL_EXPANSION_CATA"] = "Mazmorras de Cataclysm"
L["ATLAS_DDL_EXPANSION_MOP"] = "Mazmorras de Mists of Pandaria"
L["ATLAS_DDL_EXPANSION_WOD"] = "Mazmorras de Warlords of Draenor"
L["ATLAS_DDL_EXPANSION_LEGION"] = "Mazmorras de Legion"
L["ATLAS_DDL_EXPANSION_LEGION1"] = "Mazmorras de Legion"
L["ATLAS_DDL_EXPANSION_LEGION2"] = "Bandas de Legion"
L["ATLAS_DDL_EXPANSION_BFA"] = "Estancias Batalla por Azeroth"
L["ATLAS_DDL_EXPANSION_SHADOWLANDS"] = "Estancias de Las Tierras de las Sombras"
L["ATLAS_DDL_EXPANSION_DRAGONFLIGHT"] = "Mazmorras de Dragonflight"
L["ATLAS_DDL_EXPANSION_THEWARWITHIN"] = "Mazmorras de The War Within"
L["ATLAS_DDL_EXPANSION_MIDNIGHT"] = "Mazmorras de Midnight"

L["ATLAS_DDL_TYPE"] = "Tipo"			-- -- Sort Instance Maps by: Map Type
L["ATLAS_DDL_TYPE_INSTANCE"] = "Mazmorras"
L["ATLAS_DDL_TYPE_ENTRANCE"] = "Entradas"

L["ATLAS_INSTANCE_BUTTON"] = "Mazmorra"
L["ATLAS_ENTRANCE_BUTTON"] = "Entrada"
L["ATLAS_SEARCH_UNAVAIL"] = "Buscar no disponible"

L["ATLAS_DEP_MSG1"] = "Atlas ha detectado uno o varios modulos sin actualizar."
L["ATLAS_DEP_MSG2"] = "Se han sido desactivados para este personaje."
L["ATLAS_DEP_MSG3"] = "Elimínalo(s) de tu carpeta AddOns e instala la versión más reciente.\n\nLista de plugin(s)/módulo(s)/addon(s) desactualizado(s):"
L["ATLAS_DEP_MSG4"] = "Una vez que hayas instalado las versiones más recientes,\nno olvides activarlas desde la lista de addons."
L["ATLAS_DEP_OK"] = "Vale"

L["ATLAS_INFO"] = "Información de Atlas"

L["ATLAS_INFO_12200"] = "Aviso importante:\n\nDebido al aumento del tamaño en los \narchivos de este accesorio, se han separado parte de los mapas de mazmorras, \ny otros accesorios internos en módulos separados.\n\nLos usuarios que descarguen este accesorio desde conocidas páginas web obtendrán \núnicamente el núcleo del accesorio, el cual solo contiene la función del núcleo \ny los mapas de la última expansión.\n\nLos usuarios que también quieran descargar los mapas de las mazmorras antiguas y \nlos mapas de todos los plug-ins \nde Atlas hechos por nosotros, tendrán que \ndescargarselos por separado.\n\nPara mas información accede a:\\nhttps://atlasmods.github.io/es/map-packs/"
L["ATLAS_INFO_12201"] = "Te informamos de que hemos creado un nuevo plug-in - |cff6666ffAtlas Escenarios|cffffffff, \nque contiene los nuevos mapas de los escenarios introducidos en WoW 5.0. \n\nPara mas detalles aacede a nuestra web, y no olvides de descargarlo / \ninstalarlo por separado.\n|cff6666ffhttps://atlasmods.github.io/|cffffffff"

L["ATLAS_MISSING_MODULE"] = "Atlas ha detectado algunos módulos o plugins faltantes.\n\nEsto podría deberse a que tenías instalados módulos o plug-ins obsoletos que Atlas desactivó.\nSi ya has instalado todas sus versiones actualizadas, revisa la lista de addons para asegurarte de que todos estén activados.\n\nSi estás seguro de que no necesitas esos módulos o plug-ins \"faltantes\" y no quieres volver a ver este mensaje, puedes desactivarlo desde el panel de opciones.\n\nLista de módulos / plug-ins faltantes:\n"
L["ATLAS_OPEN_ADDON_LIST"] = "Abrir lista de addons"

L["ATLAS_OPEN_ACHIEVEMENT"] = "Haz clic para abrir los detalles de los logros"
L["ATLAS_OPEN_ADVENTURE"] = "Haz clic para abrir la ventana de la Guía de mazmorras"
L["ATLAS_CLICK_TO_OPEN"] = "Haz clic para abrir el mapa de Atlas"
L["ATLAS_OPEN_WOWMAP_WINDOW"] = "Haz clic para abrir el Mapa del Diario de Aventuras"
L["ATLAS_OPEN_ATLASLOOT_WINDOW"] = "Haz clic para abrir la ventana de AtlasLoot"
L["ATLAS_ROPEN_ATLASLOOT_WINDOW"] = "Haz clic derecho para abrir la ventana de AtlasLoot"
L["ATLAS_CLOSE_ATLASLOOT_WINDOW"] = "Haz clic derecho para cerrar la ventana de AtlasLoot"
L["ATLAS_COLLAPSE_BUTTON"] = "Haz clic para cerrar el panel con la leyenda de Atlas"
L["ATLAS_EXPAND_BUTTON"] = "Haz clic para abrir el panel con la leyenda de Atlas"
L["ATLAS_TOGGLE_LOOT"] = "Haz clic derecho para abrir/cerrar el panel de botín."
L["ATLAS_REOPEN_LOOT_AGAIN"] = "Por favor, vuelve a abrir la ventana de botín para recargar."

L["Scale and Transparency"] = "Escala y transparencia"

L["Click to open the corresponding World Map"] = "Haz clic para abrir el mapa del mundo correspondiente"
L["Cannot open the AddOns window during combat."] = "No se puede abrir la ventana de AddOns durante el combate."
L["AddonList frame is not available."] = "El marco de AddonList no está disponible."

L["About"] = "Acerca de"
L["Authors"] = "Autores"
L["Options"] = "Opciones"
L["Addon Info"] = "Información del addon"
L["CREDITS"] = "Créditos"
L["CREDIT_DESC"] = "Un agradecimiento especial a los siguientes colaboradores, incluidos nuestros antiguos autores, traductores, artistas y todos los demás que nos apoyan."
L["EXT_RES"] = "Recursos externos"
L["GITHUB"] = "GitHub"
L["GITHUB_DESC"] = "Código fuente de Atlas"
L["ISSUE_TRACKER"] = "Seguimiento de incidencias"
L["ISSUE_TRACKER_DESC"] = "Informe de errores, sugerencias de mejoras o preguntas aquí:"
L["WEBSITE"] = "Sitio web"
L["WEBSITE_DESC"] = "Para obtener ayuda con la instalación, guías y solución de problemas, visite el sitio web de Atlas"

--************************************************
-- Zone Names, Acronyms, and Common Strings
--************************************************

--Common strings
L["East"] = "Este"
L["North"] = "Norte"
L["South"] = "Sur"
L["West"] = "Oeste"
L["%s Instances"] = "%s Estancias"
L["%s Dungeons"] = "%s Mazmorras"
L["%s Raids"] = "%s Bandas"
L[" 1/2"] = "1/2"
L[" 2/2"] = "2/2"
L["Item: "] = "Objeto: "

--World Events, Festival
L["Brewfest"] = "Festival de la cerveza"
L["Hallow's End"] = "Halloween"
L["Love is in the Air"] = "Amor en el aire"
L["Lunar Festival"] = "Festival lunar"
L["Midsummer Festival"] = "Festival del solsticio de verano"

--Instance Difficulties
L["Heroic_Symbol"] = "(H)"
L["Mythic_Symbol"] = "(M)"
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
L["Adult"] = "Adulto"
L["AKA"] = "Alias"
L["Arcane Container"] = "Contenedor Arcano"	
L["Arms Warrior"] = "Guerrero Armas"
L["Attunement Required"] = "Armonización requerida"
L["Back"] = "Trasero"
L["Basement"] = "Sótano"
L["Blacksmithing Plans"] = "Diseños de herrería"
L["Child"] = "Niño"
L["Connection"] = "Conexión"
L["Elevator"] = "Elevador"
L["End"] = "Fin"
L["Engineer"] = "Ingeniero"	
L["Entrance"] = "Entrada"
L["Event"] = "Evento"
L["Exalted"] = "Exaltado"
L["Exit"] = "Salida"
L["Fourth Stop"] = "Cuarta parada"
L["Front"] = "Frente"
L["Ghost"] = "Fantasma"
L["Graveyard"] = "Cementerio"
L["Heroic"] = "Heróico"
L["Mythic"] = "Mítica"
L["Holy Paladin"] = "Paladín Sagrado"
L["Holy Priest"] = "Sacerdote Sagrado"
L["Imp"] = "Diablillo"
L["Key"] = "Llave"
L["Lower"] = "Abajo"
L["Meeting Stone"] = "Piedra de encuentro"
L["Middle"] = "Medio"
L["Moonwell"] = "Claro de la luna"
L["Optional"] = "Opcional"
L["Orange"] = "Naranja"
L["Outside"] = "Fuera"
L["Portal"] = "Portal"
L["Portal to %s"] = "Portal a %s"
L["Protection Warrior"] = "Guerrero Protección"
L["Purple"] = "Morado"
L["Random"] = "Aleatorio"
L["Rare"] = "Raro"
L["Repair"] = "Reparar"
L["Retribution Paladin"] = "Paladín Reprensión"
L["Rewards"] = "Recompensas"
L["Stairs"] = "Escaleras"
L["Stairs to %s"] = "Escaleras a %s"
L["Second Stop"] = "Segunda parada"
L["Shadow Priest"] = "Sacerdote Sombras"
L["Spawn Point"] = "Punto de aparición"
L["Start"] = "Comienzo"
L["Summon"] = "Invocar"
L["Teleporter"] = "Teletransportador"
L["Teleporter destination"] = "Teletransportador de destino"
L["Third Stop"] = "Tercera parada"
L["Top"] = "Arriba"
L["Tunnel"] = "Túnel"
L["Underwater"] = "Bajo el agua"
L["Upper"] = "Arriba"
L["Upper floor"] = "Piso superior"
L["Varies"] = "Varios"
L["Wanders"] = "Rondando"
L["Wave 5"] = "Oleada 5"
L["Wave 6"] = "Oleada 6"
L["Wave 10"] = "Oleada 10"
L["Wave 12"] = "Oleada 12"
L["Wave 18"] = "Oleada 18"
L["MapsNotFound"] = "La mazmorra actual no dispone de su \nimagen de mapa correspondiente. \n\nPor favor, asegurate de tener instalado \nel módulo(s) de mapas Atlas correspondiente."
L["PossibleMissingModule"] = "Posiblemente este mapa es de este módulo: "
L["Transport"] = "Transporte"
L["Profile Options"] = "Opciones de perfil"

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
L["Lothos Riftwaker"] = "Lothos Levantagrietas"
L["Orb of Command"] = "Orbe de orden"
L["Scarshield Quartermaster <Scarshield Legion>"] = "Intendente del Escudo del Estigma <Legión Escudo del Estigma>"
L["The Behemoth"] = "El Behemoth"

--Caverns of Time (Entrance)
L["Steward of Time <Keepers of Time>"] = "Administrador del Tiempo <Vigilantes del Tiempo>"
L["Alexston Chrome <Tavern of Time>"] = "Alexston Cromo <La Taberna del Tiempo>"
L["Yarley <Armorer>"] = "Yarley <Armero>"
L["Bortega <Reagents & Poison Supplies>"] = "Bortega <Suministros de venenos y componentes>"
L["Alurmi <Keepers of Time Quartermaster>"] = "Alurmi <Intendente de los Vigilantes del Tiempo>"
L["Galgrom <Provisioner>"] = "Galgrom <Galgrom>"
L["Zaladormu"] = "Zaladormu"
L["Soridormi <The Scale of Sands>"] = "Soridormi <La Escama de las Arenas>"
L["Arazmodu <The Scale of Sands>"] = "Arazmodu <La Escama de las Arenas>"
L["Andormu <Keepers of Time>"] = "Andormu <Vigilantes del Tiempo"
L["Nozari <Keepers of Time>"] = "Nozari <Vigilantes del Tiempo>"
L["Anachronos <Keepers of Time>"] = "Anacronos <Vigilantes del Tiempo>"

-- What's New notification (Modules/WhatsNew.lua, Data/WhatsNew.lua)
L["WHATSNEW_TITLE"] = "Novedades de Atlas"
L["WHATSNEW_STATUS"] = "Versión de Atlas: %s"
L["WHATSNEW_DONT_SHOW_AGAIN"] = "No volver a mostrar"
L["WHATSNEW_REMIND_LATER"] = "Recordármelo más tarde"
L["WHATSNEW_REOPEN_HINT"] = "Puedes volver a abrir esta ventana desde la página de Atlas en la configuración de los addons."
L["WHATSNEW_NOTHING"] = "No hay notas de la versión para tu cliente del juego."
L["WHATSNEW_OPTIONS_ENABLE"] = "Mostrar novedades después de las actualizaciones de Atlas"
L["WHATSNEW_OPTIONS_ENABLE_TIP"] = "Muestra las nuevas funciones una vez al iniciar sesión con una nueva versión de Atlas."
L["WHATSNEW_OPTIONS_SHOW_TIP"] = "Muestra las notas de la versión correspondientes a tu cliente del juego."
-- Notice "2026-12-map-modules" (Atlas v1.55.01), see Data/WhatsNew.lua
L["WHATSNEW_2026_12_TITLE"] = "Actualización de diciembre de 2026"
L["WHATSNEW_2026_12_RELEASE_NOTES"] = "Atlas ahora muestra una ventana de novedades después de una actualización. Elige \"No volver a mostrar\" para ocultar las notas de esta versión, o \"Recordármelo más tarde\" para volver a verlas en tu próximo inicio de sesión."
L["WHATSNEW_2026_12_NEW_MAP_MODULES"] = "Hemos publicado nuevos módulos de mapas para las expansiones Shadowlands, Dragonflight, The War Within y Midnight.\nBusca los siguientes nombres de addons en CurseForge e instálalos para acceder a los nuevos mapas:\n* Atlas Shadowlands\n* Atlas Dragonflight\n* Atlas The War Within\n* Atlas Midnight"
end

