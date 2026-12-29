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
local L = AceLocale:NewLocale("Atlas", "ptBR", false)
-- Localize file must set above to false, for example:
--    local AL = AceLocale:NewLocale("Atlas", "deDE", false);

-- Atlas English Localization
if ( GetLocale() == "ptBR" ) then
-- Define the leading strings to be ignored while sorting
-- Ex: The Stockade
--AtlasSortIgnore = {"the (.+)"}

-- Syntax: ["real_zone_name"] = "localized map zone name"
AtlasZoneSubstitutions = {
--	["Ahn'Qiraj"] = "Temple of Ahn'Qiraj",
--	["The Temple of Atal'Hakkar"] = "Sunken Temple",
--	["Throne of Tides"] = "The Abyssal Maw: Throne of the Tides",
}
end


if L then
--************************************************
-- UI terms and common strings
--************************************************
L["ATLAS_TITLE"] = "Atlas"

L["BINDING_HEADER_ATLAS_TITLE"] = "Vinculações do Atlas"
L["BINDING_NAME_ATLAS_TOGGLE"] = "Alternar Atlas"
L["BINDING_NAME_ATLAS_OPTIONS"] = "Alternar Opções"
L["BINDING_NAME_ATLAS_AUTOSEL"] = "Seleção Automática"

L["ATLAS_SLASH"] = "/atlas"
L["ATLAS_SLASH_OPTIONS"] = "opções"

L["ATLAS_STRING_LOCATION"] = "Localização"
L["ATLAS_STRING_LEVELRANGE"] = "Faixa de Nível"
L["ATLAS_STRING_RECLEVELRANGE"] = "Nível Recomendado"
L["ATLAS_STRING_PLAYERLIMIT"] = "Limite de Jogadores"
L["ATLAS_STRING_SELECT_CAT"] = "Selecione a Categoria"
L["ATLAS_STRING_SELECT_MAP"] = "Selecione o Mapa"
L["ATLAS_STRING_SEARCH"] = "Pesquisa"
L["ATLAS_STRING_CLEAR"] = "Claro"
L["ATLAS_STRING_MINLEVEL"] = "Nível Mínimo"
L["ATLAS_STRING_MINGEARLEVEL"] = "Nível Mínimo de Equipamento"

