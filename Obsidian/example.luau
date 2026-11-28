print("Obsidian/example.luau previewed")
local UI=assert(loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/refs/heads/main/Library.lua")))()
local W=UI:CreateWindow({Title="Obsidian Demo",Footer="UI Preview",ToggleKeybind=Enum.KeyCode.RightControl,Center=true,AutoShow=true,Resizable=true,Size=UDim2.fromOffset(600,440)})
local T=W:AddTab("Main","house")
local S=T:AddLeftGroupbox("Controls")
local connection
local function unload()
    if connection then connection:Disconnect(); connection=nil end
    UI:Unload()
end
S:AddToggle("PreviewToggle",{Text="Example toggle",Default=false,Callback=print})
S:AddSlider("PreviewSlider",{Text="Example slider",Min=0,Max=100,Default=50,Rounding=0,Callback=print})
S:AddDropdown("PreviewDropdown",{Text="Example dropdown",Values={"Option 1","Option 2","Option 3"},Default=1,Multi=false,Callback=print})
S:AddButton({Text="Example button",Func=function() print("Pressed") end})
S:AddButton({Text="Unload UI",Func=unload})
connection=game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode==Enum.KeyCode.RightShift then unload() end
end)
