# Obsidian UI

[Source](source/Library.luau) · [MIT license](source/LICENSE) · [Upstream](https://github.com/deividcomsono/Obsidian) · [Raw source](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Obsidian/source/Library.luau)

## Getting started

This guide targets the exact hosted Obsidian snapshot, a Linoria-style library with groupboxes, tabboxes, custom elements and dependent controls. Load in an authorized Luau client supporting HTTP and dynamic compilation, not a standard Studio LocalScript. Review code before execution. Obsidian still requests external icons and assets. Examples are source-reviewed, not runtime-tested.

## Complete starter menu

Copy the entire block. Right Control toggles visibility; Right Shift unloads. Each state ID is unique. Callbacks only print or update the UI.

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Obsidian/source/Library.luau"))()
local Window = UI:CreateWindow({
    Title = "My UI", Footer = "v1.0", Size = UDim2.fromOffset(650, 480),
    Center = true, AutoShow = true, Resizable = true,
    ToggleKeybind = Enum.KeyCode.RightControl
})
local Main = Window:AddTab("Main", "house")
local Settings = Window:AddTab("Settings", "settings")
local Left = Main:AddLeftGroupbox("Controls")
local Right = Main:AddRightGroupbox("Details")

local Toggle = Left:AddToggle("Enabled", {Text = "Enabled", Default = false, Callback = print})
local Check = Left:AddCheckbox("Check", {Text = "Checkbox", Default = false, Callback = print})
local Slider = Left:AddSlider("Volume", {Text = "Volume", Min = 0, Max = 100, Default = 50, Rounding = 0, Suffix = "%", Callback = print})
local Dropdown = Left:AddDropdown("Mode", {Text = "Mode", Values = {"Basic", "Advanced"}, Default = 1, Multi = false, Callback = print})
local Input = Right:AddInput("Name", {Text = "Name", Default = "", Placeholder = "Type here", Numeric = false, Finished = true, Callback = print})
local Label = Right:AddLabel("UI-only demo")
Label:AddColorPicker("Accent", {Default = Color3.fromRGB(110, 170, 255), Callback = print})
Right:AddLabel("Shortcut"):AddKeyPicker("Action", {Default = "E", Mode = "Toggle", Text = "Action", Callback = print})
Right:AddDivider()
Right:AddButton({Text = "Notify", Func = function()
    UI:Notify({Title = "Hello", Description = "Button clicked", Time = 3})
end})

local Menu = Settings:AddLeftGroupbox("Menu")
local connection
local function unload()
    if connection then connection:Disconnect(); connection = nil end
    UI:Unload()
end
Menu:AddButton({Text = "Unload UI", Func = unload})
connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then unload() end
end)
```

## Window, tabs and containers

```lua
local Extra = Window:AddTab("Extra", "layout")
local Box = Extra:AddLeftGroupbox("General")
local Another = Extra:AddRightGroupbox("Details")
Box:SetDescription("Optional description")
Box:SetCollapsed(false)
Box:SetMaxHeight(300)
Box:SetVisible(true)

local Tabbox = Extra:AddRightTabbox("Pages")
local First = Tabbox:AddTab("First")
local Second = Tabbox:AddTab("Second")
First:AddLabel("First page")
Second:AddLabel("Second page")
Tabbox:SetMaxHeight(300)