L["ATLAS_OPTIONS_BUTTON"] = "Opções"
L["ATLAS_OPTIONS_SHOWBUT"] = "Mostrar Botão no Minimapa"
L["ATLAS_OPTIONS_SHOWBUT_TIP"] = "Mostrar botão do Atlas ao redor do minimapa"
L["ATLAS_OPTIONS_SHOWWMBUT"] = "Mostrar Botão na janela do Mapa-Múndi"
L["ATLAS_OPTIONS_AUTOSEL"] = "Selecione automaticamente o Mapa da Instância"
L["ATLAS_OPTIONS_AUTOSEL_TIP"] = "Selecione automaticamente o Mapa da Instância, o Atlas vai detectar a sua localização para escolher o melhor mapa de instância para você."
L["ATLAS_OPTIONS_BUTPOS"] = "Poisção do botão"
L["ATLAS_OPTIONS_LOCK"] = "Travar a janela do Atlas"
L["ATLAS_OPTIONS_LOCK_TIP"] = "Alternar bloqueio/desbloqueio da janela do Atlas"
L["ATLAS_OPTIONS_TRANS"] = "Transparência"
L["ATLAS_OPTIONS_RCLICK"] = "Clique com o botão direito para ir para o mapa-múndi"
L["ATLAS_OPTIONS_RCLICK_TIP"] = "Ativar o clique com o botão direito na janela do Atlas para alternar para o Mapa-Múndi do WoW"
L["ATLAS_OPTIONS_RESETPOS"] = "Recarregar posição"
L["ATLAS_OPTIONS_ACRONYMS"] = "Exibir Siglas"
L["ATLAS_OPTIONS_ACRONYMS_TIP"] = "Exibe a sigla da instância nos detalhes do mapa"
L["ATLAS_OPTIONS_FRAME"] = "Janela do Atlas"
L["ATLAS_OPTIONS_FRAME_SMALL"] = "Janela pequena do Atlas"
L["ATLAS_OPTIONS_FRAME_LARGE"] = "Janela grande do Atlas"
L["ATLAS_OPTIONS_SCALE"] = "Escala da Janela do Atlas"
L["ATLAS_OPTIONS_BOSS_DESC"] = "Mostre a descrição do Chefe quando dsiponível"
L["ATLAS_OPTIONS_BOSS_POTRAIT"] = "Exibir o retrato do chefe quando disponível"
L["ATLAS_OPTIONS_BOSS_DESC_TIP"] = "Quando o mouse passar sobre o número do chefe, exibe a descrição do chefe quando as informações relativas estiverem disponíveis"
L["ATLAS_OPTIONS_BOSS_DESC_SCALE"] = "Escala da Dica do Mapa da Descrição do Chefe"
L["ATLAS_OPTIONS_BUTRAD"] = "Raio do Botão"
L["ATLAS_OPTIONS_CLAMPED"] = "Fixar janela à tela"
L["ATLAS_OPTIONS_CLAMPED_TIP"] = "Fixa a janela do Atlas à tela; desative para permitir que a janela do Atlas seja arrastada para fora da tela do jogo"
L["ATLAS_OPTIONS_CTRL"] = "Segure a tecla Ctrl para dicas"
L["ATLAS_OPTIONS_CTRL_TIP"] = "Ativa a exibição de texto das dicas de ferramenta ao segurar a tecla Ctrl e passar o mouse sobre as informações do mapa. Útil quando o texto é longo demais para ser exibido na janela"
L["ATLAS_OPTIONS_DONTSHOWAGAIN"] = "Não mostre a mesma informação novamente."
L["ATLAS_OPTIONS_CHECKMODULE"] = "Lembra sobre módulo(s)/plugin(s) ausente(s)"
L["ATLAS_OPTIONS_CHECKMODULE_TIP"] = "Ativa a verificação de módulos/plugin(s) do Atlas ausente(s) após o WoW ser carregado"
L["ATLAS_OPTIONS_COLORINGDROPDOWN"] = "Exibir menu suspenso de instâncias em cores"
L["ATLAS_OPTIONS_COLORINGDROPDOWN_TIP"] = "Com base no nível mínimo recomendado da instância e no nível do jogador, exibe a instância com cores de dificuldade"
L["ATLAS_OPTIONS_HEADER_DISPLAY"] = "Opções de Exibição"
L["ATLAS_OPTIONS_HEADER_ADDONCONFIG"] = "Configurações do Addon"
L["ATLAS_OPTIONS_MAXMENUITEMS"] = "Número Máximo de Itens do Menu"
L["ATLAS_OPTIONS_MAXMENUITEMS_TIP"] = "Configure o número máximo de itens do menu suspenso a serem exibidos antes de dividir em outra categoria de menu"
L["ATLAS_NO_MODULE_OR_PLUGIN"] = "|cffff66ffErro:|r O Atlas não conseguiu detectar nenhum módulo ou plugin de mapa instalado e ativado. Note que o próprio Atlas é apenas um navegador de mapas; você precisará instalar pelo menos um módulo ou plugin de mapa para poder visualizar os mapas."
L["ATLAS_NO_MODULE_OR_PLUGIN_NEW"] = "|cffffd200O Atlas precisa de um pacote de mapas|r\n\nO Atlas é um visualizador de mapas e não inclui mapas. Nenhum pacote de mapas ou plugin ativado foi detectado.\n\nPara visualizar mapas de Kalimdor e dos Reinos do Leste, instale este addon separadamente:\n|cff66ccffAtlas Kalimdor & Eastern Kingdoms|r\n\nOs nomes dos pacotes de mapas descrevem os mapas incluídos, não o cliente do WoW com o qual são compatíveis. Escolha o arquivo adequado para a sua versão do WoW.\n\nSe você já instalou um pacote de mapas, verifique se tanto o Atlas quanto o pacote estão ativados na lista de addons do seu personagem."
--L["ATLAS_MAP_PACK_GUIDE"] = "Map Pack Guide"
L["ATLAS_MAP_PACK_GUIDE_TEXT"] = "|cffffd2001. Escolha um pacote de mapas|r\n\nO Atlas é um visualizador de mapas e não inclui mapas. Instale pelo menos um pacote de mapas ou plugin compatível para visualizar mapas.\n\nAcesse a página \"Atlas Map Packs and Plugins\" usando o endereço abaixo. Lá você encontrará links para baixar os pacotes disponíveis, instruções de instalação e dicas para solucionar problemas.\n\nPara visualizar mapas de Kalimdor e dos Reinos do Leste, escolha:\n|cff66ccffAtlas Kalimdor & Eastern Kingdoms|r\nEste pacote de mapas se chamava anteriormente Atlas Classic WoW.\n\n|cffffd2002. Escolha o download adequado para sua versão do WoW|r\n\nOs nomes dos pacotes de mapas descrevem os mapas incluídos, não o cliente do WoW com o qual são compatíveis. Confira os arquivos disponíveis de cada projeto e escolha um download compatível com seu cliente e sua versão do jogo.\n\nVocê só precisa instalar os pacotes que contêm os mapas que deseja usar.\n\n|cffffd2003. Ative o Atlas e o pacote de mapas|r\n\nSe o WoW estiver em execução durante a instalação, reinicie o jogo ao terminar. Na lista de addons do seu personagem, verifique se tanto o Atlas quanto o pacote de mapas estão ativados.\n\n|cffffd200Os mapas ainda não aparecem?|r\n\nConsulte a seção de solução de problemas na página \"Atlas Map Packs and Plugins\". Ao relatar um problema, informe sua versão do WoW, a versão do Atlas, os nomes e as versões dos pacotes de mapas instalados e quaisquer mensagens de erro de Lua."
L["ATLAS_MAP_PACK_GUIDE_URL_LABEL"] = "Downloads de pacotes de mapas e guia de instalação:"
L["ATLAS_MAP_PACK_GUIDE_COPY_HINT"] = "Clique no endereço para selecioná-lo, depois copie e cole no seu navegador."
L["ATLAS_BUTTON_CLOSE"] = "Fechar"
L["ATLAS_LDB_HINT"] = "Clique com o botão esquerdo para abrir o Atlas.\nClique com o botão direito para abrir as opções do Atlas."
L["ATLAS_MINIMAPLDB_HINT"] = "Clique com o botão esquerdo para abrir o Atlas.\nClique com o botão direito para as opções do Atlas.\nClique com o botão esquerdo e arraste para mover este botão."

