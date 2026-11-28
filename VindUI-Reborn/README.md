# VindUI Reborn

[Source](source/Library.luau) · [Attribution](source/NOTICE.md) · [Archived source](https://github.com/Xyraniz/VaultUI/tree/main/Libraries/VindUI-Reborn) · [Original project](https://github.com/Skinny-yz/VVind-UI) · [Raw source](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/VindUI-Reborn/source/Library.luau)

[Preview image](https://i.postimg.cc/5tWZJV3V/image.png)

## Source and license

This repository hosts the unmodified VaultUI source snapshot. No standalone upstream license was found; see the [attribution notice](source/NOTICE.md). Original Vind UI is attributed in the archived source to @s_e6; the Reborn project is maintained by Skinny-yz. This guide targets the archived version (internal version 2.7.7, blob `83257f03827b8e4e811b319efaadc2697bbe7099`). External fonts and icons may be requested by the library.

## Complete starter menu

The source must be reviewed before running in an authorized Luau environment. Right Control toggles visibility and Right Shift unloads the interface. The example uses UI controls only.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/VindUI-Reborn/source/Library.luau"))()
UI:SetScaleRange(0.8, 1.15)
UI:SetBlurEnabled(true)

local Window = UI:CreateWindow({
    Size = UDim2.fromOffset(720, 500),
    ToggleKeybind = Enum.KeyCode.RightControl,
})
Window:SetTitle("VindUI Reborn", "UI showcase")
local Main = Window:AddTab({Name = "Main", Icon = "sliders-horizontal"})
local Settings = Window:AddTab({Name = "Settings", Icon = "settings"})

Main:AddSection({Text = "Controls", Icon = "mouse-pointer-2"})
Main:AddToggle({Text = "Enabled", Default = false, Callback = print})
Main:AddSlider({Text = "Opacity", Min = 0, Max = 100, Increment = 1,
    Default = 75, Suffix = "%", Callback = print})
Main:AddDropdown({Text = "Mode", Options = {"Basic", "Advanced"},
    Default = "Basic", Callback = print})
Main:AddTextbox({Text = "Alias", Placeholder = "Enter text", Default = "",
    Callback = print})
Main:AddColorPicker({Text = "Color", Default = Color3.fromRGB(200, 220, 255),
    Callback = print})
Main:AddButton({Text = "Notify", Callback = function()
    UI:Notify({Title = "VindUI", Text = "Button clicked", Duration = 3})
end})
Main:AddParagraph({Title = "About", Content = "UI-only demonstration."})

local connection
local unloaded = false
local function unload()
    if unloaded then return end
    unloaded = true
    if connection then connection:Disconnect(); connection = nil end
    UI:Unload()
end
Settings:AddButton({Text = "Unload UI", Callback = unload})
connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then unload() end
end)
print("VindUI-Reborn.lua previewed")
```

## API reference

| Method | Purpose |
|---|---|
| `UI:CreateWindow(options)` | Create the window; use `ToggleKeybind` to set its visibility key. |
| `Window:SetTitle(title, subtitle)` | Set title text. |
| `Window:AddTab({Name, Icon})` | Create a tab. |
| `Tab:AddSection({Text, Icon})` | Add a section heading. |
| `Tab:AddToggle(options)` | Boolean control. |
| `Tab:AddSlider(options)` | Numeric control. |
| `Tab:AddDropdown(options)` | Selection control. |
| `Tab:AddTextbox(options)` | Text input. |
| `Tab:AddColorPicker(options)` | Color input. |
| `Tab:AddKeybind(options)` | Key binding. |
| `Tab:AddButton(options)` | Callback button. |
| `Tab:AddLabel(text)` | Plain label. |
| `Tab:AddParagraph({Title, Content})` | Descriptive text. |
| `UI:SetBlurEnabled(boolean)` | Set acrylic blur state. |
| `UI:SetScaleRange(min, max)` | Limit interface scale. |
| `UI:Notify(options)` | Display a notification. |
| `UI:Unload()` | Unload the library. |

For additional controls see the original project's README. The example was source-reviewed, not independently runtime-tested.
