print("Mercury/example.luau previewed")
local UI=assert(loadstring(game:HttpGet("https://raw.githubusercontent.com/deeeity/mercury-lib/master/src.lua")))()
local W=UI:Create({Name="Mercury Demo",Size=UDim2.fromOffset(600,400),Theme=UI.Themes.Dark,Link="https://github.com/deeeity/mercury-lib"})
local T=W:Tab({Name="Main",Icon="rbxassetid://4483345998"})
local close=getgenv().MercuryUI
local connection
local function unload()
    if connection then connection:Disconnect(); connection=nil end
    if type(close)=="function" then
        if getgenv().MercuryUI==close then getgenv().MercuryUI=nil end
        local callback=close
        close=nil
        callback()
    end
end
T:Toggle({Name="Example toggle",StartingState=false,Callback=print})
T:Slider({Name="Example slider",Min=0,Max=100,Default=50,Callback=print})
T:Dropdown({Name="Example dropdown",StartingText="Select...",Items={"Option 1","Option 2","Option 3"},Callback=print})
T:Button({Name="Example button",Callback=function() print("Pressed") end})
T:Button({Name="Unload UI",Callback=unload})
connection=game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode==Enum.KeyCode.RightShift then unload() end
end)
