print("Fluent/example.luau previewed")
local UI = assert(loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua")))()
local W = UI:CreateWindow({Title="Fluent Demo", SubTitle="UI Preview", TabWidth=140, Size=UDim2.fromOffset(600,440), Acrylic=false, Theme="Dark", MinimizeKey=Enum.KeyCode.RightControl})
local T = W:AddTab({Title="Main", Icon="house"})
local connection
local function unload()
    if connection then connection:Disconnect(); connection=nil end
    UI:Destroy()
end
T:AddToggle("PreviewToggle",{Title="Example toggle",Default=false,Callback=print})
T:AddSlider("PreviewSlider",{Title="Example slider",Min=0,Max=100,Default=50,Rounding=0,Callback=print})
T:AddDropdown("PreviewDropdown",{Title="Example dropdown",Values={"Option 1","Option 2","Option 3"},Default=1,Multi=false,Callback=print})
T:AddButton({Title="Example button",Callback=function() print("Pressed") end})
T:AddButton({Title="Unload UI",Callback=unload})
W:SelectTab(1)
connection=game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode==Enum.KeyCode.RightShift then unload() end
end)
