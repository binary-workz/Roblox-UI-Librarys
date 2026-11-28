# Hirimi UI

[Source](src/library.lua) · [License](src/LICENSE) · [Original project](https://github.com/teribu/Hirimi-Library) · [Raw source](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Hirimi/src/library.lua)

## Getting started

This guide targets Hirimi v1.0.0. The core bundle uses the native, case-sensitive lower-camel-case API. Fluent compatibility is provided by a separate optional upstream adapter and is not included in the core bundle. Only run reviewed code in an authorized Luau environment with dynamic compilation and HTTP access. The examples are UI-only and source-reviewed, not runtime-tested.

## Complete starter menu

Copy this block as one script. Right Control toggles visibility; Right Shift destroys the interface.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Hirimi/src/library.lua"))()
local Window = UI:createWindow({
    title = "Hirimi Preview",
    sidebar = {
        width = 146,
        searchBar = {placeholderText = "Quick Search...", realTime = true, clearTextOnFocus = true}
    },
    size = {
        responsive = false,
        dragSizeable = true,
        size = UDim2.fromOffset(600, 400),
        scale = 1,
        realtimeResize = true
    },
    theme = "Dark", acrylic = false,
    keybind = Enum.KeyCode.RightControl
})

local Group = Window:addGroup({title = "Workspace", collapsible = false})
local Main = Group:addTab({title = "Main", icon = UI:getIcon("house")})
local Settings = Group:addTab({title = "Settings", icon = UI:getIcon("settings")})
local Controls = Main:addSection({title = "Controls", desc = "UI-only settings"})

local Toggle = Controls:addToggle("enabled", {title = "Enabled", value = false})
Toggle:onChanged(print)
local Slider = Controls:addSlider("volume", {title = "Volume", min = 0, max = 100, step = 1, value = 50, suffix = "%"})
Slider:onChanged(print)
local Dropdown = Controls:addDropdown("mode", {title = "Mode", options = {"Basic", "Advanced"}, value = "Basic"})
Dropdown:onChanged(print)
local Input = Controls:addInput("name", {title = "Name", placeHolder = "Enter text", value = ""})
Input:onChanged(print)

Main:addParagraph({title = "About", desc = "A UI-only example."})
Main:addButton({title = "Notify", callback = function()
    UI:notify({title = "Hello", desc = "Button clicked", duration = 3})
end})

local Themes = Settings:addDropdown("theme", {
    title = "Theme", options = UI:getThemes(), pins = {"Dark", "Dark+", "Light", "Light+"}, value = UI.theme
})
Themes:onChanged(function(value) UI:setTheme(value) end)
local Transparent = Settings:addToggle("transparent", {title = "Transparent UI", value = false})
Transparent:onChanged(function(value) Window:setTransparent(value) end)

local connection
local unloaded = false
local function unload()
    if unloaded then return end
    unloaded = true
    if connection then connection:Disconnect(); connection = nil end
    UI:destroy()
    print("Hirimi unloaded")
end
Settings:addButton({title = "Unload UI", callback = unload})
connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then unload() end
end)
Window:selectTab(Main)
print("Hirimi.lua previewed")
```

## Window, tabs and sections

| API | Purpose |
|---|---|
| `UI:createWindow(config)` | Create a window with title, size, sidebar, theme, acrylic and visibility key. |
| `Window:addTab(config)` | Create a top-level tab. |
| `Window:addGroup({title, collapsible})` | Group sidebar tabs. |
| `Group:addTab({title, icon})` | Create a tab within a group. |
| `Tab:addSection({title, desc})` | Create a section; sections can themselves contain nested sections. |
| `Window:selectTab(tab)` | Select a tab object. |
| `UI:getIcon(name)` | Resolve a built-in Lucide icon asset. |

## Controls

The following examples use the `Main` tab from the starter. Stateful controls require unique flag strings; callbacks are attached with `onChanged`.

### Toggle

```lua
local t = Main:addToggle("toggle2", {title = "Toggle", desc = "Boolean setting", value = false})
t:onChanged(print)
t:setValue(true)
```

### Slider

```lua
local s = Main:addSlider("slider2", {title = "Amount", min = 0, max = 10, step = 0.1, value = 5})
s:onChanged(print)
s:setValue(7.5)
```

### Dropdown (single and multiple)

```lua
local d = Main:addDropdown("single2", {title = "Mode", options = {"A", "B", "C"}, value = "A"})
d:onChanged(print)
d:setOptions({"A", "B", "C", "D"})
d:setValue("D")

local m = Main:addDropdown("multi2", {title = "Options", options = {"A", "B", "C"}, value = {"A", "C"}, multi = true})
m:onChanged(function(values) print(table.concat(values, ", ")) end)
```

### Text input

```lua
local i = Main:addInput("input2", {title = "Text", placeHolder = "Type here", value = ""})
i:onChanged(print)
i:setValue("Hello")
```

### Button

```lua
Main:addButton({title = "Run", desc = "Optional description", callback = function() print("Clicked") end})
```

### Label and paragraph

```lua
local label = Main:addLabel("Status")
label:setText("Ready")
local p = Main:addParagraph({title = "Info", desc = "Initial content"})
p:setTitle("Updated")
p:setDescription("Updated content")
```

### Nested section

```lua
local Outer = Main:addSection({title = "Outer", desc = "Group of settings"})
local Inner = Outer:addSection({title = "Inner", desc = "Nested settings"})
local t = Inner:addToggle("nested_toggle", {title = "Enabled", value = true})
t:onChanged(print)
```

## Themes, notification and lifecycle

```lua
UI:notify({title = "Saved", desc = "Changes saved", duration = 3})
UI:setNotificationScale(1)
UI:setTheme("Dark")
Window:setScale(0.9)
Window:setResponsive(false)
Window:setAcrylic(false)
Window:setTransparent(false)
-- Window:setVisibility(false)
-- UI:destroy()
```

The available theme names are returned by `UI:getThemes()`. The upstream project advertises over 430 themes. Stateful controls are registered in `UI.options`; retain unique flags. The core does not provide native color pickers, dialogs or dedicated keybind controls. The visibility shortcut is configured at window creation.

## Optional addons

The upstream project supplies separate Fluent adapter, theme manager and save manager modules. They are not part of this core-only mirror. The Fluent adapter supports a subset of Fluent's API and does not implement every Fluent control. See the [original project](https://github.com/teribu/Hirimi-Library) for those modules.

## Troubleshooting

- Use the exact case-sensitive loader path.
- Native methods are lower-camel-case, for example `createWindow`, `addToggle`, `onChanged`, and `destroy`.
- Do not mix the native API with the optional Fluent adapter.
- The loader requires HTTP access and dynamic Luau compilation.
- Disconnect custom event listeners before destroying the UI.
- Some icon or image assets may require Roblox asset access.

Original upstream MIT copyright and license are retained.
