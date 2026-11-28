# MacLib

[Source](source/Library.luau) · [License](source/LICENSE) · [Original project](https://github.com/biggaboy212/Maclib) · [Documentation](https://brady-xyz.gitbook.io/maclib-ui-library) · [Raw source](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/MacLib/source/Library.luau)

[Preview image](https://i.postimg.cc/xTn9Bwdz/483312443-2d96552b-baee-4c49-927d-ebe0e1f7f908.png)

## Getting started

This is the MacLib snapshot preserved by [VaultUI](https://github.com/Xyraniz/VaultUI/tree/main/Libraries/MacLib), with the original project's MIT license. Use a reviewed, authorized Luau environment with HTTP access and dynamic compilation. The source is locally hosted; Roblox image and font assets remain external.

## Complete starter menu

Right Control toggles visibility; Right Shift unloads the interface. The example only demonstrates UI state.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/MacLib/source/Library.luau"))()
local Window = UI:Window({
    Title = "MacLib Preview",
    Subtitle = "UI showcase",
    Size = UDim2.fromOffset(868, 650),
    DragStyle = 1,
    AcrylicBlur = true,
    ShowUserInfo = false,
    Keybind = Enum.KeyCode.RightControl,
})
local Group = Window:TabGroup()
local Main = Group:Tab({Name = "Main", Image = "rbxassetid://18821914323"})
local Settings = Group:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})
local Left = Main:Section({Side = "Left"})
local Right = Main:Section({Side = "Right"})

Left:Header({Text = "Controls"})
Left:Toggle({Name = "Enabled", Default = false, Callback = print}, "Enabled")
Left:Slider({Name = "Opacity", Default = 75, Minimum = 0, Maximum = 100,
    Precision = 0, DisplayMethod = "Percent", Callback = print}, "Opacity")
Left:Dropdown({Name = "Mode", Options = {"Basic", "Advanced"}, Default = 1,
    Required = true, Multi = false, Callback = print}, "Mode")
Left:Button({Name = "Notify", Callback = function()
    Window:Notify({Title = "MacLib", Description = "Button clicked", Lifetime = 3})
end})

Right:Header({Text = "Appearance"})
Right:Input({Name = "Alias", Placeholder = "Enter text", AcceptedCharacters = "All",
    Callback = print}, "Alias")
Right:Colorpicker({Name = "Color", Default = Color3.fromRGB(0, 170, 255),
    Callback = print}, "Color")
Right:Paragraph({Header = "About", Body = "UI-only demonstration."})

local Prefs = Settings:Section({Side = "Left"})
local connection
local unloaded = false
local function unload()
    if unloaded then return end
    unloaded = true
    if connection then connection:Disconnect(); connection = nil end
    Window:Unload()
end
Prefs:Button({Name = "Unload UI", Callback = unload})
Window.onUnloaded(function()
    unloaded = true
    if connection then connection:Disconnect(); connection = nil end
end)
connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then unload() end
end)
Main:Select()
print("MacLib.lua previewed")
```

## API reference

| Method | Purpose |
|---|---|
| `UI:Window(settings)` | Create the main window. |
| `Window:TabGroup()` | Create a tab group. |
| `Group:Tab({Name, Image})` | Create a tab. |
| `Tab:Section({Side})` | Create a left or right column section. |
| `Tab:Select()` | Activate the tab. |
| `Section:Toggle(settings, flag)` | Boolean control. |
| `Section:Slider(settings, flag)` | Numeric control. |
| `Section:Dropdown(settings, flag)` | Single or multiple selection. |
| `Section:Input(settings, flag)` | Text input. |
| `Section:Colorpicker(settings, flag)` | Color selection. |
| `Section:Keybind(settings, flag)` | Key binding. |
| `Section:Button(settings)` | Callback button. |
| `Section:Label({Text})` | Text label. |
| `Section:Header({Text})` | Section heading. |
| `Section:Paragraph({Header, Body})` | Descriptive content. |
| `Window:Notify(settings)` | Display a notification. |
| `Window:Unload()` | Destroy the window. |

### Appearance and configuration

```lua
Window:GlobalSetting({
    Name = "UI Blur",
    Default = Window:GetAcrylicBlurState(),
    Callback = function(value) Window:SetAcrylicBlurState(value) end,
})
-- Optional, requires runtime file APIs:
UI:SetFolder("MacLib")
Settings:InsertConfigSection("Right")
-- UI:LoadAutoLoadConfig()
```

Use distinct flags for stateful controls. See the upstream documentation for additional settings and control handles. The source was reviewed but not executed by the repository maintainer's assistant.

## Attribution

MacLib by biggaboy212 / Proton Utilities; configuration system credited upstream to Dawid Scripts' Fluent. Original MIT license retained. Archived source blob: `9cedbf2a98c4af822af260176ddbaf42dcb98832`.
