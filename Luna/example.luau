print("Luna/example.luau previewed")
local UI=assert(loadstring(game:HttpGet("https://raw.githubusercontent.com/Nebula-Softworks/Luna-Interface-Suite/refs/heads/master/source.lua")))()
local W=UI:CreateWindow({Name="Luna Demo",Subtitle="UI Preview",LoadingEnabled=false,KeySystem=false,ConfigSettings={ConfigFolder="UIComparison"}})
local T=W:CreateTab({Name="Main",Icon="view_in_ar",ImageSource="Material",ShowTitle=true})
local connection
local function unload()
    if connection then connection:Disconnect(); connection=nil end
    UI:Destroy()
end
T:CreateToggle({Name="Example toggle",CurrentValue=false,Callback=print},"PreviewToggle")
T:CreateSlider({Name="Example slider",Range={0,100},Increment=1,CurrentValue=50,Callback=print},"PreviewSlider")
T:CreateDropdown({Name="Example dropdown",Options={"Option 1","Option 2","Option 3"},CurrentOption={"Option 1"},MultipleOptions=false,Callback=print},"PreviewDropdown")
T:CreateButton({Name="Example button",Callback=function() print("Pressed") end})
T:CreateButton({Name="Unload UI",Callback=unload})
connection=game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode==Enum.KeyCode.RightShift then unload() end
end)