L["ATLAS_OPTIONS_CATDD"] = "Organize os Mapas de Instâncias por:"
L["ATLAS_DDL_CONTINENT"] = "Continente"	-- Sort Instance Maps by: Continent

-- Continent
L["ATLAS_DDL_CONTINENT_EASTERN"] = "Masmorras dos Reinos do Leste"
L["ATLAS_DDL_CONTINENT_KALIMDOR"] = "Masmorras de Kalimdor"
L["ATLAS_DDL_CONTINENT_OUTLAND"] = "Masmorras de Terralém"
L["ATLAS_DDL_CONTINENT_NORTHREND"] = "Masmorras de Nortúndria"
L["ATLAS_DDL_CONTINENT_DEEPHOLM"] = "Masmorras de Geodomo"
L["ATLAS_DDL_CONTINENT_PANDARIA"] = "Instâncias de Pandaria"
L["ATLAS_DDL_CONTINENT_DRAENOR"] = "Instâncias de Draenor"
L["ATLAS_DDL_CONTINENT_BROKENISLES"] = "Instâncias das Ilhas Partidas"
L["ATLAS_DDL_CONTINENT_BROKENISLES1"] = "Masmorras das Ilhas Partidas"
L["ATLAS_DDL_CONTINENT_BROKENISLES2"] = "Raides das Ilhas Partidas"
L["ATLAS_DDL_CONTINENT_KULTIRAS"] = "Instâncias de Kul Tiras"
L["ATLAS_DDL_CONTINENT_ZANDALAR"] = "Instâncias de Zandalar"
L["ATLAS_DDL_CONTINENT_NAZJATAR"] = "Instâncias de Nazjatar"
--L["ATLAS_DDL_CONTINENT_DRAGONISLES"] = "Dragon Isles Instances"
--L["ATLAS_DDL_CONTINENT_KHAZALGAR"] = "Khaz Algar Instances"

