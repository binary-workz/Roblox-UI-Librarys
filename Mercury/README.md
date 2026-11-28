# Mercury UI

[Source](source/Library.luau) · [Attribution](source/NOTICE.md) · [Original project](https://github.com/deeeity/mercury-lib) · [Raw source](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Mercury/source/Library.luau)

## Getting started

Mercury is the legacy UI library by Deity and Abstract. This repository hosts the original source unchanged. Use an authorized Luau client with HTTP loading and dynamic compilation. These are not normal Studio LocalScript APIs. Review remote code before running it. The library uses Roblox assets and optionally file APIs to store its theme. The examples are source-reviewed, not runtime-tested.

## Complete starter menu

Copy the following as one script. Right Shift calls Mercury's legacy close routine, which destroys the interface after an animation. It is not guaranteed to disconnect all internal listeners. Mercury's method dispatch is case-insensitive on its library objects.

```lua
local Mercury = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Mercury/source/Library.luau"))()
local GUI = Mercury:Create({
    Name = "My UI", Size = UDim2.fromOffset(600, 400),
    Theme = Mercury.Themes.Dark,
    Link = "https://github.com/binary-workz/Roblox-UI-Librarys"
})
local Main = GUI:Tab({Name = "Main", Icon = "rbxassetid://8569322835"})
local Settings = GUI:Tab({Name = "Settings", Icon = "rbxassetid://8569322835"})

Main:Section({Name = "Controls"})
local Toggle = Main:Toggle({Name = "Enabled", StartingState = false, Callback = print})
local Slider = Main:Slider({Name = "Volume", Min = 0, Max = 100, Default = 50, Callback = print})
local Dropdown = Main:Dropdown({Name = "Mode", StartingText = "Select...", Items = {"Basic", "Advanced"}, Callback = print})
local Textbox = Main:Textbox({Name = "Name", Placeholder = "Type here", Callback = print})
local Bind = Main:Keybind({Name = "Shortcut", Keybind = Enum.KeyCode.E, Callback = function() print("Pressed E") end})
Main:ColorPicker({Name = "Accent", Style = Mercury.ColorPickerStyles.Legacy, Callback = print})
Main:Label({Text = "About", Description = "UI-only demo"})
Main:Button({Name = "Notify", Callback = function()
    GUI:Notification({Title = "Hello", Text = "Button clicked", Duration = 3})
end})

local closeUI = getgenv and getgenv().MercuryUI
local connection
local function unload()
    if connection then connection:Disconnect(); connection = nil end
    if type(closeUI) == "function" then
        if getgenv().MercuryUI == closeUI then getgenv().MercuryUI = nil end
        local close = closeUI
        closeUI = nil
        close()
    else
        warn("Mercury close callback is unavailable")
    end
end
Settings:Button({Name = "Unload UI", Callback = unload})
connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then unload() end
end)
```

## Window and navigation

`Mercury:Create({...})` accepts Name, Size, Theme and Link. Use `Mercury.Themes.Dark` for a built-in theme. Tabs are navigation destinations; sections are visual headings, not nested containers. Add subsequent controls to the tab itself.

```lua
local Other = GUI:Tab({Name = "Extra", Icon = "rbxassetid://8569322835"})
Other:Section({Name = "General"})
Other:Label({Text = "Status", Description = "Ready"})
```

## Controls

The following snippets use Main and GUI from the starter. Mercury uses settings tables without separate state IDs.
### Button

```lua
local button = Main:Button({Name = "Run", Description = "Print a message", Callback = function() print("Clicked") end})
button:SetText("Run again")
button:Fire()
```
### Toggle

```lua
local t = Main:Toggle({Name = "Enabled", StartingState = false, Description = "Optional", Callback = print})
t:SetState(true)
t:Toggle()
```
### Slider

```lua
local s = Main:Slider({Name = "Amount", Min = 0, Max = 100, Default = 50, Callback = print})
s:Set(75)
```
### Dropdown

```lua
local d = Main:Dropdown({
    Name = "Mode", StartingText = "Select...",
    Items = {{"Basic", 1}, {"Advanced", 2}, "Custom"},
    Callback = function(item) print(item) end
})
d:AddItems({{"Extra", 3}, "Another"})
d:RemoveItems({"Basic"})
d:Set("Advanced") -- sets displayed selection text
-- d:Clear() -- remove all items
```
### Textbox

```lua
local i = Main:Textbox({Name = "Text", Placeholder = "Enter text", Description = "Optional", Callback = print})
i:Set("Hello")
```
### Label

```lua
local l = Main:Label({Text = "Status", Description = "Ready"})
l:SetText("Updated")
l:SetDescription("New description")
```
### Section

```lua
Main:Section({Name = "Advanced"})
```
### Keybind

```lua
local k = Main:Keybind({Name = "Action", Keybind = Enum.KeyCode.Q, Description = "Press Q", Callback = function() print("Shortcut") end})
k:Set(Enum.KeyCode.R)
```
### Color picker

```lua
Main:ColorPicker({Name = "Color", Style = Mercury.ColorPickerStyles.Legacy, Followup = false, Callback = function(color) print(color) end})
```

## Notifications, prompts and credits

```lua
GUI:Notification({
    Title = "Saved", Text = "Your preferences were saved",
    Duration = 3, Callback = function() print("Notification clicked") end
})
GUI:Prompt({
    Title = "Confirm", Text = "Continue?", Followup = false,
    Buttons = {
        Yes = function() print("Yes"); return true end,
        No = function() print("No"); return true end
    }
})
GUI:Credit({
    Name = "Your contributor", Description = "UI design",
    Github = "https://github.com/binary-workz"
})
```

Prompt button functions return true to allow closing. `Followup` controls whether another prompt may follow an existing one. Credit entries accept optional V3rmillion/V3rm and Discord fields; supply only public, appropriate attribution.

## Themes and cleanup

To inspect built-in theme names: `for name in pairs(Mercury.Themes) do print(name) end`. The library exposes theme settings through its own interface and may write MercurySettings.json if supported file APIs are present. Most controls use callbacks and returned methods rather than a centralized Options table. Store the current values in your own table when you need persistent application settings.

Mercury does not expose a modern documented Destroy/Unload method. Its window creation registers a close callback in `getgenv().MercuryUI`; use the captured callback shown in the starter. It destroys the GUI, but complete cleanup of internal event listeners is unverified. Do not claim that closing the window stops unrelated code.

## Troubleshooting

- Use StartingState for toggle defaults and StartingText for dropdown display text.
- Dropdown Items can contain strings, numbers, or {display name, value} pairs.
- Keybind accepts an Enum.KeyCode, not a string.
- If an icon fails to render, check Roblox asset permissions. If the legacy close callback is absent, use the UI's own close button.
- The examples cover the public interface-building methods and returned control methods, not internal object wrappers, animation helpers or color arithmetic.
