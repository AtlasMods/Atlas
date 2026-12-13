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

-- ----------------------------------------------------------------------------
-- Core functionality for the Atlas addon
-- ----------------------------------------------------------------------------

local _G                                                  = getfenv(0)
local pairs, select, type, unpack, next                   = pairs, select, type, unpack, next
local string, table, math, tonumber                       = string, table, math, tonumber

local strfind, strsub, format, gsub, strlower, strgmatch  = string.find, string.sub, string.format, string.gsub, string.lower, string.gmatch
local strlen, strtrim                                     = string.len, string.trim
local tinsert, tsort                                      = table.insert, table.sort

local C_AddOns                                            = _G.C_AddOns
local GetAddOnInfo, GetAddOnEnableState, GetAddOnMetadata = C_AddOns.GetAddOnInfo, C_AddOns.GetAddOnEnableState, C_AddOns.GetAddOnMetadata
local C_Item                                              = _G.C_Item
local GetItemInfo                                         = C_Item.GetItemInfo
local C_EncounterJournal                                  = _G.C_EncounterJournal
local GetSectionInfo, GetSectionIconFlags                 = C_EncounterJournal.GetSectionInfo, C_EncounterJournal.GetSectionIconFlags
local EJ_GetCreatureInfo                                  = _G.EJ_GetCreatureInfo

local C_SpecializationInfo                                = _G.C_SpecializationInfo
local GetSpecialization                                   = C_SpecializationInfo.GetSpecialization
local GetSpecializationRole                               = _G.GetSpecializationRole

local UnitLevel                                           = _G.UnitLevel
local GetLFGDungeonInfo                                   = _G.GetLFGDungeonInfo
local GetAverageItemLevel                                 = _G.GetAverageItemLevel

local C_Map                                               = _G.C_Map
local GetMapInfo, GetMapArtLayers                         = C_Map.GetMapInfo, C_Map.GetMapArtLayers

local C_Seasons                                           = _G.C_Seasons

local FOLDER_NAME, private                                = ...
---@cast private AtlasNamespace

local LibStub                                             = _G.LibStub

local addon                                               = LibStub("AceAddon-3.0"):GetAddon(private.addon_name)
---@cast addon AtlasAddon

addon.constants                                           = private.constants
addon.Client                                              = private.Client
addon.Templates                                           = private.Templates
addon.Fonts                                               = private.Fonts
addon.Name                                                = FOLDER_NAME
local _, locName, notes                                   = GetAddOnInfo(addon.Name)
addon.LocName                                             = locName
addon.Notes                                               = notes
-- ToC Metadata
addon.Version                                             = GetAddOnMetadata(addon.Name, "Version")
addon.UpdateDate                                          = GetAddOnMetadata(addon.Name, "X-Date")
addon.Author                                              = GetAddOnMetadata(addon.Name, "Author")
addon.Credits                                             = GetAddOnMetadata(addon.Name, "X-Credits")
_G.Atlas                                                  = addon

local L                                                   = LibStub("AceLocale-3.0"):GetLocale(private.addon_name)
local AceDB                                               = LibStub("AceDB-3.0")
-- UIDropDownMenu
local LibDD                                               = LibStub:GetLibrary("LibUIDropDownMenu-4.0")

local profile


-- Minimap button with LibDBIcon-1.0
local LDB = LibStub("LibDataBroker-1.1"):NewDataObject("Atlas", {
	type = "launcher",
	text = L["ATLAS_TITLE"],
	icon = "Interface\\WorldMap\\WorldMap-Icon",
	OnClick = function(_, button)
		if button == "LeftButton" then
			Atlas_Toggle()
		elseif button == "RightButton" then
			addon:OpenOptions()
		end
	end,
	OnTooltipShow = function(tooltip)
		if not tooltip or not tooltip.AddLine then return end
		tooltip:AddLine("|cffffffff"..ATLAS_TITLE)
		tooltip:AddLine(ATLAS_LDB_HINT)
	end
})

local minimapButton = LibStub("LibDBIcon-1.0")

function Atlas_ButtonToggle2()
	profile.minimap.hide = not profile.minimap.hide
	Atlas_ButtonToggle()
end

function Atlas_ButtonToggle()
	if profile.minimap.hide then
		minimapButton:Hide("Atlas")
	else
		minimapButton:Show("Atlas")
	end
end

local function debug(info)
	if (ATLAS_DEBUGMODE) then
		DEFAULT_CHAT_FRAME:AddMessage(L["ATLAS_TITLE"]..L["Colon"]..info)
	end
end

-- Below to temporarily create a table to store the core map's data
-- in order to identify the dropdown's zoneID is belonging to the
-- core Atlas or plugins
local Atlas_CoreMapsKey = {}
local Atlas_CoreMapsKey_Index = 0
local registeredModules = {}