-- Level
L["ATLAS_DDL_LEVEL"] = "Nível"		-- Sort Instance Maps by: Level
-- BCC / prior to new level range
L["ATLAS_DDL_LEVEL_10TO20"] = "Instâncias de Nível 10-20"
L["ATLAS_DDL_LEVEL_20TO40"] = "Instâncias de Nível 20-40"
L["ATLAS_DDL_LEVEL_40TO60"] = "Instâncias de Nível 40-60"
L["ATLAS_DDL_LEVEL_60TO70"] = "Instâncias de Nível 60-70"
L["ATLAS_DDL_LEVEL_70TO80"] = "Instâncias de Nível 70-80"
L["ATLAS_DDL_LEVEL_80TO85"] = "Instâncias de Nível 80-85"
L["ATLAS_DDL_LEVEL_85TO90"] = "Instâncias de Nível 85-90"
L["ATLAS_DDL_LEVEL_90TO100"] = "Instâncias de Nível 90-100"
L["ATLAS_DDL_LEVEL_100PLUS"] = "Instâncias de Nível 100+"
L["ATLAS_DDL_LEVEL_100TO110"] = "Instâncias de Nível 100-110"
L["ATLAS_DDL_LEVEL_110PLUS"] = "Instâncias de Nível 110+"
L["ATLAS_DDL_LEVEL_110TO120"] = "Instâncias de Nível 110-120"
L["ATLAS_DDL_LEVEL_120PLUS"] = "Instâncias de Nível 120+"
L["ATLAS_DDL_LEVEL_120TO130"] = "Instâncias de Nível 120-130"
L["ATLAS_DDL_LEVEL_130PLUS"] = "Instâncias de Nível 130+"
-- Retail / new level range
L["ATLAS_DDL_LEVEL_UNDER30"] = "Instâncias abaixo do nível 30"
L["ATLAS_DDL_LEVEL_UNDER45"] = "Instâncias abaixo do Nível 45"
L["ATLAS_DDL_LEVEL_10TO30"] = "Instâncias de Nível 10-30"
L["ATLAS_DDL_LEVEL_30TO35"] = "Instâncias de Nível 30-35"
L["ATLAS_DDL_LEVEL_35TO40"] = "Instâncias de Nível 35-40"
L["ATLAS_DDL_LEVEL_40TO45"] = "Instâncias de Nível 40-45"
L["ATLAS_DDL_LEVEL_45TO50"] = "Instâncias de Nível 45-50"
L["ATLAS_DDL_LEVEL_45TO60"] = "Instâncias de Nível 45-60"
L["ATLAS_DDL_LEVEL_50TO60"] = "Instâncias de Nível 50-60"
L["ATLAS_DDL_LEVEL_60PLUS"] = "Instâncias de Nível 60+"

L["ATLAS_DDL_PARTYSIZE"] = "Tamanho do Grupo"	-- Sort Instance Maps by: Party Size
L["ATLAS_DDL_PARTYSIZE_5"] = "Instâncias para 5 jogadores"
L["ATLAS_DDL_PARTYSIZE_10"] = "Instâncias para 10 jogadores"
L["ATLAS_DDL_PARTYSIZE_20TO40"] = "Instâncias para 20-40 jogadores"

