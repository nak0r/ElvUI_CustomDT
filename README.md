# ElvUI_CustomDT

A modular collection of custom DataTexts built for **ElvUI 6.09** on **World of Warcraft: Wrath of the Lich King (3.3.5a)**.

Designed as a lightweight, extensible container so new custom DataTexts can be added simply by dropping a standalone `.lua` file into the addon folder and registering it in the `.toc`.

---

## Included DataTexts

### 1. Raid Browser (`RaidBrowser.lua`)
Provides a quick-launch button for [RaidBrowser](https://github.com/Ostoic/RaidBrowser).
* **Display:** `Raid Browser`
* **Left / Right-Click:** Opens the RaidBrowser window (simulates `/rb` so it remains compatible across addon updates).
* **Tooltip:** Displays usage hint; prints a chat warning if `RaidBrowser` is not loaded.

### 2. LootClicker (`LootClicker.lua`)
Provides live status tracking and quick controls for [LootClicker](https://gitlab.com/Artur91425/LootClicker/).
* **Display:** `Auto Loot: ON` (green) or `Auto Loot: OFF` (red), updating automatically whenever LootClicker is toggled from any source.
* **Left-Click:** Toggles LootClicker on or off.
* **Right-Click:** Opens the LootClicker Interface Options panel.
* **Tooltip:** Displays current enabled/disabled status, active per-quality roll rules (Uncommon, Rare, Epic) including Smart Disenchant and Only BoE flags, exception item count, and active chat spam filters.
* <img src="https://github.com/nak0r/ElvUI_CustomDT/blob/main/lootclickerdt.png">

---

## Installation

1. Download or clone this repository into your WoW AddOns directory:
   ```text
   World of Warcraft\Interface\AddOns\ElvUI_CustomDT\
   ```
2. Ensure the folder contains:
   ```text
   ElvUI_CustomDT/
   ├── ElvUI_CustomDT.toc
   ├── RaidBrowser.lua
   └── LootClicker.lua
   ```
3. *(Optional)* Remove any standalone versions of `ElvUI_RaidBrowserLauncher` or `ElvUI_LootClickerDT` to avoid duplicate DataText entries.
4. Restart WoW or `/reload`, then assign **Raid Browser** or **LootClicker** to any DataText panel via `/ec` -> **DataTexts**.

---

## Adding Future DataTexts

Because each module is self-contained with `local` scope, adding a new DataText requires no changes to existing files:

1. Create a new `.lua` file in `ElvUI_CustomDT/` (e.g., `MyCustomDT.lua`):
   ```lua
   local E, L, V, P, G = unpack(ElvUI)
   local DT = E:GetModule('DataTexts')

   local function OnEvent(self)
       self.text:SetText('My DataText')
   end

   local function OnClick(self, button)
       -- Click behavior
   end

   local function OnEnter(self)
       DT:SetupTooltip(self)
       DT.tooltip:AddLine('My DataText')
       DT.tooltip:Show()
   end

   local function OnLeave()
       DT.tooltip:Hide()
   end

   DT:RegisterDatatext('My DataText', { 'PLAYER_ENTERING_WORLD' }, OnEvent, nil, OnClick, OnEnter, OnLeave)
   ```
2. Add the filename to `ElvUI_CustomDT.toc`:
   ```ini
   MyCustomDT.lua
   ```
3. *(Optional)* If your DataText hooks into another addon, list that addon under `## OptionalDeps:` in `ElvUI_CustomDT.toc` and add an existence check at the top of your `.lua` file so `ElvUI_CustomDT` loads cleanly even if the dependency is disabled.

---

## Compatibility
* **Game Client:** WoW 3.3.5a (`Interface: 30300`)
* **Required Dependency:** ElvUI (tested on v6.09)
* **Optional Dependencies:** RaidBrowser, LootClicker
