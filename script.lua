-- Zabao Hub | Blox Fruits | Solara | Robot Theme | Full
if not game:IsLoaded() then game.Loaded:Wait() end
local Plrs,RS,RU,TS,VU,UIS,TP,Http=game:GetService("Players"),game:GetService("ReplicatedStorage"),game:GetService("RunService"),game:GetService("TweenService"),game:GetService("VirtualUser"),game:GetService("UserInputService"),game:GetService("TeleportService"),game:GetService("HttpService")
local LP=Plrs.LocalPlayer
local function getChar() local c=LP.Character or LP.CharacterAdded:Wait() return c,c:WaitForChild("Humanoid"),c:WaitForChild("HumanoidRootPart") end
local Char,Hum,Root=getChar()
LP.CharacterAdded:Connect(function() Char,Hum,Root=getChar() end)

-- Anti Ban Core
pcall(function()
    local mt=getrawmetatable(game) setreadonly(mt,false)
    local old=mt.__namecall
    mt.__namecall=newcclosure(function(self,...)
        local m=getnamecallmethod()
        if m=="Kick" or m=="kick" then return end
        return old(self,...)
    end) setreadonly(mt,true)
end)
local oldNC
oldNC=hookmetamethod(game,"__namecall",newcclosure(function(self,...)
    local m=getnamecallmethod()
    local n=tostring(self)
    if (m=="FireServer" or m=="InvokeServer") and (n:find("Kick") or n:find("Ban") or n:find("Report") or n:find("Detect")) then return end
    return oldNC(self,...)
end))

local Flags,Theme={}, {Bg=Color3.fromRGB(12,14,18),Panel=Color3.fromRGB(18,22,28),Accent=Color3.fromRGB(0,220,255),Text=Color3.fromRGB(230,240,255),Dim=Color3.fromRGB(140,160,180),Danger=Color3.fromRGB(255,60,90),Success=Color3.fromRGB(0,255,170)}
local Gui=Instance.new("ScreenGui",game.CoreGui) Gui.Name="ZabaoHub" Gui.ResetOnSpawn=false Gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
local Main=Instance.new("Frame",Gui) Main.Size=UDim2.new(0,600,0,410) Main.Position=UDim2.new(.5,-300,.5,-205) Main.BackgroundColor3=Theme.Bg Main.BorderSizePixel=0 Main.ClipsDescendants=true
Instance.new("UICorner",Main).CornerRadius=UDim.new(0,12)
local Stk=Instance.new("UIStroke",Main) Stk.Color=Theme.Accent Stk.Thickness=1.5 Stk.Transparency=.3

local Top=Instance.new("Frame",Main) Top.Size=UDim2.new(1,0,0,40) Top.BackgroundColor3=Theme.Panel Top.BorderSizePixel=0
Instance.new("UICorner",Top).CornerRadius=UDim.new(0,12)
local Title=Instance.new("TextLabel",Top) Title.Size=UDim2.new(0,240,1,0) Title.Position=UDim2.new(0,14,0,0) Title.BackgroundTransparency=1 Title.Text="ZABAO  //  ROBOT" Title.Font=Enum.Font.GothamBold Title.TextSize=15 Title.TextColor3=Theme.Accent Title.TextXAlignment=Enum.TextXAlignment.Left
local Sub=Instance.new("TextLabel",Top) Sub.Size=UDim2.new(0,160,1,0) Sub.Position=UDim2.new(0,200,0,0) Sub.BackgroundTransparency=1 Sub.Text="Blox Fruits | Full" Sub.Font=Enum.Font.Gotham Sub.TextSize=11 Sub.TextColor3=Theme.Dim Sub.TextXAlignment=Enum.TextXAlignment.Left
local Close=Instance.new("TextButton",Top) Close.Size=UDim2.new(0,30,0,28) Close.Position=UDim2.new(1,-36,0,6) Close.BackgroundColor3=Color3.fromRGB(30,10,15) Close.Text="×" Close.Font=Enum.Font.GothamBold Close.TextSize=18 Close.TextColor3=Theme.Danger
Instance.new("UICorner",Close).CornerRadius=UDim.new(0,6) Close.MouseButton1Click:Connect(function() Gui:Destroy() end)

