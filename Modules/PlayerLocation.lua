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
	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
	GNU General Public License for more details.

	You should have received a copy of the GNU General Public License
	along with Atlas; if not, write to the Free Software
	Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301 USA

--]]

-- ----------------------------------------------------------------------------
-- Player location marker for maps that opt in with PlayerArrow
-- ----------------------------------------------------------------------------

local _G = getfenv(0)
local _, private = ...
---@cast private AtlasNamespace

local C_Map = _G.C_Map
local CreateFrame = _G.CreateFrame
local GetPlayerFacing = _G.GetPlayerFacing
local UnitPosition = _G.UnitPosition

local LibStub = _G.LibStub
local addon = LibStub("AceAddon-3.0"):GetAddon(private.addon_name)
---@cast addon AtlasAddon
local PlayerLocation = addon:NewModule("PlayerLocation")

local UPDATE_INTERVAL = 0.05
local CONTINENT_MAP_TYPE = 2
local arrows = {}

local function getValidPositionXY(position)
	if (not position) then
		return
	end
	local x, y
	if (position.GetXY) then
		x, y = position:GetXY()
	else
		x, y = position.x, position.y
	end
	if (x and y and (x ~= 0 or y ~= 0)) then
		return x, y
	end
end

local function getMapMembership(mapID, ancestorMapID)
	local currentMapID = mapID
	local depth = 0
	while (currentMapID and depth < 20) do
		if (currentMapID == ancestorMapID) then
			return true
		end
		local info = C_Map.GetMapInfo and C_Map.GetMapInfo(currentMapID)
		if (info and info.mapType == CONTINENT_MAP_TYPE) then
			return false
		end
		currentMapID = info and info.parentMapID
		depth = depth + 1
	end
end

local function getPlayerPositionOnMap(mapID)
	if (not mapID or not C_Map) then
		return
	end

	if (C_Map.GetPlayerMapPosition) then
		local x, y = getValidPositionXY(C_Map.GetPlayerMapPosition(mapID, "player"))
		if (x and y) then
			return x, y
		end
	end

	if (not C_Map.GetBestMapForUnit or not C_Map.GetPlayerMapPosition) then
		return
	end

	local playerMapID = C_Map.GetBestMapForUnit("player")
	local playerPosition = playerMapID and C_Map.GetPlayerMapPosition(playerMapID, "player")
	if (not playerPosition or not C_Map.GetWorldPosFromMapPos or not C_Map.GetMapPosFromWorldPos) then
		return
	end

	local continentID, worldPosition = C_Map.GetWorldPosFromMapPos(playerMapID, playerPosition)
	if (continentID and worldPosition) then
		local _, mapPosition = C_Map.GetMapPosFromWorldPos(continentID, worldPosition, mapID)
		return getValidPositionXY(mapPosition)
	end
end

local function getPlayerPositionFromTransform(mapID, transform, expectedInstanceID)
	if (not transform or not transform.region or not UnitPosition) then
		return
	end

	local pos0, pos1, _, instanceID = UnitPosition("player")
	if (not pos0 or not pos1) then
		return
	end
	if (expectedInstanceID ~= nil and instanceID ~= expectedInstanceID) then
		return
	end

	if (expectedInstanceID == nil) then
		if (not C_Map or not C_Map.GetBestMapForUnit) then
			return
		end
		local playerMapID = C_Map.GetBestMapForUnit("player")
		if (getMapMembership(playerMapID, mapID) == false) then
			return
		end
	end

	local region = transform.region
	local minX, minY, maxX, maxY = region[1], region[2], region[3], region[4]
	if (pos0 < minX or pos0 > maxX or pos1 < minY or pos1 > maxY) then
		return
	end
	return (maxY - pos1) / (maxY - minY), (maxX - pos0) / (maxX - minX)
end

local function updateArrow(arrow)
	local x, y = getPlayerPositionOnMap(arrow.mapID)
	if (not x or not y) then
		x, y = getPlayerPositionFromTransform(arrow.mapID, arrow.transform, arrow.instanceID)
	end
	if (not x or not y or x < 0 or x > 1 or y < 0 or y > 1) then
		arrow.Texture:Hide()
		return
	end

	local mapFrame = arrow:GetParent()
	arrow.Texture:ClearAllPoints()
	arrow.Texture:SetPoint("CENTER", mapFrame, "TOPLEFT", x * mapFrame:GetWidth(), -y * mapFrame:GetHeight())
	arrow.Texture:SetRotation(GetPlayerFacing and GetPlayerFacing() or 0)
	arrow.Texture:Show()
end

function PlayerLocation:Attach(mapFrame)
	local arrow = CreateFrame("Frame", nil, mapFrame)
	arrow:SetAllPoints(mapFrame)
	arrow:EnableMouse(false)
	arrow:SetFrameStrata("HIGH")
	arrow:SetFrameLevel((mapFrame:GetFrameLevel() or 0) + 100)

	local texture = arrow:CreateTexture(nil, "OVERLAY")
	texture:SetSize(32, 32)
	texture:SetTexture("Interface\\MINIMAP\\MinimapArrow")
	texture:Hide()
	arrow.Texture = texture

	arrow:SetScript("OnUpdate", function(self, elapsed)
		self.elapsed = (self.elapsed or 0) + elapsed
		if (self.elapsed >= UPDATE_INTERVAL) then
			self.elapsed = 0
			updateArrow(self)
		end
	end)
	arrow:Hide()

	arrows[#arrows + 1] = arrow
	mapFrame.PlayerArrow = arrow
	return arrow
end

function PlayerLocation:Update(base)
	local mapID = base.PlayerArrow and base.WorldMapID
	for _, arrow in ipairs(arrows) do
		arrow.mapID = mapID
		arrow.transform = base.PlayerArrowTransform
		arrow.instanceID = base.PlayerArrowInstance
		arrow.elapsed = UPDATE_INTERVAL
		arrow:SetShown(mapID ~= nil)
		if (mapID) then
			updateArrow(arrow)
		else
			arrow.Texture:Hide()
		end
	end
end
