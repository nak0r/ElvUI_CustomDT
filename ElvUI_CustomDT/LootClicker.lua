local E = unpack(ElvUI)
local DT = E:GetModule('DataTexts')

if not LootClicker then return end

local ON  = '|cff00ff00Auto Loot: ON|r'
local OFF = '|cffff0000Auto Loot: OFF|r'

local panels = {}

local QUALITY_ORDER = {
	ITEM_QUALITY_UNCOMMON or 2,
	ITEM_QUALITY_RARE or 3,
	ITEM_QUALITY_EPIC or 4,
}

local function GetQualityLabel(quality)
	local color = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality]
	local hex = (color and color.hex) or '|cffffffff'
	local name = _G['ITEM_QUALITY' .. quality .. '_DESC'] or ('Quality ' .. tostring(quality))
	return hex .. name .. '|r'
end

local function BuildQualityActionSummary(qSettings)
	local parts = {}

	if qSettings.disenchant_looter then
		local sd = qSettings.smart_disenchant or {}
		if sd.with_dis then
			if qSettings.need_looter then table.insert(parts, NEED) end
			table.insert(parts, ROLL_DISENCHANT .. ' (Smart: Enchant)')
		elseif sd.without_dis and not qSettings.only_boe then
			table.insert(parts, ROLL_DISENCHANT .. ' (BOP)')
			if qSettings.need_looter then table.insert(parts, NEED) end
			table.insert(parts, qSettings.greed_looter and GREED or PASS)
		elseif sd.only_boe and qSettings.only_boe then
			if qSettings.need_looter then table.insert(parts, NEED) end
			table.insert(parts, ROLL_DISENCHANT)
			table.insert(parts, qSettings.greed_looter and GREED or PASS)
		else
			table.insert(parts, ROLL_DISENCHANT)
			if qSettings.need_looter then table.insert(parts, NEED) end
			table.insert(parts, qSettings.greed_looter and GREED or PASS)
		end
	else
		if qSettings.need_looter then table.insert(parts, NEED) end
		table.insert(parts, qSettings.greed_looter and GREED or PASS)
	end

	local summary = table.concat(parts, ' > ')
	if qSettings.only_boe then
		summary = summary .. ' |cffaaaaaa(Only BOE)|r'
	end
	return summary
end

local function Refresh()
	if not LootClickerDB then return end
	local text = LootClickerDB.enabled and ON or OFF
	for panel in pairs(panels) do
		if panel.text then panel.text:SetText(text) end
	end
end

local function OnEvent(self)
	panels[self] = true
	Refresh()
end

local function OnClick(self, button)
	if not LootClickerDB then return end
	if button == 'RightButton' then
		-- called twice: 3.3.5 often opens the wrong category on the first call
		InterfaceOptionsFrame_OpenToCategory('LootClicker')
		InterfaceOptionsFrame_OpenToCategory('LootClicker')
	else
		LootClicker:SetEnabled(not LootClickerDB.enabled)
	end
end

local function OnEnter(self)
	GameTooltip:SetOwner(self, 'ANCHOR_TOP')
	GameTooltip:ClearLines()
	GameTooltip:AddLine('|cff1784d1LootClicker|r')
	GameTooltip:AddLine(' ')

	if LootClickerDB then
		local status = LootClickerDB.enabled and '|cff00ff00Enabled|r' or '|cffff0000Disabled|r'
		GameTooltip:AddDoubleLine('Status:', status, 1, 1, 1, 1, 1, 1)

		if LootClickerDB.enabled then
			GameTooltip:AddLine(' ')
			GameTooltip:AddLine('Enabled Loot Settings:', 1, 0.82, 0)

			local anyQualityEnabled = false
			if type(LootClickerDB.loot_settings) == 'table' then
				for _, quality in ipairs(QUALITY_ORDER) do
					local qSettings = LootClickerDB.loot_settings[quality]
					if type(qSettings) == 'table' and qSettings.enabled then
						anyQualityEnabled = true
						GameTooltip:AddDoubleLine(
							'  ' .. GetQualityLabel(quality) .. ':',
							BuildQualityActionSummary(qSettings),
							1, 1, 1, 0.9, 0.9, 0.9
						)
					end
				end
			end

			if not anyQualityEnabled then
				GameTooltip:AddLine('  No item qualities enabled', 0.6, 0.6, 0.6)
			end

			local exceptionCount = 0
			if type(LootClickerDB.exception_list) == 'table' and type(LootClickerDB.exception_list.items) == 'table' then
				for _ in pairs(LootClickerDB.exception_list.items) do
					exceptionCount = exceptionCount + 1
				end
			end
			if exceptionCount > 0 then
				GameTooltip:AddDoubleLine('  Exceptions:', tostring(exceptionCount) .. ' item(s)', 0.8, 0.8, 0.8, 0.9, 0.9, 0.9)
			end

			if type(LootClickerDB.spam_filter) == 'table' and LootClickerDB.spam_filter.enabled then
				local filters = {}
				if LootClickerDB.spam_filter.clicked_btn then table.insert(filters, 'Clicks') end
				if LootClickerDB.spam_filter.roll_result then table.insert(filters, 'Rolls') end
				if LootClickerDB.spam_filter.won then table.insert(filters, 'Wins') end
				local filterText = #filters > 0 and ('Hide ' .. table.concat(filters, ', ')) or 'Enabled'
				GameTooltip:AddDoubleLine('  Chat Filter:', filterText, 0.8, 0.8, 0.8, 0.9, 0.9, 0.9)
			end
		end
	end

	GameTooltip:AddLine(' ')
	GameTooltip:AddDoubleLine('Left-Click:', 'Enable / Disable', 1, 1, 1, 0.7, 0.7, 0.7)
	GameTooltip:AddDoubleLine('Right-Click:', 'Open Settings', 1, 1, 1, 0.7, 0.7, 0.7)
	GameTooltip:Show()

	GameTooltip:SetBackdropColor(0.03, 0.03, 0.03, 0.92)
end

local function OnLeave()
	local r, g, b, a = unpack(E.media.backdropfadecolor)
	GameTooltip:SetBackdropColor(r, g, b, a)
	GameTooltip:Hide()
end

hooksecurefunc(LootClicker, 'OnEnable', Refresh)
hooksecurefunc(LootClicker, 'OnDisable', Refresh)

DT:RegisterDatatext('LootClicker', {'PLAYER_ENTERING_WORLD'}, OnEvent, nil, OnClick, OnEnter, OnLeave)