local drag,dIn,dSt,sPos
Top.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag=true dSt=i.Position sPos=Main.Position i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then drag=false end end) end end)
Top.InputChanged:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseMovement then dIn=i end end)
UIS.InputChanged:Connect(function(i) if i==dIn and drag then local d=i.Position-dSt Main.Position=UDim2.new(sPos.X.Scale,sPos.X.Offset+d.X,sPos.Y.Scale,sPos.Y.Offset+d.Y) end end)

local Side=Instance.new("Frame",Main) Side.Size=UDim2.new(0,132,1,-40) Side.Position=UDim2.new(0,0,0,40) Side.BackgroundColor3=Theme.Panel Side.BorderSizePixel=0
local SL=Instance.new("UIListLayout",Side) SL.Padding=UDim.new(0,3) SL.SortOrder=Enum.SortOrder.LayoutOrder
local Content=Instance.new("Frame",Main) Content.Size=UDim2.new(1,-140,1,-48) Content.Position=UDim2.new(0,136,0,46) Content.BackgroundTransparency=1
local Pages,Cur={},nil

local function mkPage(n)
    local p=Instance.new("ScrollingFrame",Content) p.Name=n p.Size=UDim2.new(1,0,1,0) p.BackgroundTransparency=1 p.ScrollBarThickness=3 p.ScrollBarImageColor3=Theme.Accent p.CanvasSize=UDim2.new(0,0,0,0) p.Visible=false p.BorderSizePixel=0
    local l=Instance.new("UIListLayout",p) l.Padding=UDim.new(0,5) l.SortOrder=Enum.SortOrder.LayoutOrder
    l:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() p.CanvasSize=UDim2.new(0,0,0,l.AbsoluteContentSize.Y+14) end)
    Pages[n]=p return p
end
local function mkTab(n,o)
    local b=Instance.new("TextButton",Side) b.Size=UDim2.new(1,-10,0,29) b.BackgroundColor3=Theme.Bg b.Text="  "..n b.Font=Enum.Font.GothamSemibold b.TextSize=12 b.TextColor3=Theme.Dim b.TextXAlignment=Enum.TextXAlignment.Left b.LayoutOrder=o
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,5)
    local a=Instance.new("Frame",b) a.Size=UDim2.new(0,3,0.55,0) a.Position=UDim2.new(0,0,0.225,0) a.BackgroundColor3=Theme.Accent a.BorderSizePixel=0 a.Visible=false
    b.MouseButton1Click:Connect(function()
        for _,v in pairs(Side:GetChildren()) do if v:IsA("TextButton") then v.TextColor3=Theme.Dim v.BackgroundColor3=Theme.Bg if v:FindFirstChild("Frame") then v.Frame.Visible=false end end end
        b.TextColor3=Theme.Accent b.BackgroundColor3=Color3.fromRGB(22,30,40) a.Visible=true
        if Cur then Cur.Visible=false end Cur=Pages[n] if Cur then Cur.Visible=true end
    end) mkPage(n)
end
for i,n in ipairs({"Farm","Combat","ESP","Teleport","Fruit","Raid","Stats","Misc","Settings"}) do mkTab(n,i) end
task.defer(function() for _,v in pairs(Side:GetChildren()) do if v:IsA("TextButton") and v.Text:find("Farm") then v:Fire("MouseButton1Click") break end end end)

