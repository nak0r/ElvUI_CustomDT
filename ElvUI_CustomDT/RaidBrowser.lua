local E, L, V, P, G = unpack(ElvUI)
local DT = E:GetModule('DataTexts')

local function OpenRaidBrowser()
	if not IsAddOnLoaded('RaidBrowser') then
		E:Print('|cffFF3333RaidBrowser|r addon is not loaded.')
		return
	end

	ChatFrame1EditBox:SetText('/rb')
	ChatEdit_SendText(ChatFrame1EditBox, 0)
end

local function OnEvent(self)
	self.text:SetText('Raid Browser')
end

local function OnEnter(self)
	DT:SetupTooltip(self)
	DT.tooltip:AddLine('Raid Browser')
	DT.tooltip:AddLine('|cffFFFFFFClick|r to open', 1, 1, 1)
	DT.tooltip:Show()
end

local function OnLeave()
	DT.tooltip:Hide()
end

local function OnClick(self, button)
	OpenRaidBrowser()
end

DT:RegisterDatatext(
	'Raid Browser',
	{ 'PLAYER_ENTERING_WORLD' },
	OnEvent,
	nil,
	OnClick,
	OnEnter,
	OnLeave,
	'Raid Browser'
)