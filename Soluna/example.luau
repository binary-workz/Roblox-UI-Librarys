print("Soluna/example.luau previewed")
local UI = assert(loadstring(game:HttpGet("https://raw.githubusercontent.com/Soluna-Development/Library/main/Fluent.luau")))()
local W = UI:CreateWindow({Title="Soluna Demo",SubTitle="UI Preview",TabWidth=140,Size=UDim2.fromOffset(600,440),Resize=true,Acrylic=false,Theme="Dark",MinimizeKey=Enum.KeyCode.RightControl})
local T = W:CreateTab({Title="Main",Icon="house"})
local connection
local function unload()
    if connection then connection:Disconnect(); connection=nil end
    UI:Destroy()
end
T:CreateToggle("PreviewToggle",{Title="Example toggle",Default=false,Callback=print})
T:CreateSlider("PreviewSlider",{Title="Example slider",Min=0,Max=100,Default=50,Rounding=0,Callback=print})
T:CreateDropdown("PreviewDropdown",{Title="Example dropdown",Values={"Option 1","Option 2","Option 3"},Default=1,Multi=false,Callback=print})
T:CreateButton({Title="Example button",Callback=function() print("Pressed") end})
T:CreateButton({Title="Unload UI",Callback=unload})
W:SelectTab(1)
connection=game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode==Enum.KeyCode.RightShift then unload() end
end)
