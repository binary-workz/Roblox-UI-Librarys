# FlowUI

[Source](source/Library.luau) · [Attribution](source/NOTICE.md) · [Raw source](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/FlowUI/source/Library.luau) · [Restored upstream project](https://github.com/deathstrat/FlowUI) · [Upstream source](https://github.com/deathstrat/FlowUI/blob/main/Source.luau) · [Upstream reference](https://github.com/deathstrat/FlowUI/blob/main/README.md)

## Source and licensing status

FlowUI is a restored copy of OuroFlow, originally published by joustingmatch as `joustingmatch/-3`, according to the restoration's README. The original repository was deleted. This repository hosts the unmodified restored source; original attribution is retained in the source and [notice](source/NOTICE.md). No standalone upstream license was found.

## Getting started

The loader below uses the source hosted in this repository. The loader requires an authorized Luau environment with HTTP and dynamic compilation support. Review third-party source before running it. Examples are UI-only and source-reviewed, not runtime-tested.

## Complete starter menu

Right Control toggles visibility; Right Shift destroys the window.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/FlowUI/source/Library.luau"))()
local Window = UI:CreateWindow({
    Name = "FlowUI Preview", LoadingSubtitle = "UI Demo",
    Size = UDim2.fromOffset(760, 520),
    ToggleUIKeybind = "RightControl",
    ConfigurationSaving = {Enabled = false, FolderName = "FlowPreview"},
    Home = false, Density = "Compact", Backdrop = false
})
local Main = Window:CreateTab({Name = "Main", Icon = "house"})
local General = Main:CreateSubTab({Name = "General"})
local Left = General:AddLeftGroupbox({Name = "Controls", Icon = "settings"})
local Right = General:AddRightGroupbox({Name = "Appearance", Icon = "palette"})

Left:CreateToggle({Name = "Enabled", CurrentValue = false, Flag = "Enabled", Callback = print})
Left:CreateSlider({Name = "Volume", Range = {0, 100}, Increment = 1, CurrentValue = 50, Flag = "Volume", Callback = print})
Left:CreateDropdown({Name = "Mode", Options = {"Basic", "Advanced"}, CurrentOption = "Basic", Flag = "Mode", Callback = print})
Left:CreateInput({Name = "Text", PlaceholderText = "Enter text", Flag = "Text", Callback = print})
Right:CreateColorPicker({Name = "Accent", Color = Color3.fromRGB(110, 170, 255), Flag = "Accent", Callback = print})
Right:CreateButton({Name = "Notify", Style = "Primary", Callback = function()
    UI:Notify({Title = "Preview", Content = "Button clicked", Type = "Success", Duration = 3})
end})
Right:CreateButton({Name = "Nebula theme", Callback = function()
    UI:SetTheme("Nebula")
end})

local connection
local unloaded = false
local function unload()
    if unloaded then return end
    unloaded = true
    if connection then connection:Disconnect(); connection = nil end
    Window:Destroy()
    print("FlowUI unloaded")
end
Right:CreateButton({Name = "Unload UI", Callback = unload})
connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then unload() end
end)
print("FlowUI.lua previewed")
```

## Layout and controls

`UI:CreateWindow(options)` constructs the window. `Window:CreateTab(config)` adds a tab, `Tab:CreateSubTab(config)` adds a sub-tab, and `SubTab:AddLeftGroupbox(config)` / `AddRightGroupbox(config)` create the two-column containers. Controls may also be placed directly in tabs.

The constructors use configuration tables and optional unique `Flag` strings.

```lua
local t = Left:CreateToggle({Name = "Switch", CurrentValue = false, Flag = "Switch2", Callback = print})
Left:CreateDropdown({Name = "Options", Options = {"A", "B", "C"}, MultipleOptions = true, CurrentOption = {"A"}, Flag = "Multi2", Callback = function(values)
    print(table.concat(values, ", "))
end})
Left:CreateKeybind({Name = "Action", CurrentKeybind = "G", Flag = "ActionKey", Callback = function() print("Pressed") end})
Right:CreateInput({Name = "Amount", Numeric = true, PlaceholderText = "0", Flag = "Amount", Callback = print})
Right:CreateButton({Name = "Confirm", Confirm = true, Callback = function() print("Confirmed") end})
```

Flagged elements can be accessed using `UI.Flags[flag]`. Handles support common state methods such as `Set`, `Get`, `SetVisible` and `Destroy` where applicable. See the upstream reference for additional elements, tooltips, dependent controls, themes, configuration persistence and the Dynamic Island.

## Theme and lifecycle

```lua
UI:SetTheme("Nebula")
Window:SetKeybind("RightControl")
-- Window:Destroy()
-- UI:Destroy() -- destroys every window
```

The starter disables configuration saving and does not download custom fonts explicitly. Optional assets and other upstream dependencies may require network access. Disconnect custom input listeners before unloading. If a user closes the window independently, the example's input listener may remain until Right Shift is pressed.

The library source is mirrored here. Optional network dependencies are still present in the original source, including external icons and fonts, a region lookup through ipinfo.io, and Roblox server-list requests.
