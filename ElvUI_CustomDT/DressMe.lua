local E, L, V, P, G = unpack(ElvUI)
local DT = E:GetModule('DataTexts')

local function OpenDressMe()
	if not IsAddOnLoaded('DressMe') then
		E:Print('|cffFF3333DressMe|r addon is not loaded.')
		return
	end

	ChatFrame1EditBox:SetText('/dressme')
	ChatEdit_SendText(ChatFrame1EditBox, 0)
end

local function OnEvent(self)
	self.text:SetText('DressMe')
end

local function OnEnter(self)
	DT:SetupTooltip(self)
	DT.tooltip:AddLine('DressMe')
	DT.tooltip:AddLine('|cffFFFFFFClick|r to open', 1, 1, 1)
	DT.tooltip:Show()
end

local function OnLeave()
	DT.tooltip:Hide()
end

local function OnClick(self, button)
	OpenDressMe()
end

DT:RegisterDatatext(
	'DressMe',
	{ 'PLAYER_ENTERING_WORLD' },
	OnEvent,
	nil,
	OnClick,
	OnEnter,
	OnLeave,
	'DressMe'
)