-- ═══════════════════════════════════════════════════
--   REDZ HUB  |  Blox Fruits  |  Executor Ready
-- ═══════════════════════════════════════════════════

local _ENV = getfenv and getfenv(0) or _ENV

-- ── Services ────────────────────────────────────────
local Players         = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService     = game:GetService("HttpService")
local TweenService    = game:GetService("TweenService")
local UserInputService= game:GetService("UserInputService")
local RunService      = game:GetService("RunService")
local CoreGui         = game:GetService("CoreGui")

local Plr = Players.LocalPlayer

Settings = Settings or {}

-- ── Safe executor functions ──────────────────────────
local function safeSetHidden(obj, prop, val)
    pcall(function()
        if sethiddenproperty then safeSetHidden(obj, prop, val)
        elseif syn and syn.set_hidden_property then syn.set_hidden_property(obj, prop, val) end
    end)
end
local function safeHookFunction(f, r)
    pcall(function()
        if hookfunction then hookfunction(f, r)
        elseif replaceclosure then replaceclosure(f, r) end
    end)
end
local function safeIsFile(p) return pcall(function() return safeIsFile(p) end) and isfile(p) end
local function safeReadFile(p) if readfile then return safeReadFile(p) end end
local function safeWriteFile(p, v) if writefile then pcall(writefile, p, v) end end
local function safeSetFpsCap(n) pcall(function() if setfpscap then safeSetFpsCap(n) end end) end
local function safeGetEnv() if getgenv then return getgenv() end return _G end
local function safeCloneRef(r) if cloneref then return cloneref(r) end return r end

-- ── Init ────────────────────────────────────────────
safeHookFunction(pcall(function() return require(ReplicatedStorage.Effect.Container.Death) end), function() end)
safeHookFunction(pcall(function() return require(ReplicatedStorage.Effect.Container.Respawn) end), function() end)

pcall(function()
    if Settings.Translator == true then
        _G.RedzTranslator = HttpService:JSONDecode(game:HttpGet("https://raw.githubusercontent.com/PlockScripts/newredz/refs/heads/main/NewTranslator/NewBloxFruits/NewPortuguese.json"))
    end
end)

pcall(function()
    local targetTeam = (Settings.JoinTeam == "Pirates") and "Pirates" or "Marines"
    if not Plr.Team or (Plr.Team.Name ~= "Marines" and Plr.Team.Name ~= "Pirates") then
        ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("SetTeam", targetTeam)
    end
end)

if game.PlaceId == 2753915549 or game.PlaceId == 85211729168715 then
    World1 = true
elseif game.PlaceId == 4442272183 or game.PlaceId == 79091703265657 then
    World2 = true
elseif game.PlaceId == 7449423635 or game.PlaceId == 100117331123089 then
    World3 = true
end

-- ── MaterialMon ──────────────────────────────────────
function MaterialMon()
    if _G.SelectMaterial ~= "Radiactive Material" then
        if _G.SelectMaterial ~= "Leather + Scrap Metal" then
            if _G.SelectMaterial ~= "Magma Ore" then
                if _G.SelectMaterial ~= "Fish Tail" then
                    if _G.SelectMaterial == "Angel Wings" then
                        MMon="Royal Soldier" MPos=CFrame.new(-7759.45898,5606.93652,-1862.70276,-0.866007447,0,-0.500031412,0,1,0,0.500031412,0,-0.866007447) SP="SkyArea2"
                    elseif _G.SelectMaterial == "Mystic Droplet" then
                        MMon="Water Fighter" MPos=CFrame.new(-3331.70459,239.138336,-10553.3564,-0.29242146,0,0.95628953,0,1,0,-0.95628953,0,-0.29242146) SP="ForgottenIsland"
                    elseif _G.SelectMaterial == "Vampire Fang" then
                        MMon="Vampire" MPos=CFrame.new(-6132.39453,9.00769424,-1466.16919,-0.927179813,0,-0.374617696,0,1,0,0.374617696,0,-0.927179813) SP="Graveyard"
                    elseif _G.SelectMaterial == "Gunpowder" then
                        MMon="Pistol Billionaire" MPos=CFrame.new(-185.693283,84.7088699,6103.62744,0.90629667,0,-0.422642082,0,1,0,0.422642082,0,0.90629667) SP="Mansion"
                    elseif _G.SelectMaterial ~= "Mini Tusk" then
                        if _G.SelectMaterial == "Conjured Cocoa" then MMon="Chocolate Bar Battler" MPos=CFrame.new(582.828674,25.5824986,-12550.7041,-0.766061664,0,-0.642767608,0,1,0,0.642767608,0,-0.766061664) SP="Chocolate" end
                    else
                        MMon="Mythological Pirate" MPos=CFrame.new(-13456.0498,469.433228,-7039.96436,0,0,1,0,1,0,-1,0,0) SP="BigMansion"
                    end
                elseif game.PlaceId==2753915549 then
                    MMon="Fishman Commando" MPos=CFrame.new(61760.8984,18.0800781,1460.11133,-0.632549644,0,-0.774520278,0,1,0,0.774520278,0,-0.632549644) SP="Underwater City"
                elseif game.PlaceId==7449423635 then
                    MMon="Fishman Captain" MPos=CFrame.new(-10828.1064,331.825989,-9049.14648,-0.0912091732,0,0.995831788,0,1,0,-0.995831788,0,-0.0912091732) SP="PineappleTown"
                end
            elseif game.PlaceId==2753915549 then
                MMon="Military Spy" MPos=CFrame.new(-5806.70068,78.5000458,8904.46973,0.707134247,0,0.707079291,0,1,0,-0.707079291,0,0.707134247) SP="Magma"
            elseif game.PlaceId==4442272183 then
                MMon="Lava Pirate" MPos=CFrame.new(-5158.77051,14.4791956,-4654.2627,-0.848060489,0,-0.529899538,0,1,0,0.529899538,0,-0.848060489) SP="CircleIslandFire"
            end
        elseif game.PlaceId==2753915549 then
            MMon="Brute" MPos=CFrame.new(-1191.41235,15.5999985,4235.50928,0.629286051,0,-0.777173758,0,1,0,0.777173758,0,0.629286051) SP="Pirate"
        elseif game.PlaceId~=4442272183 then
            if game.PlaceId==7449423635 then MMon="Pirate Millionaire" MPos=CFrame.new(-118.809372,55.4874573,5649.17041,-0.965929747,0,0.258804798,0,1,0,-0.258804798,0,-0.965929747) SP="Default" end
        else
            MMon="Mercenary" MPos=CFrame.new(-986.774475,72.8755951,1088.44653,-0.656062722,0,0.754706323,0,1,0,-0.754706323,0,-0.656062722) SP="DressTown"
        end
    else
        MMon="Factory Staff" MPos=CFrame.new(-105.889565,72.8076935,-670.247986,-0.965929747,0,-0.258804798,0,1,0,0.258804798,0,-0.965929747) SP="Bar"
    end
end

-- ── Misc spawns ──────────────────────────────────────
spawn(function()
    pcall(function()
        while wait() do
            for _,v442 in pairs(Players.LocalPlayer.Backpack:GetChildren()) do
                if v442:IsA("Tool") and v442:FindFirstChild("RemoteFunctionShoot") then
                    _G.SelectWeaponGun = v442.Name
                end
            end
        end
    end)
end)

pcall(function()
    Players.LocalPlayer.Idled:connect(function()
        game:GetService("VirtualUser"):Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
        wait(1)
        game:GetService("VirtualUser"):Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
    end)
end)

function CheckColorRipIndra()
    mmb = {}
    pcall(function()
        for _,v444 in next, workspace.Map["Boat Castle"].Summoner.Circle:GetChildren() do
            if v444:IsA("Part") and v444:FindFirstChild("Part") and v444.Part.BrickColor.Name=="Dark stone grey" then
                mmb[v444.BrickColor.Name] = v444
            end
        end
    end)
    return mmb
end

-- ════════════════════════════════════════════════════
--   CUSTOM UI LIBRARY  (Executor-Compatible)
-- ════════════════════════════════════════════════════
local TS = TweenService
local UIS = UserInputService

-- Remove old UI
pcall(function()
    for _,v in pairs(CoreGui:GetChildren()) do
        if v.Name == "RedzHubMain" then v:Destroy() end
    end
end)

-- Colors
local Col = {
    bg      = Color3.fromRGB(13, 13, 20),
    bg2     = Color3.fromRGB(22, 22, 33),
    bg3     = Color3.fromRGB(32, 32, 48),
    accent  = Color3.fromRGB(220, 35, 55),
    accent2 = Color3.fromRGB(255, 75, 90),
    green   = Color3.fromRGB(40, 200, 80),
    gray    = Color3.fromRGB(70, 70, 90),
    text    = Color3.fromRGB(230, 230, 235),
    sub     = Color3.fromRGB(145, 145, 165),
    white   = Color3.fromRGB(255, 255, 255),
    border  = Color3.fromRGB(45, 45, 65),
}