-- Expansion
L["ATLAS_DDL_EXPANSION"] = "Expansão"	-- Sort Instance Maps by: Expansion
L["ATLAS_DDL_EXPANSION_OLD"] = "Instâncias do Velho Mundo"
L["ATLAS_DDL_EXPANSION_BC"] = "Masmorras de Burning Crusade"
L["ATLAS_DDL_EXPANSION_WOTLK"] = "Instância de Wrath of the Lich King"
L["ATLAS_DDL_EXPANSION_CATA"] = "Masmorras do Cataclisma"
L["ATLAS_DDL_EXPANSION_MOP"] = "Instâncias de Mists of Pandaria"
L["ATLAS_DDL_EXPANSION_WOD"] = "Instâncias de Warlords of Draenor"
L["ATLAS_DDL_EXPANSION_LEGION"] = "Instâncias de Legion"
L["ATLAS_DDL_EXPANSION_LEGION1"] = "Masmorras de Legion"
L["ATLAS_DDL_EXPANSION_LEGION2"] = "Raides de Legion"
L["ATLAS_DDL_EXPANSION_BFA"] = "Instâncias de Battle for Azeroth"
L["ATLAS_DDL_EXPANSION_SHADOWLANDS"] = "Instâncias de Shadowlands"
--L["ATLAS_DDL_EXPANSION_DRAGONFLIGHT"] = "Dragonflight Instances"
--L["ATLAS_DDL_EXPANSION_THEWARWITHIN"] = "The War Within Instances"
--L["ATLAS_DDL_EXPANSION_MIDNIGHT"] = "Midnight Instances"

L["ATLAS_DDL_TYPE"] = "Tipo"			-- -- Sort Instance Maps by: Map Type
L["ATLAS_DDL_TYPE_INSTANCE"] = "Instâncias"
L["ATLAS_DDL_TYPE_ENTRANCE"] = "Entradas"

L["ATLAS_INSTANCE_BUTTON"] = "Instância"
L["ATLAS_ENTRANCE_BUTTON"] = "Entrada"
L["ATLAS_SEARCH_UNAVAIL"] = "Busca Indisponível"

L["ATLAS_DEP_MSG1"] = "O Atlas detectou módulo(s) desatualizado(s)."
L["ATLAS_DEP_MSG2"] = "Ele/Eles foram desativados para este personagem"
L["ATLAS_DEP_MSG3"] = "Exclua-o(s) da sua pasta AddOns e instale a versão mais recente. Lista de plugin(s)/módulo(s)/addon(s) desatualizado(s):"
L["ATLAS_DEP_MSG4"] = "Depois de instalar as versões mais recentes, não se esqueça de ativá-las na lista de addons."
L["ATLAS_DEP_OK"] = "Ok!"

L["ATLAS_INFO"] = "Informações do Atlas"

L["ATLAS_INFO_12200"] = "Devido à preocupação com o aumento do tamanho dos arquivos do addon, movemos parte de nossos mapas de masmorras e plugins incorporados para pacotes de addon separados. Usuários que baixam nossos addons de alguns dos sites de jogos mais conhecidos podem receber apenas nosso addon principal, que inclui apenas a função principal do Atlas e os mapas da última expansão do WoW. Se você também quiser ver todos os mapas das expansões antigas e todos os plugins do Atlas feitos por nós, será necessário baixá-los e instalá-los separadamente. Leia o tópico do fórum abaixo para mais informações: |cff6666ffhttps://atlasmods.github.io/pt-br/map-packs/|cffffffff\n Ou visite nosso site para ver onde fazer o download: |cff6666ffhttps://atlasmods.github.io/|cffffffff"
L["ATLAS_INFO_12201"] = "Criamos um novo plugin - |cff6666ffAtlas Scenarios|cffffffff, para fornecer os mapas dos Novos Cenários introduzidos no WoW 5.0. Confira nosso site para mais detalhes e não se esqueça de baixá-lo/instalá-lo separadamente. |cff6666ffhttps://atlasmods.github.io/|cffffffff"