---@param name string
---@param myCategory string
---@param myData table
---@param myNPCData table?
function addon:RegisterPlugin(name, myCategory, myData, myNPCData)
	ATLAS_PLUGINS[name] = {}
	local i = #Atlas_MapTypes + 1
	Atlas_MapTypes[i] = ATLAS_PLUGINS_COLOR..myCategory -- Plugin category name to be added with green color, and then added to array

	for k, v in pairs(myData) do
		tinsert(ATLAS_PLUGINS[name], k)
		AtlasMaps[k] = v
	end

	tinsert(ATLAS_PLUGIN_DATA, myData)
	ATLAS_PLUGIN_MENUS = ATLAS_PLUGIN_MENUS + 1

	if (myNPCData) then
		for k, v in pairs(myNPCData) do
			AtlasMaps_NPC_DB[k] = v
		end
	end

	if (ATLAS_OLD_TYPE and ATLAS_OLD_TYPE <= ATLAS_MODULE_MENUS + #Atlas_MapTypes) then
		profile.options.dropdowns.module = ATLAS_OLD_TYPE
		profile.options.dropdowns.zone = ATLAS_OLD_ZONE
	end

	addon:PopulateDropdowns()
	addon:RefreshMap()
end

---@param moduleKey string
function addon:RegisterModule(moduleKey)
	if registeredModules[moduleKey] then
		return
	end

	local module = addon:GetModule(moduleKey)
	---@cast module AtlasDataModule?
	if not module or not module.db then
		return
	end

	local dropdowns = addon.dropdowns
	-- register module map tables
	if (module.db.AtlasMaps) then
		for k, v in pairs(module.db.AtlasMaps) do
			AtlasMaps[k] = v
			Atlas_CoreMapsKey[Atlas_CoreMapsKey_Index] = k
			Atlas_CoreMapsKey_Index = Atlas_CoreMapsKey_Index + 1
		end
	end
	-- register module maps' coords
	if (module.db.AtlasMaps_NPC_DB) then
		for k, v in pairs(module.db.AtlasMaps_NPC_DB) do
			AtlasMaps_NPC_DB[k] = v
		end
	end
	-- register module maps' dropdowns order
	if (module.db.DropDownLayouts_Order) then
		for k_cat, v_cat in pairs(module.db.DropDownLayouts_Order) do
			if (not dropdowns.DropDownLayouts_Order[k_cat]) then
				dropdowns.DropDownLayouts_Order[k_cat] = v_cat
			else
				for i = 1, #module.db.DropDownLayouts_Order[k_cat] do
					local v = module.db.DropDownLayouts_Order[k_cat][i]
					if (not tContains(dropdowns.DropDownLayouts_Order[k_cat], v)) then
						tinsert(dropdowns.DropDownLayouts_Order[k_cat], v)
					end
				end
			end
		end
	end
	-- register module maps' dropdowns menus
	if (module.db.DropDownLayouts) then
		for k_cat, v_cat in pairs(module.db.DropDownLayouts) do
			if (not dropdowns.DropDownLayouts[k_cat]) then
				dropdowns.DropDownLayouts[k_cat] = v_cat
			else
				for k_scat, v_scat in pairs(module.db.DropDownLayouts[k_cat]) do
					if (not dropdowns.DropDownLayouts[k_cat][k_scat]) then
						dropdowns.DropDownLayouts[k_cat][k_scat] = v_scat
					else
						for i = 1, #module.db.DropDownLayouts[k_cat][k_scat] do
							local v = module.db.DropDownLayouts[k_cat][k_scat][i]
							if (not tContains(dropdowns.DropDownLayouts[k_cat][k_scat], v)) then
								tinsert(dropdowns.DropDownLayouts[k_cat][k_scat], v)
							end
						end
					end
				end
			end
		end
	end
	-- register module maps' associations
	for k_table in pairs(addon.assocs) do
		if (module.db[k_table]) then
			for ka, va in pairs(module.db[k_table]) do
				if (addon.assocs[k_table][ka]) then
					if (type(addon.assocs[k_table][ka]) == "table") then
						for i = 1, #addon.assocs[k_table][ka] do
							local v = module.db[k_table][ka][i]
							if (not tContains(addon.assocs[k_table][ka], v)) then
								tinsert(addon.assocs[k_table][ka], v)
							end
						end
					end
				else
					addon.assocs[k_table][ka] = va
				end
			end
		end
	end
	ATLAS_MODULE_MENUS = ATLAS_MODULE_MENUS + 1
	registeredModules[moduleKey] = true
	addon:RefreshPendingItemTitles()
	addon:RefreshPendingCreatureNames()
	addon:PopulateDropdowns()
	addon:RefreshMap()
end

local function bossButtonCleanUp(button)
	button:SetID(0)
	button.encounterID = nil
	button.instanceID = nil
	button.overviewDescription = nil
	button.roleOverview = nil
	button.achievementID = nil
	button.tooltiptitle = nil
	button.tooltiptext = nil
	button.link = nil
	button.displayInfo = nil
	button.name = nil
	button.id = nil
	button.description = nil
	button.uiModelSceneID = nil
	if (button.bgImage) then button.bgImage:SetTexture(nil) end
	if (button.TaxiImage) then button.TaxiImage:SetTexture(nil) end
end

local function bossButtonUpdate(button, encounterID, instanceID, b_iconImage, moduleData)
	-- Mists Classic and Retail encounter journal handling
	if (ATLAS_HAS_EJ) then
		-- Proceed with encounter journal handling

		local rolesByFlag = {
			[0] = "TANK",
			[1] = "DAMAGER",
			[2] = "HEALER"
		}

		button:SetID(encounterID)
		button.encounterID = encounterID
		if (instanceID and instanceID ~= 0) then
			button.instanceID = instanceID
		end
		button.AtlasModule = moduleData or nil

		local ejbossname, description, _, rootSectionID, link = EJ_GetEncounterInfo(encounterID)
		if (ejbossname) then
			button.tooltiptitle = ejbossname
			button.tooltiptext = description
			button.link = link

			local sectionInfo = GetSectionInfo(rootSectionID)
			--[[
			Name = "EncounterJournalSectionInfo",
			Type = "Structure",
			Fields =
			{
				{ Name = "spellID", Type = "number", Nilable = false },
				{ Name = "title", Type = "string", Nilable = false },
				{ Name = "description", Type = "string", Nilable = true },
				{ Name = "headerType", Type = "number", Nilable = false },
				{ Name = "abilityIcon", Type = "number", Nilable = false },
				{ Name = "creatureDisplayID", Type = "number", Nilable = false },
				{ Name = "uiModelSceneID", Type = "number", Nilable = false },
				{ Name = "siblingSectionID", Type = "number", Nilable = true },
				{ Name = "firstChildSectionID", Type = "number", Nilable = true },
				{ Name = "filteredByDifficulty", Type = "bool", Nilable = false },
				{ Name = "link", Type = "string", Nilable = false },
				{ Name = "startsOpen", Type = "bool", Nilable = false },
			},
			]]
			if (sectionInfo and addon:EncounterJournal_IsHeaderTypeOverview(sectionInfo.headerType)) then
				button.overviewDescription = sectionInfo.description or nil
				local nextSectionID = sectionInfo.firstChildSectionID or nil

				local spec, role

				spec = GetSpecialization()
				if (spec) then
					role = GetSpecializationRole(spec)
				else
					role = "DAMAGER"
				end

				local i = 1
				while nextSectionID do
					local flag1 = GetSectionIconFlags(nextSectionID)
					sectionInfo = GetSectionInfo(nextSectionID)
					if (role == rolesByFlag[flag1]) then
						local str = gsub(sectionInfo.description, "$bullet;", "- ")
						button.roleOverview = "|cffffffff"..sectionInfo.title.."|r".."\n"..str
						break
					end
					i = i + 1
					nextSectionID = sectionInfo.firstChildSectionID
				end
			end

			if (b_iconImage) then
				local id, name, creature_description, displayInfo, iconImage, uiModelSceneID = EJ_GetCreatureInfo(1, encounterID)
				button.name = name
				button.id = id
				button.displayInfo = displayInfo
				button.description = creature_description
				button.uiModelSceneID = uiModelSceneID
				if (iconImage) then
					SetPortraitTextureFromCreatureDisplayID(button.bgImage, displayInfo)
				end
				if button.DefeatedOverlay then
					local complete = C_EncounterJournal.IsEncounterComplete(encounterID);
					button.DefeatedOpacity:SetShown(complete);
					button.DefeatedOverlay:SetShown(complete);
					button.bgImage:SetDesaturation(complete and 0.7 or 0);
				end
			end
		end
	end
end

local function parse_entry_strings(typeStr, id, preStr, index, lineplusoffset)
	if (typeStr == "item") then
		local itemID = id
		local itemName = GetItemInfo(itemID)
		itemName = itemName or GetItemInfo(itemID) or preStr or ""
		if (itemName) then _G["AtlasEntry"..index.."_Text"]:SetText(ATLAS_SCROLL_LIST[lineplusoffset]..itemName); end
	end
end

function addon:ScrollBar_Update()
	local zoneID = ATLAS_DROPDOWNS[profile.options.dropdowns.module] and ATLAS_DROPDOWNS[profile.options.dropdowns.module][profile.options.dropdowns.zone] or ATLAS_DROPDOWNS[1][1]
	local mapdata = AtlasMaps
	local base = mapdata[zoneID]

	GameTooltip:Hide()
	local lineplusoffset
	FauxScrollFrame_Update(AtlasScrollBar, ATLAS_CUR_LINES, ATLAS_NUM_LINES, 15)
	for i = 1, ATLAS_NUM_LINES do
		local button = _G["AtlasEntry"..i]
		if button then bossButtonCleanUp(button); end

		lineplusoffset = i + FauxScrollFrame_GetOffset(AtlasScrollBar)
		if (lineplusoffset <= ATLAS_CUR_LINES) then
			_G["AtlasEntry"..i.."_Text"]:SetText(ATLAS_SCROLL_LIST[lineplusoffset])
			if (ATLAS_SCROLL_ID[lineplusoffset]) then
				if (type(ATLAS_SCROLL_ID[lineplusoffset][1]) == "number") then
					local id = ATLAS_SCROLL_ID[lineplusoffset][1]
					bossButtonUpdate(button, ATLAS_SCROLL_ID[lineplusoffset][1], ATLAS_SCROLL_ID[lineplusoffset][2], false, base.Module or base.ALModule)
				elseif (type(ATLAS_SCROLL_ID[lineplusoffset][1]) == "string") then
					-- handling achievement
					local spos, epos = strfind(ATLAS_SCROLL_ID[lineplusoffset][1], "ac=")
					if (spos) then
						local achievementID, achievementStr
						achievementStr = strsub(ATLAS_SCROLL_ID[lineplusoffset][1], epos + 1)
						achievementID = tonumber(achievementStr)
						addon:AchievementButtonUpdate(button, achievementID)
					end
				else
				end

				if (ATLAS_SCROLL_ID[lineplusoffset][3] and ATLAS_SCROLL_ID[lineplusoffset][3] ~= "") then
					parse_entry_strings(ATLAS_SCROLL_ID[lineplusoffset][3], ATLAS_SCROLL_ID[lineplusoffset][1], ATLAS_SCROLL_ID[lineplusoffset][4], i, lineplusoffset)
					--[[ if (ATLAS_SCROLL_ID[lineplusoffset][3] == "item") then
						local itemID = ATLAS_SCROLL_ID[lineplusoffset][1]
						local itemName = GetItemInfo(itemID)
						itemName = itemName or GetItemInfo(itemID) or ATLAS_SCROLL_ID[lineplusoffset][4] or ""
						if (itemName) then _G["AtlasEntry"..i.."_Text"]:SetText(ATLAS_SCROLL_LIST[lineplusoffset]..itemName); end
					end ]]
				end
			end
			button:Show()
		elseif (button) then
			button:Hide()
		end
	end
end

---@param data table
---@param text string
---@return table
local function simpleSearch(data, text)
	if (strtrim(text or "") == "") then
		return data
	end
	local new = {}; -- Create a new table
	local i, v, n
	local search_text = strlower(text)
	search_text = search_text:gsub("([%^%$%(%)%%%.%[%]%+%-%?])", "%%%1")
	search_text = search_text:gsub("%*", ".*")
	local fmatch

	i, v = next(data, nil); -- The i is an index of data, v = data[i]
	n = 1 -- sequential write index into new{}, unrelated to data's (possibly non-numeric) key order
	while i do
		if (type(i) == "number") then
			fmatch = strgmatch(strlower(data[i][1]), search_text)()
			if (fmatch) then
				new[n] = {}
				new[n][1] = data[i][1]
				n = n + 1
			end
		end
		i, v = next(data, i); -- Get next index
	end
	return new
end

-- Removal of articles in map names (for proper alphabetic sorting)
-- For example: "The Deadmines" will become "Deadmines"
-- Thus it will be sorted under D and not under T
local function sanitizeName(text)
	text = strlower(text)
	if (AtlasSortIgnore) then
		for _, v in pairs(AtlasSortIgnore) do
			local fmatch = gmatch(text, v)()
			if (fmatch) and ((strlen(text) - strlen(fmatch)) <= 4) then
				return fmatch
			end
		end
	end
	return text
end

-- Comparator function for alphabetic sorting of maps
-- Yey, one function for everything
local function sortZonesAlpha(a, b)
	local aa = sanitizeName(AtlasMaps[a].ZoneName[1])
	local bb = sanitizeName(AtlasMaps[b].ZoneName[1])
	return aa < bb
end

function addon:PopulateDropdowns()
	local i = 1
	local catName = addon.dropdowns.DropDownLayouts_Order[profile.options.dropdowns.menuType]
	local subcatOrder = addon.dropdowns.DropDownLayouts_Order[catName]
	if (subcatOrder and type(subcatOrder) == "table") then
		tsort(subcatOrder)
		for n = 1, #subcatOrder, 1 do
			local subcatItems = addon.dropdowns.DropDownLayouts[catName][subcatOrder[n]]
			tsort(subcatItems, sortZonesAlpha)

			local q = ((#subcatItems - (#subcatItems % ATLAS_MAX_MENUITEMS)) / ATLAS_MAX_MENUITEMS) or 0
			for p = 0, q do
				ATLAS_DROPDOWNS[i + p] = {}
			end

			for k, v in pairs(subcatItems) do
				local q1 = (k - (k % ATLAS_MAX_MENUITEMS)) / ATLAS_MAX_MENUITEMS
				if v then tinsert(ATLAS_DROPDOWNS[i + q1], v) end
			end
			-- for p = 0, q do
			--     tsort(ATLAS_DROPDOWNS[i+p], sortZonesAlpha)
			-- end

			i = i + q + 1
		end
		--ATLAS_MODULE_MENUS = i - 1
	end

	if (ATLAS_PLUGIN_DATA) then
		for _, va in pairs(ATLAS_PLUGIN_DATA) do
			ATLAS_DROPDOWNS[i] = {}

			for kb, vb in pairs(va) do
				if (type(vb) == "table") then
					tinsert(ATLAS_DROPDOWNS[i], kb)
				end
			end

			tsort(ATLAS_DROPDOWNS[i], sortZonesAlpha)

			i = i + 1
		end
	end
end

local function isModuleOrPluginLoaded()
	if (ATLAS_MODULE_MENUS == 0 and ATLAS_PLUGIN_MENUS == 0) then
		local Popup = addon:GetModule("StaticPopup")
		---@cast Popup AtlasPopupModule
		Popup:ShowNoMapPack()

		LDB.OnTooltipShow = function(tooltip)
			if not tooltip or not tooltip.AddLine then return end
			tooltip:AddLine("|cffffffff"..L["ATLAS_TITLE"])
			tooltip:AddLine(L["ATLAS_NO_MODULE_OR_PLUGIN_NEW"])
		end
	end
end

-- Simple function to toggle the visibility of the Atlas frame
function Atlas_Toggle()
	isModuleOrPluginLoaded()
	if (ATLAS_MODULE_MENUS == 0 and ATLAS_PLUGIN_MENUS == 0) then return end
	if (AtlasFrameLarge:IsVisible()) then
		AtlasFrameLarge:Hide()
	elseif (ATLAS_SMALLFRAME_SELECTED) then
		if (AtlasFrameSmall:IsVisible()) then
			AtlasFrameSmall:Hide()
		else
			AtlasFrameSmall:Show()
		end
	else
		if (AtlasFrame:IsVisible()) then
			AtlasFrame:Hide()
		else
			AtlasFrame:Show()
		end
	end
end

function addon:Toggle()
	Atlas_Toggle()
end

local function checkInstanceHasGearLevel()
	if not GetLFGDungeonInfo then
		return false
	end
	local zoneID = ATLAS_DROPDOWNS[profile.options.dropdowns.module][profile.options.dropdowns.zone]
	if (not zoneID) then
		return false
	end
	local data = AtlasMaps
	local base = data[zoneID]

	local minGearLevel, minGearLevelH, minGearLevelM

	if (base.DungeonID) then
		_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, minGearLevel = GetLFGDungeonInfo(base.DungeonID)
	end
	if (base.DungeonHeroicID) then
		_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, minGearLevelH = GetLFGDungeonInfo(base.DungeonHeroicID)
	end
	if (base.DungeonMythicID) then
		_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, minGearLevelM = GetLFGDungeonInfo(base.DungeonMythicID)
	end

	local iLFGhasGearInfo = false
	if ((minGearLevel and minGearLevel ~= 0) or (minGearLevelH and minGearLevelH ~= 0) or (minGearLevelM and minGearLevelM ~= 0)) then
		iLFGhasGearInfo = true
	else
		iLFGhasGearInfo = false
	end

	return iLFGhasGearInfo
end

---@param color_array AtlasColor?
---@return string?
function addon:FormatColor(color_array)
	if (not color_array or type(color_array) ~= "table") then return; end
	if (not (color_array.r and color_array.g and color_array.b)) then return; end

	local colortag = format("|cff%02x%02x%02x", color_array.r * 255, color_array.g * 255, color_array.b * 255)
	return colortag
end

-- Calculate the dungeon difficulty based on the dungeon's level and player's level
-- Codes adopted from FastQuest_Classic
---@param minRecLevel number?
---@return AtlasColor
function addon:GetDungeonDifficultyColor(minRecLevel)
	local color = { r = 1.00, g = 1.00, b = 1.00 }
	if (not minRecLevel) then
		return color
	end

	local greenLevel = addon:GetQuestLevelRange()
	local lDiff = minRecLevel - UnitLevel("player")
	if (lDiff >= 0) then
		for i = 1.00, 0.10, -0.10 do
			color = { r = 1.00, g = i, b = 0.00 }
			if ((i / 0.10) == (10 - lDiff)) then return color; end
		end
	elseif (-lDiff < greenLevel) then
		for i = 0.90, 0.10, -0.10 do
			color = { r = i, g = 1.00, b = 0.00 }
			if ((9 - i / 0.10) == (-1 * lDiff)) then return color; end
		end
	elseif (-lDiff == greenLevel) then
		color = { r = 0.50, g = 1.00, b = 0.50 }
	else
		--color = {r = 0.75, g = 0.75, b = 0.75}
		color = { r = 1.00, g = 1.00, b = 1.00 }
	end
	return color
end

-- Map marker helpers shared by the normal, small and large map NPC buttons.
-- A marker is the dynamic text or icon drawn on top of an NPC button, selected
-- by the colour tag in the 7th field of an AtlasMaps_NPC_DB entry.
local DEFAULT_MARKER_FONT = "AtlasSystemFont_Large_Outline_Thick"

local function mapNPCButtonClearMarker(button)
	local text = _G[button:GetName().."_Text"]
	if (text) then
		text:SetText("")
	end
	button.TaxiImage:SetTexture(nil)
	button.bgImage:SetTexture(nil)
end

-- Draws the marker on the button. Returns true when a text marker was drawn.
local function mapNPCButtonSetMarker(button, info_mark, info_colortag, fontObject)
	mapNPCButtonClearMarker(button)
	if (not info_colortag) then
		return false
	end

	if (info_colortag == "Dungeon" or info_colortag == "Raid") then
		button.bgImage:SetTexture("Interface\\MINIMAP\\"..info_colortag)
	elseif (info_colortag == "Battlegrounds") then
		button.bgImage:SetTexture("Interface\\MINIMAP\\Tracking\\BattleMaster")
	elseif (info_colortag == "PvP") then
		button.bgImage:SetAtlas("worldquest-icon-pvp-ffa", true)
	elseif (info_colortag == "FlightMaster") then
		button.TaxiImage:SetTexture("Interface\\MINIMAP\\Tracking\\FlightMaster")
		button.TaxiImage:SetTexCoord(0, 1, 0, 1)
	elseif (ATLAS_TAXI_TCOORDS[info_colortag]) then
		button.TaxiImage:SetTexture("Interface\\AddOns\\Atlas\\Images\\POIICONS")
		button.TaxiImage:SetTexCoord(unpack(ATLAS_TAXI_TCOORDS[info_colortag]))
	else
		local r, g, b
		if (ATLAS_FONT_COLORS[info_colortag]) then
			r, g, b = unpack(ATLAS_FONT_COLORS[info_colortag])
		elseif (RAID_CLASS_COLORS and RAID_CLASS_COLORS[info_colortag]) then
			local color = RAID_CLASS_COLORS[info_colortag]
			r, g, b = color.r, color.g, color.b
		else
			-- Unknown tag, draw nothing
			return false
		end

		local text = _G[button:GetName().."_Text"]
		if (not text) then
			text = button:CreateFontString(button:GetName().."_Text", "OVERLAY", fontObject or DEFAULT_MARKER_FONT)
		elseif (fontObject) then
			text:SetFontObject(fontObject)
		end
		text:ClearAllPoints()
		text:SetPoint("CENTER", button, "CENTER", 0, 0)
		text:SetText(tostring(info_mark or ""))
		text:SetTextColor(r, g, b)
		return true
	end

	return false
end

-- Add boss / NPC button here so that we can add GameTooltip
function addon:MapAddNPCButton()
	local zoneID = ATLAS_DROPDOWNS[profile.options.dropdowns.module][profile.options.dropdowns.zone]
	local t = AtlasMaps_NPC_DB[zoneID]
	local data = AtlasMaps
	local base = data[zoneID]
	local i = 1
	local bossindex = 1
	local buttonindex = 1
	local bossindexS = 1
	local buttonindexS = 1
	local bossbutton, button, bossbuttonS, buttonS
	-- Maps opt in to dynamic text / icon markers with DynamicMarkers = true,
	-- so maps whose numbers are already drawn into the image are not drawn twice.
	local dynamicMarkers = base and base.DynamicMarkers
	local markerFont = base and base.DynamicMarkerFont

	if (t) then
		while (t[i]) do
			local info_mark     = t[i][1]
			local info_id       = t[i][2]
			local info_x        = t[i][3]
			local info_y        = t[i][4]
			local info_colortag = t[i][7]

			if (info_x == nil) then info_x = -18; end
			if (info_y == nil) then info_y = -18; end

			-- Mists Classic already support EJ features, so we can have boss button added here
			-- We assume the info_id will be less than 10000 for boss encounters
			if (ATLAS_HAS_EJ and info_id < 10000 and profile.options.frames.showBossPotrait) then
				bossbutton = _G["AtlasMapBossButton"..bossindex]
				if (not bossbutton) then
					bossbutton = private.Templates.CreateBossButton("AtlasMapBossButton"..bossindex, AtlasFrame)
				end
				bossButtonCleanUp(bossbutton)
				bossButtonUpdate(bossbutton, info_id, base.JournalInstanceID, true)

				bossbuttonS = _G["AtlasMapBossButtonS"..bossindexS]
				if (not bossbuttonS) then
					bossbuttonS = private.Templates.CreateBossButton("AtlasMapBossButtonS"..bossindexS, AtlasFrameSmall)
				end
				bossButtonCleanUp(bossbuttonS)
				bossButtonUpdate(bossbuttonS, info_id, base.JournalInstanceID, true)

				bossbutton:ClearAllPoints()
				--bossbutton:SetWidth(20)
				--bossbutton:SetHeight(20)
				bossbutton:SetPoint("TOPLEFT", "AtlasFrame", "TOPLEFT", info_x + 18 - 15, -info_y - 82 + 15)
				bossbutton:Show()

				bossbuttonS:ClearAllPoints()
				bossbuttonS:SetPoint("TOPLEFT", "AtlasFrameSmall", "TOPLEFT", info_x + 18 - 15, -info_y - 82 + 15)
				bossbuttonS:Show()

				bossindex = bossindex + 1
				bossindexS = bossindexS + 1
			else
				button = _G["AtlasMapNPCButton"..buttonindex]
				if (not button) then
					button = private.Templates.CreateMapNPCButton("AtlasMapNPCButton"..buttonindex, AtlasFrame)
				end
				buttonS = _G["AtlasMapNPCButtonS"..buttonindexS]
				if (not buttonS) then
					buttonS = private.Templates.CreateMapNPCButton("AtlasMapNPCButtonS"..buttonindexS, AtlasFrameSmall)
				end

				local tip_title
				for _, v in pairs(AtlasMaps[zoneID]) do
					if (type(v) == "table" and type(v[2]) == "number") then
						if (v[2] == info_id) then
							tip_title = v[1]
							if (v[3] and v[3] == "item") then
								local itemName = GetItemInfo(v[2])
								itemName = itemName or GetItemInfo(v[2])

								button.tooltiptitle = itemName or nil
								buttonS.tooltiptitle = itemName or nil
							else
								local _, endpos = strfind(tip_title, ") ")
								if (endpos) then
									button.tooltiptitle = strsub(tip_title, endpos + 1)
									buttonS.tooltiptitle = strsub(tip_title, endpos + 1)
								end
							end
							break
						end
					end
				end

				-- Always call this so a recycled button does not keep the marker of a previous map
				mapNPCButtonSetMarker(button, info_mark, dynamicMarkers and info_colortag or nil, markerFont)
				mapNPCButtonSetMarker(buttonS, info_mark, dynamicMarkers and info_colortag or nil, markerFont)

				button:SetPoint("TOPLEFT", "AtlasFrame", "TOPLEFT", info_x + 18, -info_y - 82)
				button:SetID(info_id)
				button:Show()
				buttonS:SetPoint("TOPLEFT", "AtlasFrameSmall", "TOPLEFT", info_x + 18, -info_y - 82)
				buttonS:SetID(info_id)
				buttonS:Show()

				buttonindex = buttonindex + 1
				buttonindexS = buttonindexS + 1
			end

			i = i + 1
		end
		-- We started the counting from 1, plus 1 in each loop, need to adjust by removing 1 after the loop is ended
		--ATLAS_MAP_NPC_NUM = i - 1
	end

	bossbutton = _G["AtlasMapBossButton"..bossindex]
	while bossbutton do
		bossbutton.bgImage:SetTexture(nil)
		bossbutton:Hide()
		bossindex = bossindex + 1
		bossbutton = _G["AtlasMapBossButton"..bossindex]
	end

	bossbuttonS = _G["AtlasMapBossButtonS"..bossindexS]
	while bossbuttonS do
		bossbuttonS.bgImage:SetTexture(nil)
		bossbuttonS:Hide()
		bossindexS = bossindexS + 1
		bossbuttonS = _G["AtlasMapBossButtonS"..bossindexS]
	end

	button = _G["AtlasMapNPCButton"..buttonindex]
	while button do
		mapNPCButtonClearMarker(button)
		button:Hide()
		buttonindex = buttonindex + 1
		button = _G["AtlasMapNPCButton"..buttonindex]
	end

	buttonS = _G["AtlasMapNPCButtonS"..buttonindexS]
	while buttonS do
		mapNPCButtonClearMarker(buttonS)
		buttonS:Hide()
		buttonindexS = buttonindexS + 1
		buttonS = _G["AtlasMapNPCButtonS"..buttonindexS]
	end
end

function addon:MapAddNPCButtonLarge()
	local zoneID = ATLAS_DROPDOWNS[profile.options.dropdowns.module][profile.options.dropdowns.zone]
	local t = AtlasMaps_NPC_DB[zoneID]
	local data = AtlasMaps
	local base = data[zoneID]
	local i = 1
	local bossindex = 1
	local buttonindex = 1
	local bossbutton, button

	if (t) then
		while (t[i]) do
			local info_mark     = t[i][1]
			local info_id       = t[i][2]
			local info_x        = t[i][5]
			local info_y        = t[i][6]
			local info_colortag = t[i][7]

			-- Mists Classic already support EJ features, so we can have boss button added here
			if (ATLAS_HAS_EJ and info_id < 10000 and info_x and info_y and profile.options.frames.showBossPotrait) then
				bossbutton = _G["AtlasMapBossButtonL"..bossindex]
				if (not bossbutton) then
					bossbutton = private.Templates.CreateBossButton("AtlasMapBossButtonL"..bossindex, AtlasFrameLarge)
				end
				bossButtonCleanUp(bossbutton)
				bossButtonUpdate(bossbutton, info_id, base.JournalInstanceID, true)
				bossbutton:ClearAllPoints()
				bossbutton:SetPoint("TOPLEFT", "AtlasFrameLarge", "TOPLEFT", info_x, -info_y - 82 + 15)
				bossbutton:Show()

				bossindex = bossindex + 1
			elseif (info_x and info_y) then
				button = _G["AtlasMapNPCButtonL"..buttonindex]
				if (not button) then
					button = private.Templates.CreateMapNPCButton("AtlasMapNPCButtonL"..buttonindex, AtlasFrameLarge)
				end
				local tip_title
				for _, v in pairs(AtlasMaps[zoneID]) do
					if (type(v) == "table" and type(v[2]) == "number") then
						if (v[2] == info_id) then
							tip_title = v[1]
							local _, endpos = strfind(tip_title, ") ")
							if (endpos) then
								button.tooltiptitle = strsub(tip_title, endpos + 1)
							end
							break
						end
					end
				end

				if (mapNPCButtonSetMarker(button, info_mark, info_colortag)) then
					button:SetWidth(20)
					button:SetHeight(20)
				end
				button:SetPoint("TOPLEFT", "AtlasFrameLarge", "TOPLEFT", info_x + 18, -info_y - 82)
				button:SetID(info_id)
				button:Show()

				buttonindex = buttonindex + 1
			else
				-- Do Nothing
			end

			i = i + 1
		end
	end

	bossbutton = _G["AtlasMapBossButtonL"..bossindex]
	while bossbutton do
		bossbutton.bgImage:SetTexture(nil)
		bossbutton:Hide()
		bossindex = bossindex + 1
		bossbutton = _G["AtlasMapBossButtonL"..bossindex]
	end

	button = _G["AtlasMapNPCButtonL"..buttonindex]
	while button do
		button.bgImage:SetTexture(nil)
		button:Hide()
		buttonindex = buttonindex + 1
		button = _G["AtlasMapNPCButtonL"..buttonindex]
	end
end

local function getPlayerText(maxPlayers, maxPlayersH, maxPlayersM, icontext_instance, players)
	local WHIT            = "|cffffffff"
	local playerText      = L["ATLAS_STRING_PLAYERLIMIT"]..L["Colon"]..WHIT
	local icontext_heroic = " |TInterface\\EncounterJournal\\UI-EJ-HeroicTextIcon:0:0|t"
	local icontext_mythic = " |TInterface\\AddOns\\Atlas\\Images\\UI-EJ-MythicTextIcon:0:0|t"
	local parts           = {}

	if ((maxPlayers and maxPlayers ~= 0) or (maxPlayersH and maxPlayersH ~= 0) or (maxPlayersM and maxPlayersM ~= 0)) then
		if (maxPlayers and maxPlayers ~= 0) then
			parts[#parts + 1] = maxPlayers..icontext_instance
		end
		if (maxPlayersH and maxPlayersH ~= 0) then
			parts[#parts + 1] = maxPlayersH..icontext_heroic
		end
		if (maxPlayersM and maxPlayersM ~= 0) then
			parts[#parts + 1] = maxPlayersM..icontext_mythic
		end
		return playerText..table.concat(parts, L["Slash"])
	else
		if not players or type(players) ~= "table" then return end

		if #players == 1 then
			parts[1] = format("%d", players[1])
		elseif #players > 1 then
			for i = 1, #players do
				parts[i] = format("%d", players[i])
			end
		else
			return
		end
	end

	return playerText..table.concat(parts, L["Slash"])
end

-- Updates the map frame content (dungeon info, texts, buttons) for an already resolved map
function addon:UpdateMapContent(zoneID, base)
	addon:GetModule("PlayerLocation"):Update(base)

	local dungeonID         = base.DungeonID
	local dungeonHeroicID   = base.DungeonHeroicID
	local dungeonMythicID   = base.DungeonMythicID

	local normalInfo        = addon:GetDungeonData(dungeonID)
	local heroicInfo        = addon:GetDungeonData(dungeonHeroicID, normalInfo and normalInfo.minRecLevel, normalInfo and normalInfo.maxRecLevel)
	local mythicInfo        = addon:GetDungeonData(dungeonMythicID, normalInfo and normalInfo.minRecLevel, normalInfo and normalInfo.maxRecLevel)

	local _RED              = "|cffcc3333"
	local WHIT              = "|cffffffff"
	local icontext_heroic   = addon.constants.dungeonIcon.heroic
	local icontext_mythic   = addon.constants.dungeonIcon.mythic
	local icontext_dungeon  = addon.constants.dungeonIcon.dungeon
	local icontext_raid     = addon.constants.dungeonIcon.raid
	local icontext_instance = (addon:IsRaidInfo(normalInfo) or addon:IsRaidInfo(heroicInfo) or addon:IsRaidInfo(mythicInfo)) and icontext_raid or icontext_dungeon
	local dungeonInfos      = {
		{ data = normalInfo, icon = icontext_instance },
		{ data = heroicInfo, icon = icontext_heroic },
		{ data = mythicInfo, icon = icontext_mythic },
	}

	local function formatDungeonValues(label, minField, maxField, fallback)
		local parts = {}
		for _, entry in ipairs(dungeonInfos) do
			local info = entry.data
			local minValue = info and info[minField]
			if (minValue ~= nil) then
				---@cast info -nil
				parts[#parts + 1] = addon:FormatDungeonLevelRange(minValue, maxField and info[maxField], entry.icon)
			end
		end
		if (#parts > 0) then
			return label..L["Colon"]..table.concat(parts, L["Slash"])
		elseif (fallback) then
			return label..L["Colon"]..WHIT..fallback
		end
		return ""
	end


	-- Zone Name and Acronym
	local tName = base.ZoneName[1]
	if (base.LargeMap) then
		AtlasFrameLarge.ZoneName.Text:SetText(tName)
	end
	AtlasFrameSmall.ZoneName.Text:SetText(tName)
	AtlasFrame.ZoneName.Text:SetText(tName)
	if (profile.options.frames.showAcronyms and base.Acronym ~= nil) then
		tName = tName.._RED.." ["..base.Acronym.."]"
	end
	AtlasText_ZoneName_Text:SetText(tName)

	-- Map Location
	local tLoc = ""
	if (base.Location) then
		tLoc = L["ATLAS_STRING_LOCATION"]..L["Colon"]..WHIT..base.Location[1]
	end
	AtlasText_Location_Text:SetText(tLoc)

	-- Map's Level Range
	local tLR = formatDungeonValues(L["ATLAS_STRING_LEVELRANGE"], "minLevel", "maxLevel", base.LevelRange)
	AtlasText_LevelRange_Text:SetText(tLR)

	-- Map's Recommended Level Range
	-- To Check: Assuming Classic Forever also supports dungeon difficulty coloring
	if (ATLAS_USES_MAINLINE_API) then
		local tRLR = formatDungeonValues(L["ATLAS_STRING_RECLEVELRANGE"], "minRecLevel", "maxRecLevel", base.LevelRange)
		AtlasText_RecommendedRange_Text:SetText(tRLR)
	end

	-- Map's Minimum Level
	local tML = formatDungeonValues(L["ATLAS_STRING_MINLEVEL"], "minLevel", nil, base.MinLevel)
	AtlasText_MinLevel_Text:SetText(tML)

	-- Player Limit
	local tPL = getPlayerText(
		normalInfo and normalInfo.maxPlayers,
		heroicInfo and heroicInfo.maxPlayers,
		mythicInfo and mythicInfo.maxPlayers,
		icontext_instance,
		base.PlayerLimit
	) or ""

	AtlasText_PlayerLimit_Text:SetText(tPL)

	-- Map's Minimum Gear Level for player
	local tMGL = ""
	local gearParts = {}
	for _, entry in ipairs(dungeonInfos) do
		local gearLevel = entry.data and entry.data.minGearLevel
		if (gearLevel and gearLevel ~= 0) then
			local itemDiff = addon:GetGearItemLevelDiffColor(gearLevel)
			gearParts[#gearParts + 1] = addon:FormatColor(itemDiff)..gearLevel..entry.icon
		end
	end
	if (#gearParts > 0) then
		tMGL = L["ATLAS_STRING_MINGEARLEVEL"]..L["Colon"]..table.concat(gearParts, WHIT..L["Slash"])
	else
		if (base.MinGearLevel) then
			local itemDiff, gearcolortag

			itemDiff = addon:GetGearItemLevelDiffColor(base.MinGearLevel)
			gearcolortag = addon:FormatColor(itemDiff)
			tMGL = L["ATLAS_STRING_MINGEARLEVEL"]..L["Colon"]..gearcolortag..base.MinGearLevel
		end
	end
	AtlasText_MinGearLevel_Text:SetText(tMGL)

	-- AtlasLoot supports
	addon:EnableAtlasLootButton(base, zoneID)

	-- Check if Journal Encounter Instance is available
	if (base.JournalInstanceID) then
		AtlasFrame.AdventureJournal.instanceID = base.JournalInstanceID
		AtlasFrameLarge.AdventureJournal.instanceID = base.JournalInstanceID
		AtlasFrameSmall.AdventureJournal.instanceID = base.JournalInstanceID
		-- -- Mists Classic already support EJ features, so we can have boss button added here
		if (ATLAS_HAS_EJ) then
			AtlasFrameAdventureJournalButton:Show()
			AtlasFrameLargeAdventureJournalButton:Show()
			AtlasFrameSmallAdventureJournalButton:Show()
			Atlas_SetEJBackground(base.JournalInstanceID)
		end
	else
		AtlasFrameAdventureJournalButton:Hide()
		AtlasFrameLargeAdventureJournalButton:Hide()
		AtlasFrameSmallAdventureJournalButton:Hide()
		Atlas_SetEJBackground()
	end

	-- Check if WorldMap ID is available, also check if map exists,if so, show the map button
	if (base.WorldMapID and GetMapInfo(base.WorldMapID) and GetMapArtLayers(base.WorldMapID)) then
		AtlasFrame.AdventureJournalMap.mapID = base.WorldMapID
		AtlasFrameLarge.AdventureJournalMap.mapID = base.WorldMapID
		AtlasFrameSmall.AdventureJournalMap.mapID = base.WorldMapID
		AtlasFrameAdventureJournalMapButton:Show()
		AtlasFrameLargeAdventureJournalMapButton:Show()
		AtlasFrameSmallAdventureJournalMapButton:Show()
	else
		AtlasFrameAdventureJournalMapButton:Hide()
		AtlasFrameLargeAdventureJournalMapButton:Hide()
		AtlasFrameSmallAdventureJournalMapButton:Hide()
	end

	-- Check if DungeonLevel ID is available
	if (base.DungeonLevel) then
		AtlasFrame.AdventureJournalMap.dungeonLevel = base.DungeonLevel
		AtlasFrameLarge.AdventureJournalMap.dungeonLevel = base.DungeonLevel
		AtlasFrameSmall.AdventureJournalMap.dungeonLevel = base.DungeonLevel
	end

	if (base.LargeMap) then
		AtlasFrameSizeUpButton:Show()
		AtlasFrameSmallSizeUpButton:Show()
	else
		AtlasFrameSizeUpButton:Hide()
		AtlasFrameSmallSizeUpButton:Hide()
	end

	-- Searching for the map path from Atlas or from plugins
	local AtlasMapPath
	for _, v in pairs(Atlas_CoreMapsKey) do
		-- If selected map is Atlas' core map
		if (zoneID == v) then
			if (base.Module) then
				-- if the map belong to a module, set the path to module
				AtlasMapPath = "Interface\\AddOns\\"..base.Module.."\\Images\\"
				break
			end
		end
	end
	-- Check if selected map is from plugin
	if (not AtlasMapPath) then
		-- Searching for plugins
		for ka in pairs(ATLAS_PLUGINS) do
			-- Searching for plugin's maps
			for _, vb in pairs(ATLAS_PLUGINS[ka]) do
				if (zoneID == vb) then
					AtlasMapPath = "Interface\\AddOns\\"..ka.."\\Images\\"
					break
				end
			end
			if (AtlasMapPath) then break; end
		end
	end
	if (AtlasMapPath) then
		AtlasMap:SetTexture(AtlasMapPath..zoneID)
		AtlasMapSmall:SetTexture(AtlasMapPath..zoneID)
	end

	local AtlasMap_Text = _G["AtlasMap_Text"]
	local AtlasMapS_Text = _G["AtlasMapS_Text"]
	if (not AtlasMap_Text) then
		AtlasMap_Text = AtlasFrame:CreateFontString("AtlasMap_Text", "OVERLAY", "GameFontHighlightLarge")
	end
	if (not AtlasMapS_Text) then
		AtlasMapS_Text = AtlasFrameSmall:CreateFontString("AtlasMapS_Text", "OVERLAY", "GameFontHighlightLarge")
	end
	AtlasMap_Text:SetPoint("CENTER", "AtlasFrame", "LEFT", 256, -32)
	AtlasMapS_Text:SetPoint("CENTER", "AtlasFrameSmall", "LEFT", 256, -32)
	-- Check if the map image is available, if not replace with black and Map Not Found text
	if (base.Module) then
		local loadable = select(4, GetAddOnInfo(base.Module))
		local enabled = GetAddOnEnableState(base.Module, UnitName("player"))
		if ((enabled == 0) or (not loadable)) then
			-- AtlasMap:SetTexture(0, 0, 0)
			-- Legion changes: texture:SetTexture(r, g, b, a) changes into texture:SetColorTexture(r, g, b, a)
			AtlasMap:SetColorTexture(0, 0, 0, 0);
			AtlasMap_Text:SetText(L["MapsNotFound"].."\n\n"..L["PossibleMissingModule"].."\n|cff6666ff"..base.Module)
			AtlasMapSmall:SetColorTexture(0, 0, 0, 0);
			AtlasMapS_Text:SetText(L["MapsNotFound"].."\n\n"..L["PossibleMissingModule"].."\n|cff6666ff"..base.Module)
			if (not AtlasMap_Text:IsShown()) then
				AtlasMap_Text:Show()
			end
			if (not AtlasMapS_Text:IsShown()) then
				AtlasMapS_Text:Show()
			end
		else
			AtlasMap_Text:SetText("")
			AtlasMapS_Text:SetText("")
		end
	else
		AtlasMap_Text:SetText("")
		AtlasMapS_Text:SetText("")
	end

	-- Large Atlas map
	if (base.LargeMap) then
		for i = 1, 12 do
			_G["AtlasMapLarge"..i]:SetTexture(AtlasMapPath..zoneID.."\\"..base.LargeMap..i)
		end
	end

	-- LFG Button
	local lfgButton = _G["AtlasFrameLFGButton"]
	if (addon.Client.isClassicEra and C_LFGList.IsPremadeGroupFinderEnabled() and (base.ActivityID or base.ActivityIDSoD)) then
		lfgButton:Show();

		if (C_Seasons.GetActiveSeason() == 2 and base.ActivityIDSoD) then
			lfgButton.ActivityID = base.ActivityIDSoD;
		elseif (base.ActivityID) then
			lfgButton.ActivityID = base.ActivityID;
		end
	else
		lfgButton:Hide();
	end

	-- The boss description to be added here
	addon:MapAddNPCButton()
	addon:MapAddNPCButtonLarge()
	--Atlas_Clear_NPC_Button()
end

-- Refreshes the Atlas frame, usually because a new map needs to be displayed
-- The zoneID variable represents the internal name used for each map, ex: "BlackfathomDeeps"
-- Also responsible for updating all the text when a map is changed
---@param mapID string|number?
function addon:RefreshMap(mapID)
	if (ATLAS_MODULE_MENUS == 0 and ATLAS_PLUGIN_MENUS == 0) then return end
	local zoneID
	local cat = profile.options.dropdowns.module
	local zone = profile.options.dropdowns.zone
	if (mapID) then
		zoneID = mapID
	elseif (ATLAS_DROPDOWNS[cat] and ATLAS_DROPDOWNS[cat][zone]) then
		zoneID = ATLAS_DROPDOWNS[cat][zone]
	end
	if (not zoneID) then
		return
	end
	local data = AtlasMaps
	local base = data[zoneID]
	if (not base) then
		return
	end

	-- Dealing with the scenario that when user is in a large map, but then the newly selected map does not have large map
	if (not base.LargeMap and AtlasFrameLarge:IsVisible()) then
		if (ATLAS_SMALLFRAME_SELECTED) then
			AtlasFrameLarge:Hide()
			AtlasFrameSmall:Show()
		else
			AtlasFrameLarge:Hide()
			AtlasFrame:Show()
		end
	end

	-- Mists Classic already support EJ features, so we can have boss button added here
	if (ATLAS_HAS_EJ) then
		if (AtlasEJLootFrame:IsShown()) then
			AtlasEJLootFrame:Hide()
		end
	end
	-- Quest difficulty and completion may have changed since the map data was built
	addon:RefreshQuestTitles()
	addon:UpdateMapContent(zoneID, base)

	ATLAS_DATA = base
	ATLAS_SEARCH_METHOD = data.Search

	if (data.Search == nil) then
		ATLAS_SEARCH_METHOD = simpleSearch
	end

	if (data.Search ~= false) then
		AtlasSearchEditBox:Show()
		AtlasNoSearch:Hide()
	else
		AtlasSearchEditBox:Hide()
		AtlasNoSearch:Show()
		ATLAS_SEARCH_METHOD = nil
	end

	-- Populate the scroll frame entries list, the update func will do the rest
	addon:SearchText("")
	AtlasSearchEditBox:SetText("")
	AtlasSearchEditBox:ClearFocus()

	-- Create and align any new entry buttons that we need
	for i = 1, ATLAS_CUR_LINES do
		if (not _G["AtlasEntry"..i]) then
			--local f = CreateFrame("Button", "AtlasEntry"..i, AtlasFrame, "AtlasEntryTemplate")
			local f = addon.Templates.CreateEntry("AtlasEntry"..i, AtlasFrame)
			if i == 1 then
				f:SetPoint("TOPLEFT", "AtlasScrollBar", "TOPLEFT", 16, -2)
			else
				f:SetPoint("TOPLEFT", "AtlasEntry"..(i - 1), "BOTTOMLEFT")
			end
		end
	end

	addon:ScrollBar_Update()

	-- Deal with the switch to entrance/instance button here
	-- Only display if appropriate
	-- See if we should display the button or not, and decide what it should say
	local matchFound = {}
	local isEntrance = false
	for k, v in pairs(addon.assocs.EntToInstMatches) do
		if (k == zoneID) then
			matchFound = v
			isEntrance = false
			break
		end
	end
	if (not matchFound[1]) then
		for k, v in pairs(addon.assocs.InstToEntMatches) do
			if (k == zoneID) then
				matchFound = v
				isEntrance = true
				break
			end
		end
	end
	-- Below try to add the series maps into switch button's map list
	if (not matchFound[1]) then
		for k, v in pairs(addon.assocs.MapSeries) do
			if (k == zoneID) then
				matchFound = v
				isEntrance = false
				break
			end
		end
	end

	-- Set the button's text, populate the dropdown menu, and show or hide the button
	if (matchFound[1]) then
		ATLAS_INST_ENT_DROPDOWN = {}
		for _, v in pairs(matchFound) do
			tinsert(ATLAS_INST_ENT_DROPDOWN, v)
		end
		tsort(ATLAS_INST_ENT_DROPDOWN, AtlasSwitchDD_Sort)
		if (isEntrance) then
			AtlasSwitchButton:SetText(ATLAS_ENTRANCE_BUTTON)
		else
			AtlasSwitchButton:SetText(ATLAS_INSTANCE_BUTTON)
		end
		AtlasSwitchButton:Show()
		LibDD:UIDropDownMenu_Initialize(AtlasSwitchDD, AtlasSwitchDD_OnLoad)
	else
		AtlasSwitchButton:Hide()
	end

	-- Handle the Prev / Next Map buttons' showing or hiding
	if (base.NextMap) then
		AtlasFrame.NextMap:Show()
		AtlasFrame.NextMap.mapID = base.NextMap

		AtlasFrameSmall.NextMap:Show()
		AtlasFrameSmall.NextMap.mapID = base.NextMap

		AtlasFrameLarge.NextMap:Show()
		AtlasFrameLarge.NextMap.mapID = base.NextMap
	else
		AtlasFrame.NextMap:Hide()
		AtlasFrameSmall.NextMap:Hide()
		AtlasFrameLarge.NextMap:Hide()
	end
	if (base.PrevMap) then
		AtlasFrame.PrevMap:Show()
		AtlasFrame.PrevMap.mapID = base.PrevMap

		AtlasFrameSmall.PrevMap:Show()
		AtlasFrameSmall.PrevMap.mapID = base.PrevMap

		AtlasFrameLarge.PrevMap:Show()
		AtlasFrameLarge.PrevMap.mapID = base.PrevMap
	else
		AtlasFrame.PrevMap:Hide()
		AtlasFrameSmall.PrevMap:Hide()
		AtlasFrameLarge.PrevMap:Hide()
	end
end

-- Kept for existing callers and external addons
---@param mapID string|number?
function Atlas_Refresh(mapID)
	return addon:RefreshMap(mapID)
end

-- Modifies the value of GetRealZoneText to account for some naming conventions
-- Always use this function instead of GetRealZoneText within Atlas
local function getFixedZoneText()
	local currentZone = GetRealZoneText()
	if (AtlasZoneSubstitutions[currentZone]) then
		return AtlasZoneSubstitutions[currentZone]
	end
	return currentZone
end

-- Checks the player's current location against all Atlas maps
-- If a match is found display that map right away
-- update for Outland zones contributed by Drahcir
-- 3/23/08 now takes SubZones into account as well

function addon:Auto_Select()
	Atlas_AutoSelect()
end

function Atlas_AutoSelect()
	local currentZone = getFixedZoneText()
	local currentSubZone = GetSubZoneText()
	local zoneID = ATLAS_DROPDOWNS[profile.options.dropdowns.module] and ATLAS_DROPDOWNS[profile.options.dropdowns.module][profile.options.dropdowns.zone] or ATLAS_DROPDOWNS[1][1]
	--[[
	local factionGroup = UnitFactionGroup("player")
	if ( factionGroup and factionGroup ~= "Neutral" ) then
		if ( factionGroup == "Alliance" ) then

		elseif ( factionGroup == "Horde" ) then

		end
	end
	]]
	debug("Using auto-select to open the best map.")

	-- Check if the current zone is defined in AssocDefaults table
	-- If yes, means there could be multiple maps for this zone
	-- And we will choose a proper one to be the default one.
	debug("currentZone: "..currentZone..", currentSubZone: "..currentSubZone)
	if (addon.assocs.AssocDefaults[currentZone]) then
		debug("currentZone: "..currentZone.." matched the one defined in AssocDefaults{}.")
		local selected_map
		if (addon.assocs.SubZoneData[currentZone]) then
			for k_instance_map in pairs(addon.assocs.SubZoneData[currentZone]) do
				for _, v_subzone in pairs(addon.assocs.SubZoneData[currentZone][k_instance_map]) do
					if (v_subzone == currentSubZone) then
						selected_map = k_instance_map
						debug("currentSubZone: "..currentSubZone.." matched found, now we will use map: \""..selected_map.."\" for instance: "..currentZone)
						break
					end
				end
				if (selected_map) then break; end
			end
		end
		if (not selected_map) then
			debug("No subzone matched, now checking if we should specify a default map.")
			if (zoneID and currentZone == addon.assocs.SubZoneAssoc[zoneID]) then
				debug("You're in the same instance as the former map. Doing nothing.")
				return
			else
				selected_map = addon.assocs.AssocDefaults[currentZone]
				debug("We will use the map: "..selected_map.." for the current zone: "..currentZone..".")
			end
		end
		debug("Selecting the map...")
		for k_DropDownType, v_DropDownType in pairs(ATLAS_DROPDOWNS) do
			for k_DropDownZone, v_DropDownZone in pairs(v_DropDownType) do
				if (selected_map == v_DropDownZone) then
					profile.options.dropdowns.module = k_DropDownType
					profile.options.dropdowns.zone = k_DropDownZone
					addon:RefreshMap()
					zoneID = ATLAS_DROPDOWNS[profile.options.dropdowns.module][profile.options.dropdowns.zone]
					debug("Map selected! Type: "..k_DropDownType..", Zone: "..k_DropDownZone..", "..zoneID)
					return
				end
			end
		end
	else
		debug("SubZone data isn't relevant here. Checking if it's outdoor zone.")
		if (addon.assocs.OutdoorZoneToAtlas[currentZone]) then
			debug("This world zone "..currentZone.." is associated with a map.")
			local targetZone = addon.assocs.OutdoorZoneToAtlas[currentZone]
			-- handling exception for Dalaran
			--[[ we don't need these exception handling since WoW 8.0.1 as mapID now changed to uiMapID
			if addon:GetModule("WrathoftheLichKing") and select(1, GetCurrentMapAreaID()) == 504 then
				targetZone = "VioletHold"
			elseif addon:GetModule("Legion") and select(1, GetCurrentMapAreaID()) == 1014 then
				targetZone = "AssaultonVioletHold"
			end
			]]
			for k_DropDownType, v_DropDownType in pairs(ATLAS_DROPDOWNS) do
				for k_DropDownZone, v_DropDownZone in pairs(v_DropDownType) do
					if (targetZone == v_DropDownZone) then
						profile.options.dropdowns.module = k_DropDownType
						profile.options.dropdowns.zone = k_DropDownZone
						addon:RefreshMap()
						zoneID = ATLAS_DROPDOWNS[profile.options.dropdowns.module][profile.options.dropdowns.zone]
						debug("Map changed to the associated map: "..zoneID)
						return
					end
				end
			end
			debug("Checking if instance/entrance pair can be found.")
		elseif (zoneID and addon.assocs.InstToEntMatches[zoneID]) then
			for _, va in pairs(addon.assocs.InstToEntMatches[zoneID]) do
				if (currentZone == AtlasMaps[va].ZoneName[1]) then
					debug("Instance/entrance pair found. Doing nothing.")
					return
				end
			end
		elseif (zoneID and addon.assocs.EntToInstMatches[zoneID]) then
			for _, va in pairs(addon.assocs.EntToInstMatches[zoneID]) do
				if (currentZone == AtlasMaps[va].ZoneName[1]) then
					debug("Instance/entrance pair found. Doing nothing.")
					return
				end
			end
		end
		debug("Searching through all maps for a ZoneName match.")
		for k_DropDownType, v_DropDownType in pairs(ATLAS_DROPDOWNS) do
			for k_DropDownZone, v_DropDownZone in pairs(v_DropDownType) do
				-- Compare the currentZone to the new substr of ZoneName
				if (AtlasMaps[v_DropDownZone] and AtlasMaps[v_DropDownZone].ZoneName[1] and
						(currentZone == strsub(AtlasMaps[v_DropDownZone].ZoneName[1], strlen(AtlasMaps[v_DropDownZone].ZoneName[1]) - strlen(currentZone) + 1))
					) then
					profile.options.dropdowns.module = k_DropDownType
					profile.options.dropdowns.zone = k_DropDownZone
					addon:RefreshMap()
					debug("Found a match. Map has been changed.")
					return
				end
			end
		end
	end
	debug("Nothing changed because no match was found.")
end

function addon:DungeonMinGearLevelToolTip(self)
	local currGearLevel = GetAverageItemLevel()
	local str = format(ITEM_LEVEL, currGearLevel)

	local zoneID = ATLAS_DROPDOWNS[profile.options.dropdowns.module][profile.options.dropdowns.zone]
	if (not zoneID) then
		return
	end
	local data = AtlasMaps
	local base = data[zoneID]

	if (checkInstanceHasGearLevel() or base.MinGearLevel) then
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip.NineSlice:SetCenterColor(0, 0, 0, 1 * profile.options.frames.alpha)
		GameTooltip:SetText(str, 1, 1, 1, nil, true)
		GameTooltip:AddLine(STAT_AVERAGE_ITEM_LEVEL_TOOLTIP)
		GameTooltip:SetScale(profile.options.frames.boss_description_scale * profile.options.frames.scale)
		GameTooltip:Show()
	end
end

-- In Development, this could be fun
function Atlas_SetEJBackground(instanceID)
	--[[	local f = _G["AtlasEJBackground"]
	if (not f) then
		f = CreateFrame("Frame", "AtlasEJBackground", AtlasFrame)
	end
	f:ClearAllPoints()
	f:SetWidth(625)
	f:SetHeight(471)
	f:SetPoint("TOPLEFT", "AtlasFrame", "TOPLEFT", 530, -85)
	--f:SetPoint("TOPLEFT", "AtlasFrame", "TOPLEFT", 550, -220)
	if (instanceID) then
		local t = f:CreateTexture(nil,"BACKGROUND")
		local name, description, bgImage, buttonImage, loreImage, dungeonAreaMapID, link = EJ_GetInstanceInfo(instanceID)
		t:SetTexture(bgImage)
		t:SetTexCoord(0.1, 0.7, 0.1, 0.7)
		t:SetAllPoints()
		f.Texture = t
		f:Show()
	else
		local t = f:CreateTexture(nil,"BACKGROUND")
		t:SetTexture(nil)
		t:SetAllPoints()
		f.Texture = t
		--f:Hide()
		t:SetColorTexture(0.5, 0.5, 0.5, 0.5)
	end
	]]
end

function addon:CheckAddonStatus(addonName)
	if not addonName then return false end
	-- name, title, notes, loadable, reason, security, newVersion = GetAddOnInfo(index or "name")
	--    loadable : Boolean - Indicates if the AddOn is loaded or eligible to be loaded, true if it is, false if it is not.
	local loadable = select(4, GetAddOnInfo(addonName))
	-- GetAddOnEnableState("name", character):
	--	0: addon is disabled
	--	1: partially enabled (only when querying all characters)
	-- 	2: fully enabled
	local enabled = GetAddOnEnableState(addonName, UnitName("player"))
	if (enabled > 0 and loadable) then
		return true
	else
		return false
	end
end

-- Detect if not all modules / plugins are installed
local function check_Modules()
	if (not profile.options.checkMissingModules) then
		return
	end
	local Module_List = addon.constants.moduleList

	-- Check for outdated modules, build a list of them, then disable them and tell the player
	local List = {}
	for _, module in pairs(Module_List) do
		local _, _, _, loadable = GetAddOnInfo(module)
		local enabled = GetAddOnEnableState(module, UnitName("player"))
		if ((enabled == 0) or (not loadable)) then
			tinsert(List, module)
		end
	end
	if (#List > 0) then
		local Popup = addon:GetModule("StaticPopup")
		---@cast Popup AtlasPopupModule
		Popup:ShowMissingModules(List)
	end
end

-- Initializes everything relating to saved variables and data in other lua files
-- This should be called ONLY when we're sure our variables are in memory
local function initialization()
	-- Make the Atlas window go all the way to the edge of the screen, exactly
	AtlasFrame:SetClampRectInsets(12, 0, -12, 0)
	AtlasFrameLarge:SetClampRectInsets(12, 0, -12, 0)
	AtlasFrameSmall:SetClampRectInsets(12, 0, -12, 0)

	ATLAS_MAX_MENUITEMS = profile.options.dropdowns.maxItems or ATLAS_MAX_MENUITEMS

	-- Populate the dropdown lists...yeeeah this is so much nicer!
	addon:PopulateDropdowns()

	if (not ATLAS_DROPDOWNS[profile.options.dropdowns.module]) then
		ATLAS_OLD_TYPE = profile.options.dropdowns.module
		ATLAS_OLD_ZONE = profile.options.dropdowns.zone
	end

	-- Now that saved variables have been loaded, update everything accordingly
	addon:RefreshMap()
	addon:UpdateLock()
	addon:UpdateAlpha()
	addon:UpdateScale()
	addon:UpdateSmallAlpha()
	addon:UpdateLargeAlpha()
	addon:UpdateSmallScale()
	addon:UpdateLargeScale()
	AtlasFrame:SetClampedToScreen(profile.options.frames.clamp)
	AtlasFrameLarge:SetClampedToScreen(profile.options.frames.clamp)
	AtlasFrameSmall:SetClampedToScreen(profile.options.frames.clamp)

	check_Modules()
	addon:ToggleWorldMapButton()
end

-- ///////////////////////////////////////////////////////
-- Called when the addon is first loaded, initializes saved variables and sets up the Atlas frame
function addon:OnInitialize()
	-- No saved variables yet means Atlas has never run on this client
	self.isFreshInstall = (_G.AtlasDB == nil)
	self.db = AceDB:New("AtlasDB", addon.constants.defaults, true)

	profile = self.db.profile

	minimapButton:Register("Atlas", LDB, self.db.profile.minimap)
	self:RegisterChatCommand("atlasbutton", Atlas_ButtonToggle2)
	self:RegisterChatCommand("atlas", Atlas_Toggle)

	self.db.RegisterCallback(self, "OnProfileChanged", "Refresh")
	self.db.RegisterCallback(self, "OnProfileCopied", "Refresh")
	self.db.RegisterCallback(self, "OnProfileReset", "Refresh")

	initialization()
	self:SetupOptions()
end

-- Called when the addon is enabled, registers all modules
function addon:OnEnable()
	for k in pairs(self.modules) do
		addon:RegisterModule(k)
	end
end

-- Refresh the Atlas frame and related UI elements based on the current profile settings
function addon:Refresh()
	profile = self.db.profile

	ATLAS_MAX_MENUITEMS = profile.options.dropdowns.maxItems or ATLAS_MAX_MENUITEMS
	addon:PopulateDropdowns()
	addon:RefreshMap()
	AtlasFrameDropDownType_OnShow()
	AtlasFrameDropDown_OnShow()
	addon:UpdateLock()
	addon:UpdateAlpha()
	addon:UpdateSmallAlpha()
	addon:UpdateLargeAlpha()
	addon:UpdateScale()
	addon:UpdateSmallScale()
	addon:UpdateLargeScale()
	AtlasFrame:SetClampedToScreen(profile.options.frames.clamp)
	AtlasFrameLarge:SetClampedToScreen(profile.options.frames.clamp)
	AtlasFrameSmall:SetClampedToScreen(profile.options.frames.clamp)

	if (profile.options.worldMapButton) then
		addon.WorldMap.Button:Show()
	else
		addon.WorldMap.Button:Hide()
	end
end

function addon:GetClassName(class)
	if (not LOCALIZED_CLASS_NAMES_MALE[class]) then
		return nil
	end
	if (UnitSex("player") == "3") then
		return LOCALIZED_CLASS_NAMES_FEMALE[class]
	else
		return LOCALIZED_CLASS_NAMES_MALE[class]
	end
end

-- fallback function for getting class name
---@param class string
---@return string?
function Atlas_GetClassName(class)
	return addon:GetClassName(class)
end

function addon:BOSS_KILL(_, encounterID)
	if not ATLAS_HAS_EJ then
		return
	end

	local zoneID = ATLAS_DROPDOWNS[profile.options.dropdowns.module][profile.options.dropdowns.zone]
	local t = AtlasMaps_NPC_DB[zoneID]
	local i = 1
	if (t) then
		while (t[i]) do
			local button = _G["AtlasMapBossButton"..i]
			if button and button.DefeatedOpacity then
				local complete = C_EncounterJournal.IsEncounterComplete(button.encounterID);
				button.DefeatedOpacity:SetShown(complete);
				button.DefeatedOverlay:SetShown(complete);
				button.bgImage:SetDesaturation(complete and 0.7 or 0);
			end

			button = _G["AtlasMapBossButtonS"..i]
			if button and button.DefeatedOpacity then
				local complete = C_EncounterJournal.IsEncounterComplete(button.encounterID);
				button.DefeatedOpacity:SetShown(complete);
				button.DefeatedOverlay:SetShown(complete);
				button.bgImage:SetDesaturation(complete and 0.7 or 0);
			end

			i = i + 1
		end
	end

	-- TODO: replace boss image in list with an X when defeated
end
