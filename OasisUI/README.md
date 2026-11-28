# OasisUI

[Source](src/library.lua) · [License](src/LICENSE) · [Original project](https://github.com/Mold53/OasisUI) · [Raw source](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/OasisUI/src/library.lua)

## Getting started

This guide targets the unmodified OasisUI v1.9.1 release bundle. The loader requires an authorized Luau environment providing HTTP access and dynamic compilation, rather than an ordinary Roblox Studio LocalScript. Review third-party source before running it. The examples modify UI state only and are source-reviewed, not runtime-tested.

## Complete starter menu

Right Control toggles visibility; Right Shift unloads the interface.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/OasisUI/src/library.lua"))()
local Window = UI:CreateWindow({
    Title = "Oasis Preview", Subtitle = "UI Demo", Folder = "OasisPreview",
    Size = UDim2.fromOffset(760, 520), SidebarWidth = 164,
    Theme = "Obsidian", ToggleKey = Enum.KeyCode.RightControl,
    Resizable = true, Draggable = true, Settings = true,
    AutoLoad = false, AutoSave = false, User = false,
    CloseAction = "Unload"
})

local Main = Window:Tab({Title = "Main", Icon = "house", Columns = 2})
local General = Main:SubTab({Title = "General", Icon = "settings"})
local Module = General:Module({
    Title = "Workspace", Description = "UI-only demonstration",
    Side = "Left", Flag = "workspace", Default = false,
    Keybind = false, Opened = true, Callback = print
})
local Info = General:Section({Title = "Overview", Icon = "info", Side = "Right"})

local Toggle = Module:Toggle({Title = "Enabled", Flag = "enabled", Default = false, Callback = print})
local Slider = Module:Slider({Title = "Volume", Flag = "volume", Min = 0, Max = 100, Step = 1, Default = 50, Suffix = "%", Callback = print})
local Dropdown = Module:Dropdown({Title = "Mode", Flag = "mode", Values = {"Basic", "Advanced"}, Default = "Basic", Callback = print})
Module:Input({Title = "Name", Flag = "name", Placeholder = "Type here", Default = "", Callback = print})
Module:ColorPicker({Title = "Accent", Flag = "accent", Default = Color3.fromRGB(110, 170, 255), Callback = print})

Info:Paragraph({Title = "About", Content = "A standalone UI preview."})
local Status = Info:Label({Text = "Status", Value = "Ready"})
local Progress = Info:ProgressBar({Title = "Progress", Value = 25, Max = 100})
Info:Button({Title = "Update status", Style = "Primary", Callback = function()
    Status:SetValue("Updated")
    Progress:Set(75)
    UI:Notify({Title = "Preview", Content = "Updated UI state", Type = "Success", Duration = 3})
end})

local Interface = Window:Tab({Title = "Interface", Icon = "palette", Columns = 1})
local Appearance = Interface:Section({Title = "Appearance"})
Appearance:Dropdown({Title = "Theme", Values = {"Sapphire", "Obsidian", "Midnight", "Ocean", "Emerald", "Amber", "Crimson", "Rose", "Paper"}, Default = "Obsidian", Callback = function(value)
    UI:SetTheme(value)
end})

local connection
local unloaded = false
local function cleanup()
    unloaded = true
    if connection then connection:Disconnect(); connection = nil end
end
local function unload()
    if unloaded then return end
    cleanup()
    UI:Unload()
    print("OasisUI unloaded")
end
UI:OnUnload(cleanup)
Appearance:Button({Title = "Unload UI", Style = "Danger", Callback = unload})
connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then unload() end
end)
Window:SelectTab(Main)
print("OasisUI.lua previewed")
```

## Window and layout

| Method | Purpose |
|---|---|
| `UI:CreateWindow(config)` | Create a window; configure theme, sizing, visibility shortcut and built-in settings. |
| `Window:Tab({Title, Icon, Columns})` | Add a tab with one or two columns. |
| `Tab:SubTab({Title, Icon})` | Add a sub-tab. |
| `Tab:Module(config)` | Create an expandable module with a switch and optional keybind. |
| `Tab:Section({Title, Side})` | Create a settings card without a switch. |
| `Window:SelectTab(tab)` | Select a tab or sub-tab. |
| `Window:TabSection(text)` | Add a sidebar heading. |

Cards can be rearranged between columns and marked as favorites. Search and built-in settings are enabled by default. Module options include `Flag`, `Default`, `Opened`, `Side`, `Keybind`, and `Callback`.

## Controls

Modules, sections, groups and floating panels accept these constructors. Examples below use the `Module` from the starter. Use unique flags.

```lua
local t = Module:Toggle({Title = "Switch", Flag = "switch2", Default = false, Callback = print})
t:Set(true)
local c = Module:Checkbox({Title = "Checkbox", Default = true, Callback = print})
local s = Module:Slider({Title = "Amount", Min = 0, Max = 10, Default = 5, Step = 0.1, Callback = print})
s:Set(7.5)
Module:Range({Title = "Range", Min = 0, Max = 100, Default = {20, 80}, Callback = print})
local d = Module:Dropdown({Title = "Choice", Values = {"A", "B", "C"}, Default = "A", Callback = print})
d:Refresh({"A", "B", "C", "D"}, true)
Module:Dropdown({Title = "Multiple", Values = {"A", "B", "C"}, Multi = true, Default = {"A", "C"}, Callback = function(values) print(table.concat(values, ", ")) end})
Module:Input({Title = "Text", Default = "", Placeholder = "Enter text", Callback = print})
Module:Keybind({Title = "Shortcut", Default = "G", Mode = "Toggle", Callback = print})
Module:ColorPicker({Title = "Color", Default = Color3.fromRGB(120, 160, 255), Callback = print})
Module:Segmented({Title = "Mode", Values = {"Low", "High"}, Default = "Low", Callback = print})
Module:Button({Title = "Action", Callback = function() print("Clicked") end})
```

Common state methods include `Get()`, `Set(value, silent?)`, `OnChanged(fn)`, `Reset()`, `SetVisible(bool)`, `SetLocked(bool, reason)` and `Destroy()`. Controls support conditional state with `DependsOn(element, predicate, mode)` (lock or hide).

### Additional elements

```lua
local Group = Module:Group({Title = "Extra", Opened = true})
Group:Toggle({Title = "Extra option", Default = false, Callback = print})
Module:Divider({Text = "Status"})
Module:Label({Text = "State", Value = "Ready"})
Module:Paragraph({Title = "Info", Content = "Read-only description"})
local Bar = Module:ProgressBar({Title = "Progress", Value = 20, Max = 100})
Bar:Set(50)
local Log = Module:Log({Height = 120, MaxLines = 20, Timestamps = true})
Log:Add("Preview initialized")
```

## Floating panels

```lua
local Panel = Window:Panel({Title = "Quick panel", Id = "quick", Size = Vector2.new(260, 320), Closable = true, Collapsible = true})
Panel:Toggle({Title = "Option", Default = false, Callback = print})
-- Panel:Hide()
-- Panel:Show()
-- Panel:Destroy()
```

## Notifications and dialogs

```lua
UI:Notify({Title = "Saved", Content = "Settings updated", Type = "Success", Duration = 3})
Window:Dialog({Title = "Confirm", Content = "Continue?", Buttons = {
    {Title = "Cancel", Callback = function() print("Cancelled") end},
    {Title = "Continue", Style = "Primary", Callback = function() print("Confirmed") end}
}})
```

## Theme, configuration and lifecycle

```lua
UI:SetTheme("Midnight")
UI:SetAccent(Color3.fromRGB(100, 160, 255))
Window:SetScale(0.9)
Window:SetSize(UDim2.fromOffset(780, 520))
Window:Center()
-- UI:Unload()
```

The built-in config manager is `Window.Config`. It exposes `Save(name)`, `Load(name)`, `Rename(old, new)`, `Delete(name)`, `List()`, `SetAutoload(name)`, `GetAutoload()`, `Export()` and `Import(text)`. File persistence requires a compatible environment. The starter disables automatic saving and loading. Flagged controls are accessible through `UI.Flags`.

For further controls, keybind capture options and theme tokens, consult the [upstream v1.9.1 reference](https://github.com/Mold53/OasisUI/tree/v1.9.1).

## Troubleshooting

- Match the exact capitalization of the loader path and API names.
- Avoid assigning Right Shift as the visibility key when using the starter unload handler.
- Some icon and image assets may require network or Roblox asset access.
- Disconnect your own input listeners when unloading.
- The original bundled source and MIT license are preserved without modification.