local function tw(obj, t, props)
    TS:Create(obj, TweenInfo.new(t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end
local function mkCorner(p, r)
    local c = Instance.new("UICorner", p); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function mkStroke(p, col, th)
    local s = Instance.new("UIStroke", p); s.Color = col or Col.border; s.Thickness = th or 1; return s
end

-- ScreenGui
local SG = Instance.new("ScreenGui")
SG.Name = "RedzHubMain"
SG.ResetOnSpawn = false
SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() SG.IgnoreGuiInset = true end)
-- Try gethui first, fallback to CoreGui
pcall(function()
    if gethui then SG.Parent = gethui()
    else SG.Parent = CoreGui end
end)
if not SG.Parent then SG.Parent = CoreGui end

-- ── Toggle button (round, bottom-left) ───────────────
local TBtn = Instance.new("TextButton", SG)
TBtn.Size = UDim2.new(0, 54, 0, 54)
TBtn.Position = UDim2.new(0, 16, 1, -72)
TBtn.BackgroundColor3 = Col.accent
TBtn.Font = Enum.Font.GothamBold
TBtn.TextSize = 12
TBtn.TextColor3 = Col.white
TBtn.Text = "ON"
TBtn.AutoButtonColor = false
TBtn.ZIndex = 100
mkCorner(TBtn, 27)
mkStroke(TBtn, Col.accent2, 2)

-- ── Main Window ───────────────────────────────────────
local Win = Instance.new("Frame", SG)
Win.Name = "Win"
Win.Size = UDim2.new(0, 660, 0, 470)
Win.Position = UDim2.new(0.5, -330, 0.5, -235)
Win.BackgroundColor3 = Col.bg
Win.BackgroundTransparency = 0
Win.ZIndex = 2
mkCorner(Win, 10)
mkStroke(Win, Col.border, 1)

-- Manual drag (Draggable = true often breaks in executors)
do
    local dragging, dragStart, startPos = false, nil, nil
    Win.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = inp.Position
            startPos = Win.Position
        end
    end)
    Win.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    UIS.InputChanged:Connect(function(inp)
        if dragging and inp.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = inp.Position - dragStart
            Win.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end

-- Title bar
local TBar = Instance.new("Frame", Win)
TBar.Size = UDim2.new(1, 0, 0, 46)
TBar.BackgroundColor3 = Col.bg2
TBar.ZIndex = 3
mkCorner(TBar, 10)
-- cover bottom-round on titlebar
local TFix = Instance.new("Frame", Win)
TFix.Size = UDim2.new(1, 0, 0, 10)
TFix.Position = UDim2.new(0, 0, 0, 38)
TFix.BackgroundColor3 = Col.bg2
TFix.ZIndex = 3

-- Accent stripe
local Stripe = Instance.new("Frame", TBar)
Stripe.Size = UDim2.new(0, 3, 0, 26)
Stripe.Position = UDim2.new(0, 10, 0, 10)
Stripe.BackgroundColor3 = Col.accent
Stripe.ZIndex = 4
mkCorner(Stripe, 2)

local TTitle = Instance.new("TextLabel", TBar)
TTitle.BackgroundTransparency = 1
TTitle.Position = UDim2.new(0, 22, 0, 4)
TTitle.Size = UDim2.new(0, 300, 0, 20)
TTitle.Font = Enum.Font.GothamBold
TTitle.TextSize = 15
TTitle.TextColor3 = Col.text
TTitle.Text = "⚔  REDZ HUB"
TTitle.TextXAlignment = Enum.TextXAlignment.Left
TTitle.ZIndex = 4

local TSub = Instance.new("TextLabel", TBar)
TSub.BackgroundTransparency = 1
TSub.Position = UDim2.new(0, 24, 0, 25)
TSub.Size = UDim2.new(0, 300, 0, 16)
TSub.Font = Enum.Font.Gotham
TSub.TextSize = 10
TSub.TextColor3 = Col.sub
TSub.Text = "Blox Fruits  •  Custom UI"
TSub.TextXAlignment = Enum.TextXAlignment.Left
TSub.ZIndex = 4

-- Divider
local Div = Instance.new("Frame", Win)
Div.Size = UDim2.new(1, -20, 0, 1)
Div.Position = UDim2.new(0, 10, 0, 47)
Div.BackgroundColor3 = Col.border
Div.ZIndex = 3

-- Sidebar
local SideBar = Instance.new("Frame", Win)
SideBar.Size = UDim2.new(0, 128, 1, -56)
SideBar.Position = UDim2.new(0, 6, 0, 52)
SideBar.BackgroundColor3 = Col.bg2
SideBar.BackgroundTransparency = 0.2
SideBar.ZIndex = 3
mkCorner(SideBar, 8)

local SideScroll = Instance.new("ScrollingFrame", SideBar)
SideScroll.Size = UDim2.new(1, 0, 1, -6)
SideScroll.Position = UDim2.new(0, 0, 0, 3)
SideScroll.BackgroundTransparency = 1
SideScroll.ScrollBarThickness = 0
SideScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
SideScroll.CanvasSize = UDim2.new(0,0,0,0)
SideScroll.ZIndex = 4
local SideLayout = Instance.new("UIListLayout", SideScroll)
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Padding = UDim.new(0, 3)
local SidePad = Instance.new("UIPadding", SideScroll)
SidePad.PaddingLeft = UDim.new(0,5) SidePad.PaddingRight = UDim.new(0,5) SidePad.PaddingTop = UDim.new(0,4)

-- Content area
local ContentArea = Instance.new("Frame", Win)
ContentArea.Size = UDim2.new(1, -144, 1, -58)
ContentArea.Position = UDim2.new(0, 138, 0, 54)
ContentArea.BackgroundTransparency = 1
ContentArea.ZIndex = 3

-- Toggle visibility
local winOpen = true
TBtn.MouseButton1Click:Connect(function()
    winOpen = not winOpen
    Win.Visible = winOpen
    if winOpen then
        TBtn.Text = "ON"
        tw(TBtn, 0.2, {BackgroundColor3 = Col.accent})
    else
        TBtn.Text = "OFF"
        tw(TBtn, 0.2, {BackgroundColor3 = Col.gray})
    end
end)

-- ── UI LIBRARY (vu32 shim) ────────────────────────────
local RedzLib = {}
local _activeTab = nil

function RedzLib:MakeWindow(cfg)
    if cfg and cfg.Title then TTitle.Text = "⚔  " .. cfg.Title end
    local wObj = {}

    function wObj:AddMinimizeButton() end

    function wObj:MakeTab(cfg2)
        local tabName = (type(cfg2)=="table" and (cfg2[1] or cfg2.Name)) or tostring(cfg2)

        -- Tab button
        local TB = Instance.new("TextButton", SideScroll)
        TB.Size = UDim2.new(1, 0, 0, 34)
        TB.BackgroundColor3 = Col.bg3
        TB.BackgroundTransparency = 1
        TB.Font = Enum.Font.GothamSemibold
        TB.Text = tabName
        TB.TextColor3 = Col.sub
        TB.TextSize = 11
        TB.TextWrapped = true
        TB.AutoButtonColor = false
        TB.ZIndex = 5
        mkCorner(TB, 6)

        -- left accent bar
        local AccBar = Instance.new("Frame", TB)
        AccBar.Size = UDim2.new(0, 3, 0.55, 0)
        AccBar.Position = UDim2.new(0, 0, 0.225, 0)
        AccBar.BackgroundColor3 = Col.accent
        AccBar.BackgroundTransparency = 1
        AccBar.ZIndex = 6
        mkCorner(AccBar, 2)

        -- Page
        local Page = Instance.new("ScrollingFrame", ContentArea)
        Page.Name = tabName
        Page.Size = UDim2.new(1, -2, 1, -4)
        Page.Position = UDim2.new(0, 0, 0, 2)
        Page.BackgroundTransparency = 1
        Page.ScrollBarThickness = 3
        Page.ScrollBarImageColor3 = Col.accent
        Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        Page.CanvasSize = UDim2.new(0,0,0,0)
        Page.Visible = false
        Page.ZIndex = 4

        local PageLayout = Instance.new("UIListLayout", Page)
        PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
        PageLayout.Padding = UDim.new(0, 4)
        local PagePad = Instance.new("UIPadding", Page)
        PagePad.PaddingLeft = UDim.new(0,3)
        PagePad.PaddingRight = UDim.new(0,7)
        PagePad.PaddingTop = UDim.new(0,4)

        if not _activeTab then
            _activeTab = Page
            Page.Visible = true
            TB.BackgroundTransparency = 0.65
            TB.TextColor3 = Col.text
            AccBar.BackgroundTransparency = 0
        end

        local function activateTab()
            if _activeTab then _activeTab.Visible = false end
            for _, b in pairs(SideScroll:GetChildren()) do
                if b:IsA("TextButton") then
                    b.BackgroundTransparency = 1
                    b.TextColor3 = Col.sub
                    local ab = b:FindFirstChild("Frame")
                    if ab then ab.BackgroundTransparency = 1 end
                end
            end
            _activeTab = Page
            Page.Visible = true
            TB.BackgroundTransparency = 0.65
            TB.TextColor3 = Col.text
            AccBar.BackgroundTransparency = 0
        end

        TB.MouseButton1Click:Connect(activateTab)

        -- ── Tab methods ───────────────────────────────
        local tab = {}

        -- Helper: create row
        local function row(h)
            local f = Instance.new("Frame", Page)
            f.Size = UDim2.new(1, 0, 0, h or 34)
            f.BackgroundColor3 = Col.bg3
            f.BackgroundTransparency = 0.45
            f.ZIndex = 5
            mkCorner(f, 6)
            return f
        end

        function tab:AddSection(c)
            local n = (type(c)=="table" and (c[1] or c.Name)) or tostring(c)
            local f = Instance.new("Frame", Page)
            f.Size = UDim2.new(1, 0, 0, 24)
            f.BackgroundTransparency = 1
            f.ZIndex = 5
            local lbl = Instance.new("TextLabel", f)
            lbl.BackgroundTransparency = 1
            lbl.Size = UDim2.new(1, 0, 1, 0)
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 11
            lbl.TextColor3 = Col.accent2
            lbl.Text = "── " .. n .. " ──"
            lbl.TextXAlignment = Enum.TextXAlignment.Center
            lbl.ZIndex = 6
        end

        function tab:AddToggle(c)
            local name = c.Name or c.Title or ""
            local def  = (c.Default ~= nil) and c.Default or (c.Value ~= nil) and c.Value or false
            local cb   = c.Callback
            local state = def

            local f = row(34)
            f.ZIndex = 5

            local lbl = Instance.new("TextLabel", f)
            lbl.BackgroundTransparency = 1
            lbl.Position = UDim2.new(0, 10, 0, 0)
            lbl.Size = UDim2.new(1, -58, 1, 0)
            lbl.Font = Enum.Font.GothamSemibold
            lbl.TextSize = 12
            lbl.TextColor3 = Col.text
            lbl.Text = name
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.TextWrapped = true
            lbl.ZIndex = 6

            local track = Instance.new("TextButton", f)
            track.Size = UDim2.new(0, 38, 0, 19)
            track.Position = UDim2.new(1, -46, 0.5, -9)
            track.BackgroundColor3 = state and Col.green or Col.gray
            track.Text = "" track.AutoButtonColor = false
            track.ZIndex = 6
            mkCorner(track, 10)

            local knob = Instance.new("Frame", track)
            knob.Size = UDim2.new(0, 13, 0, 13)
            knob.Position = state and UDim2.new(1,-15,0.5,-6) or UDim2.new(0,2,0.5,-6)
            knob.BackgroundColor3 = Col.white
            knob.ZIndex = 7
            mkCorner(knob, 7)

            if cb and def then pcall(cb, def) end

            local function toggle()
                state = not state
                tw(track, 0.15, {BackgroundColor3 = state and Col.green or Col.gray})
                tw(knob,  0.15, {Position = state and UDim2.new(1,-15,0.5,-6) or UDim2.new(0,2,0.5,-6)})
                if cb then pcall(cb, state) end
            end

            track.MouseButton1Click:Connect(toggle)

            return {
                SetValue = function(self, v)
                    state = v
                    track.BackgroundColor3 = v and Col.green or Col.gray
                    knob.Position = v and UDim2.new(1,-15,0.5,-6) or UDim2.new(0,2,0.5,-6)
                end
            }
        end

        function tab:AddDropdown(c)
            local name = c.Name or c.Title or ""
            local opts = c.Options or {}
            local def  = c.Default or (opts[1] or "")
            local cb   = c.Callback

            local f = row(34)
            f.ZIndex = 5
            f.ClipsDescendants = false

            local lbl = Instance.new("TextLabel", f)
            lbl.BackgroundTransparency = 1
            lbl.Position = UDim2.new(0, 10, 0, 0)
            lbl.Size = UDim2.new(0.44, 0, 1, 0)
            lbl.Font = Enum.Font.GothamSemibold
            lbl.TextSize = 11
            lbl.TextColor3 = Col.text
            lbl.Text = name
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.TextWrapped = true
            lbl.ZIndex = 6

            local selBtn = Instance.new("TextButton", f)
            selBtn.Size = UDim2.new(0.52, -4, 0, 22)
            selBtn.Position = UDim2.new(0.48, 0, 0.5, -11)
            selBtn.BackgroundColor3 = Col.bg2
            selBtn.Font = Enum.Font.Gotham
            selBtn.Text = tostring(def) .. " ▾"
            selBtn.TextColor3 = Col.accent2
            selBtn.TextSize = 10
            selBtn.AutoButtonColor = false
            selBtn.ClipsDescendants = false
            selBtn.ZIndex = 6
            mkCorner(selBtn, 5)
            mkStroke(selBtn, Col.border, 1)

            if cb and def ~= "" then pcall(cb, def) end

            -- Dropdown list
            local listFrame = Instance.new("Frame", f)
            listFrame.BackgroundColor3 = Col.bg2
            listFrame.Position = UDim2.new(0.48, 0, 1, 2)
            listFrame.Size = UDim2.new(0.52, -4, 0, math.min(#opts*24, 136))
            listFrame.Visible = false
            listFrame.ZIndex = 50
            mkCorner(listFrame, 5)
            mkStroke(listFrame, Col.border, 1)

            local listScroll = Instance.new("ScrollingFrame", listFrame)
            listScroll.Size = UDim2.new(1, 0, 1, 0)
            listScroll.BackgroundTransparency = 1
            listScroll.ScrollBarThickness = 2
            listScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
            listScroll.ZIndex = 51
            Instance.new("UIListLayout", listScroll).SortOrder = Enum.SortOrder.LayoutOrder

            for _, opt in ipairs(opts) do
                local ob = Instance.new("TextButton", listScroll)
                ob.Size = UDim2.new(1, 0, 0, 24)
                ob.BackgroundTransparency = 1
                ob.Font = Enum.Font.Gotham
                ob.Text = "  " .. tostring(opt)
                ob.TextColor3 = Col.text
                ob.TextSize = 11
                ob.TextXAlignment = Enum.TextXAlignment.Left
                ob.AutoButtonColor = false
                ob.ZIndex = 52
                ob.MouseEnter:Connect(function()
                    ob.BackgroundTransparency = 0.6
                    ob.BackgroundColor3 = Col.accent
                end)
                ob.MouseLeave:Connect(function()
                    ob.BackgroundTransparency = 1
                end)
                ob.MouseButton1Click:Connect(function()
                    selBtn.Text = tostring(opt) .. " ▾"
                    listFrame.Visible = false
                    if cb then pcall(cb, opt) end
                end)
            end

            local open = false
            selBtn.MouseButton1Click:Connect(function()
                open = not open
                listFrame.Visible = open
            end)
        end

        function tab:AddButton(c)
            local name, cb
            if type(c)=="table" and type(c[1])=="string" then name=c[1] cb=c[2]
            else name=c.Title or c.Name or "" cb=c.Callback end

            local f = row(32)
            f.BackgroundTransparency = 1
            f.ZIndex = 5

            local btn = Instance.new("TextButton", f)
            btn.Size = UDim2.new(1, -12, 0, 26)
            btn.Position = UDim2.new(0, 6, 0.5, -13)
            btn.BackgroundColor3 = Col.accent
            btn.BackgroundTransparency = 0.5
            btn.Font = Enum.Font.GothamBold
            btn.Text = "▶  " .. name
            btn.TextColor3 = Col.white
            btn.TextSize = 12
            btn.AutoButtonColor = false
            btn.ZIndex = 6
            mkCorner(btn, 6)

            btn.MouseEnter:Connect(function() tw(btn, 0.1, {BackgroundTransparency = 0.15}) end)
            btn.MouseLeave:Connect(function() tw(btn, 0.1, {BackgroundTransparency = 0.5}) end)
            btn.MouseButton1Click:Connect(function()
                tw(btn, 0.05, {BackgroundTransparency = 0})
                task.wait(0.12)
                tw(btn, 0.1, {BackgroundTransparency = 0.5})
                if cb then pcall(cb) end
            end)
        end

        function tab:AddParagraph(c)
            local ttl     = c.Title or ""
            local content = c.Content or c.Desc or ""

            local f = Instance.new("Frame", Page)
            f.BackgroundColor3 = Col.bg3
            f.BackgroundTransparency = 0.3
            f.AutomaticSize = Enum.AutomaticSize.Y
            f.Size = UDim2.new(1, 0, 0, 0)
            f.ZIndex = 5
            mkCorner(f, 6)

            local pad = Instance.new("UIPadding", f)
            pad.PaddingLeft = UDim.new(0,9) pad.PaddingRight = UDim.new(0,9)
            pad.PaddingTop  = UDim.new(0,5) pad.PaddingBottom = UDim.new(0,6)

            local inner = Instance.new("Frame", f)
            inner.BackgroundTransparency = 1
            inner.AutomaticSize = Enum.AutomaticSize.Y
            inner.Size = UDim2.new(1,0,0,0)
            inner.ZIndex = 6
            Instance.new("UIListLayout", inner).SortOrder = Enum.SortOrder.LayoutOrder

            local tlbl = Instance.new("TextLabel", inner)
            tlbl.BackgroundTransparency = 1
            tlbl.Size = UDim2.new(1, 0, 0, 16)
            tlbl.Font = Enum.Font.GothamBold
            tlbl.TextSize = 11
            tlbl.TextColor3 = Col.accent2
            tlbl.Text = ttl
            tlbl.TextXAlignment = Enum.TextXAlignment.Left
            tlbl.ZIndex = 7

            local clbl = Instance.new("TextLabel", inner)
            clbl.BackgroundTransparency = 1
            clbl.Size = UDim2.new(1, 0, 0, 0)
            clbl.AutomaticSize = Enum.AutomaticSize.Y
            clbl.Font = Enum.Font.Gotham
            clbl.TextSize = 11
            clbl.TextColor3 = Col.sub
            clbl.Text = content
            clbl.TextWrapped = true
            clbl.TextXAlignment = Enum.TextXAlignment.Left
            clbl.TextYAlignment = Enum.TextYAlignment.Top
            clbl.ZIndex = 7

            local obj = {}
            function obj:Set(t)     clbl.Text = tostring(t) end
            function obj:SetDesc(t) clbl.Text = tostring(t) end
            return obj
        end

        return tab
    end -- MakeTab
    return wObj
end -- MakeWindow

-- vu32 = our library
local vu32 = RedzLib

-- ════════════════════════════════════════════════════
--   WINDOW + TABS SETUP
-- ════════════════════════════════════════════════════
local v466 = vu32:MakeWindow({
    Title = "Redz Hub | Blox Fruits",
})

v466:AddMinimizeButton({})

local v485 = v466:MakeTab({"Farm",      "home"})
              v466:MakeTab({"Raid/Fruits","cherry"})
local v493 = v466:MakeTab({"Teleport",  "locate"})
local v499 = v466:MakeTab({"Status",    "Scroll"})
local v496 = v466:MakeTab({"Misc",      "settings"})

_G.SelectWeapon = "Melee"
task.spawn(function()
    while task.wait() do
        pcall(function()
            if _G.SelectWeapon ~= "Melee" then
                if _G.SelectWeapon ~= "Sword" then
                    if _G.SelectWeapon == "Gun" then
                        for _, v499 in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                            if v499.ToolTip == "Gun" then
                                _G.SelectWeapon = v499.Name
                            end
                        end
                    elseif _G.SelectWeapon == "Fruit" or _G.SelectWeapon == "Blox Fruit" then
                        for _, v501 in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                            if v501.ToolTip == "Blox Fruit" then
                                _G.SelectWeapon = v501.Name
                            end
                        end
                    end
                else
                    for _, v503 in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                        if v503.ToolTip == "Sword" then
                            _G.SelectWeapon = v503.Name
                        end
                    end
                end
            else
                for _, v505 in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                    if v505.ToolTip == "Melee" then
                        _G.SelectWeapon = v505.Name
                    end
                end
            end
        end)
    end
end)
local _ = v485:AddDropdown({
    Name = "Select Tool",
    Description = "Choose the tool you want to use",
    Options = {"Melee", "Sword", "Gun", "Blox Fruit"},
    Default = "Melee",
    Flag = "WeaponType",
    Callback = function(v506)
        _G.SelectWeapon = v506
    end
})

})
local _ = v485:AddSection({"Farm"})
-- Funções auxiliares globais
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

-- Variáveis para o Farm submarino
local SUBMERGED_Y = -1400
local SUB_NPC = CFrame.new(-16246.041, 38.48, 1376.539)
local TravelingSubmerged = false
local CurrentTween = nil

-- Funções auxiliares
local function HRP()
    return LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
end

local function IsInSubmerged()
    local hrp = HRP()
    return hrp and hrp.Position.Y < SUBMERGED_Y
end

local function StopTween(state)
    if not state and CurrentTween then
        pcall(function() CurrentTween:Cancel() end)
        CurrentTween = nil
    end
end

local function TweenTo(cf)
    if not _G.AutoFarm then return end
    local hrp = HRP()
    if not hrp then return end

    if CurrentTween then
        pcall(function() CurrentTween:Cancel() end)
    end

    local dist = (hrp.Position - cf.Position).Magnitude
    local speed = 300
    local t = dist / speed

    CurrentTween = TweenService:Create(hrp, TweenInfo.new(t, Enum.EasingStyle.Linear), {CFrame = cf})
    CurrentTween:Play()

    while _G.AutoFarm and CurrentTween and CurrentTween.PlaybackState == Enum.PlaybackState.Playing do
        task.wait()
    end

if World3 then
v485:AddToggle({
    Name = "Auto Pirates Sea",
    Description = "Farm Raid Pirate",
    Default = false,
    Callback = function(v543)
        _G.AutoRaidPirate = v543
        StopTween(_G.AutoRaidPirate)
    end
})
spawn(function()
    while wait() do
        if _G.AutoRaidPirate then
            pcall(function()
                local v544 = CFrame.new(-5496.17432, 313.768921, -2841.53027, 0.924894512, 7.37058015E-9, 0.380223751, 3.5881019E-8, 1, -1.06665446E-7, -0.380223751, 1.12297109E-7, 0.924894512)
                if (CFrame.new(-5539.3115234375, 313.800537109375, -2972.372314453125).Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 500 then
                    for _, v546 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                        if _G.AutoRaidPirate and v546:FindFirstChild("HumanoidRootPart") and v546:FindFirstChild("Humanoid") and v546.Humanoid.Health > 0 and (v546.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 2000 then
                            repeat
                                wait()
                                AutoHaki()
                                EquipWeapon(_G.SelectWeapon)
                                NeedAttacking = true
                                StartMagnet = true
                                v546.HumanoidRootPart.CanCollide = false
                                v546.HumanoidRootPart.Size = Vector3.new(60, 60, 60)
                                topos(v546.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                            until v546.Humanoid.Health <= 0 or not v546.Parent or _G.AutoRaidPirate == false
                            NeedAttacking = false
                            StartMagnet = false
                        end
                    end
                elseif (v544.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude <= 1500 then
                    TP1(v544)
                else
                    TP1(v544)
                end
            end)
        end
    end
end)
end
if World2 then
    v485:AddToggle({
        Name = "Auto Factory",
        Description = "Spawns Every 1:30 [hours, Minutes]",
        Default = false,
        Callback = function(v732)
            _G.AutoFactory = v732
            StopTween(_G.AutoFactory)
        end
    })
    spawn(function()
        while wait() do
            spawn(function()
                if _G.AutoFactory then
                    if game:GetService("Workspace").Enemies:FindFirstChild("Core") then
                        for _, v734 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                            if v734.Name == "Core" and v734.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    topos(CFrame.new(448.46756, 199.356781, -441.389252))
                                    game:GetService("VirtualUser"):CaptureController()
                                    game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))
                                until v734.Humanoid.Health <= 0 or _G.AutoFactory == false
                            end
                        end
                    else
                        topos(CFrame.new(448.46756, 199.356781, -441.389252))
                    end
                end
            end)
        end
    end)
 end
v485:AddToggle({
    Name = "Auto Farm Nearest",
    Description = "Auto Farm Nearest Mobs",
    Default = false,
    Callback = function(v520)
        _G.AutoNear = v520
        StopTween(_G.AutoNear)
    end
})
spawn(function()
    while wait() do
        if _G.AutoNear then
            pcall(function()
                for _, v522 in pairs(game.Workspace.Enemies:GetChildren()) do
                    if v522:FindFirstChild("Humanoid") and v522:FindFirstChild("HumanoidRootPart") and v522.Humanoid.Health > 0 and (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v522.HumanoidRootPart.Position).Magnitude <= 5000 then
                        repeat
                            wait(_G.Fast_Delay)
                            StartBring = true
                            AutoHaki()
                            EquipWeapon(_G.SelectWeapon)
                            topos(v522.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                            v522.HumanoidRootPart.Size = Vector3.new(60, 60, 60)
                            v522.HumanoidRootPart.Transparency = 1
                            v522.Humanoid.JumpPower = 0
                            v522.Humanoid.WalkSpeed = 0
                            v522.HumanoidRootPart.CanCollide = false
                            FarmPos = v522.HumanoidRootPart.CFrame
                            MonFarm = v522.Name
                        until not _G.AutoNear or not v522.Parent or v522.Humanoid.Health <= 0 or not game.Workspace.Enemies:FindFirstChild(v522.Name)
                        StartBring = false
                    end
                end
            end)
        end
    end
end)
v485:AddToggle({
    Name = "Auto Safe Mode",
    Description = "",
    Default = false,
    Callback = function(v1130)
        _G.SafeMode = v1130
        StopTween(_G.SafeMode)
    end
})
spawn(function()
    pcall(function()
        while wait() do
            if _G.SafeMode then
                game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 200, 0)
            end
        end
    end)
end)
end

if World3 then
local _ = v485:AddSection({"Tyrant of the Skies"})
local v548 = v485:AddParagraph({Title = "Check Eyes Status", Content = "Loading..."})
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            local v549 = 0
            local v550 = {
                workspace.Map.TikiOutpost.IslandModel:FindFirstChild("Eye1"),
                workspace.Map.TikiOutpost.IslandModel:FindFirstChild("Eye2"),
                workspace.Map.TikiOutpost.IslandModel:FindFirstChild("Eye3"),
                workspace.Map.TikiOutpost.IslandModel:FindFirstChild("Eye4")
            }
            for _, v552 in ipairs(v550) do
                if v552 and v552:IsA("BasePart") and v552.Transparency == 0 then
                    v549 = v549 + 1
                end
            end
            v548:Set("Status: " .. v549 .. " Eye(s)" .. (not (v549 ~= 4) and "       " or ""))
        end)
    end
end)
v485:AddToggle({
    Name = "Auto Farm Tyrant",
    Description = "",
    Default = false,
    Callback = function(v553)
        _G.FarmDaiBan = v553
        StopTween(_G.FarmDaiBan)
    end
})
local v554 = CFrame.new(-16194.0048828125, 155.21844482421875, 1420.719970703125)
local _ = game:GetService("Workspace").Enemies
task.spawn(function()
    while task.wait() do
        if _G.FarmDaiBan then
            pcall(function()
                if not game:GetService("Workspace").Enemies:FindFirstChild("Tyrant of the Skies") then
                    local v556 = false
                    for _, v558 in pairs({"Isle Outlaw", "Island Boy", "Isle Champion", "Serpent Hunter", "Skull Slayer"}) do
                        if game:GetService("Workspace").Enemies:FindFirstChild(v558) then
                            v556 = true
                            break
                        end
                    end
                    if not v556 then
                        local v559 = math.random(1, 3)
                        if v559 == 1 then
                            topos(CFrame.new(-1436.86011, 167.753616, -12296.9512))
                        elseif v559 ~= 2 then
                            if v559 == 3 then
                                topos(CFrame.new(-2231.2793, 168.256653, -12845.7559))
                            end
                        else
                            topos(CFrame.new(-2383.78979, 150.450592, -12126.4961))
                        end
                    else
                        for _, v561 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                            if (v561.Name == "Isle Outlaw" or v561.Name == "Island Boy" or v561.Name == "Isle Champion" or v561.Name == "Serpent Hunter" or v561.Name == "Skull Slayer") and v561:FindFirstChild("Humanoid") and v561:FindFirstChild("HumanoidRootPart") and v561.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v561.HumanoidRootPart.CanCollide = false
                                    v561.Humanoid.WalkSpeed = 0
                                    StartBring = true
                                    v561.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                    PosMon = v561.HumanoidRootPart.CFrame
                                    MonFarm = v561.Name
                                    v561.Head.CanCollide = false
                                    topos(v561.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    NeedAttacking = true
                                    if v561.Name ~= "Isle Outlaw" then
                                        if v561.Name == "Island Boy" then
                                            Bring(v561.Name, CFrame.new(-16901.26171875, 84.06756591796875, -192.88906860351562))
                                        elseif v561.Name ~= "Isle Champion" then
                                            if v561.Name ~= "Serpent Hunter" then
                                                if v561.Name == "Skull Slayer" then
                                                    Bring(v561.Name, CFrame.new(-16855.043, 122.457253, 1478.15308, -0.999392271, 0, -0.0348687991, 0, 1, 0, 0.0348687991, 0, -0.999392271))
                                                end
                                            else
                                                Bring(v561.Name, CFrame.new(-16521.0625, 106.09285, 1488.78467, 0.469467044, 0, 0.882950008, 0, 1, 0, -0.882950008, 0, 0.469467044))
                                            end
                                        else
                                            Bring(v561.Name, CFrame.new(-16641.6796875, 235.7825469970703, 1031.282958984375))
                                        end
                                    else
                                        Bring(v561.Name, CFrame.new(-16442.814453125, 116.13899993896484, -264.4637756347656))
                                    end
                                until not _G.FarmDaiBan or not v561.Parent or v561.Humanoid.Health <= 0 or game:GetService("Workspace").Map.CakeLoaf.BigMirror.Other.Transparency == 0 or game:GetService("ReplicatedStorage"):FindFirstChild("Tyrant of the Skies [Lv. 2600] [Raid Boss]") or game:GetService("Workspace").Enemies:FindFirstChild("Tyrant of the Skies [Lv. 2600] [Raid Boss]")
                                DamageAura = false
                            end
                        end
                    end
                    if not BypassTP then
                        topos(v554)
                    elseif (playerPos - v554.Position).Magnitude > 1500 then
                        BTP(v554)
                    else
                        topos(v554)
                    end
                    UnEquipWeapon(_G.Selectweapon)
                    topos(CFrame.new(-16194.0048828125, 155.21844482421875, 1420.719970703125))
                else
                    for _, v563 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                        if v563.Name == "Tyrant of the Skies" and v563:FindFirstChild("Humanoid") and v563:FindFirstChild("HumanoidRootPart") and v563.Humanoid.Health > 0 then
                            repeat
                                task.wait()
                                AutoHaki()
                                EquipWeapon(_G.SelectWeapon)
                                v563.HumanoidRootPart.CanCollide = false
                                v563.Humanoid.WalkSpeed = 0
                                v563.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                topos(v563.HumanoidRootPart.CFrame * CFrame.new(0, 40, 0))
                                NeedAttacking = true
                            until not _G.FarmDaiBan or not v563.Parent or v563.Humanoid.Health <= 0
                            wait(1)
                        end
                    end
                end
            end)
        end
    end
end)
v485:AddToggle({
    Name = "Summon Tyrant Of The Skies",
    Description = "",
    Default = false,
    Callback = function(v564)
        _G.Farm8Binhs = v564
        StopTween(_G.Farm8Binhs)
    end
})
local v565 = {
    CFrame.new(-16250.2354, 158.167007, 1313.01904, 0.999388874, 0, 0.0349550731, 0, 1, 0, -0.0349550731, 0, 0.999388874),
    CFrame.new(-16250.2354, 158.167007, 1313.01904, 0.999388874, 0, 0.0349550731, 0, 1, 0, -0.0349550731, 0, 0.999388874),
    CFrame.new(-16297.0596, 159.322998, 1317.224, -0.463313937, 0, 0.886194229, 0, 1, 0, -0.886194229, 0, -0.463313937),
    CFrame.new(-16335.0967, 159.334, 1324.88599, 0.999388874, 0, 0.0349550731, 0, 1, 0, -0.0349550731, 0, 0.999388874),
    CFrame.new(-16288.6094, 158.167007, 1470.36804, 0.999388874, 0, 0.0349550731, 0, 1, 0, -0.0349550731, 0, 0.999388874),
    CFrame.new(-16258.001, 156.761002, 1461.40405, 0.999388874, 0, 0.0349550731, 0, 1, 0, -0.0349550731, 0, 0.999388874),
    CFrame.new(-16245.4121, 158.436996, 1463.36597, -0.993159413, 0, 0.116766132, 0, 1, 0, -0.116766132, 0, -0.993159413),
    CFrame.new(-16212.4688, 158.167007, 1466.34399, 0.999388874, 0, 0.0349550731, 0, 1, 0, -0.0349550731, 0, 0.999388874)
}
function TweenToPosition(v566)
    local l_Character_5 = game.Players.LocalPlayer.Character
    local v568 = l_Character_5 and l_Character_5:FindFirstChild("HumanoidRootPart")
    if not v568 then
        return 
    else
        local l_TweenService_0 = game:GetService("TweenService")
        local v570 = (v568.Position - v566.Position).Magnitude / 300
        local v571 = l_TweenService_0:Create(v568, TweenInfo.new(v570, Enum.EasingStyle.Linear), {CFrame = v566})
        v571:Play()
        v571.Completed:Wait()
        return 
    end
end
function Skill(v572)
    local l_VirtualInputManager_0 = game:GetService("VirtualInputManager")
    l_VirtualInputManager_0:SendKeyEvent(true, Enum.KeyCode[v572], false, game)
    task.wait(0.05)
    l_VirtualInputManager_0:SendKeyEvent(false, Enum.KeyCode[v572], false, game)
end
function Click()
    local l_VirtualInputManager_1 = game:GetService("VirtualInputManager")
    l_VirtualInputManager_1:SendMouseButtonEvent(0, 0, 0, true, game, 1)
    task.wait(0.05)
    l_VirtualInputManager_1:SendMouseButtonEvent(0, 0, 0, false, game, 1)
end
function FindWeapon(v575)
    local l_Backpack_0 = game.Players.LocalPlayer.Backpack
    for _, v578 in ipairs(l_Backpack_0:GetChildren()) do
        if v578:IsA("Tool") then
            if v575 ~= "Melee" or v578.ToolTip ~= "Melee" and v578.Name ~= "Combat" then
                if v575 ~= "Sword" or v578.ToolTip ~= "Sword" then
                    if v575 == "Gun" and v578.ToolTip == "Gun" then
                        return v578.Name
                    elseif v575 == "Fruit" and v578.ToolTip == "Blox Fruit" then
                        return v578.Name
                    end
                else
                    return v578.Name
                end
            else
                return v578.Name
            end
        end
    end
    return nil
end
function EquipWeapon(v579)
    if not v579 then
        return 
    else
        local l_LocalPlayer_7 = game.Players.LocalPlayer
        local l_FirstChild_1 = l_LocalPlayer_7:WaitForChild("Backpack"):FindFirstChild(v579)
        if l_FirstChild_1 then
            l_LocalPlayer_7.Character.Humanoid:EquipTool(l_FirstChild_1)
        end
        return 
    end
end
function AttackAllSkills()
    local v582 = FindWeapon("Melee")
    local v583 = FindWeapon("Sword")
    local v584 = FindWeapon("Fruit")
    local v585 = FindWeapon("Gun")
    if v582 then
        EquipWeapon(v582)
        Skill("Z")
        Skill("X")
        Skill("C")
        Skill("V")
        Click()
    end
    if v583 then
        EquipWeapon(v583)
        Skill("Z")
        Skill("X")
        Click()
    end
    if v584 then
        EquipWeapon(v584)
        Skill("Z")
        Skill("X")
        Skill("C")
        Skill("F")
        Click()
    end
    if v585 then
        EquipWeapon(v585)
        Skill("Z")
        Skill("X")
        Click()
    end
end
task.spawn(function()
    while task.wait(1) do
        if _G.Farm8Binhs then
            for _, v587 in ipairs(v565) do
                if _G.Farm8Binhs then
                    TweenToPosition(v587 * CFrame.new(0, 5, 0))
                    task.wait(0.5)
                    AttackAllSkills()
                    task.wait(3)
                else
                    break
                end
            end
        end
    end
end)
end
local _ = v485:AddSection({"Farm Bones"})
local v589 = v485:AddParagraph({Title = "Check Bone", Content = "Loading..."})
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            local v590 = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
            v589:Set("You Have: " .. tostring(v590) .. " Bones")
        end)
    end
end)
v485:AddToggle({
    Name = "Auto Farm Bones",
    Description = "",
    Default = false,
    Callback = function(v591)
        _G.FarmBone = v591
        StopTween(_G.FarmBone)
    end
})
spawn(function()
    while wait() do
        local v592 = CFrame.new(-9508.5673828125, 142.1398468017578, 5737.3603515625)
        do
            local l_v592_0 = v592
            if _G.FarmBone and World3 then
                pcall(function()
                    if not BypassTP then
                        TP1(l_v592_0)
                    elseif (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - l_v592_0.Position).Magnitude > 2000 then
                        TP1(l_v592_0)
                        wait(0.1)
                        for _ = 1, 8 do
                            game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(l_v592_0)
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetSpawnPoint")
                            wait(0.1)
                        end
                    elseif (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - l_v592_0.Position).Magnitude < 2000 then
                        TP1(l_v592_0)
                    end
                    if not game:GetService("Workspace").Enemies:FindFirstChild("Reborn Skeleton") and not game:GetService("Workspace").Enemies:FindFirstChild("Living Zombie") and not game:GetService("Workspace").Enemies:FindFirstChild("Demonic Soul") and not game:GetService("Workspace").Enemies:FindFirstChild("Posessed Mummy") then
                        StartBring = false
                        topos(CFrame.new(-9506.234375, 172.130615234375, 6117.0771484375))
                        for _, v596 in pairs(game:GetService("ReplicatedStorage"):GetChildren()) do
                            if v596.Name == "Reborn Skeleton" then
                                topos(v596.HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                            elseif v596.Name ~= "Living Zombie" then
                                if v596.Name ~= "Demonic Soul" then
                                    if v596.Name == "Posessed Mummy" then
                                        topos(v596.HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                                    end
                                else
                                    topos(v596.HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                                end
                            else
                                topos(v596.HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                            end
                        end
                    else
                        for _, v598 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                            if (v598.Name == "Reborn Skeleton" or v598.Name == "Living Zombie" or v598.Name == "Demonic Soul" or v598.Name == "Posessed Mummy") and v598:FindFirstChild("Humanoid") and v598:FindFirstChild("HumanoidRootPart") and v598.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    NoAttackAnimation = true
                                    NeedAttacking = true
                                    EquipWeapon(_G.SelectWeapon)
                                    v598.HumanoidRootPart.CanCollide = false
                                    v598.Humanoid.WalkSpeed = 0
                                    v598.Head.CanCollide = false
                                    StartBring = true
                                    MonFarm = v598.Name
                                    PosMon = v598.HumanoidRootPart.CFrame
                                    topos(v598.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    safeSetHidden(game.Players.LocalPlayer, "SimulationRadius", math.huge)
                                until not _G.FarmBone or not v598.Parent or v598.Humanoid.Health <= 0
                            end
                        end
                    end
                end)
            end
        end
    end
end)
v485:AddToggle({
    Name = "Auto Kill Soul Reaper",
    Description = "",
    Default = false,
    Callback = function(v599)
        _G.Hallow = v599
        StopTween(_G.Hallow)
    end
})
spawn(function()
    while wait() do
        if _G.Hallow then
            pcall(function()
                if not game:GetService("Workspace").Enemies:FindFirstChild("Soul Reaper") then
                    if game:GetService("Players").LocalPlayer.Backpack:FindFirstChild("Hallow Essence") or game:GetService("Players").LocalPlayer.Character:FindFirstChild("Hallow Essence") then
                        repeat
                            TP1(CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125))
                            wait()
                        until (CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125).Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 8
                        EquipWeapon("Hallow Essence")
                    elseif game:GetService("ReplicatedStorage"):FindFirstChild("Soul Reaper") then
                        TP1(game:GetService("ReplicatedStorage"):FindFirstChild("Soul Reaper").HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                    end
                else
                    for _, v601 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                        if string.find(v601.Name, "Soul Reaper") then
                            repeat
                                task.wait()
                                EquipWeapon(_G.SelectWeapon)
                                AutoHaki()
                                v601.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                topos(v601.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                game:GetService("VirtualUser"):CaptureController()
                                game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 670))
                                v601.HumanoidRootPart.Transparency = 1
                            until v601.Humanoid.Health <= 0 or _G.Hallow == false
                        end
                    end
                end
            end)
        end
    end
end)
v485:AddToggle({
    Name = "Auto Trade Bones",
    Description = "",
    Default = false,
    Callback = function(v602)
        _G.Rdbone = v602
        StopTween(_G.Rdbone)
    end
})
spawn(function()
    while wait(0.1) do
        if _G.Rdbone then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
        end
    end
end)
v485:AddToggle({
    Name = "Auto Pray",
    Description = "",
    Default = false,
    Callback = function(v603)
        _G.Pray = v603
        StopTween(_G.Pray)
    end
})
spawn(function()
    pcall(function()
        while wait(0.1) do
            if _G.Pray then
                TP1(CFrame.new(-8652.99707, 143.450119, 6170.50879, -0.983064115, -2.48005533E-10, 0.18326205, -1.78910387E-9, 1, -8.24392288E-9, -0.18326205, -8.43218029E-9, -0.983064115))
                wait()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("gravestoneEvent", 1)
            end
        end
    end)
end)
v485:AddToggle({
    Name = "Auto Try Luck",
    Description = "",
    Default = false,
    Callback = function(v604)
        _G.Trylux = v604
        StopTween(_G.Trylux)
    end
})
spawn(function()
    pcall(function()
        while wait(0.1) do
            if _G.Trylux then
                TP1(CFrame.new(-8652.99707, 143.450119, 6170.50879, -0.983064115, -2.48005533E-10, 0.18326205, -1.78910387E-9, 1, -8.24392288E-9, -0.18326205, -8.43218029E-9, -0.983064115))
                wait()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
            end
        end
    end)
end)
local _ = v485:AddSection({"Katakuri"})
local v606 = v485:AddParagraph({Title = "Check Cake Prince", Content = "Loading..."})
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            local v607 = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner")
            if string.len(v607) == 88 then
                v606:Set("Killed : " .. string.sub(v607, 39, 41) .. " / 500")
            elseif string.len(v607) ~= 87 then
                if string.len(v607) == 86 then
                    v606:Set("Killed : " .. string.sub(v607, 39, 39) .. " / 500")
                else
                    v606:Set("Prince King Spawned    ")
                end
            else
                v606:Set("Killed : " .. string.sub(v607, 39, 40) .. " / 500")
            end
        end)
    end
end)
v485:AddToggle({
    Name = "Farm Katakuri",
    Description = "",
    Default = false,
    Callback = function(v608)
        _G.FarmCake = v608
        StopTween(_G.FarmCake)
    end
})
local v609 = CFrame.new(-2130.80712890625, 69.95634460449219, -12327.83984375)
local _ = game:GetService("Workspace").Enemies
task.spawn(function()
    while task.wait() do
        if _G.FarmCake then
            pcall(function()
                if not game:GetService("Workspace").Enemies:FindFirstChild("Cake Prince") then
                    local v611 = false
                    for _, v613 in pairs({"Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker"}) do
                        if game:GetService("Workspace").Enemies:FindFirstChild(v613) then
                            v611 = true
                            break
                        end
                    end
                    if v611 then
                        for _, v615 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                            if (v615.Name == "Cookie Crafter" or v615.Name == "Cake Guard" or v615.Name == "Baking Staff" or v615.Name == "Head Baker") and v615:FindFirstChild("Humanoid") and v615:FindFirstChild("HumanoidRootPart") and v615.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v615.HumanoidRootPart.CanCollide = false
                                    v615.Humanoid.WalkSpeed = 0
                                    StartBring = true
                                    v615.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                    PosMon = v615.HumanoidRootPart.CFrame
                                    MonFarm = v615.Name
                                    v615.Head.CanCollide = false
                                    topos(v615.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    NeedAttacking = true
                                    if v615.Name ~= "Cookie Crafter" then
                                        if v615.Name == "Cake Guard" then
                                            Bring(v615.Name, CFrame.new(-1693.98047, 35.2188225, -12436.8438, -0.716115236, 0, -0.697982132, 0, 1, 0, 0.697982132, 0, -0.716115236))
                                        elseif v615.Name == "Baking Staff" then
                                            Bring(v615.Name, CFrame.new(-1980.4375, 34.6653099, -12983.8408, -0.254338264, 0, -0.967115223, 0, 1, 0, 0.967115223, 0, -0.254338264))
                                        elseif v615.Name == "Head Baker" then
                                            Bring(v615.Name, CFrame.new(-2151.37793, 51.0095749, -13033.3975, -0.996587753, 0, 0.0825396702, 0, 1, 0, -0.0825396702, 0, -0.996587753))
                                        end
                                    else
                                        Bring(v615.Name, CFrame.new(-2212.88965, 37.0051041, -11969.2568, 0.458114207, 0, -0.888893366, 0, 1, 0, 0.888893366, 0, 0.458114207))
                                    end
                                until not _G.FarmCake or not v615.Parent or v615.Humanoid.Health <= 0 or game:GetService("Workspace").Map.CakeLoaf.BigMirror.Other.Transparency == 0 or game:GetService("ReplicatedStorage"):FindFirstChild("Cake Prince [Lv. 2300] [Raid Boss]") or game:GetService("Workspace").Enemies:FindFirstChild("Cake Prince [Lv. 2300] [Raid Boss]")
                                DamageAura = false
                            end
                        end
                    else
                        local v616 = math.random(1, 3)
                        if v616 ~= 1 then
                            if v616 ~= 2 then
                                if v616 == 3 then
                                    topos(CFrame.new(-2231.2793, 168.256653, -12845.7559))
                                end
                            else
                                topos(CFrame.new(-2383.78979, 150.450592, -12126.4961))
                            end
                        else
                            topos(CFrame.new(-1436.86011, 167.753616, -12296.9512))
                        end
                    end
                    if BypassTP then
                        if (playerPos - v609.Position).Magnitude <= 1500 then
                            topos(v609)
                        else
                            BTP(v609)
                        end
                    else
                        topos(v609)
                    end
                    UnEquipWeapon(_G.Selectweapon)
                    topos(CFrame.new(-2130.80712890625, 69.95634460449219, -12327.83984375))
                else
                    for _, v618 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                        if v618.Name == "Cake Prince" and v618:FindFirstChild("Humanoid") and v618:FindFirstChild("HumanoidRootPart") and v618.Humanoid.Health > 0 then
                            repeat
                                task.wait()
                                AutoHaki()
                                EquipWeapon(_G.SelectWeapon)
                                v618.HumanoidRootPart.CanCollide = false
                                v618.Humanoid.WalkSpeed = 0
                                v618.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                if game:GetService("Workspace")._WorldOrigin:FindFirstChild("Ring") or game:GetService("Workspace")._WorldOrigin:FindFirstChild("Fist") or game:GetService("Workspace")._WorldOrigin:FindFirstChild("MochiSwirl") then
                                    topos(v618.HumanoidRootPart.CFrame * CFrame.new(0, -40, 0))
                                else
                                    topos(v618.HumanoidRootPart.CFrame * CFrame.new(4, 10, 10))
                                end
                                NeedAttacking = true
                            until not _G.FarmCake or not v618.Parent or v618.Humanoid.Health <= 0
                            wait(1)
                        end
                    end
                end
            end)
        end
    end
end)
v485:AddToggle({
    Name = "Farm Katakuri V2",
    Description = "",
    Default = false,
    Callback = function(v619)
        _G.Fullykatakuri = v619
        StopTween(_G.Fullykatakuri)
    end
})
spawn(function()
    while wait() do
        if _G.Fullykatakuri then
            pcall(function()
                if not game.Players.LocalPlayer.Backpack:FindFirstChild("God's Chalice") and not game.Players.LocalPlayer.Character:FindFirstChild("God's Chalice") then
                    if game.Players.LocalPlayer.Backpack:FindFirstChild("Sweet Chalice") or game.Players.LocalPlayer.Character:FindFirstChild("Sweet Chalice") then
                        if string.find(game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner"), "Do you want to open the portal now?") then
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner")
                        elseif game.Workspace.Enemies:FindFirstChild("Baking Staff") or game.Workspace.Enemies:FindFirstChild("Head Baker") or game.Workspace.Enemies:FindFirstChild("Cake Guard") or game.Workspace.Enemies:FindFirstChild("Cookie Crafter") then
                            for _, v621 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                                if (v621.Name == "Baking Staff" or v621.Name == "Head Baker" or v621.Name == "Cake Guard" or v621.Name == "Cookie Crafter") and v621.Humanoid.Health > 0 then
                                    repeat
                                        wait()
                                        AutoHaki()
                                        EquipWeapon(_G.SelectWeapon)
                                        AutoHaki()
                                        PosMon = v621.HumanoidRootPart.CFrame
                                        topos(v621.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                        v621.HumanoidRootPart.CanCollide = false
                                        v621.Humanoid.WalkSpeed = 0
                                        v621.Head.CanCollide = false
                                        attackGunEnemies(v621.Name, 5)
                                        v621.HumanoidRootPart.Size = Vector3.new(70, 70, 70)
                                        StartBring = false
                                        MonFarm = v621.Name
                                        game:GetService("VirtualUser"):CaptureController()
                                        game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))
                                    until _G.Fullykatakuri == false or game:GetService("ReplicatedStorage"):FindFirstChild("Cake Prince") or not v621.Parent or v621.Humanoid.Health <= 0
                                end
                            end
                        else
                            CakeBring = false
                            StartBring = false
                            topos(CFrame.new(-1820.0634765625, 210.74781799316406, -12297.49609375))
                        end
                    elseif game.ReplicatedStorage:FindFirstChild("Dough King") or game:GetService("Workspace").Enemies:FindFirstChild("Dough King") then
                        if not game:GetService("Workspace").Enemies:FindFirstChild("Dough King") then
                            topos(CFrame.new(-2009.2802734375, 4532.97216796875, -14937.3076171875))
                        else
                            for _, v623 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                                if v623.Name == "Dough King" then
                                    repeat
                                        wait()
                                        AutoHaki()
                                        EquipWeapon(_G.SelectWeapon)
                                        v623.HumanoidRootPart.Size = Vector3.new(70, 70, 70)
                                        v623.HumanoidRootPart.CanCollide = false
                                        StartBring = false
                                        topos(v623.HumanoidRootPart.CFrame * CFrame.new(0, -40, 0))
                                        game:GetService("VirtualUser"):CaptureController()
                                        game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))
                                    until _G.Fullykatakuri == false or not v623.Parent or v623.Humanoid.Health <= 0
                                end
                            end
                        end
                    elseif game.Players.LocalPlayer.Backpack:FindFirstChild("Red Key") or game.Players.LocalPlayer.Character:FindFirstChild("Red Key") then
                        local v624 = {[1] = "CakeScientist", [2] = "Check"}
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(v624))
                    elseif game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Visible ~= true then
                        wait(0.5)
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
                    elseif string.find(game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Diablo") or string.find(game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Deandre") or string.find(game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Urban") then
                        if not game:GetService("Workspace").Enemies:FindFirstChild("Diablo") and not game:GetService("Workspace").Enemies:FindFirstChild("Deandre") and not game:GetService("Workspace").Enemies:FindFirstChild("Urban") then
                            if game:GetService("ReplicatedStorage"):FindFirstChild("Diablo") then
                                topos(game:GetService("ReplicatedStorage"):FindFirstChild("Diablo").HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                            elseif not game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") then
                                if game:GetService("ReplicatedStorage"):FindFirstChild("Urban") then
                                    topos(game:GetService("ReplicatedStorage"):FindFirstChild("Urban").HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                                end
                            else
                                topos(game:GetService("ReplicatedStorage"):FindFirstChild("Deandre").HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                            end
                        else
                            for _, v626 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                                if (v626.Name == "Diablo" or v626.Name == "Deandre" or v626.Name == "Urban") and v626:FindFirstChild("Humanoid") and v626:FindFirstChild("HumanoidRootPart") and v626.Humanoid.Health > 0 then
                                    repeat
                                        wait()
                                        AutoHaki()
                                        EquipWeapon(_G.SelectWeapon)
                                        PosMon = v626.HumanoidRootPart.CFrame
                                        topos(v626.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                        v626.HumanoidRootPart.CanCollide = false
                                        v626.Humanoid.WalkSpeed = 0
                                        v626.Head.CanCollide = false
                                        attackGunEnemies(v626.Name, 5)
                                        v626.HumanoidRootPart.Size = Vector3.new(70, 70, 70)
                                        StartBring = false
                                        MonFarm = v626.Name
                                        game:GetService("VirtualUser"):CaptureController()
                                        game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))
                                        safeSetHidden(game:GetService("Players").LocalPlayer, "SimulationRadius", math.huge)
                                    until _G.Fullykatakuri == false or v626.Humanoid.Health <= 0 or not v626.Parent or game.Players.LocalPlayer.Backpack:FindFirstChild("God's Chalice") or game.Players.LocalPlayer.Character:FindFirstChild("God's Chalice")
                                end
                            end
                        end
                    end
                elseif string.find(game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SweetChaliceNpc"), "Where") then
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SweetChaliceNpc")
                end
            end)
        end
    end
end)
local _ = v485:AddSection({"Auto Farm Chest And Berry"})

v485:AddToggle({
    Name = "Auto Collect Berry",
    Description = "",
    Default = false,
    Callback = function(v628)
        _G.CollectBerry = v628
        StopTween(_G.CollectBerry)
    end
})
spawn(function()
    while wait() do
        if _G.CollectBerry then
            local l_LocalPlayer_8 = game:GetService("Players").LocalPlayer
            local l_Position_2 = (l_LocalPlayer_8.Character or l_LocalPlayer_8.CharacterAdded:Wait()):GetPivot().Position
            local l_Tagged_1 = game:GetService("CollectionService"):GetTagged("BerryBush")
            local l_huge_1 = math.huge
            local v633 = nil
            local v634 = nil
            for _, v636 in ipairs(l_Tagged_1) do
                for v637, _ in pairs(v636:GetAttributes()) do
                    local l_Magnitude_4 = (v636.Parent:GetPivot().Position - l_Position_2).Magnitude
                    if l_Magnitude_4 < l_huge_1 then
                        l_huge_1 = l_Magnitude_4
                        v633 = v636
                        v634 = v637
                    end
                end
            end
            if v633 and v634 then
                local l_Parent_0 = v633.Parent
                local l_Position_3 = l_Parent_0:GetPivot().Position
                TP1(CFrame.new(l_Position_3 + Vector3.new(0, 2, 0)))
                task.wait(0.5)
                local l_l_Parent_0_FirstChild_0 = l_Parent_0:FindFirstChild(v634)
                if l_l_Parent_0_FirstChild_0 and l_l_Parent_0_FirstChild_0:IsA("BasePart") then
                    TP1(l_l_Parent_0_FirstChild_0.CFrame + Vector3.new(0, 1, 0))
                    task.wait(0.3)
                    local l_VirtualInputManager_2 = game:GetService("VirtualInputManager")
                    l_VirtualInputManager_2:SendKeyEvent(true, Enum.KeyCode.E, false, game)
                    task.wait(0.1)
                    l_VirtualInputManager_2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                end
            elseif _G.CollectBerryHop then
                Hop()
            end
        end
    end
end)
v485:AddToggle({
    Name = "Auto Farm Chest [ Tween ]",
    Description = "",
    Default = false,
    Callback = function(v644)
        _G.FarmChest = v644
        StopTween(_G.FarmChest)
    end
})
spawn(function()
    while wait() do
        if _G.FarmChest then
            local l_LocalPlayer_9 = game:GetService("Players").LocalPlayer
            local l_Position_4 = (l_LocalPlayer_9.Character or l_LocalPlayer_9.CharacterAdded:Wait()):GetPivot().Position
            local l_Tagged_2 = game:GetService("CollectionService"):GetTagged("_ChestTagged")
            local l_huge_2 = math.huge
            local v649 = nil
            for v650 = 1, #l_Tagged_2 do
                local v651 = l_Tagged_2[v650]
                local l_Magnitude_5 = (v651:GetPivot().Position - l_Position_4).Magnitude
                if not v651:GetAttribute("IsDisabled") and l_Magnitude_5 < l_huge_2 then
                    local l_l_Magnitude_5_0 = l_Magnitude_5
                    v649 = v651
                    l_huge_2 = l_l_Magnitude_5_0
                end
            end
            if v649 then
                local l_Position_5 = v649.GetPivot(v649).Position
                local v655 = CFrame.new(l_Position_5)
                topos(v655)
            end
        end
    end
end)
local ChestBypass = false

v485:AddToggle({
    Title = "Auto Farm Chest [ Bypass ]",
    Value = false,
    Callback = function(v)
        ChestBypass = v
    end
})

task.spawn(function()
    while task.wait() do
        if ChestBypass then
            local Players = game:GetService("Players")
            local LocalPlayer = Players.LocalPlayer
            local CollectionService = game:GetService("CollectionService")

            local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
            local startTick = tick()

            while ChestBypass and (tick() - startTick) < 4 do
                character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                local charPos = character:GetPivot().Position
                local chests = CollectionService:GetTagged("_ChestTagged")

                local closest, dist = nil, math.huge
                for i = 1, #chests do
                    local chest = chests[i]
                    if not chest:GetAttribute("IsDisabled") then
                        local d = (chest:GetPivot().Position - charPos).Magnitude
                        if d < dist then
                            dist = d
                            closest = chest
                        end
                    end
                end

                if closest then
                    character:PivotTo(CFrame.new(closest:GetPivot().Position))
                    task.wait(0.2)
                else
                    break
                end
            end

            if ChestBypass and LocalPlayer.Character then
                LocalPlayer.Character:BreakJoints()
                LocalPlayer.CharacterAdded:Wait()
            end
        end
    end
end)

local _ = v485:AddSection({"Boss Farm"})
local v657 = v485:AddParagraph({Title = "Boss Spawn Status", Content = "Initializing..."})
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            if _G.SelectBoss and (game:GetService("ReplicatedStorage"):FindFirstChild(_G.SelectBoss) or game:GetService("Workspace").Enemies:FindFirstChild(_G.SelectBoss)) then
                v657:Set("Status: Boss Spawn    ")
            else
                v657:Set("Status: Boss Not Spawn    ")
            end
        end)
    end
end)
local v658 = {}
if World1 then
    v658 = {
        "The Gorilla King",
        "Bobby",
        "Yeti",
        "Mob Leader",
        "Vice Admiral",
        "Warden",
        "Chief Warden",
        "Swan",
        "Magma Admiral",
        "Fishman Lord",
        "Wysper",
        "Thunder God",
        "Cyborg",
        "Saber Expert"
    }
elseif not World2 then
    if World3 then
        v658 = {
            "",
            "Tyrant of the Skies",
            "Stone",
            "Island Empress",
            "Kilo Admiral",
            "Captain Elephant",
            "Beautiful Pirate",
            "rip_indra True Form",
            "Longma",
            "Soul Reaper",
            "Cake Queen"
        }
    end
else
    v658 = {
        "Diamond",
        "Jeremy",
        "Fajita",
        "Don Swan",
        "Smoke Admiral",
        "Cursed Captain",
        "Darkbeard",
        "Order",
        "Awakened Ice Admiral",
        "Tide Keeper"
    }
end
v485:AddDropdown({
    Name = "Boss List",
    Description = "",
    Options = v658,
    Default = v658[1],
    Callback = function(v659)
        _G.SelectBoss = v659
    end
})
v485:AddToggle({
    Name = "Auto Kill Boss Selected",
    Description = "",
    Default = false,
    Callback = function(v660)
        _G.AutoBoss = v660
        StopTween(_G.AutoBoss)
    end
})
task.spawn(function()
    while task.wait() do
        if _G.AutoBoss and _G.SelectBoss then
            pcall(function()
                if not game:GetService("Workspace").Enemies:FindFirstChild(_G.SelectBoss) then
                    if game:GetService("ReplicatedStorage"):FindFirstChild(_G.SelectBoss) then
                        topos(game:GetService("ReplicatedStorage"):FindFirstChild(_G.SelectBoss).HumanoidRootPart.CFrame * CFrame.new(5, 10, 2))
                    end
                else
                    for _, v662 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                        if v662.Name == _G.SelectBoss and v662:FindFirstChild("Humanoid") and v662:FindFirstChild("HumanoidRootPart") and v662.Humanoid.Health > 0 then
                            repeat
                                task.wait()
                                AutoHaki()
                                EquipWeapon(_G.SelectWeapon)
                                v662.HumanoidRootPart.CanCollide = false
                                v662.Humanoid.WalkSpeed = 0
                                v662.HumanoidRootPart.Size = Vector3.new(80, 80, 80)
                                topos(v662.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                safeSetHidden(game:GetService("Players").LocalPlayer, "SimulationRadius", math.huge)
                            until not _G.AutoBoss or not v662.Parent or v662.Humanoid.Health <= 0
                        end
                    end
                end
            end)
        end
    end
end)
local _ = v485:AddSection({"Material"})
local v664 = {}
if not World1 then
    if World2 then
        v664 = {"Radioactive", "Mystic Droplet", "Magma Ore", "Leather", "Ectoplasm", "Scrap Metal"}
    elseif World3 then
        v664 = {"Leather", "Scrap Metal", "Conjured Cocoa", "Dragon Scale", "Gunpowder", "Fish Tail", "Mini Tusk"}
    end
else
    v664 = {"Magma Ore", "Angel Wings", "Leather", "Scrap Metal"}
end
function getConfigMaterial(v665)
    if v665 ~= "Radioactive" or not World2 then
        if v665 ~= "Mystic Droplet" or not World2 then
            if v665 == "Magma Ore" and World1 then
                MaterialMon = {"Military Spy"}
                MaterialPos = CFrame.new(-5850.28, 77.28, 8848.67)
            elseif v665 ~= "Magma Ore" or not World2 then
                if v665 ~= "Angel Wings" or not World1 then
                    if v665 ~= "Leather" or not World1 then
                        if v665 ~= "Leather" or not World2 then
                            if v665 ~= "Leather" or not World3 then
                                if v665 ~= "Ectoplasm" or not World2 then
                                    if v665 ~= "Scrap Metal" or not World1 then
                                        if v665 == "Scrap Metal" and World2 then
                                            MaterialMon = {"Mercenary"}
                                            MaterialPos = CFrame.new(-972.3, 73.04, 1419.29)
                                        elseif v665 == "Scrap Metal" and World3 then
                                            MaterialMon = {"Pirate Millionaire"}
                                            MaterialPos = CFrame.new(-289.63, 43.82, 5583.66)
                                        elseif v665 ~= "Conjured Cocoa" or not World3 then
                                            if v665 == "Dragon Scale" and World3 then
                                                MaterialMon = {"Dragon Crew Warrior"}
                                                MaterialPos = CFrame.new(5824.06, 51.38, -1106.69)
                                            elseif v665 == "Gunpowder" and World3 then
                                                MaterialMon = {"Pistol Billionaire"}
                                                MaterialPos = CFrame.new(-379.61, 73.84, 5928.52)
                                            elseif v665 ~= "Fish Tail" or not World3 then
                                                if v665 == "Mini Tusk" and World3 then
                                                    MaterialMon = {"Mithological Pirate"}
                                                    MaterialPos = CFrame.new(-13516.04, 469.81, -6899.16)
                                                end
                                            else
                                                MaterialMon = {"Fishman Captain"}
                                                MaterialPos = CFrame.new(-10961.01, 331.79, -8914.29)
                                            end
                                        else
                                            MaterialMon = {"Chocolate Bar Battler"}
                                            MaterialPos = CFrame.new(744.79, 24.76, -12637.72)
                                        end
                                    else
                                        MaterialMon = {"Brute"}
                                        MaterialPos = CFrame.new(-1132.42, 14.84, 4293.3)
                                    end
                                else
                                    MaterialMon = {"Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer"}
                                    MaterialPos = CFrame.new(911.35, 125.95, 33159.53)
                                end
                            else
                                MaterialMon = {"Jungle Pirate"}
                                MaterialPos = CFrame.new(-11975.78, 331.77, -10620.03)
                            end
                        else
                            MaterialMon = {"Marine Captain"}
                            MaterialPos = CFrame.new(-2010.5, 73, -3326.62)
                        end
                    else
                        MaterialMon = {"Pirate"}
                        MaterialPos = CFrame.new(-1211.87, 4.78, 3916.83)
                    end
                else
                    MaterialMon = {"Royal Soldier"}
                    MaterialPos = CFrame.new(-7827.15, 5606.91, -1705.58)
                end
            else
                MaterialMon = {"Lava Pirate"}
                MaterialPos = CFrame.new(-5234.6, 51.95, -4732.27)
            end
        else
            MaterialMon = {"Water Fighter"}
            MaterialPos = CFrame.new(-3352.9, 285.01, -10534.84)
        end
    else
        MaterialMon = {"Factory Staff"}
        MaterialPos = CFrame.new(-507.78, 73, -126.45)
    end
end
v485:AddDropdown({
    Name = "Material List",
    Description = "",
    Options = v664,
    Default = v664[1],
    Callback = function(v666)
        _G.SelectMaterial = v666
    end
})
v485:AddToggle({
    Name = "Auto Farm Material",
    Description = "",
    Default = false,
    Callback = function(v667)
        _G.AutoFarmMaterial = v667
        StopTween(_G.AutoFarmMaterial)
    end
})
task.spawn(function()
    while task.wait(0.2) do
        if _G.AutoFarmMaterial and _G.SelectMaterial then
            pcall(function()
                getConfigMaterial(_G.SelectMaterial)
                for _, v669 in pairs(MaterialMon) do
                    if workspace.Enemies:FindFirstChild(v669) then
                        for _, v671 in pairs(workspace.Enemies:GetChildren()) do
                            if v671.Name == v669 and v671:FindFirstChild("Humanoid") and v671:FindFirstChild("HumanoidRootPart") and v671.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    PosMon = v671.HumanoidRootPart.CFrame
                                    MonFarm = v671.Name
                                    topos(v671.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                until not _G.AutoFarmMaterial or not v671.Parent or v671.Humanoid.Health <= 0
                            end
                        end
                    else
                        UnEquipWeapon(_G.SelectWeapon)
                        if _G.SelectMaterial == "Ectoplasm" and (MaterialPos.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 18000 then
                            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21, 126.97, 32852.83))
                        end
                        topos(MaterialPos)
                    end
                end
            end)
        end
    end
end)

    local _ = v485:AddSection({"Boss Greybeard"})
    v485:AddToggle({
        Name = "Kill Greybeard",
        Description = "",
        Default = false,
        Callback = function(v698)
            _G.Greybeard = v698
            StopTween(_G.Greybeard)
        end
    })
    spawn(function()
        while wait() do
            if _G.Greybeard then
                pcall(function()
                    if game:GetService("Workspace").Enemies:FindFirstChild("Greybeard") then
                        for _, v700 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                            if v700.Name == "Greybeard" and v700:FindFirstChild("Humanoid") and v700:FindFirstChild("HumanoidRootPart") and v700.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v700.HumanoidRootPart.CanCollide = false
                                    v700.Humanoid.WalkSpeed = 0
                                    v700.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                    topos(v700.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    game:GetService("VirtualUser"):CaptureController()
                                    game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))
                                    safeSetHidden(game.Players.LocalPlayer, "SimulationRadius", math.huge)
                                until not _G.Greybeard or not v700.Parent or v700.Humanoid.Health <= 0
                            end
                        end
                    else
                        topos(CFrame.new(-5023.38330078125, 28.65203285217285, 4332.3818359375))
                        if not game:GetService("ReplicatedStorage"):FindFirstChild("Greybeard") then
                            if _G.Greybeardhop then
                                Hop()
                            end
                        else
                            topos(game:GetService("ReplicatedStorage"):FindFirstChild("Greybeard").HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                        end
                    end
                end)
            end
        end
    end)

    v485:AddToggle({
        Name = "Auto Get Sword Pole",
        Description = "",
        Default = false,
        Callback = function(v707)
            _G.Autopole = v707
            StopTween(_G.Autopole)
        end
    })
    spawn(function()
        while wait() do
            if _G.Autopole then
                pcall(function()
                    if game:GetService("Workspace").Enemies:FindFirstChild("Thunder God") then
                        for _, v709 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                            if v709.Name == "Thunder God" and v709:FindFirstChild("Humanoid") and v709:FindFirstChild("HumanoidRootPart") and v709.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v709.HumanoidRootPart.CanCollide = false
                                    StartBring = true
                                    v709.Humanoid.WalkSpeed = 0
                                    v709.HumanoidRootPart.Size = Vector3.new(80, 80, 80)
                                    topos(v709.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    safeSetHidden(game:GetService("Players").LocalPlayer, "SimulationRadius", math.huge)
                                until not _G.Autopole or not v709.Parent or v709.Humanoid.Health <= 0
                            end
                        end
                    elseif game:GetService("ReplicatedStorage"):FindFirstChild("Thunder God") then
                        TP1(game:GetService("ReplicatedStorage"):FindFirstChild("Thunder God").HumanoidRootPart.CFrame * CFrame.new(5, 10, 2))
                    end
                end)
            end
        end
    end)

if World2 then
    local _ = v485:AddSection({"Quest Sea 2"})
    v485:AddToggle({
        Name = "Auto Quest Sea Bartilo",
        Description = "",
        Default = false,
        Callback = function(v722)
            _G.AutoBartilo = v722
            StopTween(_G.AutoBartilo)
        end
    })
    spawn(function()
        pcall(function()
            while wait(0.1) do
                if _G.AutoBartilo then
                    if game:GetService("Players").LocalPlayer.Data.Level.Value >= 800 and game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 0 then
                        if not string.find(game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Swan Pirates") or not string.find(game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "50") or game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Visible ~= true then
                            repeat
                                topos(CFrame.new(-456.28952, 73.0200958, 299.895966))
                                wait()
                            until not _G.AutoBartilo or (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-456.28952, 73.0200958, 299.895966)).Magnitude <= 10
                            wait(1.1)
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("StartQuest", "BartiloQuest", 1)
                        elseif game:GetService("Workspace").Enemies:FindFirstChild("Swan Pirate") then
                            Ms = "Swan Pirate"
                            for _, v724 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                                do
                                    local l_v724_0 = v724
                                    if l_v724_0.Name == Ms then
                                        pcall(function()
                                            repeat
                                                task.wait()
                                                safeSetHidden(game:GetService("Players").LocalPlayer, "SimulationRadius", math.huge)
                                                EquipWeapon(_G.SelectWeapon)
                                                AutoHaki()
                                                l_v724_0.HumanoidRootPart.Transparency = 1
                                                l_v724_0.HumanoidRootPart.CanCollide = false
                                                l_v724_0.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                                topos(l_v724_0.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                                PosMonBarto = l_v724_0.HumanoidRootPart.CFrame
                                                game:GetService("VirtualUser"):CaptureController()
                                                game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))
                                                StartBring = true
                                            until not l_v724_0.Parent or l_v724_0.Humanoid.Health <= 0 or _G.AutoBartilo == false or game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Visible == false
                                            StartBring = false
                                        end)
                                    end
                                end
                            end
                        else
                            repeat
                                topos(CFrame.new(932.624451, 156.106079, 1180.27466, -0.973085582, 4.55137119E-8, -0.230443969, 2.67024713E-8, 1, 8.47491108E-8, 0.230443969, 7.63147128E-8, -0.973085582))
                                wait()
                            until not _G.AutoBartilo or (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(932.624451, 156.106079, 1180.27466, -0.973085582, 4.55137119E-8, -0.230443969, 2.67024713E-8, 1, 8.47491108E-8, 0.230443969, 7.63147128E-8, -0.973085582)).Magnitude <= 10
                        end
                    elseif game:GetService("Players").LocalPlayer.Data.Level.Value < 800 or game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") ~= 1 then
                        if game:GetService("Players").LocalPlayer.Data.Level.Value >= 800 and game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 2 then
                            repeat
                                topos(CFrame.new(-1850.49329, 13.1789551, 1750.89685))
                                wait()
                            until not _G.AutoBartilo or (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1850.49329, 13.1789551, 1750.89685)).Magnitude <= 10
                            wait(1)
                            repeat
                                topos(CFrame.new(-1858.87305, 19.3777466, 1712.01807))
                                wait()
                            until not _G.AutoBartilo or (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1858.87305, 19.3777466, 1712.01807)).Magnitude <= 10
                            wait(1)
                            repeat
                                topos(CFrame.new(-1803.94324, 16.5789185, 1750.89685))
                                wait()
                            until not _G.AutoBartilo or (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1803.94324, 16.5789185, 1750.89685)).Magnitude <= 10
                            wait(1)
                            repeat
                                topos(CFrame.new(-1858.55835, 16.8604317, 1724.79541))
                                wait()
                            until not _G.AutoBartilo or (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1858.55835, 16.8604317, 1724.79541)).Magnitude <= 10
                            wait(1)
                            repeat
                                topos(CFrame.new(-1869.54224, 15.987854, 1681.00659))
                                wait()
                            until not _G.AutoBartilo or (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1869.54224, 15.987854, 1681.00659)).Magnitude <= 10
                            wait(1)
                            repeat
                                topos(CFrame.new(-1800.0979, 16.4978027, 1684.52368))
                                wait()
                            until not _G.AutoBartilo or (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1800.0979, 16.4978027, 1684.52368)).Magnitude <= 10
                            wait(1)
                            repeat
                                topos(CFrame.new(-1819.26343, 14.795166, 1717.90625))
                                wait()
                            until not _G.AutoBartilo or (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1819.26343, 14.795166, 1717.90625)).Magnitude <= 10
                            wait(1)
                            repeat
                                topos(CFrame.new(-1813.51843, 14.8604736, 1724.79541))
                                wait()
                            until not _G.AutoBartilo or (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1813.51843, 14.8604736, 1724.79541)).Magnitude <= 10
                        end
                    elseif not game:GetService("Workspace").Enemies:FindFirstChild("Jeremy") then
                        if not game:GetService("ReplicatedStorage"):FindFirstChild("Jeremy") then
                            repeat
                                topos(CFrame.new(2099.88159, 448.931, 648.997375))
                                wait()
                            until not _G.AutoBartilo or (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(2099.88159, 448.931, 648.997375)).Magnitude <= 10
                        else
                            repeat
                                topos(CFrame.new(-456.28952, 73.0200958, 299.895966))
                                wait()
                            until not _G.AutoBartilo or (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-456.28952, 73.0200958, 299.895966)).Magnitude <= 10
                            wait(1.1)
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
                            wait(1)
                            repeat
                                topos(CFrame.new(2099.88159, 448.931, 648.997375))
                                wait()
                            until not _G.AutoBartilo or (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(2099.88159, 448.931, 648.997375)).Magnitude <= 10
                            wait(2)
                        end
                    else
                        Ms = "Jeremy"
                        for _, v727 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                            if v727.Name == Ms then
                                OldCFrameBartlio = v727.HumanoidRootPart.CFrame
                                repeat
                                    task.wait()
                                    safeSetHidden(game:GetService("Players").LocalPlayer, "SimulationRadius", math.huge)
                                    EquipWeapon(_G.SelectWeapon)
                                    AutoHaki()
                                    v727.HumanoidRootPart.Transparency = 1
                                    v727.HumanoidRootPart.CanCollide = false
                                    v727.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                    v727.HumanoidRootPart.CFrame = OldCFrameBartlio
                                    topos(v727.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    game:GetService("VirtualUser"):CaptureController()
                                    game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))
                                    safeSetHidden(game:GetService("Players").LocalPlayer, "SimulationRadius", math.huge)
                                until not v727.Parent or v727.Humanoid.Health <= 0 or _G.AutoBartilo == false
                            end
                        end
                    end
                end
            end
        end)
    end)
    v485:AddToggle({
        Name = "Auto Quest Sea 3",
        Description = "",
        Default = false,
        Callback = function(v728)
            _G.ThirdSea = v728
            StopTween(_G.ThirdSea)
        end
    })
    spawn(function()
        while wait() do
            if _G.ThirdSea then
                pcall(function()
                    if game:GetService("Players").LocalPlayer.Data.Level.Value >= 1500 and World2 then
                        _G.AutoFarm = false
                        if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("ZQuestProgress", "General") == 0 then
                            topos(CFrame.new(-1926.3221435547, 12.819851875305, 1738.3092041016))
                            if (CFrame.new(-1926.3221435547, 12.819851875305, 1738.3092041016).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                                wait(1.5)
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("ZQuestProgress", "Begin")
                            end
                            wait(1.8)
                            if not game:GetService("Workspace").Enemies:FindFirstChild("rip_indra") then
                                if not game:GetService("Workspace").Enemies:FindFirstChild("rip_indra") and (CFrame.new(-26880.93359375, 22.848554611206, 473.18951416016).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 1000 then
                                    TP1(CFrame.new(-26880.93359375, 22.848554611206, 473.18951416016))
                                end
                            else
                                for _, v730 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                                    if v730.Name == "rip_indra" then
                                        OldCFrameThird = v730.HumanoidRootPart.CFrame
                                        repeat
                                            task.wait()
                                            AutoHaki()
                                            EquipWeapon(_G.SelectWeapon)
                                            topos(v730.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                            v730.HumanoidRootPart.CFrame = OldCFrameThird
                                            v730.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                            v730.HumanoidRootPart.CanCollide = false
                                            StartBring = true
                                            v730.Humanoid.WalkSpeed = 0
                                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
                                            safeSetHidden(game:GetService("Players").LocalPlayer, "SimulationRadius", math.huge)
                                        until _G.ThirdSea == false or v730.Humanoid.Health <= 0 or not v730.Parent
                                    end
                                end
                            end
                        end
                    end
                end)
            end
        end
    end)

    local _ = v485:AddSection({"Boss Dark Beard"})
    v485:AddToggle({
        Name = "Auto Kill Dark Beard",
        Description = "",
        Default = false,
        Callback = function(v736)
            _G.AutoDarkBoss = v736
            StopTween(_G.AutoDarkBoss)
        end
    })
    spawn(function()
        while wait() do
            if _G.AutoDarkBoss then
                pcall(function()
                    if not game:GetService("Workspace").Enemies:FindFirstChild("Darkbeard") then
                        NeedAttacking = true
                        if game:GetService("ReplicatedStorage"):FindFirstChild("Darkbeard") then
                            topos(game:GetService("ReplicatedStorage"):FindFirstChild("Darkbeard").HumanoidRootPart.CFrame * CFrame.new(5, 10, 2))
                        end
                    else
                        for _, v738 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                            if v738.Name == "Darkbeard" and v738:FindFirstChild("Humanoid") and v738:FindFirstChild("HumanoidRootPart") and v738.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    NeedAttacking = true
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v738.HumanoidRootPart.CanCollide = false
                                    v738.Humanoid.WalkSpeed = 0
                                    topos(v738.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    safeSetHidden(game:GetService("Players").LocalPlayer, "SimulationRadius", math.huge)
                                until not _G.AutoDarkBoss or not v738.Parent or v738.Humanoid.Health <= 0
                            end
                        end
                    end
                end)
            end
        end
    end)
    v485:AddToggle({
        Name = "Auto Kill Cursed Captain",
        Description = "",
        Default = false,
        Callback = function(v739)
            _G.CursedCaptain = v739
            StopTween(_G.CursedCaptain)
        end
    })
    spawn(function()
        while wait() do
            if _G.CursedCaptain then
                pcall(function()
                    if not game:GetService("Workspace").Enemies:FindFirstChild("Cursed Captain") then
                        NeedAttacking = true
                        if (Vector3.new(911.35827636719, 125.95812988281, 33159.5390625) - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 18000 and game:GetService("ReplicatedStorage"):FindFirstChild("Cursed Captain") then
                            topos(game:GetService("ReplicatedStorage"):FindFirstChild("Cursed Captain").HumanoidRootPart.CFrame * CFrame.new(5, 10, 2))
                        end
                    else
                        for _, v741 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                            if v741.Name == "Cursed Captain" and v741:FindFirstChild("Humanoid") and v741:FindFirstChild("HumanoidRootPart") and v741.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    NeedAttacking = true
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v741.HumanoidRootPart.CanCollide = false
                                    v741.Humanoid.WalkSpeed = 0
                                    topos(v741.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    safeSetHidden(game:GetService("Players").LocalPlayer, "SimulationRadius", math.huge)
                                until not _G.CursedCaptain or not v741.Parent or v741.Humanoid.Health <= 0
                            end
                        end
                    end
                end)
            end
        end
    end)
    local _ = v485:AddSection({"Auto Buy Haki  "})
    v485:AddToggle({
        Name = "Auto Buy Haki Colors",
        Description = "",
        Default = false,
        Callback = function(v743)
            _G.AutoBuyEnchancementColour = v743
            StopTween(_G.AutoBuyEnchancementColour)
        end
    })
    spawn(function()
        while wait() do
            if _G.AutoBuyEnchancementColour then
                local v744 = {[1] = "ColorsDealer", [2] = "2"}
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(v744))
            end
        end
    end)
    v485:AddToggle({
        Title = "Auto Buy Legendary Sword",
        Value = false,
        Callback = function(v745)
            _G.AutoBuyLegendarySword = v745
        end
    })
    spawn(function()
        while wait() do
            if _G.AutoBuyLegendarySword then
                pcall(function()
                    local v746 = {[1] = "LegendarySwordDealer", [2] = "1"}
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(v746))
                    local v747 = {[1] = "LegendarySwordDealer", [2] = "2"}
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(v747))
                    local v748 = {[1] = "LegendarySwordDealer", [2] = "3"}
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(v748))
                end)
            end
        end
    end)

    v485:AddToggle({
        Name = "Auto Get Sword Gravity Blade",
        Description = "",
        Default = false,
        Callback = function(v753)
            _G.GravityBlade = v753
            StopTween(_G.GravityBlade)
        end
    })
    spawn(function()
        while wait() do
            if _G.GravityBlade then
                pcall(function()
                    if not game:GetService("Workspace").Enemies:FindFirstChild("Fajita") then
                        if game:GetService("ReplicatedStorage"):FindFirstChild("Fajita") then
                            TP1(game:GetService("ReplicatedStorage"):FindFirstChild("Fajita").HumanoidRootPart.CFrame * CFrame.new(5, 10, 2))
                        end
                    else
                        for _, v755 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                            if v755.Name == "Fajita" and v755:FindFirstChild("Humanoid") and v755:FindFirstChild("HumanoidRootPart") and v755.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v755.HumanoidRootPart.CanCollide = false
                                    StartBring = true
                                    v755.Humanoid.WalkSpeed = 0
                                    v755.HumanoidRootPart.Size = Vector3.new(80, 80, 80)
                                    topos(v755.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    safeSetHidden(game:GetService("Players").LocalPlayer, "SimulationRadius", math.huge)
                                until not _G.GravityBlade or not v755.Parent or v755.Humanoid.Health <= 0
                            end
                        end
                    end
                end)
            end
        end
    end)
    v485:AddToggle({
        Name = "Auto Get Sword Dragon Trident",
        Description = "",
        Default = false,
        Callback = function(v762)
            _G.SwodsDRTrident = v762
            StopTween(_G.SwodsDRTrident)
        end
    })
    spawn(function()
        while wait() do
            if _G.SwodsDRTrident then
                pcall(function()
                    if game:GetService("Workspace").Enemies:FindFirstChild("Tide Keeper") then
                        for _, v764 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                            if v764.Name == "Tide Keeper" and v764:FindFirstChild("Humanoid") and v764:FindFirstChild("HumanoidRootPart") and v764.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v764.HumanoidRootPart.CanCollide = false
                                    StartBring = true
                                    v764.Humanoid.WalkSpeed = 0
                                    v764.HumanoidRootPart.Size = Vector3.new(80, 80, 80)
                                    topos(v764.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    safeSetHidden(game:GetService("Players").LocalPlayer, "SimulationRadius", math.huge)
                                until not _G.SwodsDRTrident or not v764.Parent or v764.Humanoid.Health <= 0
                            end
                        end
                    elseif game:GetService("ReplicatedStorage"):FindFirstChild("Tide Keeper") then
                        TP1(game:GetService("ReplicatedStorage"):FindFirstChild("Tide Keeper").HumanoidRootPart.CFrame * CFrame.new(5, 10, 2))
                    end
                end)
            end
        end
    end)
end
if World3 then
    local _ = v485:AddSection({"Quest Sea 3"})
    local _ = v485:AddSection({"Boss Rip indra"})
    v485:AddToggle({
        Name = "Auto kill Rip Indra",
        Description = "",
        Default = false,
        Callback = function(v767)
            _G.RipIndraKill = v767
            StopTween(_G.RipIndraKill)
        end
    })
    local v768 = CFrame.new(-5344.822265625, 423.98541259766, -2725.0930175781)
    do
        local l_v768_0 = v768
        spawn(function()
            pcall(function()
                while wait() do
                    if _G.RipIndraKill then
                        if not game:GetService("Workspace").Enemies:FindFirstChild("rip_indra True Form") and not game:GetService("Workspace").Enemies:FindFirstChild("rip_indra") then
                            if BypassTP then
                                if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - l_v768_0.Position).Magnitude > 1500 then
                                    TP1(l_v768_0)
                                elseif (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - l_v768_0.Position).Magnitude < 1500 then
                                    TP1(l_v768_0)
                                end
                            else
                                TP1(l_v768_0)
                            end
                            TP1(CFrame.new(-5344.822265625, 423.98541259766, -2725.0930175781))
                        else
                            for _, v771 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                                local l_Name_0 = v771.Name
                                local v773 = "rip_indra True Form"
                                if not v773 then
                                    if v771.Name ~= "rip_indra" then
                                        v773 = false
                                    end
                                    v773 = true
                                end
                                do
                                    local l_v771_0 = v771
                                    if l_Name_0 == v773 and l_v771_0.Humanoid.Health > 0 and l_v771_0:IsA("Model") and l_v771_0:FindFirstChild("Humanoid") and l_v771_0:FindFirstChild("HumanoidRootPart") then
                                        repeat
                                            task.wait()
                                            pcall(function()
                                                AutoHaki()
                                                EquipWeapon(_G.SelectWeapon)
                                                l_v771_0.HumanoidRootPart.CanCollide = false
                                                l_v771_0.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                                topos(l_v771_0.HumanoidRootPart.CFrame * CFrame.new(0, -40, 0))
                                                game:GetService("VirtualUser"):CaptureController()
                                                game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 670), workspace.CurrentCamera.CFrame)
                                            end)
                                        until _G.RipIndraKill == false or l_v771_0.Humanoid.Health <= 0
                                    end
                                end
                            end
                        end
                    end
                end
            end)
        end)
        v485:AddToggle({
            Name = "Auto Haki Colors",
            Description = "",
            Default = false,
            Callback = function(v775)
                _G.RipIndraKill = v775
                StopTween(_G.RipIndraKill)
            end
        })
        spawn(function()
            while wait() do
                if _G.AutoBuyEnchancementColour then
                    local v776 = {[1] = "ColorsDealer", [2] = "2"}
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(v776))
                end
            end
        end)
        local _ = v485:AddSection({"Quest Skull Guitar"})
        v485:AddToggle({
            Name = "Auto Skull Guitar",
            Description = "",
            Default = false,
            Callback = function(v778)
                _G.AutoSkullGuitar = v778
                StopTween(_G.AutoSkullGuitar)
            end
        })
        spawn(function()
            while task.wait() do
                if getgenv and getgenv() or _G)AutoSkullGuitar then
                    pcall(function()
                        if not GetWeaponInventory("Skull Guitar") then
                            local l_LocalPlayer_11 = game:GetService("Players").LocalPlayer
                            local v780 = l_LocalPlayer_11.Character and l_LocalPlayer_11.Character:FindFirstChild("HumanoidRootPart")
                            if v780 and (Vector3.new(-9681.458, 6.139, 6341.372) - v780.Position).Magnitude <= 5000 then
                                if game:GetService("Workspace").NPCs:FindFirstChild("Skeleton Machine") then
                                    game:GetService("ReplicatedStorage").Remotes.CommF:InvokeServer("soulGuitarBuy", true)
                                else
                                    local l_FirstChild_3 = game:GetService("Workspace").Map:FindFirstChild("Haunted Castle")
                                    if not l_FirstChild_3 or l_FirstChild_3.Candle1.Transparency ~= 0 then
                                        if not l_FirstChild_3 or not l_FirstChild_3.Tablet or not l_FirstChild_3.Tablet:FindFirstChild("Segment1") then
                                            if game:GetService("Workspace").NPCs:FindFirstChild("Ghost") then
                                                game:GetService("ReplicatedStorage").Remotes.CommF:InvokeServer("GuitarPuzzleProgress", "Ghost")
                                            end
                                            local l_Enemies_2 = game.Workspace:FindFirstChild("Enemies")
                                            if l_Enemies_2 and l_Enemies_2:FindFirstChild("Living Zombie") then
                                                for _, v784 in pairs(l_Enemies_2:GetChildren()) do
                                                    if v784:FindFirstChild("HumanoidRootPart") and v784:FindFirstChild("Humanoid") and v784.Humanoid.Health > 0 and v784.Name == "Living Zombie" then
                                                        AutoHaki()
                                                        EquipWeapon(getgenv and getgenv() or _G)SelectWeapon)
                                                        v784.HumanoidRootPart.Size = Vector3.new(60, 60, 60)
                                                        v784.HumanoidRootPart.Transparency = 1
                                                        v784.Humanoid.JumpPower = 0
                                                        v784.Humanoid.WalkSpeed = 0
                                                        v784.HumanoidRootPart.CanCollide = false
                                                        v784.HumanoidRootPart.CFrame = v780.CFrame * CFrame.new(0, 20, 0)
                                                        topos(CFrame.new(-10160.787, 138.662, 5955.031))
                                                        task.wait(0.5)
                                                        local l_VirtualUser_0 = game:GetService("VirtualUser")
                                                        l_VirtualUser_0:CaptureController()
                                                        l_VirtualUser_0:Button1Down(Vector2.new(1280, 672))
                                                    end
                                                end
                                            else
                                                topos(CFrame.new(-10160.787, 138.662, 5955.031))
                                            end
                                        else
                                            local l_l_FirstChild_3_FirstChild_0 = l_FirstChild_3:FindFirstChild("Lab Puzzle")
                                            if not l_l_FirstChild_3_FirstChild_0 or not l_l_FirstChild_3_FirstChild_0.ColorFloor.Model.Part1:FindFirstChild("ClickDetector") then
                                                Quest3 = true
                                            else
                                                Quest4 = true
                                                topos(CFrame.new(-9553.599, 65.623, 6041.588))
                                                task.wait(1)
                                                for _, v788 in ipairs({3, 4, 4, 4, 6, 6, 8, 10, 10, 10}) do
                                                    local l_FirstChild_4 = l_l_FirstChild_3_FirstChild_0.ColorFloor.Model:FindFirstChild("Part" .. v788)
                                                    if l_FirstChild_4 and l_FirstChild_4:FindFirstChild("ClickDetector") then
                                                        topos(l_FirstChild_4.CFrame)
                                                        task.wait(1)
                                                        fireclickdetector(l_FirstChild_4.ClickDetector)
                                                        task.wait(0.5)
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        local l_Placard1_0 = l_FirstChild_3:FindFirstChild("Placard1")
                                        if l_Placard1_0 and l_Placard1_0.Left.Part.Transparency == 0 then
                                            Quest2 = true
                                            topos(CFrame.new(-8762.691, 176.847, 6171.308))
                                            task.wait(1)
                                            for v791 = 7, 1, -1 do
                                                local l_l_FirstChild_3_FirstChild_1 = l_FirstChild_3:FindFirstChild("Placard" .. v791)
                                                if l_l_FirstChild_3_FirstChild_1 and l_l_FirstChild_3_FirstChild_1:FindFirstChild("Left") and l_l_FirstChild_3_FirstChild_1.Left:FindFirstChild("ClickDetector") then
                                                    fireclickdetector(l_l_FirstChild_3_FirstChild_1.Left.ClickDetector)
                                                    task.wait(0.5)
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        elseif not string.find(game:GetService("ReplicatedStorage").Remotes.CommF:InvokeServer("gravestoneEvent", 2), "Error") then
                            if string.find(game:GetService("ReplicatedStorage").Remotes.CommF:InvokeServer("gravestoneEvent", 2), "Nothing") then
                                topos("Wait Full Moon")
                            else
                                game:GetService("ReplicatedStorage").Remotes.CommF:InvokeServer("gravestoneEvent", 2, true)
                            end
                        else
                            topos(CFrame.new(-8653.206, 140.985, 6160.033))
                        end
                    end)
                end
            end
        end)
        v485:AddToggle({
            Name = "Kill Elite Hunter",
            Description = "",
            Default = false,
            Callback = function(v793)
                _G.AutoElitehunter = v793
                StopTween(_G.AutoElitehunter)
            end
        })
        spawn(function()
            while wait() do
                if _G.AutoElitehunter and World3 then
                    pcall(function()
                        if game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Visible == true then
                            if string.find(game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Diablo") or string.find(game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Deandre") or string.find(game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Urban") then
                                if game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or game:GetService("Workspace").Enemies:FindFirstChild("Urban") then
                                    for _, v795 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                                        if (v795.Name == "Diablo" or v795.Name == "Deandre" or v795.Name == "Urban") and v795:FindFirstChild("Humanoid") and v795:FindFirstChild("HumanoidRootPart") and v795.Humanoid.Health > 0 then
                                            repeat
                                                wait()
                                                AutoHaki()
                                                EquipWeapon(_G.SelectWeapon)
                                                NeedAttacking = true
                                                StartBring = true
                                                v795.HumanoidRootPart.CanCollide = false
                                                v795.Humanoid.WalkSpeed = 0
                                                topos(v795.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                                game:GetService("VirtualUser"):CaptureController()
                                                game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))
                                                safeSetHidden(game:GetService("Players").LocalPlayer, "SimulationRadius", math.huge)
                                            until _G.AutoElitehunter == false or v795.Humanoid.Health <= 0 or not v795.Parent
                                        end
                                    end
                                else
                                    NeedAttacking = false
                                    if game:GetService("ReplicatedStorage"):FindFirstChild("Diablo") then
                                        TP1(game:GetService("ReplicatedStorage"):FindFirstChild("Diablo").HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                                    elseif game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") then
                                        TP1(game:GetService("ReplicatedStorage"):FindFirstChild("Deandre").HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                                    elseif game:GetService("ReplicatedStorage"):FindFirstChild("Urban") then
                                        TP1(game:GetService("ReplicatedStorage"):FindFirstChild("Urban").HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                                    end
                                end
                            end
                        elseif _G.AutoEliteHunterHop and game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter") == "I don't have anything for you right now. Come back later." then
                            Hop()
                        else
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
                        end
                    end)
                end
            end
        end)

local _ = v485:AddSection({"Fruits"})
v485:AddToggle({
    Name = "Auto Random Fruits",
    Description = "",
    Default = false,
    Callback = function(v1074)
        _G.RandomAuto = v1074
    end
})
spawn(function()
    pcall(function()
        while wait() do
            if _G.RandomAuto then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Cousin", "Buy")
            end
        end
    end)
end)
v485:AddToggle({
    Title = "Auto Store Fruits",
    Description = "",
    Value = false,
    Callback = function(v1075)
        getgenv and getgenv() or _G)AutoStoreFruit = v1075
    end
})
spawn(function()
    while task.wait(0.2) do
        if getgenv and getgenv() or _G)AutoStoreFruit then
            pcall(function()
                local l_LocalPlayer_16 = game:GetService("Players").LocalPlayer
                local v1077 = l_LocalPlayer_16.Character or l_LocalPlayer_16.CharacterAdded:Wait()
                local l_Backpack_3 = l_LocalPlayer_16:WaitForChild("Backpack")
                for _, v1080 in ipairs({
                    {"Rocket Fruit", "Rocket-Rocket"},
                    {"Spin Fruit", "Spin-Spin"},
                    {"Blade Fruit", "Blade-Blade"},
                    {"Spring Fruit", "Spring-Spring"},
                    {"Bomb Fruit", "Bomb-Bomb"},
                    {"Smoke Fruit", "Smoke-Smoke"},
                    {"Spike Fruit", "Spike-Spike"},
                    {"Flame Fruit", "Flame-Flame"},
                    {"Eagle Fruit", "Eagle-Eagle"},
                    {"Ice Fruit", "Ice-Ice"},
                    {"Sand Fruit", "Sand-Sand"},
                    {"Dark Fruit", "Dark-Dark"},
                    {"Diamond Fruit", "Diamond-Diamond"},
                    {"Light Fruit", "Light-Light"},
                    {"Rubber Fruit", "Rubber-Rubber"},
                    {"Creation Fruit", "Creation-Creation"},
                    {"Ghost Fruit", "Ghost-Ghost"},
                    {"Magma Fruit", "Magma-Magma"},
                    {"Quake Fruit", "Quake-Quake"},
                    {"Buddha Fruit", "Buddha-Buddha"},
                    {"Love Fruit", "Love-Love"},
                    {"Spider Fruit", "Spider-Spider"},
                    {"Sound Fruit", "Sound-Sound"},
                    {"Phoenix Fruit", "Phoenix-Phoenix"},
                    {"Portal Fruit", "Portal-Portal"},
                    {"Lightning Fruit", "Lightning-Lightning"},
                    {"Pain Fruit", "Pain-Pain"},
                    {"Blizzard Fruit", "Blizzard-Blizzard"},
                    {"Gravity Fruit", "Gravity-Gravity"},
                    {"Mammoth Fruit", "Mammoth-Mammoth"},
                    {"T-Rex Fruit", "T-Rex-T-Rex"},
                    {"Dough Fruit", "Dough-Dough"},
                    {"Shadow Fruit", "Shadow-Shadow"},
                    {"Venom Fruit", "Venom-Venom"},
                    {"Gas Fruit", "Gas-Gas"},
                    {"Control Fruit", "Control-Control"},
                    {"Spirit Fruit", "Spirit-Spirit"},
                    {"Leopard Fruit", "Leopard-Leopard"},
                    {"Yeti Fruit", "Yeti-Yeti"},
                    {"Kitsune Fruit", "Kitsune-Kitsune"},
                    {"Dragon Fruit", "Dragon-Dragon"}
                }) do
                    local v1081 = v1080[1]
                    local v1082 = v1080[2]
                    local v1083 = l_Backpack_3:FindFirstChild(v1081) or v1077:FindFirstChild(v1081)
                    if v1083 then
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("StoreFruit", v1082, v1083)
                        break
                    end
                end
            end)
        end
    end
end)
v485:AddToggle({
    Name = "Teleport To Fruit Spawn",
    Description = "",
    Default = false,
    Callback = function(v1084)
        _G.Tweenfruit = v1084
    end
})
spawn(function()
    while wait(0.1) do
        if _G.TweenFruit then
            for _, v1086 in pairs(game.Workspace:GetChildren()) do
                if string.find(v1086.Name, "Fruit") then
                    TP1(v1086.Handle.CFrame)
                end
            end
        end
    end
end)
v485:AddToggle({
    Name = "Auto Teleport Fruits",
    Description = "",
    Default = false,
    Callback = function(v1087)
        _G.Grabfruit = v1087
    end
})
spawn(function()
    while wait(0.1) do
        if _G.Grabfruit then
            for _, v1089 in pairs(game.Workspace:GetChildren()) do
                if string.find(v1089.Name, "Fruit") then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v1089.Handle.CFrame
                end
            end
        end
    end
end)
local _ = v485:AddSection({"Check Stock Fruits"})
local function v1096(v1091)
    local v1092 = tostring(v1091)
    repeat
        local v1093 = nil
        local v1094, v1095 = v1092.gsub(v1092, "^(-?%d+)(%d%d%d)", "%1,%2")
        v1093 = v1095
        v1092 = v1094
    until v1093 == 0
    return v1092
end
local l_CommF__1 = game:GetService("ReplicatedStorage").Remotes.CommF_
local function v1111()
    local v1098 = "Advance Fruit Stock\n"
    local l_status_2, l_result_2 = pcall(function()
        return l_CommF__1:InvokeServer("GetFruits", true)
    end)
    if not l_status_2 or not l_result_2 then
        v1098 = v1098 .. "-       khi   d    li   u.\n"
    else
        local v1101 = false
        for _, v1103 in pairs(l_result_2) do
            if v1103.OnSale then
                v1101 = true
                local v1104 = v1096(v1103.Price)
                v1098 = v1098 .. v1103.Name .. " - $" .. v1104 .. "\n"
            end
        end
        if not v1101 then
            v1098 = v1098 .. "- Kh  ng c   tr  i  .\n"
        end
    end
    v1098 = v1098 .. "\nNormal Fruit Stock\n"
    local l_status_3, l_result_3 = pcall(function()
        return l_CommF__1:InvokeServer("GetFruits")
    end)
    if l_status_3 and l_result_3 then
        local v1107 = false
        for _, v1109 in pairs(l_result_3) do
            if v1109.OnSale then
                v1107 = true
                local v1110 = v1096(v1109.Price)
                v1098 = v1098 .. v1109.Name .. " - $" .. v1110 .. "\n"
            end
        end
        if not v1107 then
            v1098 = v1098 .. "- Kh  ng c   tr  i  .\n"
        end
    else
        v1098 = v1098 .. "-       khi   d    li   u.\n"
    end
    return v1098
end
local v1112 = v485:AddParagraph({
    Title = "Stock",
    Content = "  ang   d    li   u..."
})
task.spawn(function()
    while task.wait(60) do
        pcall(function()
            v1112:Set(v1111())
        end)
    end
end)
pcall(function()
    v1112:Set(v1111())
end)

if World1 then
    v485:AddParagraph({
        Title = "Raids only works in Sea 2 and 3",
        Content = "This only works in Sea 2 and 3"
    })
else

local _ = v493:AddSection({"Teleport Island"})
local function v1116(v1114)
    pcall(function()
        if type(topos) == "function" then
            topos(v1114)
        else
            local l_LocalPlayer_17 = game:GetService("Players").LocalPlayer
            if l_LocalPlayer_17 and l_LocalPlayer_17.Character and l_LocalPlayer_17.Character:FindFirstChild("HumanoidRootPart") then
                l_LocalPlayer_17.Character.HumanoidRootPart.CFrame = v1114
            end
        end
    end)
end
local v1117 = nil
if not World1 then
    if World2 then
        v1117 = {
            "The Cafe",
            "Frist Spot",
            "Dark Area",
            "Flamingo Mansion",
            "Flamingo Room",
            "Green Zone",
            "Factory",
            "Colossuim",
            "Zombie Island",
            "Two Snow Mountain",
            "Punk Hazard",
            "Cursed Ship",
            "Ice Castle",
            "Forgotten Island",
            "Ussop Island",
            "Mini Sky Island"
        }
    elseif World3 then
        v1117 = {
            "Mansion",
            "Port Town",
            "Great Tree",
            "Castle On The Sea",
            "MiniSky",
            "Hydra Island",
            "Floating Turtle",
            "Haunted Castle",
            "Ice Cream Island",
            "Peanut Island",
            "Cake Island",
            "Cocoa Island",
            "Candy Island",
            "Tiki Outpost",
            "Dragon Dojo"
        }
    else
        v1117 = {"Spawn"}
    end
else
    v1117 = {
        "WindMill",
        "Marine",
        "Middle Town",
        "Jungle",
        "Pirate Village",
        "Desert",
        "Snow Island",
        "MarineFord",
        "Colosseum",
        "Sky Island 1",
        "Sky Island 2",
        "Sky Island 3",
        "Prison",
        "Magma Village",
        "Under Water Island",
        "Fountain City",
        "Shank Room",
        "Mob Island"
    }
end
v493:AddDropdown({
    Name = "Select Island",
    Description = "",
    Options = v1117,
    Default = v1117[1],
    Callback = function(v1118)
        _G.SelectIsland = v1118
    end
})
v493:AddToggle({
    Name = "Auto Tween To Island",
    Description = "",
    Default = false,
    Callback = function(v)
        _G.TeleportIsland = v
        StopTween(_G.TeleportIsland)
    end
})

local MansionCFrame = CFrame.new(-12471.17, 374.94, -7551.678)

local Islands = {
    ["WindMill"] = CFrame.new(979.799, 16.516, 1429.047),
    ["Marine"] = CFrame.new(-2566.43, 6.856, 2045.256),
    ["Middle Town"] = CFrame.new(-690.331, 15.094, 1582.238),
    ["Jungle"] = CFrame.new(-1612.796, 36.852, 149.128),
    ["Pirate Village"] = CFrame.new(-1181.309, 4.751, 3803.546),
    ["Desert"] = CFrame.new(944.158, 20.92, 4373.3),
    ["Snow Island"] = CFrame.new(1347.807, 104.668, -1319.737),
    ["MarineFord"] = CFrame.new(-4914.821, 50.964, 4281.028),
    ["Magma Village"] = CFrame.new(-5247.716, 12.884, 8504.969),
    ["Fountain City"] = CFrame.new(5127.128, 59.501, 4105.446),
    ["Sky Island 1"] = CFrame.new(-483.734, 332.038, 595.327),
    ["Sky Island 2"] = CFrame.new(2284.414, 15.152, 875.725),
    ["Sky Island 3"] = CFrame.new(-2448.53, 73.016, -3210.631),
    ["Prison"] = CFrame.new(4875.33, 5.652, 734.85),
    ["Colosseum"] = CFrame.new(-11.311, 29.277, 2771.522),
    ["Under Water Island"] = CFrame.new(-2850.201, 7.392, 5354.993),
    ["Shank Room"] = CFrame.new(-1442.166, 29.879, -28.355),
    ["Mob Island"] = CFrame.new(-2850.201, 7.392, 5354.993),
    ["The Cafe"] = CFrame.new(-380.479, 77.22, 255.826),
    ["Dark Area"] = CFrame.new(3780.03, 22.652, -3498.586),
    ["Factory"] = CFrame.new(424.127, 211.162, -427.54),
    ["Colossuim"] = CFrame.new(-1503.622, 219.796, 1369.31),
    ["Two Snow Mountain"] = CFrame.new(753.143, 408.236, -5274.615),
    ["Punk Hazard"] = CFrame.new(-6127.654, 15.952, -5040.286),
    ["Ussop Island"] = CFrame.new(4816.862, 8.46, 2863.82),
    ["Mini Sky Island"] = CFrame.new(-288.741, 49326.316, -35248.594),
    ["Great Tree"] = CFrame.new(2681.274, 1682.809, -7190.985),
    ["Port Town"] = CFrame.new(-226.751, 20.603, 5538.34),
    ["Hydra Island"] = CFrame.new(5291.249, 1005.443, 393.762),
    ["Floating Turtle"] = CFrame.new(-13274.528, 531.821, -7579.223),
    ["Mansion"] = MansionCFrame,
    ["Haunted Castle"] = CFrame.new(-9515.372, 164.006, 5786.061),
    ["Ice Cream Island"] = CFrame.new(-902.568, 79.932, -10988.848),
    ["Peanut Island"] = CFrame.new(-2062.748, 50.474, -10232.568),
    ["Cake Island"] = CFrame.new(-1884.775, 19.328, -11666.897),
    ["Cocoa Island"] = CFrame.new(87.943, 73.555, -12319.465),
    ["Candy Island"] = CFrame.new(-1014.424, 149.111, -14555.963),
    ["Tiki Outpost"] = CFrame.new(-16218.683, 9.086, 445.618),
    ["Dragon Dojo"] = CFrame.new(5743.319, 1206.91, 936.011)
}

local function TryPortal(position)
    local success = pcall(function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", position)
    end)
    return success
end

local function TeleportToIsland()
    if not _G.SelectIsland or not _G.TeleportIsland then return end

    local cf = Islands[_G.SelectIsland]
    if not cf then return end

    if _G.SelectIsland == "Mansion" then
        if not TryPortal(Vector3.new(cf.X, cf.Y, cf.Z)) then
            v1116(cf)
        end
        return
    end

    if _G.SelectIsland == "Castle On The Sea" then
        if not TryPortal(Vector3.new(-5083.26, 314.606, -3175.673)) then
            v1116(MansionCFrame)
        end
        return
    end

    v1116(cf)
end

task.spawn(function()
    while task.wait(0.5) do
        if _G.TeleportIsland then
            TeleportToIsland()
        end
    end
end)
local _ = v493:AddSection({"Teleport Sea"})
v493:AddButton({
    Name = "Sea 1",
    Description = "",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelMain")
    end
})
v493:AddButton({
    Name = "Sea 2",
    Description = "",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelDressrosa")
    end
})
v493:AddButton({
    Name = "Sea 3",
    Description = "",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
    end
})


local TyrantStatus = v499:AddParagraph({
    Title = "Tyrant of the Skies",
    Desc = "Status: "
})
spawn(function()
    pcall(function()
        while wait() do
            if game:GetService("Workspace").Enemies:FindFirstChild("Tyrant of the Skies") then
                TyrantStatus:SetDesc("Status : ✅️")
            else
                TyrantStatus:SetDesc("Status : ❌️")
            end
        end
    end)
end)
local CheckRip = v499:AddParagraph({
    Title = "Rip_Indra",
    Desc = "Status: "
})
spawn(function()
    while wait() do
        pcall(function()
            if game:GetService("ReplicatedStorage"):FindFirstChild("rip_indra True Form") 
            or game:GetService("Workspace").Enemies:FindFirstChild("rip_indra") then
                CheckRip:SetDesc("Status : ✅️")
            else
                CheckRip:SetDesc("Status : ❌️")
            end
        end)
    end
end)
local CheckDoughKing = v499:AddParagraph({
    Title = "Dough King",
    Desc = "Status: "
})
spawn(function()
    while wait() do
        pcall(function()
            if game:GetService("ReplicatedStorage"):FindFirstChild("Dough King") 
            or game:GetService("Workspace").Enemies:FindFirstChild("Dough King") then
                CheckDoughKing:SetDesc("Status : ✅️")
            else
                CheckDoughKing:SetDesc("Status : ❌️")
            end
        end)
    end
end)
local EliteHunter = v499:AddParagraph({
    Title = "Elite Hunter",
    Desc = "Status: "
})
spawn(function()
    while wait() do
        pcall(function()
            local rs = game:GetService("ReplicatedStorage")
            local ws = game:GetService("Workspace").Enemies
            local progress = rs.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
            if rs:FindFirstChild("Diablo") or rs:FindFirstChild("Deandre") or rs:FindFirstChild("Urban")
            or ws:FindFirstChild("Diablo") or ws:FindFirstChild("Deandre") or ws:FindFirstChild("Urban") then
                EliteHunter:SetDesc("Status : ✅️ | Killed: " .. progress)
            else
                EliteHunter:SetDesc("Status : ❌️ | Killed: " .. progress)
            end
        end)
    end
end)
local Pullever = v499:AddParagraph({
    Title = "Pull Lever",
    Desc = "Status: "
})
spawn(function()
    while wait() do
        pcall(function()
            if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CheckTempleDoor") then
                Pullever:SetDesc("✅")
            else
                Pullever:SetDesc("❌")
            end
        end)
    end
end)
local FM = v499:AddParagraph({
    Title = "Full Moon",
    Desc = ""
})
spawn(function()
    while wait() do
        pcall(function()
            local moonId = game:GetService("Lighting").Sky.MoonTextureId
            if moonId == "http://www.roblox.com/asset/?id=9709149431" then
                FM:SetDesc("Moon: 5/5")
            elseif moonId == "http://www.roblox.com/asset/?id=9709149052" then
                FM:SetDesc("Moon: 4/5")
            elseif moonId == "http://www.roblox.com/asset/?id=9709143733" then
                FM:SetDesc("Moon: 3/5")
            elseif moonId == "http://www.roblox.com/asset/?id=9709150401" then
                FM:SetDesc("Moon: 2/5")
            elseif moonId == "http://www.roblox.com/asset/?id=9709149680" then
                FM:SetDesc("Moon: 1/5")
            else
                FM:SetDesc("Moon: 0/5")
            end
        end)
    end
end)
local LegendarySword = v499:AddParagraph({
    Title = "Legendary Sword",
    Desc = "Status: "
})
spawn(function()
    pcall(function()
        while wait() do
            local rs = game:GetService("ReplicatedStorage").Remotes.CommF_   
            if rs:InvokeServer("LegendarySwordDealer", "1") then
                LegendarySword:SetDesc("Shisui")
            elseif rs:InvokeServer("LegendarySwordDealer", "2") then
                LegendarySword:SetDesc("Wando")
            elseif rs:InvokeServer("LegendarySwordDealer", "3") then
                LegendarySword:SetDesc("Saddi")
            else
                LegendarySword:SetDesc("Not Found Legend Swords")
            end
        end
    end)
end)
local Bone = v499:AddParagraph({
    Title = "Bone",
    Desc = ""
})
spawn(function()
    pcall(function()
        while wait() do
            local bones = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
            Bone:SetDesc("You Have : " .. tostring(bones) .. " Bones")
        end
    end)
end)
local _ = v496:AddSection({"Settings"})
v496:AddToggle({
    Name = "Fast Attack",
    Description = "",
    Default = true,
    Callback = function(value)
        _G.AutoAttack = value
        if value then
            print("")
        else
            print("")
        end
    end
})

local v1 = next
local v2 = {
    game.ReplicatedStorage.Util,
    game.ReplicatedStorage.Common,
    game.ReplicatedStorage.Remotes,
    game.ReplicatedStorage.Assets,
    game.ReplicatedStorage.FX,
}
local v3 = nil
local u4 = nil
local u5 = nil

while true do
    local v6

    v3, v6 = v1(v2, v3)

    if v3 == nil then
        break
    end

    local v7 = next
    local v8, v9 = v6:GetChildren()

    while true do
        local v10

        v9, v10 = v7(v8, v9)

        if v9 == nil then
            break
        end
        if v10:IsA('RemoteEvent') and v10:GetAttribute('Id') then
            u5 = v10:GetAttribute('Id')
            u4 = v10
        end
    end

    v6.ChildAdded:Connect(function(p11)
        if p11:IsA('RemoteEvent') and p11:GetAttribute('Id') then
            u5 = p11:GetAttribute('Id')
            u4 = p11
        end
    end)
end

task.spawn(function()
    while task.wait(0.0001) do
        -- Só executa se o toggle estiver ativado
        if _G.AutoAttack then
            local _Character = game.Players.LocalPlayer.Character
            local v13

            if _Character then
                v13 = _Character:FindFirstChild('HumanoidRootPart')
            else
                v13 = _Character
            end

            local v14, v15, v16 = ipairs({
                workspace.Enemies,
                workspace.Characters,
            })
            local u17 = {}

            while true do
                local v18

                v16, v18 = v14(v15, v16)

                if v16 == nil then
                    break
                end

                local v19, v20, v21 = ipairs(v18 and v18:GetChildren() or {})

                while true do
                    local v22

                    v21, v22 = v19(v20, v21)

                    if v21 == nil then
                        break
                    end

                    local _HumanoidRootPart = v22:FindFirstChild('HumanoidRootPart')
                    local _Humanoid = v22:FindFirstChild('Humanoid')

                    if v22 ~= _Character and (_HumanoidRootPart and (_Humanoid and (_Humanoid.Health > 0 and (_HumanoidRootPart.Position - v13.Position).Magnitude <= 60))) then
                        local v25, v26, v27 = ipairs(v22:GetChildren())

                        while true do
                            local v28

                            v27, v28 = v25(v26, v27)

                            if v27 == nil then
                                break
                            end
                            if v28:IsA('BasePart') and (_HumanoidRootPart.Position - v13.Position).Magnitude <= 60 then
                                u17[#u17 + 1] = {v22, v28}
                            end
                        end
                    end
                end
            end

            local _Tool = _Character:FindFirstChildOfClass('Tool')

            if #u17 > 0 and (_Tool and (_Tool:GetAttribute('WeaponType') == 'Melee' or _Tool:GetAttribute('WeaponType') == 'Sword')) then
                pcall(function()
                    require(game.ReplicatedStorage.Modules.Net):RemoteEvent('RegisterHit', true)
                    game.ReplicatedStorage.Modules.Net['RE/RegisterAttack']:FireServer()

                    local _Head = u17[1][1]:FindFirstChild('Head')

                    if _Head then
                        game.ReplicatedStorage.Modules.Net['RE/RegisterHit']:FireServer(_Head, u17, {}, tostring(game.Players.LocalPlayer.UserId):sub(2, 4) .. tostring(coroutine.running()):sub(11, 15))
                        safeCloneRef(u4):FireServer(string.gsub('RE/RegisterHit', '.', function(p31)
                            return string.char(bit32.bxor(string.byte(p31), math.floor(workspace:GetServerTimeNow() / 10 % 10) + 1))
                        end), bit32.bxor(u5 + 909090, game.ReplicatedStorage.Modules.Net.seed:InvokeServer() * 2), _Head, u17)
                    end
                end)
            end
        end
    end
end)
v496:AddToggle({
    Name = "Bring Mob",
    Description = "",
    Default = true,
    Callback = function(v1165)
        _G.BringMonster = v1165
        StopTween(_G.BringMonster)
    end
})
spawn(function()
    while task.wait() do
        pcall(function()
            CheckQuest()
            for _, v1167 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                if _G.BringMonster and (StartBring and v1167.Name == MonFarm or v1167.Name == Mon and v1167:FindFirstChild("Humanoid") and v1167:FindFirstChild("HumanoidRootPart") and v1167.Humanoid.Health > 0 and (v1167.HumanoidRootPart.Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 320) then
                    if v1167.Name == "Factory Staff" then
                        if (v1167.HumanoidRootPart.Position - PosMon.Position).Magnitude <= 250 then
                            v1167.Head.CanCollide = false
                            v1167.HumanoidRootPart.CanCollide = false
                            v1167.HumanoidRootPart.Size = Vector3.new(60, 60, 60)
                            v1167.HumanoidRootPart.CFrame = PosMon
                            if v1167.Humanoid:FindFirstChild("Animator") then
                                v1167.Humanoid.Animator:Destroy()
                            end
                            safeSetHidden(game:GetService("Players").LocalPlayer, "SimulationRadius", math.huge)
                        end
                    elseif (v1167.Name == MonFarm or v1167.Name == Mon) and (v1167.HumanoidRootPart.Position - PosMon.Position).Magnitude <= 320 then
                        v1167.HumanoidRootPart.Size = Vector3.new(60, 60, 60)
                        v1167.HumanoidRootPart.CFrame = PosMon
                        v1167.HumanoidRootPart.CanCollide = false
                        v1167.Head.CanCollide = false
                        if v1167.Humanoid:FindFirstChild("Animator") then
                            v1167.Humanoid.Animator:Destroy()
                        end
                        safeSetHidden(game.Players.LocalPlayer, "SimulationRadius", math.huge)
                    end
                end
            end
        end)
    end
end)
function InMyNetWork(v1168)
    if not isnetworkowner then
        if (v1168.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 320 then
            return false
        else
            return true
        end
    else
        return isnetworkowner(v1168)
    end
end
local Players = game:GetService("Players")
local l_LocalPlayer_18 = Players.LocalPlayer

-- arquivos de save
local SPEED_SAVE_FILE = "walkspeed_save.txt"
local JUMP_SAVE_FILE = "jump_save.txt"

-- carrega valores salvos
if safeIsFile(SPEED_SAVE_FILE) then
	getgenv and getgenv() or _G)WalkSpeedValue = tonumber(safeReadFile(SPEED_SAVE_FILE)) or 58
else
	getgenv and getgenv() or _G)WalkSpeedValue = 58
end

if safeIsFile(JUMP_SAVE_FILE) then
	getgenv and getgenv() or _G)JumpValue = tonumber(safeReadFile(JUMP_SAVE_FILE)) or 58
else
	getgenv and getgenv() or _G)JumpValue = 58