L["ATLAS_MISSING_MODULE"] = "O Atlas detectou alguns módulo(s)/plugin(s) ausente(s). Pode ser que você tivesse módulo(s)/plugin(s) desatualizado(s) que foram desativados pelo Atlas. Se você já instalou todas as versões mais recentes, vá à lista de addons para verificar se todos estão ativados. Se tiver certeza de que não precisa desses módulo(s)/plugin(s) \"ausente(s)\" e não quiser ver esta mensagem novamente, você pode ir ao painel de opções para desativar a notificação. Lista de módulo(s)/plugin(s) ausente(s):"
L["ATLAS_OPEN_ADDON_LIST"] = "Abra a lista de addons"

L["ATLAS_OPEN_ACHIEVEMENT"] = "Clique para abrir os detalhes da conquista"
L["ATLAS_OPEN_ADVENTURE"] = "Clique para abrir a janela do Diário de Aventuras"
L["ATLAS_CLICK_TO_OPEN"] = "Clique para abrir a janela do mapa do Atlas."
L["ATLAS_OPEN_WOWMAP_WINDOW"] = "Clique para abrir a janela do Mapa do Diário de Aventuras"
L["ATLAS_OPEN_ATLASLOOT_WINDOW"] = "Clique para abrir a janela do AtlasLoot"
L["ATLAS_ROPEN_ATLASLOOT_WINDOW"] = "Clique com o botão direito para abrir a janela do AtlasLoot"
L["ATLAS_CLOSE_ATLASLOOT_WINDOW"] = "Clique com o botão direito para fechar a janela do AtlasLoot"
L["ATLAS_COLLAPSE_BUTTON"] = "Clique para fechar o painel de legendas do Atlas."
L["ATLAS_EXPAND_BUTTON"] = "Clique para abrir o painel de legendas do Atlas."
L["ATLAS_TOGGLE_LOOT"] = "Clique com o botão direito para alternar o painel de saque"
L["ATLAS_REOPEN_LOOT_AGAIN"] = "Por favor, reabra a janela de saque para recarregar"

L["Scale and Transparency"] = "Escala e Transparência"

L["Click to open the corresponding World Map"] = "Clique para abrir o mapa-múndi correspondente"
--L["Cannot open the AddOns window during combat."] = "Cannot open the AddOns window during combat."
--L["AddonList frame is not available."] = "AddonList frame is not available."

L["About"] = "Sobre"
L["Authors"] = "Autores"
L["Options"] = "Opções"
L["Addon Info"] = "Informações do addon"
L["CREDITS"] = "Créditos"
L["CREDIT_DESC"] = "Agradecimentos especiais aos seguintes colaboradores, incluindo nossos antigos autores, tradutores, artistas e todos os demais apoiadores."
L["EXT_RES"] = "Recursos externos"
L["GITHUB"] = "GitHub"
L["GITHUB_DESC"] = "Código-fonte do Atlas"
L["ISSUE_TRACKER"] = "Rastreador de problemas"
L["ISSUE_TRACKER_DESC"] = "Informe erros, sugestões de melhorias ou dúvidas aqui:"
L["WEBSITE"] = "Site"
L["WEBSITE_DESC"] = "Para obter ajuda com a instalação, guias e solução de problemas, visite o site do Atlas"

--************************************************
-- Zone Names, Acronyms, and Common Strings
--************************************************

--Common strings
L["East"] = "Leste"
L["North"] = "Norte"
L["South"] = "Sul"
L["West"] = "Oeste"
L["%s Instances"] = "Instâncias de %s" 	-- Legion Instances
L["%s Dungeons"] = "Masmorras de %s"	-- Legion Dungeons
L["%s Raids"] = "Raides de %s"		-- Legion Raids
L[" 1/2"] = "1/2"
L[" 2/2"] = "2/2"
L["Item: "] = "Item: "

