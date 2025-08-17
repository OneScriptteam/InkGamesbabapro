-- OneScript | Ink Game - Minimal GUI (single file)
-- No external requests. Works in most executors (Xeno, etc.)

-- === safe parent helpers ===
local function get_ui_parent()
    local s,gui = pcall(function()
        if gethui then return gethui() end
        if syn and syn.protect_gui then
            local cg = Instance.new("ScreenGui")
            syn.protect_gui(cg)
            cg.Parent = game:GetService("CoreGui")
            return cg
        end
        return game:GetService("CoreGui")
    end)
    if s and gui then return gui end
    local pg = game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not pg then
        pg = Instance.new("PlayerGui")
        pg.ResetOnSpawn = false
        pg.Parent = game:GetService("Players").LocalPlayer
    end
    return pg
end

-- eskiyi temizle
for _,g in ipairs((game:GetService("CoreGui"):GetChildren())) do
    if g.Name == "OneScript_UI" then g:Destroy() end
end
local pgui = game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui")
if pgui then
    local old = pgui:FindFirstChild("OneScript_UI")
    if old then old:Destroy() end
end

-- === root ===
local RootIsStandalone = false
local parent = get_ui_parent()
local root = parent:IsA("ScreenGui") and parent or Instance.new("ScreenGui")
if not parent:IsA("ScreenGui") then
    RootIsStandalone = true
    root.IgnoreGuiInset = true
    root.ZIndexBehavior = Enum.ZIndexBehavior.Global
    root.ResetOnSpawn = false
    root.Name = "OneScript_UI"
    root.Parent = parent
else
    root = Instance.new("ScreenGui")
    root.IgnoreGuiInset = true
    root.ZIndexBehavior = Enum.ZIndexBehavior.Global
    root.ResetOnSpawn = false
    root.Name = "OneScript_UI"
    root.Parent = parent
end

-- === main window ===
local Window = Instance.new("Frame")
Window.Name = "Window"
Window.Size = UDim2.fromOffset(560, 340)
Window.Position = UDim2.fromScale(0.5, 0.5)
Window.AnchorPoint = Vector2.new(0.5, 0.5)
Window.BackgroundColor3 = Color3.fromRGB(22, 22, 26)

local UICorner = Instance.new("UICorner", Window)
UICorner.CornerRadius = UDim.new(0, 12)

local UIStroke = Instance.new("UIStroke", Window)
UIStroke.Thickness = 1
UIStroke.Color = Color3.fromRGB(65, 65, 75)

-- subtle shadow
local Shadow = Instance.new("ImageLabel")
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://1316045217"
Shadow.ImageColor3 = Color3.fromRGB(0,0,0)
Shadow.ImageTransparency = 0.35
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(10,10,118,118)
Shadow.Size = UDim2.new(1, 40, 1, 40)
Shadow.Position = UDim2.fromOffset(-20, -20)
Shadow.ZIndex = 0
Shadow.Parent = Window

Window.Parent = root
Window.Active = true
Window.Draggable = true

-- === title bar ===
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Parent = Window
TitleBar.Size = UDim2.new(1, 0, 0, 44)
TitleBar.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 12)
local tbStroke = Instance.new("UIStroke", TitleBar)
tbStroke.Color = Color3.fromRGB(80,80,92)
tbStroke.Thickness = 1