end

local function v1135(v1133)
	local v1134 = v1133:WaitForChild("Humanoid", 5)
	if v1134 then
		v1134.WalkSpeed = getgenv and getgenv() or _G)WalkSpeedValue
		v1134.JumpPower = getgenv and getgenv() or _G)JumpValue

		v1134:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
			v1134.WalkSpeed = getgenv and getgenv() or _G)WalkSpeedValue
		end)

		v1134:GetPropertyChangedSignal("JumpPower"):Connect(function()
			v1134.JumpPower = getgenv and getgenv() or _G)JumpValue
		end)
	end
end

l_LocalPlayer_18.CharacterAdded:Connect(function(v1136)
	v1135(v1136)
end)

if l_LocalPlayer_18.Character then
	v1135(l_LocalPlayer_18.Character)
end


v496:AddToggle({
    Title = "Auto Active Race V3",
    Description = "",
    Value = false,
    Callback = function(v1171)
        _G.AutoRaceV3 = v1171
    end
})
spawn(function()
    while wait() do
        pcall(function()
            if _G.AutoRaceV3 then
                game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility")
            end
        end)
    end
end)
_G.AutoRaceV4 = false

v496:AddToggle({
    Title = "Auto Active Race V4",
    Description = "",
    Value = false,
    Callback = function(state)
        _G.AutoRaceV4 = state
    end
})