--World Events, Festival
L["Brewfest"] = "CervaFest"
L["Hallow's End"] = "Noturnália"
L["Love is in the Air"] = "O Amor Está No Ar"
L["Lunar Festival"] = "Festival da Lua"
L["Midsummer Festival"] = "Festival do Solstício"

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
L["R-SBracket"] = "]\n"
L["L-DQuote"] = "“"
L["R-DQuote"] = "“"
L["Adult"] = "Adulto"
L["AKA"] = "Conhecido como" -- As Known As
L["Arcane Container"] = "Recipiente Arcano"
L["Arms Warrior"] = "Guerreiro Armas"
L["Attunement Required"] = "Harmonização necessária"
L["Back"] = "Traseiro"
L["Basement"] = "Porão"
L["Blacksmithing Plans"] = "Instruções de Ferraria"
L["Child"] = "Criança"
L["Connection"] = "Conexão"
L["Elevator"] = "Elevador"
L["End"] = "Fim"
L["Engineer"] = "Engenheiro"
L["Entrance"] = "Entrada"
L["Event"] = "Evento"
L["Exalted"] = "Exaltado"
L["Exit"] = "Saída"
L["Fourth Stop"] = "Quarta Parada"
L["Front"] = "Frente"
L["Ghost"] = "Fantasma"
L["Graveyard"] = "Cemitério"
L["Heroic"] = "Heróico"
L["Mythic"] = "Mítico"
L["Holy Paladin"] = "Paladino Sagrado"
L["Holy Priest"] = "Sacerdote Sagrado"
L["Imp"] = "Diabrete"
L["Key"] = "Chave"
L["Lower"] = "Inferior"
L["Meeting Stone"] = "Pedra de Encontro"
L["Middle"] = "Meio"
L["Moonwell"] = "Poço Lunar"
L["Optional"] = "Opcional"
L["Orange"] = "Laranja"
L["Outside"] = "Fora"
L["Portal"] = "Portal"
L["Portal to %s"] = "Portal para %s"
L["Protection Warrior"] = "Guerreiro Proteção"
L["Purple"] = "Roxo"
L["Random"] = "Aleatório"
L["Rare"] = "Raro"
L["Repair"] = "Reparar"
L["Retribution Paladin"] = "Paladino Retribuição"
L["Rewards"] = "Recompensas"
L["Stairs"] = "Escadas"
L["Stairs to %s"] = "Escadas para %s"
L["Second Stop"] = "Segunda Parada"
L["Shadow Priest"] = "Sacerdote Sombrio"
L["Spawn Point"] = "Ponto de aparecimento"
L["Start"] = "início"
L["Summon"] = "Evocação"
L["Teleporter"] = "Teletransportador"
L["Teleporter destination"] = "Destino do teletransportador"
L["Third Stop"] = "Terceira Parada"
L["Top"] = "Topo"
L["Tunnel"] = "Túnel"
L["Underwater"] = "Subaquático"
L["Upper"] = "Superior"
L["Upper floor"] = "Andar superior"
L["Varies"] = "Varia"
L["Wanders"] = "Vagueia"
L["Wave 5"] = "Onda 5"
L["Wave 6"] = "Onda 6"
L["Wave 10"] = "Onda 10"
L["Wave 12"] = "Onda 12"
L["Wave 18"] = "Onda 18"
L["MapsNotFound"] = "A instância selecionada atualmente não possui uma imagem de mapa correspondente associada. Certifique-se de ter instalado o(s) módulo(s) de mapa do Atlas correspondente(s)."
L["PossibleMissingModule"] = "É provável que este mapa seja deste módulo:"
L["Transport"] = "Transporte"
L["Profile Options"] = "Opções de Perfil"