local Title = Instance.new("TextLabel")
Title.Parent = TitleBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.fromOffset(16, 0)
Title.Size = UDim2.new(1, -120, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "OneScript | Ink Game"
Title.TextColor3 = Color3.fromRGB(235,235,245)
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left

local SubTitle = Instance.new("TextLabel")
SubTitle.Parent = TitleBar
SubTitle.BackgroundTransparency = 1
SubTitle.Position = UDim2.fromOffset(16, 22)
SubTitle.Size = UDim2.new(1, -120, 0, 20)
SubTitle.Font = Enum.Font.Gotham
SubTitle.Text = "Lightweight Menu • RightShift to toggle"
SubTitle.TextColor3 = Color3.fromRGB(150,150,165)
SubTitle.TextSize = 12
SubTitle.TextXAlignment = Enum.TextXAlignment.Left

-- buttons (minimize/close)
local BtnClose = Instance.new("TextButton")
BtnClose.Parent = TitleBar
BtnClose.Size = UDim2.fromOffset(28, 28)
BtnClose.Position = UDim2.new(1, -36, 0, 8)
BtnClose.Text = "✕"
BtnClose.Font = Enum.Font.GothamBold
BtnClose.TextSize = 14
BtnClose.TextColor3 = Color3.fromRGB(230,230,235)
BtnClose.BackgroundColor3 = Color3.fromRGB(46, 46, 56)
Instance.new("UICorner", BtnClose).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", BtnClose).Color = Color3.fromRGB(70,70,80)

local BtnMini = BtnClose:Clone()
BtnMini.Parent = TitleBar
BtnMini.Position = UDim2.new(1, -72, 0, 8)
BtnMini.Text = "—"

BtnClose.MouseButton1Click:Connect(function()
    root.Enabled = false
end)
local Minimized = false
BtnMini.MouseButton1Click:Connect(function()
    Minimized = not Minimized
    for _,v in ipairs(Window:GetChildren()) do
        if v ~= TitleBar and v:IsA("GuiObject") then v.Visible = not Minimized end
    end
    SubTitle.Text = Minimized and "Minimized" or "Lightweight Menu • RightShift to toggle"
    Window.Size = Minimized and UDim2.fromOffset(560, 60) or UDim2.fromOffset(560, 340)
end)

-- === layout: left tabs + right content ===
local Body = Instance.new("Frame", Window)
Body.BackgroundTransparency = 1
Body.Position = UDim2.fromOffset(0, 44)
Body.Size = UDim2.new(1, 0, 1, -44)

local Left = Instance.new("Frame", Body)
Left.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
Left.Position = UDim2.fromOffset(0, 0)
Left.Size = UDim2.new(0, 160, 1, 0)
Instance.new("UICorner", Left).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", Left).Color = Color3.fromRGB(70,70,80)

local Right = Instance.new("Frame", Body)
Right.BackgroundColor3 = Color3.fromRGB(24,24,29)
Right.Position = UDim2.fromOffset(170, 0)
Right.Size = UDim2.new(1, -180, 1, -10)
Right.Name = "Content"
Instance.new("UICorner", Right).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", Right).Color = Color3.fromRGB(60,60,72)

local TabList = Instance.new("UIListLayout", Left)
TabList.Padding = UDim.new(0, 8)
TabList.FillDirection = Enum.FillDirection.Vertical
TabList.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabList.VerticalAlignment = Enum.VerticalAlignment.Top
local Pad = Instance.new("UIPadding", Left)
Pad.PaddingTop = UDim.new(0, 10)

-- === tiny ui lib ===
local Tabs = {}
local function create_tab(name)
    local btn = Instance.new("TextButton")
    btn.Parent = Left
    btn.Size = UDim2.fromOffset(140, 36)
    btn.Text = name
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.TextColor3 = Color3.fromRGB(220,220,230)
    btn.BackgroundColor3 = Color3.fromRGB(46,46,56)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
    local s = Instance.new("UIStroke", btn); s.Color = Color3.fromRGB(70,70,82)

    local page = Instance.new("ScrollingFrame")
    page.Name = name .. "_Page"
    page.Parent = Right
    page.Size = UDim2.new(1, -16, 1, -16)
    page.Position = UDim2.fromOffset(8, 8)
    page.BackgroundTransparency = 1
    page.CanvasSize = UDim2.new(0,0,0,0)
    page.ScrollBarThickness = 4
    page.Visible = false

    local layout = Instance.new("UIListLayout", page)
    layout.Padding = UDim.new(0, 8)
    layout.FillDirection = Enum.FillDirection.Vertical
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    layout.VerticalAlignment = Enum.VerticalAlignment.Top

    local padding = Instance.new("UIPadding", page)
    padding.PaddingTop = UDim.new(0, 8)
    padding.PaddingLeft = UDim.new(0, 8)
    padding.PaddingRight = UDim.new(0, 8)
    padding.PaddingBottom = UDim.new(0, 8)

    local function show()
        for _,pg in ipairs(Right:GetChildren()) do
            if pg:IsA("ScrollingFrame") then pg.Visible = false end
        end
        page.Visible = true
        for _,b in ipairs(Left:GetChildren()) do
            if b:IsA("TextButton") then b.BackgroundColor3 = Color3.fromRGB(46,46,56) end
        end
        btn.BackgroundColor3 = Color3.fromRGB(70,70,90)
    end

    btn.MouseButton1Click:Connect(show)

    Tabs[name] = {
        Button = btn,
        Page = page,
        Show = show,
        AddButton = function(self, text, callback)
            local b = Instance.new("TextButton")
            b.Size = UDim2.fromOffset(220, 36)
            b.Text = text
            b.Font = Enum.Font.Gotham
            b.TextSize = 14
            b.TextColor3 = Color3.fromRGB(230,230,236)
            b.BackgroundColor3 = Color3.fromRGB(36,36,44)
            Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
            Instance.new("UIStroke", b).Color = Color3.fromRGB(60,60,72)
            b.Parent = page
            b.MouseButton1Click:Connect(function()
                local ok,err = pcall(callback)
                if not ok then
                    game:GetService("StarterGui"):SetCore("SendNotification", {
                        Title = "OneScript",
                        Text = "Hata: "..tostring(err),
                        Duration = 5
                    })
                end
            end)
            page.CanvasSize = UDim2.new(0,0,0, page.UIListLayout.AbsoluteContentSize.Y + 20)
            return b
        end,
        AddToggle = function(self, text, default, onChanged)
            local holder = Instance.new("Frame")
            holder.Size = UDim2.fromOffset(320, 36)
            holder.BackgroundColor3 = Color3.fromRGB(32,32,40)
            Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 8)
            Instance.new("UIStroke", holder).Color = Color3.fromRGB(60,60,72)
            holder.Parent = page

            local lbl = Instance.new("TextLabel")
            lbl.BackgroundTransparency = 1
            lbl.Size = UDim2.new(1, -60, 1, 0)
            lbl.Position = UDim2.fromOffset(10,0)
            lbl.Font = Enum.Font.Gotham
            lbl.TextSize = 14
            lbl.TextColor3 = Color3.fromRGB(225,225,235)
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Text = text
            lbl.Parent = holder

            local t = Instance.new("TextButton")
            t.Parent = holder
            t.Size = UDim2.fromOffset(48, 24)
            t.Position = UDim2.new(1, -58, 0.5, -12)
            t.BackgroundColor3 = Color3.fromRGB(60,60,72)
            Instance.new("UICorner", t).CornerRadius = UDim.new(1, 0)

            local knob = Instance.new("Frame", t)
            knob.Size = UDim2.fromOffset(20, 20)
            knob.Position = UDim2.fromOffset(2, 2)
            knob.BackgroundColor3 = Color3.fromRGB(200,200,210)
            Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

            local state = not not default
            local function render()
                t.BackgroundColor3 = state and Color3.fromRGB(100,110,255) or Color3.fromRGB(60,60,72)
                knob.Position = state and UDim2.fromOffset(26,2) or UDim2.fromOffset(2,2)
            end
            render()

            t.MouseButton1Click:Connect(function()
                state = not state
                render()
                if onChanged then
                    local ok,err = pcall(onChanged, state)
                    if not ok then
                        game:GetService("StarterGui"):SetCore("SendNotification", {
                            Title = "OneScript",
                            Text = "Toggle hatası: "..tostring(err),
                            Duration = 5
                        })
                    end
                end
            end)

            page.CanvasSize = UDim2.new(0,0,0, page.UIListLayout.AbsoluteContentSize.Y + 20)
            return setmetatable({}, {__index = {
                Set = function(_,v) state=v; render(); if onChanged then onChanged(state) end end,
                Get = function() return state end
            }})
        end
    }
    return Tabs[name]
end

-- === tabs & sample controls ===
local home = create_tab("Home")
home:Show()
home:AddButton("Selamla", function()
    print("[OneScript] Merhaba! GUI çalışıyor.")
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "OneScript | Ink Game",
        Text = "GUI başarıyla açıldı!",
        Duration = 4
    })
end)

local actions = create_tab("Actions")
actions:AddButton("Örnek Aksiyon", function()
    -- buraya kendi fonksiyonunu ekle
    print("[OneScript] Ornek aksiyon çalıştı.")
end)
local t1 = actions:AddToggle("Örnek Toggle", false, function(on)
    print("[OneScript] Toggle durumu:", on)
end)

local about = create_tab("About")
about:AddButton("Bilgi", function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "OneScript",
        Text  = "Temiz GUI • Sağ Shift ile görünür/gizli.",
        Duration = 5
    })
end)

-- === toggle key ===
local UIS = game:GetService("UserInputService")
UIS.InputBegan:Connect(function(io, gp)
    if gp then return end
    if io.KeyCode == Enum.KeyCode.RightShift then
        root.Enabled = not root.Enabled
    end
end)
