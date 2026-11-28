# Fluent-Soluna

[Source](source/Library.luau) · [License](source/LICENSE) · [Original project](https://github.com/Soluna-Development/Library) · [Raw source](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Fluent-Soluna/source/Library.luau)

## Project lineage

Fluent-Soluna is a fork of [Fluent Renewed](https://github.com/ActualMasterOogway/Fluent-Renewed), which is itself a fork of the original [Fluent by Dawid Scripts](https://github.com/dawid-scripts/Fluent).

```text
Fluent (Dawid Scripts)
└── Fluent Renewed
    └── Fluent-Soluna (Soluna Development)
```

This repository uses the name Fluent-Soluna to distinguish this fork from original Fluent. The hosted source and original license are unchanged.

## Getting started

This guide targets the exact hosted Soluna snapshot. The loader requires a Luau client environment that provides HTTP loading and dynamic compilation; these are not ordinary Roblox Studio LocalScript APIs. Only run reviewed code in an authorized environment. All examples affect UI state only. External assets may still be required. The examples are source-reviewed, not runtime-tested.

## Complete starter menu

Copy this block as one script. Right Control minimizes; Right Shift destroys the menu. IDs (the first argument of stateful controls) must be unique.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Fluent-Soluna/source/Library.luau"))()
local Window = UI:CreateWindow({
    Title = "My UI", SubTitle = "v1.0",
    TabWidth = 140, Size = UDim2.fromOffset(600, 440),
    MinSize = Vector2.new(470, 380), Resize = true,
    Acrylic = false, Theme = "Dark",
    MinimizeKey = Enum.KeyCode.RightControl
})
local Main = Window:CreateTab({Title = "Main", Icon = "house"})
local Settings = Window:CreateTab({Title = "Settings", Icon = "settings"})
local Controls = Main:CreateSection("Controls")

local Toggle = Controls:CreateToggle("Enabled", {
    Title = "Enabled", Default = false,
    Callback = function(value) print(value) end
})
local Slider = Controls:CreateSlider("Volume", {
    Title = "Volume", Min = 0, Max = 100, Default = 50, Rounding = 0,
    Callback = function(value) print(value) end
})
local Dropdown = Controls:CreateDropdown("Mode", {
    Title = "Mode", Values = {"Basic", "Advanced"}, Default = 1, Multi = false,
    Callback = function(value) print(value) end
})
local Input = Controls:CreateInput("Name", {
    Title = "Name", Default = "", Placeholder = "Type here",
    Numeric = false, Finished = true, MaxLength = 32,
    Callback = function(value) print(value) end
})
local Color = Controls:CreateColorpicker("Accent", {
    Title = "Accent", Default = Color3.fromRGB(110, 170, 255),
    Transparency = 0, Callback = function(value) print(value) end
})
local Bind = Controls:CreateKeybind("Action", {
    Title = "Action key", Default = Enum.KeyCode.E, Mode = "Toggle",
    Callback = function(active) print(active) end,
    ChangedCallback = function(key) print(key) end
})
local Paragraph = Main:CreateParagraph("Info", {Title = "About", Content = "A UI-only example."})
Main:CreateButton({Title = "Notify", Description = "Display a message",
    Callback = function()
        UI:Notify({Title = "Hello", Content = "Button clicked", Duration = 3})
    end
})

local connection
local function unload()
    if connection then connection:Disconnect(); connection = nil end
    UI:Destroy()
end
Settings:CreateButton({Title = "Unload UI", Callback = unload})
connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then unload() end
end)
Window:SelectTab(1)
```

## Window, tabs and sections

| API | Purpose |
|---|---|
| `UI:CreateWindow(config)` | Create one window; configure title, subtitle, size, tab width, acrylic, theme and minimize key. |
| `Window:CreateTab({Title, Icon})` | Add a navigation tab. |
| `Tab:CreateSection("Title")` | Create a group of elements. |
| `Window:SelectTab(1)` | Select a tab by index. |
| `Window:Minimize()` | Toggle the window's minimized state; not an unload. |

Soluna accepts `Window`, `AddWindow`, and `CreateWindow` on the library; `Tab`, `AddTab`, and `CreateTab` on the window; `Section`, `AddSection`, and `CreateSection` on a tab. Controls support `CreateX`, `AddX`, and `X` aliases.

## Controls: one example per constructor

These snippets use the `Main` tab from the starter. A section supports the same constructors. Use new IDs if adding them to the starter.
### Button

Runs a callback when clicked. No state ID.

```lua
Main:CreateButton({Title = "Run", Description = "Optional text", Callback = function() print("Clicked") end})
```
### Toggle

Boolean; Default sets initial value.

```lua
local t = Main:CreateToggle("Toggle2", {Title = "Toggle", Default = false, Callback = print})
t:SetValue(true)
t:OnChanged(function(value) print(value) end)
print(t.Value)
```
### Slider

Numeric range; Rounding specifies decimal places.

```lua
local s = Main:CreateSlider("Slider2", {Title = "Amount", Min = 0, Max = 10, Default = 5, Rounding = 1, Callback = print})
s:SetValue(7.5)
s:OnChanged(print)
print(s.Value)
```
### Dropdown (single)

Values are choices; Default can be a selection index. Multi=false.

```lua
local d = Main:CreateDropdown("Single2", {Title = "Mode", Values = {"A", "B"}, Default = 1, Multi = false, Callback = print})
d:SetValues({"A", "B", "C"})
d:SetValue("C")
d:OnChanged(print)
print(d.Value)
```
### Dropdown (multiple)

Multi=true; selection state is a table keyed by selected choices.

```lua
local d = Main:CreateDropdown("Multi2", {Title = "Options", Values = {"A", "B", "C"}, Default = {"A", "B"}, Multi = true, Callback = print})
d:SetValue({A = true, C = true})
for name, selected in pairs(d.Value) do print(name, selected) end
```
### Input

Text or numeric input; Finished controls commit behavior.

```lua
local i = Main:CreateInput("Input2", {Title = "Text", Default = "", Placeholder = "Enter text", Numeric = false, Finished = true, MaxLength = 24, Callback = print})
i:SetValue("Hello")
i:OnChanged(print)
print(i.Value)
```
### Color picker

Default is a Color3; optional Transparency is 0–1.

```lua
local c = Main:CreateColorpicker("Color2", {Title = "Color", Default = Color3.fromRGB(255, 100, 100), Transparency = 0, Callback = print})
c:SetValueRGB(Color3.fromRGB(100, 200, 255), 0)
c:SetValue({0.5, 1, 1}, 0)
c:OnChanged(print)
print(c.Value, c.Transparency)
```
### Keybind

Modes: Toggle, Hold, Always. GetState reads active state.

```lua
local k = Main:CreateKeybind("Key2", {Title = "Shortcut", Default = Enum.KeyCode.Q, Mode = "Toggle", Callback = print, ChangedCallback = print})
k:SetValue(Enum.KeyCode.R, "Hold")
k:OnClick(function() print("Pressed") end)
k:OnChanged(print)
print(k:GetState())
```
### Paragraph

Read-only text content.

```lua
local para = Main:CreateParagraph("Paragraph2", {Title = "Info", Content = "Initial", TitleAlignment = "Left", ContentAlignment = "Left"})
para:SetContent("Updated")
para:SetValue("Another update")
para:OnChanged(print)
```

## Notifications and dialogs

```lua
UI:Notify({Title = "Saved", Content = "Your changes were saved", SubContent = "Optional detail", Duration = 4})
Window:Dialog({
    Title = "Confirm", Content = "Continue?",
    Buttons = {
        {Title = "Yes", Callback = function() print("Yes") end},
        {Title = "No", Callback = function() print("No") end}
    }
})
```

## Themes, state and lifecycle

```lua
UI:SetTheme("Dark")
UI:ToggleTransparency(false)
-- Acrylic can be toggled only if enabled when creating the window.
-- UI:ToggleAcrylic(false)
print(UI.Options.Enabled.Value)
-- Destroy a control when it is no longer needed:
-- Toggle:Destroy()
-- Destroy the entire UI (disconnect your own connections first):
-- UI:Destroy()
```

The stateful controls are stored in `UI.Options` by their unique IDs. `OnChanged` registers a listener; callbacks may run during initialization or programmatic changes. The library does not automatically clean up connections you create yourself. `GetIcon` (`UI.Utilities:GetIcon("house")`) resolves an icon. Built-in themes can be inspected with `print(table.concat(UI.Themes, ", "))` if the exposed theme list is available in your version.

## Soluna-specific features

### Tab alignment and search

```lua
Window:SetAlignment("Top") -- Left, Right, Top, Bottom
print(Window:GetAlignment())
Window.TabSearchBox.Visible = false -- hides search, may leave reserved space
local searchable = Main:CreateDropdown("SearchDemo", {
    Title = "Searchable choices", Values = {"Apple", "Banana", "Cherry"},
    Default = 1, Searchable = true, SearchPlaceholder = "Find...",
    Multi = false, Callback = print
})
```

### Image picker

Supply image asset IDs that your experience is permitted to display. Images may be strings or tables with an `Id` field. The selection is an array.

```lua
local images = Main:CreateImagePicker("Images", {
    Title = "Choose an icon",
    Images = {"rbxassetid://6031097225", "rbxassetid://8569322835"},
    Columns = 2, MultiSelect = false,
    ImageSize = UDim2.fromOffset(100, 0),
    Callback = function(selected) print(selected) end
})
images:SetValue({"rbxassetid://6031097225"})
images:SetImages({"rbxassetid://6031097225"})
images:OnChanged(print)
-- images:Destroy()
```

Soluna also exposes searchable dropdowns, adjustable window size, mobile minimize configuration, and paragraph alignment. The library's bundled modules are already included in the hosted file.

## Troubleshooting

- If the loader returns HTML or a 404, check the raw URL and branch.
- For missing methods, check exact casing (notably `Colorpicker`), and use this guide's API, not another fork's.
- For duplicate flags, use unique IDs. If a callback is invoked on construction, keep its initialization safe.
- Configuration managers and theme-manager addons are separate packages and are not included in this core mirror. You can read/write your own settings from control values.
- This guide covers public UI construction and commonly used object methods, not private animation, rendering, or dependency internals.
