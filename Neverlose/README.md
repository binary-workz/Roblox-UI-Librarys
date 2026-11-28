# Neverlose UI

[Source](source/Library.luau) · [License notice](source/LICENSE-NOTICE.md) · [Upstream](https://github.com/ImInsane-1337/neverlose-ui) · [Raw source](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Neverlose/source/Library.luau)

## Getting started

This guide is for the ImInsane-1337 Neverlose library, not another Neverlose fork. It requires an authorized Luau client environment with HTTP loading, dynamic compilation and supported asset/file functions. This is not a standard Roblox Studio LocalScript loader. Review code before use; external Roblox assets remain. Examples are source-reviewed, not runtime-tested.

## Complete starter menu

Copy the entire block. Right Control opens/closes; Right Shift unloads. The window opens during creation; call Init after creating all pages and sections. Flags must be unique.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Neverlose/source/Library.luau"))()
local Window = UI:Window({Name = "My UI", SubName = "v1.0"})
local Main = Window:Page({Name = "Main", Columns = 2})
local Settings = Window:Page({Name = "Settings"})
local Controls = Main:Section({Name = "Controls", Side = 1})
local Details = Main:Section({Name = "Details", Side = 2})

local Toggle = Controls:Toggle({Name = "Enabled", Flag = "Enabled", Default = false, Callback = print})
local Slider = Controls:Slider({Name = "Volume", Flag = "Volume", Min = 0, Max = 100, Default = 50, Decimals = 0, Suffix = "%", Callback = print})
local Dropdown = Controls:Dropdown({Name = "Mode", Flag = "Mode", Items = {"Basic", "Advanced"}, Default = "Basic", Multi = false, Callback = print})
local Input = Controls:Textbox({Flag = "Name", Default = "", Placeholder = "Type here", Numeric = false, Finished = true, Callback = print})
local Color = Details:Label("Accent"):Colorpicker({Flag = "Color", Default = Color3.fromRGB(100, 170, 255), Callback = print})
local Bind = Details:Keybind({Name = "Shortcut", Flag = "Shortcut", Default = Enum.KeyCode.E, Mode = "Toggle", Callback = print})
Details:Label("UI-only demo")
Details:Button({Name = "Notify", Callback = function()
    UI:Notification({Title = "Hello", Duration = 3})
end})
local SettingsSection = Settings:Section({Name = "Menu", Side = 1})

local connection
local function unload()
    if connection then connection:Disconnect(); connection = nil end
    UI:Unload()
end
SettingsSection:Button({Name = "Unload UI", Callback = unload})
Window:Init()
UI.MenuKeybind = tostring(Enum.KeyCode.RightControl)
connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then unload() end
end)
```

## Layout and window

```lua
Window:Category("General")
local Page = Window:Page({Name = "Extra", Columns = 2})
local Left = Page:Section({Name = "Left", Side = 1, Description = "Optional description"})
local Right = Page:Section({Name = "Right", Side = 2})
Window:SetCenter()
Window:SetOpen(true)
-- Window:SetOpen(false) -- hide, not unload
-- Page:Turn(true) -- select page
-- Window:Init() -- initialize newly built pages
```

`Side` is the column index. The library keeps menu keybinds as strings, so assign `UI.MenuKeybind = tostring(Enum.KeyCode.Insert)` to change the toggle key.

## Controls

Use the `Controls` section from the starter for these snippets. Use unique Flags; never reuse the starter's identifiers.
### Toggle

```lua
local t = Controls:Toggle({Name = "Option", Flag = "Toggle2", Default = false, Callback = print})
t:Set(true)
print(t:Get())
t:SetVisibility(true)
```
### Slider

```lua
local s = Controls:Slider({Name = "Amount", Flag = "Slider2", Min = 0, Max = 10, Default = 5, Decimals = 1, Suffix = " units", Callback = print})
s:Set(7.5)
print(s:Get())
s:SetVisibility(true)
```
### Dropdown

```lua
local d = Controls:Dropdown({Name = "Mode", Flag = "Dropdown2", Items = {"A", "B"}, Default = "A", Multi = false, Callback = print})
d:Add("C")
d:Set("C")
print(d:Get())
d:Remove("A")
d:Refresh({"X", "Y"}, "X")
d:SetVisibility(true)
local multi = Controls:Dropdown({Name = "Options", Flag = "Multi2", Items = {"A", "B", "C"}, Default = {"A", "B"}, Multi = true, Callback = print})
multi:Set({"B", "C"})
```
### Listbox

```lua
local list = Controls:Listbox({Flag = "List2", Items = {"One", "Two"}, Default = "One", Multi = false, Size = 125, Callback = print})
list:Add("Three")
list:Set("Two")
print(list:Get())
list:Remove("One")
list:Refresh({"A", "B"})
list:SetVisibility(true)
```
### Button

```lua
local btn = Controls:Button({Name = "Run", Callback = function() print("Clicked") end})
btn:Press()
btn:SetVisibility(true)
```
### Label

```lua
local label = Controls:Label("Ready")
label:SetText("Updated")
label:SetVisibility(true)
```
### Textbox

```lua
local text = Controls:Textbox({Flag = "Text2", Default = "", Placeholder = "Enter text", Numeric = false, Finished = true, Callback = print})
text:Set("Hello")
print(text:Get())
text:SetVisibility(true)
```
### Color picker

```lua
local c = Controls:Label("Color"):Colorpicker({Flag = "Color2", Default = Color3.fromRGB(255, 100, 100), Callback = function(color, alpha) print(color, alpha) end})
c:Set(Color3.fromRGB(100, 200, 255), 1)
local color, alpha = c:Get()
print(color, alpha)
```
### Keybind

```lua
local k = Controls:Keybind({Name = "Key", Flag = "Key2", Default = Enum.KeyCode.Q, Mode = "Hold", Callback = print})
k:Set(Enum.KeyCode.R)
k:SetMode("Toggle")
print(k:Get())
```
### Attached controls and nested settings

```lua
local parent = Controls:Toggle({Name = "Advanced", Flag = "Parent2", Default = false, Callback = print})
parent:Colorpicker({Flag = "NestedColor", Default = Color3.fromRGB(255, 255, 255), Callback = print})
parent:Keybind({Flag = "NestedKey", Default = Enum.KeyCode.T, Mode = "Toggle", Callback = print})
-- The snapshot exposes Toggle:Settings(size) for a nested settings container.
-- Create it once; that call replaces the Settings field on the toggle.
local nested = parent:Settings()
nested:Slider({Name = "Amount", Flag = "NestedSlider", Min = 0, Max = 100, Default = 25, Callback = print})
```

## Notification, keybind list and themes

```lua
UI:Notification({Title = "Saved", Duration = 3})
local keys = UI:KeybindList("Shortcuts")
keys:SetVisibility(true)
local key = keys:Add("Example", "E")
key:Set("Example", "Q")
key:SetStatus(true)
UI:ChangeTheme("Accent", Color3.fromRGB(110, 170, 255))
UI:ChangeTheme("AccentGradient", Color3.fromRGB(80, 120, 255))
```

## Settings and configuration

Use the built-in Settings page instead of manually creating another page with the same name. It provides configuration and theme controls. Call before Window:Init. `GetConfig` and `LoadConfig` serialize/restore flag state. File operations require supported file APIs.

```lua
-- Optional built-in settings page:
UI:CreateSettingsPage(Window)
-- Export and restore:
local config = UI:GetConfig()
UI:LoadConfig(config)
-- UI:DeleteConfig("example") -- removes the named saved configuration
-- UI:RefreshConfigsList(list) -- refresh a config selector
print(UI.Flags.Enabled)
```

## Lifecycle and utilities

```lua
local connection
connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then
        connection:Disconnect()
        UI:Unload()
    end
end)
-- Do not install this handler a second time if using the starter.
```

The library offers `UI:Connect(signal, callback, name)` and `UI:Disconnect(name)` for tracked event handlers. It also exposes helpers `Round`, `ToRich`, `ChangeTheme` and `GetConfig` for formatting and state. The Watermark constructor accepts an array of text and image entries and updates an existing watermark instead of returning a control. It starts hidden. Example:

```lua
UI:Watermark({"My UI", "Ready"})
UI.WatermarkFrame.Instance.Visible = true
UI:Watermark({"My UI", "Updated"})
-- UI.WatermarkFrame.Instance.Visible = false
```

 The public construction APIs are shown above; rendering, mouse geometry, and internal animation methods are not part of the recommended API.

## Troubleshooting

- Use `Items`, not Options or Values, in Dropdown and Listbox.
- Standalone color pickers are attached to a Label; toggles can also host color pickers and keybinds.
- Use `Window:Init()` after adding controls.
- If a custom font or image fails, check asset access and environment support. Do not load an unrelated fork to solve a missing method.
