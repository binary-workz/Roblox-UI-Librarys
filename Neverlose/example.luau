print("Neverlose/example.luau previewed")
local UI=assert(loadstring(game:HttpGet("https://raw.githubusercontent.com/ImInsane-1337/neverlose-ui/refs/heads/main/source/library.lua")))()
local Window=UI:Window({Name="Neverlose",SubName="UI Preview"})
local Page=Window:Page({Name="Main"})
local S=Page:Section({Name="Example Controls",Side=1})
S:Toggle({Name="Example Toggle",Flag="preview_toggle",Default=false,Callback=print})
S:Slider({Name="Example Slider",Flag="preview_slider",Min=0,Max=100,Default=50,Decimals=0,Callback=print})
S:Dropdown({Name="Example Dropdown",Flag="preview_dropdown",Options={"Option 1","Option 2","Option 3"},Default="Option 1",Callback=print})
S:Button({Name="Test Button",Callback=function() print("Pressed") end})
local function unload() UI:Unload() end
S:Button({Name="Unload",Callback=unload})
Window:Init()
UI.MenuKeybind="None"
UI:Connect(game:GetService("UserInputService").InputBegan,function(input)
    if input.KeyCode==Enum.KeyCode.RightShift then unload() end
end)
