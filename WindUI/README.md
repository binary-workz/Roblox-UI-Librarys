# WindUI

[Source](src/library.lua) · [License](src/LICENSE) · [Original project](https://github.com/Footagesus/WindUI) · [Raw source](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/WindUI/src/library.lua)

## Getting started

This guide targets WindUI v1.6.66, the complete upstream bundled library. No separate source modules are needed. Some optional assets or features may still require network access. The loader requires an authorized Luau client environment with HTTP and dynamic compilation support; it is not an ordinary Roblox Studio LocalScript API. Review third-party code before running it. These examples affect UI state only and are source-reviewed, not runtime-tested.

## Complete starter menu

Right Control toggles visibility; Right Shift destroys the window. Copy the entire block to test the library.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/WindUI/src/library.lua"))()
local Window = UI:CreateWindow({
    Title = "My UI", Author = "v1.0", Folder = "MyWindUI",
    Size = UDim2.fromOffset(600, 460), Theme = "Dark",
    Resizable = true, NewElements = false, HideSearchBar = true,
    ToggleKey = Enum.KeyCode.RightControl
})

local Main = Window:Tab({Title = "Main", Icon = "house"})
local Settings = Window:Tab({Title = "Settings", Icon = "settings"})
local Controls = Main:Section({Title = "Controls", Box = true, BoxBorder = true, Opened = true})

local Toggle = Controls:Toggle({Title = "Enabled", Value = false, Callback = print})
local Slider = Controls:Slider({Title = "Volume", Step = 1,
    Value = {Min = 0, Max = 100, Default = 50}, Callback = print})
local Dropdown = Controls:Dropdown({Title = "Mode", Values = {"Basic", "Advanced"},
    Value = "Basic", Callback = print})
local Input = Main:Input({Title = "Name", Value = "", Placeholder = "Type here", Callback = print})
local Color = Main:Colorpicker({Title = "Accent", Default = Color3.fromRGB(110, 170, 255), Callback = print})
local Bind = Main:Keybind({Title = "Toggle key", Value = "RightControl",
    Callback = function(key)
        if key ~= "RightShift" and Enum.KeyCode[key] then
            Window:SetToggleKey(Enum.KeyCode[key])
        end
    end})
Main:Paragraph({Title = "About", Desc = "A UI-only example."})
Main:Button({Title = "Notify", Callback = function()
    UI:Notify({Title = "Hello", Content = "Button clicked", Duration = 3})
end})

Settings:Dropdown({Title = "Theme", Values = {"Dark", "Light", "Midnight", "Violet"},
    Value = "Dark", Callback = function(theme) UI:SetTheme(theme) end})

local connection
local unloaded = false
local function disconnect()
    if connection then connection:Disconnect(); connection = nil end
end
local function unload()
    if unloaded then return end
    unloaded = true
    disconnect()
    Window:Destroy()
    print("WindUI unload requested")
end
Window:OnDestroy(function()
    unloaded = true
    disconnect()
end)
Settings:Button({Title = "Unload UI", Callback = unload})
connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then unload() end
end)
Window:SelectTab(1)
print("WindUI.lua previewed")
```

## Window, tabs and sections

| API | Purpose |
|---|---|
| `UI:CreateWindow(config)` | Create a window with size, theme, icon, title and other appearance options. |
| `Window:Tab({Title, Icon})` | Add a navigation tab. |
| `Window:Section({Title})` | Group tabs in the sidebar; add tabs with `section:Tab(config)`. |
| `Tab:Section({Title, Box, BoxBorder, Opened})` | Create a section inside a tab. |
| `Tab:Group({})` | Arrange multiple elements in a group. |
| `Window:SelectTab(1)` | Select a tab by index. |
| `Window:Toggle()` | Toggle window visibility, not unload. |

## Controls

These examples use the `Main` tab from the starter.

### Button

```lua
Main:Button({Title = "Run", Desc = "Optional description", Icon = "play", Callback = function() print("Clicked") end})
```

### Toggle and checkbox

```lua
local t = Main:Toggle({Title = "Toggle", Value = false, Callback = print})
t:Set(true)
Main:Toggle({Title = "Checkbox", Type = "Checkbox", Value = true, Callback = print})
```

### Slider

```lua
local s = Main:Slider({Title = "Amount", Step = 0.1, IsTooltip = true,
    Value = {Min = 0, Max = 10, Default = 5}, Callback = print})
s:Set(7.5)
```

### Dropdown (single and multiple)

```lua
Main:Dropdown({Title = "Mode", Values = {"A", "B", "C"}, Value = "A", Callback = print})
Main:Dropdown({Title = "Options", Values = {"A", "B", "C"}, Multi = true,
    AllowNone = true, Callback = function(values)
        for _, value in ipairs(values) do print(value) end
    end})
```

### Text input

```lua
Main:Input({Title = "Name", Type = "Input", Value = "", Placeholder = "Type here", Callback = print})
Main:Input({Title = "Notes", Type = "Textarea", Placeholder = "Enter notes", Callback = print})
```

### Color picker

```lua
Main:Colorpicker({Title = "Color", Default = Color3.fromRGB(120, 160, 255),
    Transparency = 0, Callback = print})
```

### Keybind

```lua
Main:Keybind({Title = "Menu key", Value = "RightControl", Callback = function(key)
    if key ~= "RightShift" and Enum.KeyCode[key] then Window:SetToggleKey(Enum.KeyCode[key]) end
end})
```

### Paragraph and progress bar

```lua
Main:Paragraph({Title = "Info", Desc = "Read-only content"})
local progress = Main:ProgressBar({Title = "Progress", Value = {Min = 0, Max = 100, Default = 25}})
progress:Set(75)
```

### Grouped layout

```lua
local group = Main:Group({})
group:Button({Title = "First", Callback = function() print("First") end})
group:Space()
group:Toggle({Title = "Second", Value = false, Callback = print})
```

## Notifications and dialogs

```lua
UI:Notify({Title = "Saved", Content = "Changes saved", Icon = "check", Duration = 3})
Window:Dialog({
    Title = "Confirm", Content = "Continue?",
    Buttons = {
        {Title = "Cancel", Variant = "Secondary", Callback = function() print("Cancelled") end},
        {Title = "Continue", Variant = "Primary", Callback = function() print("Confirmed") end}
    }
})
```

## Appearance and lifecycle

```lua
UI:SetTheme("Midnight")
Window:SetUIScale(0.9)
Window:ToggleTransparency(false)
Window:SetSize(UDim2.fromOffset(700, 500))
Window:SetPanelBackground(true)
-- Window:ToggleFullscreen()
-- Window:Destroy()
```

Use `NewElements = true` at window creation for the newer grouped element styling, or false for the traditional layout. Built-in themes are available through `UI:GetThemes()`. Control callbacks receive the current value; use unique `Flag` strings for controls registered with WindUI's configuration system. The starter does not enable persistent configuration.

## Troubleshooting

- Use the exact case-sensitive raw loader path above.
- If a control method is missing, check that the bundled version matches this guide.
- Avoid binding the visibility shortcut to Right Shift if using the provided unload handler.
- Disconnect your own event listeners on destruction. Library-internal cleanup depends on the upstream implementation.
- Optional icon, image and other external resources can depend on network access.
- Original source and MIT copyright are preserved. See the upstream project for additional API details.
