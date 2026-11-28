# Luna Interface Suite

[Source](source/Library.luau) · [License (BSD-3-Clause)](source/LICENSE) · [Upstream](https://github.com/Nebula-Softworks/Luna-Interface-Suite) · [Raw source](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Luna/source/Library.luau)

## Getting started

This guide targets the hosted Luna source. The upstream source displays a deprecation notice; this is a snapshot, not a claim of active maintenance. The loader needs a Luau client with HTTP and dynamic compilation capabilities. These are not standard Studio LocalScript APIs. Review remote code and use an authorized test environment. Luna fetches external icons and assets. Examples are source-reviewed, not runtime-tested.

## Complete starter menu

Copy the entire script. Flags are unique IDs for configuration-backed controls. The UI is demonstration-only. Right Shift requests destruction rather than minimizing.

```lua
local Luna = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Luna/source/Library.luau"))()
local Window = Luna:CreateWindow({
    Name = "My UI", Subtitle = "v1.0",
    LogoID = "6031097225", LoadingEnabled = false,
    ConfigSettings = {ConfigFolder = "MyUI"},
    KeySystem = false
})
local Main = Window:CreateTab({
    Name = "Main", Icon = "view_in_ar", ImageSource = "Material",
    ShowTitle = true
})
local Settings = Window:CreateTab({Name = "Settings", Icon = "settings", ImageSource = "Material"})
local Controls = Main:CreateSection("Controls")

local Toggle = Controls:CreateToggle({
    Name = "Enabled", CurrentValue = false, Callback = print
}, "Enabled")
local Slider = Controls:CreateSlider({
    Name = "Volume", Range = {0, 100}, Increment = 1,
    CurrentValue = 50, Callback = print
}, "Volume")
local Dropdown = Controls:CreateDropdown({
    Name = "Mode", Options = {"Basic", "Advanced"},
    CurrentOption = {"Basic"}, MultipleOptions = false,
    Callback = print
}, "Mode")
local Input = Controls:CreateInput({
    Name = "Name", CurrentValue = "", PlaceholderText = "Type here",
    Numeric = false, Enter = true, Callback = print
}, "Name")
local Color = Controls:CreateColorPicker({
    Name = "Accent", Color = Color3.fromRGB(100, 170, 255), Callback = print
}, "Color")
local Bind = Controls:CreateBind({
    Name = "Shortcut", CurrentBind = "E",
    HoldToInteract = false, Callback = print, OnChangedCallback = print
}, "Shortcut")
Main:CreateLabel({Text = "UI demo", Style = 1})
Main:CreateParagraph({Title = "About", Text = "UI-only controls"})
Main:CreateDivider()
Main:CreateButton({
    Name = "Notify", Callback = function()
        Luna:Notification({Title = "Hello", Content = "Pressed", Icon = "view_in_ar", ImageSource = "Material"})
    end
})

local connection
local function unload()
    if connection then connection:Disconnect(); connection = nil end
    Luna:Destroy()
end
Settings:CreateButton({Name = "Unload UI", Callback = unload})
connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then unload() end
end)
Main:Activate()
```

## Window, tabs and sections

`CreateWindow` takes Name, Subtitle, LogoID, LoadingEnabled, LoadingTitle, LoadingSubtitle, ConfigSettings and optional KeySystem settings. Leave KeySystem false for ordinary UI demos. A tab is created with Name, Icon, ImageSource and ShowTitle. ImageSource selects an icon provider; the starter uses Material. Sections are containers with the same core element constructors as tabs.

```lua
local Extra = Window:CreateTab({Name = "Extra", Icon = "view_in_ar", ImageSource = "Material"})
local Group = Extra:CreateSection("General")
Group:Set("Renamed section")
Extra:Activate()
-- Group:Destroy() -- destroys that section
-- Optional home dashboard (leave out if not needed):
-- local Home = Window:CreateHomeTab({Icon = 1})
-- Home:Activate()
```

## Controls

The following examples assume `Main` from the starter. Each configuration-backed element uses a new flag. `Set` accepts a settings table, not a bare value.
### Button

```lua
local button = Main:CreateButton({Name = "Run", Description = "Click to print", Callback = function() print("Run") end})
button:Set({Name = "Run again"})
-- button:Destroy()
```
### Label

```lua
local label = Main:CreateLabel({Text = "Ready", Style = 1})
label:Set({Text = "Updated", Style = 1})
-- Styles select the label/info/warning presentation.
```
### Paragraph

```lua
local p = Main:CreateParagraph({Title = "Info", Text = "Initial text"})
p:Set({Title = "Updated", Text = "New text"})
```
### Divider

```lua
Main:CreateDivider()
```
### Toggle

```lua
local t = Main:CreateToggle({Name = "Enabled", Description = "Optional", CurrentValue = false, Callback = print}, "Toggle2")
t:Set({CurrentValue = true})
print(t.CurrentValue)
```
### Slider

```lua
local s = Main:CreateSlider({Name = "Level", Range = {0, 10}, Increment = 0.5, CurrentValue = 5, Callback = print}, "Slider2")
s:Set({CurrentValue = 7.5})
print(s.CurrentValue)
```
### Dropdown

```lua
local d = Main:CreateDropdown({Name = "Mode", Options = {"A", "B"}, CurrentOption = {"A"}, MultipleOptions = false, Callback = print}, "Dropdown2")
d:Set({Options = {"A", "B", "C"}, CurrentOption = {"C"}})
print(d.CurrentOption)
local multi = Main:CreateDropdown({Name = "Multiple", Options = {"A", "B", "C"}, CurrentOption = {"A", "B"}, MultipleOptions = true, Callback = print}, "Multi2")
multi:Set({CurrentOption = {"B", "C"}})
```
### Input

```lua
local i = Main:CreateInput({Name = "Text", CurrentValue = "", PlaceholderText = "Enter text", RemoveTextAfterFocusLost = false, Numeric = false, Enter = true, MaxCharacters = 24, Callback = print}, "Input2")
i:Set({CurrentValue = "Hello"})
```
### Bind and keybind

```lua
local k = Main:CreateBind({Name = "Hold shortcut", CurrentBind = "Q", HoldToInteract = true, Callback = print, OnChangedCallback = print}, "Bind2")
k:Set({CurrentBind = "R"})
-- The older non-flagged tab method is also available:
local legacy = Main:CreateKeybind({Name = "Legacy shortcut", CurrentBind = "T", HoldToInteract = false, Callback = print})
legacy:Set({CurrentBind = "Y"})
```
### Color picker

```lua
local c = Main:CreateColorPicker({Name = "Accent", Color = Color3.fromRGB(255, 100, 100), Callback = print}, "Color2")
c:Set({Color = Color3.fromRGB(100, 200, 255)})
```

## Notifications

```lua
Luna:Notification({Title = "Saved", Content = "Your preferences were saved", Icon = "view_in_ar", ImageSource = "Material"})
```

## Configuration and themes

Build the built-in settings sections after creating controls. Config file operations require the environment's file APIs and are unavailable in Studio. SaveConfig and LoadConfig return a result and error where applicable. Use unique flags and avoid saving sensitive data.

```lua
Settings:BuildConfigSection()
Settings:BuildThemeSection()
-- Optional manual operations:
local success, err = Luna:SaveConfig("Default")
print(success, err)
local loaded, loadError = Luna:LoadConfig("Default")
print(loaded, loadError)
local configs = Luna:RefreshConfigList()
print(configs)
-- Luna:LoadAutoloadConfig() -- after all controls exist
```

## State and cleanup

Configuration-aware controls are registered in `Luna.Options`. Inspect an element's CurrentValue, CurrentOption or Settings as appropriate. Use the returned element's `Set({...})` to change it and `Destroy()` to remove it. `Slider:UpdateValue(value)`, `Toggle:UpdateState(boolean)` and `Paragraph:Update()` exist in this snapshot but the settings-table Set method is the usual public update path. Call `Luna:Destroy()` to remove the GUI, and disconnect your own handlers first. Complete teardown of legacy event handlers is not runtime-verified.

## Troubleshooting

- Use `CreateBind`, not Fluent's AddKeybind, for a flag-backed key.
- Luna uses `CurrentValue`, `Range`, `Increment`, `CurrentOption`, and `MultipleOptions`, not Fluent's defaults.
- An icon or asset may fail independently of the Lua loader. Check network availability and asset permissions.
- This guide documents UI constructors and user-facing state methods, not internal rendering and animation functions.