--Map sections
L["MapA"] = "[A]" -- For example: Shado-Pan Monastery [A]
L["MapB"] = "[B]"
L["MapC"] = "[C]"
L["MapD"] = "[D]"
L["MapE"] = "[E]"
L["MapF"] = "[F]"
L["MapG"] = "[G]"
L["MapH"] = "[H]"
L["MapI"] = "[I]"
L["MapJ"] = "[J]"

--************************************************
-- Instance Entrance Maps
--************************************************
--Blackrock Mountain (Entrance)
L["Bodley"] = "Bodley"
L["Lothos Riftwaker"] = "Lothos Fendespéril"
L["Orb of Command"] = "Orbe de Comando"
L["Scarshield Quartermaster <Scarshield Legion>"] = "Intendente do Escudo Marcado <Legião do Escudo Marcado>"
L["The Behemoth"] = "O Beemote"

--Caverns of Time (Entrance)
L["Steward of Time <Keepers of Time>"] = "Administrador do Tempo <Defensores do Tempo>"
L["Alexston Chrome <Tavern of Time>"] = "Aleixo Cromo <Taberna do Tempo>"
L["Yarley <Armorer>"] = "Yarley <Armoraria>"
L["Bortega <Reagents & Poison Supplies>"] = "Bortega <Venenos e Reagentes>"
L["Alurmi <Keepers of Time Quartermaster>"] = "Alurmi <Intendente dos Defensores do Tempo>"
L["Galgrom <Provisioner>"] = "Galgrom <Fornecedor>"
L["Zaladormu"] = "Zaladormu"
L["Soridormi <The Scale of Sands>"] = "Soridormi <A Escama das Areias>"
L["Arazmodu <The Scale of Sands>"] = "Arazmodu <A Escama das Areias>"
L["Andormu <Keepers of Time>"] = "Andormu <Defensores do Tempo>"
L["Nozari <Keepers of Time>"] = "Nozari <Defensores do Tempo>"
L["Anachronos <Keepers of Time>"] = "Anacronos"

-- What's New notification (Modules/WhatsNew.lua, Data/WhatsNew.lua)
L["WHATSNEW_TITLE"] = "Novidades do Atlas"
L["WHATSNEW_STATUS"] = "Versão do Atlas: %s"
L["WHATSNEW_DONT_SHOW_AGAIN"] = "Não mostrar novamente"
L["WHATSNEW_REMIND_LATER"] = "Lembrar mais tarde"
L["WHATSNEW_REOPEN_HINT"] = "Você pode reabrir esta janela na página do Atlas nas configurações de addons."
L["WHATSNEW_NOTHING"] = "Não há notas de lançamento para o seu cliente do jogo."
L["WHATSNEW_OPTIONS_ENABLE"] = "Mostrar novidades após as atualizações do Atlas"
L["WHATSNEW_OPTIONS_ENABLE_TIP"] = "Mostra os novos recursos uma vez quando você entra com uma nova versão do Atlas."
L["WHATSNEW_OPTIONS_SHOW_TIP"] = "Mostra as notas de lançamento aplicáveis ao seu cliente do jogo."
-- Notice "2026-12-map-modules" (Atlas v1.55.01), see Data/WhatsNew.lua
L["WHATSNEW_2026_12_TITLE"] = "Atualização de dezembro de 2026"
L["WHATSNEW_2026_12_RELEASE_NOTES"] = "Agora o Atlas mostra uma janela de novidades após uma atualização. Escolha \"Não mostrar novamente\" para ocultar as notas desta versão ou \"Lembrar mais tarde\" para vê-las novamente no próximo login."
L["WHATSNEW_2026_12_NEW_MAP_MODULES"] = "Lançamos novos módulos de mapas para as expansões Shadowlands, Dragonflight, The War Within e Midnight.\nPesquise os seguintes nomes de addons no CurseForge e instale-os para acessar os novos mapas:\n* Atlas Shadowlands\n* Atlas Dragonflight\n* Atlas The War Within\n* Atlas Midnight"
end