local Parent = Window:AddTab({Name = "Advanced", Icon = "settings", SubTabs = true})
local Sub = Parent:AddSubTab("Overview")
Sub:AddLeftGroupbox("Info"):AddLabel("Subtab content")
Extra:Show()
Extra:SetTooltip("Additional options")
```

Window settings include Title, Footer, Position, Size, Center, AutoShow, Resizable, ToggleKeybind, Font, CornerRadius, AlwaysOnTop and snapping. A groupbox or tabbox page supports the main control constructors. Use AddLeftGroupbox or AddRightGroupbox to choose the column.

## Controls

These snippets use Left and Right from the starter. Choose new IDs. Controls expose a Value field where stateful and support setters, visibility, disabled state and destruction as applicable.
### Toggle and checkbox

```lua
local t = Left:AddToggle("Toggle2", {Text = "Toggle", Default = false, Callback = print})
t:SetValue(true)
t:OnChanged(print)
t:SetText("Updated")
t:SetDisabled(false)
t:SetVisible(true)
local check = Left:AddCheckbox("Check2", {Text = "Checkbox", Default = true, Callback = print})
check:SetValue(false)
print(t.Value, check.Value)
```
### Slider

```lua
local s = Left:AddSlider("Slider2", {Text = "Level", Min = 0, Max = 100, Default = 50, Rounding = 1, Callback = print})
s:SetMin(0)
s:SetMax(200)
s:SetValue(75)
s:SetPrefix("~")
s:SetSuffix(" units")
s:OnChanged(print)
s:SetDisabled(false)
s:SetVisible(true)
```
### Dropdown

```lua
local d = Left:AddDropdown("Dropdown2", {Text = "Mode", Values = {"A", "B"}, Default = 1, Multi = false, Callback = print})
d:SetValues({"A", "B", "C"})
d:AddValues({"D"})
d:SetDisabledValues({"A"})
d:AddDisabledValues({"B"})
d:SetValue("C")
d:OnChanged(print)
print(d.Value)
local multi = Left:AddDropdown("Multi2", {Text = "Multiple", Values = {"A", "B", "C"}, Multi = true, Default = {"A", "B"}, Callback = print})
multi:SetValue({A = true, C = true})
print(multi:GetActiveValues())
multi:SetDragSelect(true)
```
### Input

```lua
local i = Left:AddInput("Input2", {Text = "Text", Default = "", Placeholder = "Type here", Numeric = false, Finished = true, Callback = print})
i:SetValue("Hello")
i:OnChanged(print)
i:SetText("Updated input")
i:SetDisabled(false)
i:SetVisible(true)
```
### Button

```lua
local btn = Right:AddButton({Text = "Run", Func = function() print("Pressed") end})
btn:AddButton({Text = "Reset", Func = function() print("Reset") end})
btn:SetText("Run again")
btn:SetIcon("play")
btn:SetDisabled(false)
btn:SetVisible(true)
```
### Label and divider

```lua
local label = Right:AddLabel("Ready")
label:SetText("Updated")
label:SetVisible(true)
local divider = Right:AddDivider()
divider:SetVisible(true)
```
### Color picker addon

```lua
Right:AddLabel("Color"):AddColorPicker("Color2", {Default = Color3.fromRGB(255, 100, 100), Callback = print})
local color = UI.Options.Color2
color:SetValueRGB(Color3.fromRGB(100, 200, 255), 0)
color:SetValue({0.5, 1, 1}, 0)
color:OnChanged(print)
```
### Key picker addon

```lua
Right:AddLabel("Shortcut"):AddKeyPicker("Key2", {Default = "Q", Text = "Action", Mode = "Toggle", Callback = print, ChangedCallback = print})
local key = UI.Options.Key2
key:SetValue({"R", "Hold", {}})
key:SetText("New shortcut")
key:SetMenuVisibility(true)
print(key:GetState())
```
### Attached settings

```lua
local parent = Right:AddToggle("Parent2", {Text = "Advanced", Default = false})
local settings = parent:AddSettings({Width = 230})
settings:AddSlider("Nested2", {Text = "Amount", Min = 0, Max = 100, Default = 50, Rounding = 0})
settings:SetWidth(240)
-- settings:Open()
-- settings:Close()
-- settings:Toggle()
```
### Dependent controls

```lua
local enabled = Left:AddToggle("Dependency2", {Text = "Show details", Default = false})
local dep = Left:AddDependencyBox()
dep:AddLabel("Only visible when enabled")
dep:SetupDependencies({{enabled, true}})
local group = Left:AddDependencyGroupbox()
group:AddLabel("Dependent group")
group:SetupDependencies({{enabled, true}})
```

## Media and custom controls

Replace media asset IDs with assets you are authorized to use. An empty video ID is deliberately a placeholder; supply a valid video asset for playback.

```lua
local media = Main:AddRightGroupbox("Media")
local image = media:AddImage("Image2", {
    Image = "rbxassetid://8569322835", Height = 100, ScaleType = Enum.ScaleType.Fit
})
local video = media:AddVideo("Video2", {
    Video = "", Height = 150, Looped = true, Playing = false, Volume = 0
})
local cube = Instance.new("Part")
cube.Anchored = true
cube.Size = Vector3.new(2, 2, 2)
local viewport = media:AddViewport("Viewport2", {
    Object = cube, Clone = true, AutoFocus = true, Interactive = true, Height = 140
})
cube:Destroy() -- the viewport uses its clone
local custom = Instance.new("TextLabel")
custom.Text = "Custom UI"
custom.Size = UDim2.fromScale(1, 1)
local passthrough = media:AddUIPassthrough("Custom2", {
    Instance = custom, Height = 32
})
```

## Dialogs, notifications and loading

```lua
UI:Notify("Saved", 3)
UI:Notify({Title = "Saved", Description = "Changes saved", Time = 4, Closable = true})
UI:SetNotifySide("Right")
local dialog = Window:AddDialog("Confirm2", {Title = "Confirm", Description = "Continue?", AutoDismiss = true})
dialog:SetTitle("Confirm action")
dialog:SetDescription("Updated description")
dialog:AddFooterButton("OK", {Title = "OK", Callback = function() print("OK") end})
-- dialog:Dismiss()
```

Loading UI can be created before the main window; destroy it once initialization finishes.

```lua
local loading = UI:CreateLoading({Title = "Loading", CurrentStep = 0, TotalSteps = 3})
loading:SetMessage("Preparing menu")
loading:SetDescription("Loading controls")
loading:SetCurrentStep(1)
loading:SetTotalSteps(3)
loading:SetCurrentStep(3)
loading:Destroy()
```

## Appearance and lifecycle

```lua
-- Legacy watermark helpers (deprecated; prefer AddDraggableLabel):
UI:SetWatermark("My UI | Ready")
UI:SetWatermarkVisibility(true)
UI:SetDPIScale(100)
Window:SetFooter("Updated")
Window:SetCornerRadius(6)
Window:SetAlwaysOnTop(false)
Window:SetSnapping(true, 28, 8)
Window:SetSidebarWidth(160)
print(Window:GetSidebarWidth())
Window:SetCompact(false)
local floating = UI:AddDraggableLabel({Text = "Ready", Icon = "house"})
floating:SetText("Updated")
floating:SetVisible(true)
floating:Destroy()
UI:OnUnload(function() print("UI unloaded") end)
-- Window:Toggle(false) -- only hide
-- UI:Unload() -- destroy the library UI
```

## Additional public APIs

- `UI.Toggles` and `UI.Options` store stateful controls by ID. Read `UI.Toggles.Enabled.Value` or `UI.Options.Volume.Value`.
- `UI:SetFont(Font.fromEnum(Enum.Font.Gotham))` changes the interface font; `UI:SetBackgroundImage(asset)` and `Window:SetBackgroundImage(asset)` accept a valid image ID.
- `Window:SetAnimations({...}, transitionTime, swipeOffset, direction)` configures transitions. `Window:AddCustomTab(...)` and `Window:AddKeyTab(...)` support specialized layouts; a key tab exposes `AddKeyBox(callback)`.
- Color/key picker constructors return their parent to allow chaining. Retrieve the actual picker via `UI.Options[id]` to call its methods.

### Floating controls and custom tabs

```lua
local button = UI:AddDraggableButton({Text = "Test", Callback = function() print("Clicked") end})
button:SetText("Updated")
local iconButton = UI:AddDraggableImageButton({Icon = "house", IconSize = 24, Callback = function() print("Icon clicked") end})
iconButton:SetIcon("settings")
iconButton:SetIconSize(30)
local holder, container = UI:AddDraggableMenu("Floating menu")
local text = Instance.new("TextLabel")
text.Text = "Custom content"
text.Size = UDim2.fromOffset(130, 25)
text.Parent = container
local customTab = Window:AddCustomTab("Custom", "layout")
local label = Instance.new("TextLabel")
label.Text = "Custom tab content"
label.Size = UDim2.fromScale(1, 0.1)
label.Parent = customTab.Container
local keyTab = Window:AddKeyTab("Input", "key")
keyTab:AddKeyBox(function(value) print("Input submitted") end)
-- button:Destroy()
```

### Context menus and tooltips

Use a GuiObject you own (for example, a child of the floating menu container above). The low-level context-menu API accepts its anchor object, size and offset; it returns a menu controller. The tooltip attaches to hover events.

```lua
local tooltip = UI:AddTooltip("Helpful text", "Disabled", text)
-- tooltip:Destroy()
local context = UI:AddContextMenu(text, UDim2.fromOffset(160, 60), {0, 25})
context:Open()
context:SetSize(UDim2.fromOffset(180, 80))
context:Close()
context:Destroy()
```

- Each ordinary element's Destroy method removes that element. `UI:Unload()` is the full library teardown. Disconnect any external connections you create yourself. ThemeManager and SaveManager addons are separate upstream modules and not part of this mirror.

## Troubleshooting

- Use `Text` for labels and stateful controls; buttons use `Func` rather than Callback.
- KeyPicker and ColorPicker attach to labels/toggles; do not call them as Fluent tab controls.
- Missing icons can indicate an external asset dependency failure, not a missing UI function.
- This guide covers the public UI construction APIs and common object methods. Advanced utility APIs are listed, but private rendering and animation internals are not documented as consumer-facing functions.