spawn(function()
    while task.wait(0.5) do
        if _G.AutoRaceV4 then
            pcall(function()

                local player = game.Players.LocalPlayer
                local char = player.Character
                if not char then return end

                local energy = char:FindFirstChild("RaceEnergy")
                local transformed = char:FindFirstChild("RaceTransformed")

                if energy and transformed then
                    if energy.Value >= 1 and not transformed.Value then
                        
                        local vim = game:GetService("VirtualInputManager")
                        vim:SendKeyEvent(true, Enum.KeyCode.Y, false, game)
                        task.wait(0.1)
                        vim:SendKeyEvent(false, Enum.KeyCode.Y, false, game)

                        task.wait(5)
                    end
                end

            end)
        end
    end
end)

_G.WalkWater = true

spawn(function()
    while task.wait() do
        pcall(function()
            if not _G.WalkWater then
                game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
            else
                game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
            end
        end)
    end
end)

local Lighting = game:GetService("Lighting")
local FULLBRIGHT_SAVE_FILE = "fullbright_save.txt"

-- Salvar valores originais
local OriginalLighting = {
	Ambient = Lighting.Ambient,
	ColorShift_Bottom = Lighting.ColorShift_Bottom,
	ColorShift_Top = Lighting.ColorShift_Top,
	Brightness = Lighting.Brightness,
	GlobalShadows = Lighting.GlobalShadows
}

