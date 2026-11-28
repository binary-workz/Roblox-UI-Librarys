# Fluent UI

[Source](source/Library.luau) · [License](source/LICENSE) · [Original project](https://github.com/dawid-scripts/Fluent) · [Raw source](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Fluent/source/Library.luau)

## Related fork

[Fluent-Soluna](../Fluent-Soluna/README.md) is a fork of Fluent Renewed, which is itself a fork of this original Fluent library.

## Getting started

This guide targets the exact hosted Dawid Scripts Fluent 1.1.0 source bundle. The loader requires a Luau client environment that provides HTTP loading and dynamic compilation; these are not ordinary Roblox Studio LocalScript APIs. Only run reviewed code in an authorized environment. All examples affect UI state only. External assets may still be required. The examples are source-reviewed, not runtime-tested.

## Complete starter menu

Copy this block as one script. Right Control minimizes; Right Shift destroys the menu. IDs (the first argument of stateful controls) must be unique.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Fluent/source/Library.luau"))()
local Window = UI:CreateWindow({
    Title = "My UI", SubTitle = "v1.0",
    TabWidth = 140, Size = UDim2.fromOffset(600, 440),
    Acrylic = false, Theme = "Dark",
    MinimizeKey = Enum.KeyCode.RightControl
})
local Main = Window:AddTab({Title = "Main", Icon = "house"})
local Settings = Window:AddTab({Title = "Settings", Icon = "settings"})
local Controls = Main:AddSection("Controls")

local Toggle = Controls:AddToggle("Enabled", {
    Title = "Enabled", Default = false,
    Callback = function(value) print(value) end
})
local Slider = Controls:AddSlider("Volume", {
    Title = "Volume", Min = 0, Max = 100, Default = 50, Rounding = 0,
    Callback = function(value) print(value) end
})
local Dropdown = Controls:AddDropdown("Mode", {
    Title = "Mode", Values = {"Basic", "Advanced"}, Default = 1, Multi = false,
    Callback = function(value) print(value) end
})
local Input = Controls:AddInput("Name", {
    Title = "Name", Default = "", Placeholder = "Type here",
    Numeric = false, Finished = true, MaxLength = 32,
    Callback = function(value) print(value) end
})
local Color = Controls:AddColorpicker("Accent", {
    Title = "Accent", Default = Color3.fromRGB(110, 170, 255),
    Transparency = 0, Callback = function(value) print(value) end
})
local Bind = Controls:AddKeybind("Action", {
    Title = "Action key", Default = "E", Mode = "Toggle",
    Callback = function(active) print(active) end,
    ChangedCallback = function(key) print(key) end
})
local Paragraph = Main:AddParagraph({Title = "About", Content = "A UI-only example."})
Main:AddButton({Title = "Notify", Description = "Display a message",
    Callback = function()
        UI:Notify({Title = "Hello", Content = "Button clicked", Duration = 3})
    end
})

local connection
local function unload()
    if connection then connection:Disconnect(); connection = nil end
    UI:Destroy()
end
Settings:AddButton({Title = "Unload UI", Callback = unload})
connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then unload() end
end)
Window:SelectTab(1)
```

## Window, tabs and sections

| API | Purpose |
|---|---|
| `UI:CreateWindow(config)` | Create one window; configure title, subtitle, size, tab width, acrylic, theme and minimize key. |
| `Window:AddTab({Title, Icon})` | Add a navigation tab. |
| `Tab:AddSection("Title")` | Create a group of elements. |
| `Window:SelectTab(1)` | Select a tab by index. |
| `Window:Minimize()` | Toggle the window's minimized state; not an unload. |

Fluent uses `AddX` methods for controls. Button and paragraph accept a configuration table directly, unlike stateful controls.

## Controls: one example per constructor

These snippets use the `Main` tab from the starter. A section supports the same constructors. Use new IDs if adding them to the starter.
### Button

Runs a callback when clicked. No state ID.

```lua
Main:AddButton({Title = "Run", Description = "Optional text", Callback = function() print("Clicked") end})
```
### Toggle

Boolean; Default sets initial value.

```lua
local t = Main:AddToggle("Toggle2", {Title = "Toggle", Default = false, Callback = print})
t:SetValue(true)
t:OnChanged(function(value) print(value) end)
print(t.Value)
```
### Slider

Numeric range; Rounding specifies decimal places.

```lua
local s = Main:AddSlider("Slider2", {Title = "Amount", Min = 0, Max = 10, Default = 5, Rounding = 1, Callback = print})
s:SetValue(7.5)
s:OnChanged(print)
print(s.Value)
```
### Dropdown (single)

Values are choices; Default can be a selection index. Multi=false.

```lua
local d = Main:AddDropdown("Single2", {Title = "Mode", Values = {"A", "B"}, Default = 1, Multi = false, Callback = print})
d:SetValues({"A", "B", "C"})
d:SetValue("C")
d:OnChanged(print)
print(d.Value)
```
### Dropdown (multiple)

Multi=true; selection state is a table keyed by selected choices.

```lua
local d = Main:AddDropdown("Multi2", {Title = "Options", Values = {"A", "B", "C"}, Default = {"A", "B"}, Multi = true, Callback = print})
d:SetValue({A = true, C = true})
for name, selected in pairs(d.Value) do print(name, selected) end
```
### Input

Text or numeric input; Finished controls commit behavior.

```lua
local i = Main:AddInput("Input2", {Title = "Text", Default = "", Placeholder = "Enter text", Numeric = false, Finished = true, MaxLength = 24, Callback = print})
i:SetValue("Hello")
i:OnChanged(print)
print(i.Value)
```
### Color picker

Default is a Color3; optional Transparency is 0–1.

```lua
local c = Main:AddColorpicker("Color2", {Title = "Color", Default = Color3.fromRGB(255, 100, 100), Transparency = 0, Callback = print})
c:SetValueRGB(Color3.fromRGB(100, 200, 255), 0)
c:SetValue({0.5, 1, 1}, 0)
c:OnChanged(print)
print(c.Value, c.Transparency)
```
### Keybind

Modes: Toggle, Hold, Always. GetState reads active state.

```lua
local k = Main:AddKeybind("Key2", {Title = "Shortcut", Default = "Q", Mode = "Toggle", Callback = print, ChangedCallback = print})
k:SetValue("R", "Hold")
k:OnClick(function() print("Pressed") end)
k:OnChanged(print)
print(k:GetState())
```
### Paragraph

Read-only text content.

```lua
local para = Main:AddParagraph({Title = "Info", Content = "Initial"})
para:SetTitle("Updated title")
para:SetDesc("Updated content")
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

The stateful controls are stored in `UI.Options` by their unique IDs. `OnChanged` registers a listener; callbacks may run during initialization or programmatic changes. The library does not automatically clean up connections you create yourself. `GetIcon` (`UI:GetIcon("house")`) resolves an icon. Built-in themes can be inspected with `print(table.concat(UI.Themes, ", "))` if the exposed theme list is available in your version.

## Troubleshooting

- If the loader returns HTML or a 404, check the raw URL and branch.
- For missing methods, check exact casing (notably `Colorpicker`), and use this guide's API, not another fork's.
- For duplicate flags, use unique IDs. If a callback is invoked on construction, keep its initialization safe.
- Configuration managers and theme-manager addons are separate packages and are not included in this core mirror. You can read/write your own settings from control values.
- This guide covers public UI construction and commonly used object methods, not private animation, rendering, or dependency internals.