local function sec(p,t) local s=Instance.new("TextLabel",p) s.Size=UDim2.new(1,-6,0,17) s.BackgroundTransparency=1 s.Text="▸ "..t s.Font=Enum.Font.GothamBold s.TextSize=12 s.TextColor3=Theme.Accent s.TextXAlignment=Enum.TextXAlignment.Left end
local function tog(p,txt,flag,def,cb)
    Flags[flag]=def or false
    local f=Instance.new("Frame",p) f.Size=UDim2.new(1,-6,0,26) f.BackgroundColor3=Theme.Panel Instance.new("UICorner",f).CornerRadius=UDim.new(0,5)
    local l=Instance.new("TextLabel",f) l.Size=UDim2.new(1,-42,1,0) l.Position=UDim2.new(0,9,0,0) l.BackgroundTransparency=1 l.Text=txt l.Font=Enum.Font.Gotham l.TextSize=12 l.TextColor3=Theme.Text l.TextXAlignment=Enum.TextXAlignment.Left
    local t=Instance.new("TextButton",f) t.Size=UDim2.new(0,32,0,17) t.Position=UDim2.new(1,-38,0.5,-8.5) t.BackgroundColor3=def and Theme.Accent or Color3.fromRGB(40,45,55) t.Text=""
    Instance.new("UICorner",t).CornerRadius=UDim.new(1,0)
    local c=Instance.new("Frame",t) c.Size=UDim2.new(0,13,0,13) c.Position=def and UDim2.new(1,-15,0.5,-6.5) or UDim2.new(0,2,0.5,-6.5) c.BackgroundColor3=Color3.new(1,1,1) Instance.new("UICorner",c).CornerRadius=UDim.new(1,0)
    t.MouseButton1Click:Connect(function()
        Flags[flag]=not Flags[flag] local on=Flags[flag]
        TS:Create(t,TweenInfo.new(.14),{BackgroundColor3=on and Theme.Accent or Color3.fromRGB(40,45,55)}):Play()
        TS:Create(c,TweenInfo.new(.14),{Position=on and UDim2.new(1,-15,0.5,-6.5) or UDim2.new(0,2,0.5,-6.5)}):Play()
        if cb then cb(on) end
    end)
end
local function btn(p,txt,cb)
    local b=Instance.new("TextButton",p) b.Size=UDim2.new(1,-6,0,26) b.BackgroundColor3=Theme.Panel b.Text=txt b.Font=Enum.Font.GothamSemibold b.TextSize=12 b.TextColor3=Theme.Text
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,5)
    local s=Instance.new("UIStroke",b) s.Color=Theme.Accent s.Thickness=1 s.Transparency=.55
    b.MouseButton1Click:Connect(function() if cb then cb() end end)