local function ApplyFullBright(state)
	if state then
		Lighting.Ambient = Color3.new(1, 1, 1)
		Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
		Lighting.ColorShift_Top = Color3.new(1, 1, 1)
		Lighting.Brightness = 3
		Lighting.GlobalShadows = false
	else
		-- Restaurar original
		Lighting.Ambient = OriginalLighting.Ambient
		Lighting.ColorShift_Bottom = OriginalLighting.ColorShift_Bottom
		Lighting.ColorShift_Top = OriginalLighting.ColorShift_Top
		Lighting.Brightness = OriginalLighting.Brightness
		Lighting.GlobalShadows = OriginalLighting.GlobalShadows
	end
end

local FullBrightEnabled = false

if safeIsFile(FULLBRIGHT_SAVE_FILE) then
	FullBrightEnabled = safeReadFile(FULLBRIGHT_SAVE_FILE) == "true"
else
	safeWriteFile(FULLBRIGHT_SAVE_FILE, "false")
end

ApplyFullBright(FullBrightEnabled)

v496:AddButton({
   Title = "Remove Sky Fog",
   Description = "",
   Callback = function()
    if Lighting:FindFirstChild("LightingLayers") then Lighting.LightingLayers:Destroy() end
    if Lighting:FindFirstChild("SeaTerrorCC") then Lighting.SeaTerrorCC:Destroy() end
    if Lighting:FindFirstChild("FantasySky") then Lighting.FantasySky:Destroy() end
end
})
v496:AddButton({
    Title = "Join Pirates Team",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
    end
})
v496:AddButton({
    Title = "Join Marines Team",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetTeam", "Marines")
    end
})
v496:AddButton({
    Title = "Open Title Name",
    Callback = function()
        local v1209 = {[1] = "getTitles"}
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(v1209))
        game.Players.localPlayer.PlayerGui.Main.Titles.Visible = true
    end
})

v496:AddButton({
	Name = "FPS Boost",
	Callback = function()
		for _, v in ipairs(game:GetDescendants()) do
			if v:IsA("BasePart") then
				v.Material = Enum.Material.SmoothPlastic
				v.Reflectance = 0
			elseif v:IsA("Decal") or v:IsA("Texture") then
				v:Destroy()
			elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then
				v.Enabled = false
			elseif v:IsA("Lighting") then
				v.GlobalShadows = false
				v.FogEnd = 1e10
				v.Brightness = 0
			end
		end
		safeSetFpsCap(60)
	end
})

v496:AddButton({
    Title = "Rejoin Server",
    Callback = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, game:GetService("Players").LocalPlayer)
    end
})
v496:AddButton({Title = "Server Hop", Callback = function()
    Hop()
end})

print("--[[Hop Server If You Meet Game Admin]]--")

local Admins = {
    red_game43 = true,
    rip_indra = true,
    Axiore = true,
    Polkster = true,
    wenlocktoad = true,
    Daigrock = true,
    toilamvidamme = true,
    oofficialnoobie = true,
    Uzoth = true,
    Azarth = true,
    arlthmetic = true,
    Death_King = true,
    Lunoven = true,
    TheGreateAced = true,
    rip_fud = true,
    drip_mama = true,
    layandikit12 = true,
    Hingoi = true,
}