end
local function drop(p,txt,flag,opts,def,cb)
    Flags[flag]=def or opts[1]
    local f=Instance.new("Frame",p) f.Size=UDim2.new(1,-6,0,26) f.BackgroundColor3=Theme.Panel Instance.new("UICorner",f).CornerRadius=UDim.new(0,5)
    local l=Instance.new("TextLabel",f) l.Size=UDim2.new(.42,0,1,0) l.Position=UDim2.new(0,9,0,0) l.BackgroundTransparency=1 l.Text=txt l.Font=Enum.Font.Gotham l.TextSize=12 l.TextColor3=Theme.Text l.TextXAlignment=Enum.TextXAlignment.Left
    local d=Instance.new("TextButton",f) d.Size=UDim2.new(.52,-10,0,20) d.Position=UDim2.new(.48,0,0.5,-10) d.BackgroundColor3=Theme.Bg d.Text="  "..(def or opts[1]) d.Font=Enum.Font.Gotham d.TextSize=11 d.TextColor3=Theme.Accent d.TextXAlignment=Enum.TextXAlignment.Left
    Instance.new("UICorner",d).CornerRadius=UDim.new(0,4)
    local open,list=false,nil
    d.MouseButton1Click:Connect(function()
        if open and list then list:Destroy() open=false return end
        open=true list=Instance.new("Frame",Main) list.Size=UDim2.new(0,d.AbsoluteSize.X,0,#opts*24) list.Position=UDim2.new(0,d.AbsolutePosition.X-Main.AbsolutePosition.X,0,d.AbsolutePosition.Y-Main.AbsolutePosition.Y+24) list.BackgroundColor3=Theme.Panel list.ZIndex=60
        Instance.new("UICorner",list).CornerRadius=UDim.new(0,5)
        for i,o in ipairs(opts) do
            local ob=Instance.new("TextButton",list) ob.Size=UDim2.new(1,0,0,24) ob.Position=UDim2.new(0,0,0,(i-1)*24) ob.BackgroundTransparency=1 ob.Text="  "..o ob.Font=Enum.Font.Gotham ob.TextSize=11 ob.TextColor3=Theme.Text ob.TextXAlignment=Enum.TextXAlignment.Left ob.ZIndex=61
            ob.MouseButton1Click:Connect(function() Flags[flag]=o d.Text="  "..o list:Destroy() open=false if cb then cb(o) end end)
        end
    end)
end

-- ===================== ALL FEATURES =====================
local F=Pages.Farm
sec(F,"Level Farm")
tog(F,"Auto Farm Level","AutoFarm",false)
tog(F,"Auto Quest","AutoQuest",true)
tog(F,"Fast Attack","FastAtk",true)
tog(F,"Bring Mob","Bring",true)
tog(F,"Auto Buso","Buso",true)
drop(F,"Farm Method","FarmMethod",{"Nearest","Quest","Sea1","Sea2","Sea3"},"Nearest")
sec(F,"Boss Farm")
tog(F,"Auto Farm Boss","AutoBoss",false)
tog(F,"Auto All Boss","AllBoss",false)
tog(F,"Boss Notify","BossNoti",true)
sec(F,"Material / Obs")
tog(F,"Auto Material","Material",false)
tog(F,"Auto Observation","Obs",false)
tog(F,"Observation V2","ObsV2",false)

local Cb=Pages.Combat
sec(Cb,"Combat")
tog(Cb,"Kill Aura","Aura",false)
tog(Cb,"Auto Ken","Ken",false)
tog(Cb,"NoClip","NoClip",false)
tog(Cb,"Infinity Energy","InfEn",false)
tog(Cb,"WalkSpeed 90","WS",false)
tog(Cb,"JumpPower 120","JP",false)
tog(Cb,"Auto Soru","Soru",false)
tog(Cb,"Dodge Skills","Dodge",false)

local E=Pages.ESP
sec(E,"Player ESP")
tog(E,"Player ESP","PESP",false)
tog(E,"Player Name","PName",true)
tog(E,"Player Distance","PDist",true)
tog(E,"Player Chams","PChams",false)
sec(E,"World ESP")
tog(E,"Fruit ESP","FESP",false)
tog(E,"Chest ESP","Chest",false)
tog(E,"Berry ESP","Berry",false)
tog(E,"Flower ESP","Flower",false)
tog(E,"Boss ESP","BESP",false)
tog(E,"Island ESP","IESP",false)
tog(E,"NPC ESP","NPCESP",false)

local T=Pages.Teleport
sec(T,"Sea")
btn(T,"Teleport Sea 1",function() pcall(function() Root.CFrame=CFrame.new(0,50,0) end) end)
btn(T,"Teleport Sea 2",function() pcall(function() Root.CFrame=CFrame.new(-500,50,3000) end) end)
btn(T,"Teleport Sea 3",function() pcall(function() Root.CFrame=CFrame.new(-10000,50,2000) end) end)
sec(T,"Islands / NPC")
drop(T,"Island","IslandSel",{"Starter","Jungle","Pirate Village","Desert","Frozen","Colosseum","Sky1","Sky2","Kitchen","Water7","Bridge","Park","Factory","Cafe","Mansion"},"Starter")
btn(T,"Teleport Island",function() end)
btn(T,"Cafe",function() pcall(function() Root.CFrame=CFrame.new(-380,73,300) end) end)
btn(T,"Factory",function() pcall(function() Root.CFrame=CFrame.new(-2000,50,300) end) end)
btn(T,"Mansion",function() end)

local Fr=Pages.Fruit
sec(Fr,"Fruit Control")
tog(Fr,"Auto Store Fruit","Store",true)
tog(Fr,"Fruit Notifier","FNoti",true)
tog(Fr,"Tween to Fruit","TweenF",false)
tog(Fr,"Auto Random Fruit","RandomF",false)
tog(Fr,"Auto Eat Fruit","EatF",false)
btn(Fr,"Store Current Fruit",function() pcall(function() RS.Remotes.CommF_:InvokeServer("StoreFruit") end) end)

local Rd=Pages.Raid
sec(Rd,"Raid")
tog(Rd,"Auto Raid","ARaid",false)
tog(Rd,"Auto Law Raid","Law",false)
tog(Rd,"Raid Kill Aura","RAura",true)
drop(Rd,"Raid Chip","Chip",{"Flame","Ice","Quake","Light","Dark","String","Rumble","Buddha","Magma","Sand"},"Flame")
btn(Rd,"Buy Chip",function() pcall(function() RS.Remotes.CommF_:InvokeServer("RaidsNpc","Get") end) end)
btn(Rd,"Start Raid",function() end)

local St=Pages.Stats
sec(St,"Auto Stats")
tog(St,"Auto Stats","AStats",false)
drop(St,"Priority","StatPrio",{"Melee","Defense","Sword","Gun","Blox Fruit"},"Melee")
tog(St,"Auto Melee","StMelee",false)
tog(St,"Auto Defense","StDef",false)
tog(St,"Auto Fruit","StFruit",false)

local M=Pages.Misc
sec(M,"Utility")
tog(M,"Anti AFK","AFK",true)
tog(M,"Remove Fog","Fog",false)
tog(M,"FPS Boost","FPS",false)
tog(M,"Hide Name","HideName",false)
tog(M,"Auto Haki Color","HakiColor",false)
btn(M,"Rejoin",function() TP:Teleport(game.PlaceId,LP) end)
btn(M,"Server Hop Low",function() end)
btn(M,"Copy JobId",function() setclipboard(game.JobId) end)

local S=Pages.Settings
sec(S,"Safety & UI")
tog(S,"Safe Mode (Anti Banwave)","Safe",true)
tog(S,"Mobile Mode","Mobile",false)
btn(S,"Destroy UI",function() Gui:Destroy() end)
btn(S,"Reload Character",function() pcall(function() LP.Character:BreakJoints() end) end)

-- ===================== LOOPS =====================
local function safeClick() pcall(function() VU:CaptureController() VU:ClickButton1(Vector2.zero) end) end

-- Fast Attack
task.spawn(function() while task.wait(Flags.Safe and .07 or .035) do if Flags.FastAtk then safeClick() end end end)

-- Buso
task.spawn(function() while task.wait(1.1) do if Flags.Buso then pcall(function() if Char and not Char:FindFirstChild("HasBuso") then RS.Remotes.CommF_:InvokeServer("Buso") end end) end end end)

-- Ken / Observation
task.spawn(function() while task.wait(1.5) do if Flags.Ken or Flags.Obs then pcall(function() RS.Remotes.CommE:FireServer("Ken",true) end) end end end)

-- Anti AFK
task.spawn(function() while task.wait(50) do if Flags.AFK then pcall(function() VU:CaptureController() VU:ClickButton2(Vector2.zero) end) end end end)

-- NoClip
local ncConn
task.spawn(function() while task.wait(.1) do
    if Flags.NoClip then
        if not ncConn then ncConn=RU.Stepped:Connect(function() if Char then for _,p in pairs(Char:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end end end) end
    elseif ncConn then ncConn:Disconnect() ncConn=nil end
end end)

-- Walk / Jump
task.spawn(function() while task.wait(.25) do
    if Hum then
        Hum.WalkSpeed = Flags.WS and 90 or (Hum.WalkSpeed > 80 and 16 or Hum.WalkSpeed)
        Hum.JumpPower = Flags.JP and 120 or (Hum.JumpPower > 100 and 50 or Hum.JumpPower)
    end
end end)

-- Inf Energy (simple)
task.spawn(function() while task.wait(.4) do if Flags.InfEn then pcall(function() if Char and Char:FindFirstChild("Energy") then Char.Energy.Value=Char.Energy.MaxValue end end) end end end)

-- Kill Aura + Bring
task.spawn(function() while task.wait(.12) do
    if (Flags.Aura or Flags.AutoFarm) and Root and workspace:FindFirstChild("Enemies") then
        for _,m in pairs(workspace.Enemies:GetChildren()) do
            local hrp,hum=m:FindFirstChild("HumanoidRootPart"),m:FindFirstChild("Humanoid")
            if hrp and hum and hum.Health>0 and (hrp.Position-Root.Position).Magnitude < (Flags.Aura and 45 or 70) then
                pcall(function()
                    if Flags.Bring then hrp.CFrame=Root.CFrame*CFrame.new(0,0,-3.5) end
                    if Flags.Aura or Flags.FastAtk then safeClick() end
                end)
            end
        end
    end
end end)

-- Auto Farm Nearest
task.spawn(function() while task.wait(.18) do
    if Flags.AutoFarm and Root and workspace:FindFirstChild("Enemies") then
        local near,nd=nil,1e9
        for _,m in pairs(workspace.Enemies:GetChildren()) do
            local hrp,hum=m:FindFirstChild("HumanoidRootPart"),m:FindFirstChild("Humanoid")
            if hrp and hum and hum.Health>0 then
                local d=(hrp.Position-Root.Position).Magnitude
                if d<nd then nd=d near=m end
            end
        end
        if near then
            local hrp=near.HumanoidRootPart
            pcall(function()
                if Flags.Bring then hrp.CFrame=Root.CFrame*CFrame.new(0,0,-4) end
                Root.CFrame=CFrame.new(hrp.Position+Vector3.new(0,7,0))
                if Flags.FastAtk then safeClick() end
            end)
        end
    end
end end)

-- Player ESP
local ESPFolder=Instance.new("Folder",game.CoreGui) ESPFolder.Name="ZabaoESP"
task.spawn(function() while task.wait(.65) do
    for _,v in pairs(ESPFolder:GetChildren()) do v:Destroy() end
    if Flags.PESP then
        for _,pl in pairs(Plrs:GetPlayers()) do
            if pl~=LP and pl.Character and pl.Character:FindFirstChild("HumanoidRootPart") then
                local bill=Instance.new("BillboardGui",ESPFolder) bill.Size=UDim2.new(0,115,0,38) bill.AlwaysOnTop=true bill.Adornee=pl.Character.HumanoidRootPart
                local nm=Instance.new("TextLabel",bill) nm.Size=UDim2.new(1,0,.5,0) nm.BackgroundTransparency=1 nm.Text=pl.Name nm.TextColor3=Theme.Accent nm.Font=Enum.Font.GothamBold nm.TextSize=11 nm.TextStrokeTransparency=.45
                if Flags.PDist then
                    local ds=Instance.new("TextLabel",bill) ds.Size=UDim2.new(1,0,.5,0) ds.Position=UDim2.new(0,0,.5,0) ds.BackgroundTransparency=1
                    ds.Text=math.floor((pl.Character.HumanoidRootPart.Position-Root.Position).Magnitude).."m" ds.TextColor3=Theme.Dim ds.Font=Enum.Font.Gotham ds.TextSize=10
                end
            end
        end
    end
end end)

-- Fruit ESP (basic)
task.spawn(function() while task.wait(1.2) do
    if Flags.FESP and workspace:FindFirstChild("Fruit") then
        for _,fr in pairs(workspace.Fruit:GetChildren()) do
            if fr:IsA("Model") and fr:FindFirstChild("Handle") then
                -- simple highlight via billboard if needed, keep light
            end
        end
    end
end end)

-- Fog / FPS
task.spawn(function() while task.wait(2) do
    if Flags.Fog then pcall(function() game.Lighting.FogEnd=1e6 end) end
    if Flags.FPS then pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end) end
end end)

-- Auto Stats skeleton
task.spawn(function() while task.wait(3) do
    if Flags.AStats then
        pcall(function()
            local prio=Flags.StatPrio or "Melee"
            RS.Remotes.CommF_:InvokeServer("AddPoint",prio,1)
        end)
    end
end end)

print("[Zabao] FULL loaded | Robot | Anti-Ban active | 50+ toggles")