task.spawn(function()
    while task.wait(1) do
        for _, player in pairs(game.Players:GetPlayers()) do
            if Admins[player.Name] then
                Hop()
                break
            end
        end
    end
end)

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local Player = Players.LocalPlayer
local PlaceId = game.PlaceId
local JobId = game.JobId

_G.AutoRejoin30m = false
local RejoinRunning = false

-- ===== PEGAR SERVIDOR DIFERENTE =====
function GetNewServer()
    local Servers = {}
    
    local req = game:HttpGet(
        "https://games.roblox.com/v1/games/"..PlaceId.."/servers/Public?sortOrder=Asc&limit=100"
    )
    
    local data = HttpService:JSONDecode(req)

    for _, server in pairs(data.data) do
        if server.playing < server.maxPlayers and server.id ~= JobId then
            table.insert(Servers, server.id)
        end
    end

    if #Servers > 0 then
        return Servers[math.random(1, #Servers)]
    end
end

-- ===== TOGGLE REDZLIB =====
v496:AddToggle({
    Name = "Anti-reset",
    Description = "Server hop every 30 minutes",
    Default = false,
    Callback = function(Value)
        _G.AutoRejoin30m = Value
        
        if Value and not RejoinRunning then
            RejoinRunning = true
            
            task.spawn(function()
                while _G.AutoRejoin30m do
                    task.wait(1800) -- 30 minutos
                    
                    if not _G.AutoRejoin30m then break end
                    
                    local NewServer = GetNewServer()
                    
                    if NewServer then
                        TeleportService:TeleportToPlaceInstance(PlaceId, NewServer, Player)
                    else
                        TeleportService:Teleport(PlaceId, Player)
                    end
                end
                
                RejoinRunning = false
            end)
        end
    end
})

return redzlib