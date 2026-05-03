local plr = game.Players.LocalPlayer
local rs = game:GetService("RunService")
local uis = game:GetService("UserInputService")
local tws = game:GetService("TweenService")
local hs = game:GetService("HttpService")
local cg = game:GetService("CoreGui")

task.wait(2)

-- Xóa UI cũ
for _,v in pairs(cg:GetChildren()) do
    if v.Name:find("Sh1ne") then v:Destroy() end
end

-- ==============================
--  KEY SYSTEM (GIỐNG ẢNH)
-- ==============================
local function KeySystem()
    local g = Instance.new("ScreenGui",cg); g.Name = "Sh1neKeySys"
    local f = Instance.new("Frame",g)
    f.Size = UDim2.new(0,500,0,380); f.Position = UDim2.new(0.5,-250,0.5,-190)
    f.BackgroundColor3 = Color3.fromRGB(15,15,25); f.BorderSizePixel = 0
    Instance.new("UICorner",f).CornerRadius = UDim.new(0,12)
    Instance.new("UIStroke",f).Color = Color3.fromRGB(255,0,255); Instance.new("UIStroke",f).Thickness = 2

    -- Tiêu đề
    local t = Instance.new("TextLabel",f)
    t.Size = UDim2.new(1,0,0,40); t.Position = UDim2.new(0,0,0,10)
    t.BackgroundTransparency = 1; t.Text = "🔑 Sh1ne Key System"
    t.TextColor3 = Color3.fromRGB(0,255,255); t.Font = Enum.Font.GothamBold; t.TextSize = 20

    -- BÊN TRÁI
    local L = Instance.new("Frame",f)
    L.Size = UDim2.new(0.55,-15,1,-60); L.Position = UDim2.new(0,5,0,55)
    L.BackgroundColor3 = Color3.fromRGB(20,20,30); L.BorderSizePixel = 0
    Instance.new("UICorner",L).CornerRadius = UDim.new(0,10)

    local lt = Instance.new("TextLabel",L)
    lt.Size = UDim2.new(1,-20,0,25); lt.Position = UDim2.new(0,10,0,15)
    lt.BackgroundTransparency = 1; lt.Text = "📝 Nhập mã kích hoạt:"
    lt.TextColor3 = Color3.fromRGB(200,200,200); lt.Font = Enum.Font.GothamBold; lt.TextSize = 14
    lt.TextXAlignment = Enum.TextXAlignment.Left

    local tb = Instance.new("TextBox",L)
    tb.Size = UDim2.new(1,-20,0,40); tb.Position = UDim2.new(0,10,0,50)
    tb.PlaceholderText = "VD: Sh1ne-xxxxxxxx!!-XXXX"
    tb.Text = ""; tb.TextColor3 = Color3.fromRGB(255,255,255)
    tb.BackgroundColor3 = Color3.fromRGB(25,25,35); tb.Font = Enum.Font.Code; tb.TextSize = 13
    tb.ClearTextOnFocus = false
    Instance.new("UICorner",tb).CornerRadius = UDim.new(0,6)
    Instance.new("UIStroke",tb).Color = Color3.fromRGB(0,255,255); Instance.new("UIStroke",tb).Thickness = 1

    local cb = Instance.new("TextButton",L)
    cb.Size = UDim2.new(1,-20,0,30); cb.Position = UDim2.new(0,10,0,100)
    cb.Text = " ☐ Lưu key trong 48 giờ"; cb.TextColor3 = Color3.fromRGB(180,180,180)
    cb.BackgroundTransparency = 1; cb.Font = Enum.Font.Gotham; cb.TextSize = 13
    cb.TextXAlignment = Enum.TextXAlignment.Left; cb.AutoButtonColor = false
    local sv = false
    cb.MouseButton1Click:Connect(function()
        sv = not sv
        cb.Text = sv and " ☑ Lưu key trong 48 giờ" or " ☐ Lưu key trong 48 giờ"
        cb.TextColor3 = sv and Color3.fromRGB(0,255,150) or Color3.fromRGB(180,180,180)
    end)

    local ub = Instance.new("TextButton",L)
    ub.Size = UDim2.new(1,-20,0,45); ub.Position = UDim2.new(0,10,0,145)
    ub.Text = "🔓 UNLOCK"; ub.TextColor3 = Color3.fromRGB(0,0,0)
    ub.BackgroundColor3 = Color3.fromRGB(0,255,200); ub.Font = Enum.Font.GothamBold; ub.TextSize = 18
    ub.AutoButtonColor = false
    Instance.new("UICorner",ub).CornerRadius = UDim.new(0,10)

    local sl = Instance.new("TextLabel",L)
    sl.Size = UDim2.new(1,-20,0,50); sl.Position = UDim2.new(0,10,0,200)
    sl.BackgroundTransparency = 1; sl.Text = ""
    sl.TextColor3 = Color3.fromRGB(255,100,100); sl.Font = Enum.Font.Gotham; sl.TextSize = 12; sl.TextWrapped = true

    local dl = Instance.new("TextButton",L)
    dl.Size = UDim2.new(1,-20,0,28); dl.Position = UDim2.new(0,10,0,260)
    dl.Text = "🗑️ Xóa key đã lưu"; dl.TextColor3 = Color3.fromRGB(255,100,100)
    dl.BackgroundTransparency = 1; dl.Font = Enum.Font.Gotham; dl.TextSize = 12; dl.AutoButtonColor = false
    dl.MouseButton1Click:Connect(function()
        local s = game:GetService("ReplicatedStorage"):FindFirstChild("Sh1neKey")
        if s then s:Destroy() end
        sl.Text = "✅ Đã xóa key!"; sl.TextColor3 = Color3.fromRGB(255,200,0)
        task.wait(2); sl.Text = ""
    end)

    -- BÊN PHẢI
    local R = Instance.new("Frame",f)
    R.Size = UDim2.new(0.4,-10,1,-60); R.Position = UDim2.new(0.58,5,0,55)
    R.BackgroundColor3 = Color3.fromRGB(20,20,30); R.BorderSizePixel = 0
    Instance.new("UICorner",R).CornerRadius = UDim.new(0,10)
    Instance.new("UIStroke",R).Color = Color3.fromRGB(50,50,70); Instance.new("UIStroke",R).Thickness = 1

    local ad = Instance.new("Frame",R)
    ad.Size = UDim2.new(1,0,0,25); ad.BackgroundColor3 = Color3.fromRGB(30,30,40)
    ad.BorderSizePixel = 0
    Instance.new("TextLabel",ad).Text = "🔒 sh1ne-key.pages.dev/getkey"
    Instance.new("TextLabel",ad).Size = UDim2.new(1,-10,1,0); Instance.new("TextLabel",ad).Position = UDim2.new(0,10,0,0)
    Instance.new("TextLabel",ad).BackgroundTransparency = 1; Instance.new("TextLabel",ad).TextColor3 = Color3.fromRGB(150,150,150)
    Instance.new("TextLabel",ad).Font = Enum.Font.Code; Instance.new("TextLabel",ad).TextSize = 11
    Instance.new("TextLabel",ad).TextXAlignment = Enum.TextXAlignment.Left

    local wc = Instance.new("ScrollingFrame",R)
    wc.Size = UDim2.new(1,-20,1,-45); wc.Position = UDim2.new(0,10,0,35)
    wc.BackgroundTransparency = 1; wc.BorderSizePixel = 0
    wc.ScrollBarThickness = 3; wc.ScrollBarImageColor3 = Color3.fromRGB(0,255,255)
    wc.CanvasSize = UDim2.new(0,0,0,350)

    local wl = Instance.new("UIListLayout",wc)
    wl.Padding = UDim.new(0,10); wl.HorizontalAlignment = Enum.HorizontalAlignment.Center

    local wt = Instance.new("TextLabel",wc)
    wt.Size = UDim2.new(1,0,0,30); wt.BackgroundTransparency = 1
    wt.Text = "🌟 Sh1ne Key Generator"; wt.TextColor3 = Color3.fromRGB(0,255,255)
    wt.Font = Enum.Font.GothamBold; wt.TextSize = 18

    local wd = Instance.new("TextLabel",wc)
    wd.Size = UDim2.new(1,-20,0,55); wd.BackgroundTransparency = 1
    wd.Text = "Key mặc định: KHÔNG có\nKey web: Sh1ne-XXXXXXXX!!-XXXX\n\nKey có hiệu lực 48 giờ nếu lưu."
    wd.TextColor3 = Color3.fromRGB(180,180,180); wd.Font = Enum.Font.Gotham; wd.TextSize = 12
    wd.TextWrapped = true; wd.TextXAlignment = Enum.TextXAlignment.Left

    local gkb = Instance.new("TextButton",wc)
    gkb.Size = UDim2.new(0.85,0,0,38); gkb.Text = "🎫 LẤY KEY MỚI"
    gkb.TextColor3 = Color3.fromRGB(0,0,0); gkb.BackgroundColor3 = Color3.fromRGB(255,200,0)
    gkb.Font = Enum.Font.GothamBold; gkb.TextSize = 14; gkb.AutoButtonColor = false
    Instance.new("UICorner",gkb).CornerRadius = UDim.new(0,6)

    local gkl = Instance.new("TextLabel",wc)
    gkl.Size = UDim2.new(1,0,0,45); gkl.BackgroundColor3 = Color3.fromRGB(0,0,0)
    gkl.BackgroundTransparency = 0.7; gkl.Text = "KEY: --------"
    gkl.TextColor3 = Color3.fromRGB(100,100,100); gkl.Font = Enum.Font.Code; gkl.TextSize = 16
    gkl.TextWrapped = true
    Instance.new("UICorner",gkl).CornerRadius = UDim.new(0,6)

    local cpk = Instance.new("TextButton",wc)
    cpk.Size = UDim2.new(0.7,0,0,32); cpk.Text = "📋 COPY KEY"
    cpk.TextColor3 = Color3.fromRGB(255,255,255); cpk.BackgroundColor3 = Color3.fromRGB(0,150,255)
    cpk.Font = Enum.Font.GothamBold; cpk.TextSize = 13; cpk.AutoButtonColor = false
    Instance.new("UICorner",cpk).CornerRadius = UDim.new(0,6)

    local cs = Instance.new("TextLabel",wc)
    cs.Size = UDim2.new(1,0,0,20); cs.BackgroundTransparency = 1; cs.Text = ""
    cs.TextColor3 = Color3.fromRGB(0,255,150); cs.Font = Enum.Font.Gotham; cs.TextSize = 11

    local ck = ""
    local function gk()
        local ch = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
        local sp = "!@#$%^&*_-+=."
        local ts = tostring(os.time()):sub(-4)
        local k = "Sh1ne-"
        for i=1,8 do k = k .. ch:sub(math.random(1,#ch), math.random(1,#ch)) end
        k = k .. sp:sub(math.random(1,#sp), math.random(1,#sp))
        k = k .. sp:sub(math.random(1,#sp), math.random(1,#sp))
        k = k .. "-" .. ts
        return k
    end

    gkb.MouseButton1Click:Connect(function()
        ck = gk()
        gkl.Text = "KEY: " .. ck; gkl.TextColor3 = Color3.fromRGB(0,255,150)
        gkb.Text = "✅ ĐÃ TẠO!"; gkb.BackgroundColor3 = Color3.fromRGB(0,255,100)
        pcall(function() setclipboard(ck) end); cs.Text = "✅ Key đã được copy!"
        task.wait(2); gkb.Text = "🎫 LẤY KEY MỚI"; gkb.BackgroundColor3 = Color3.fromRGB(255,200,0)
        task.wait(2); cs.Text = ""
    end)

    cpk.MouseButton1Click:Connect(function()
        if ck == "" then cs.Text = "⚠️ Hãy tạo key trước!"; task.wait(2); cs.Text = ""; return end
        tb.Text = ck; cs.Text = "✅ Đã dán key vào ô nhập!"; task.wait(2); cs.Text = ""
    end)

    -- KEY ADMIN ẨN
    local adm = Instance.new("TextLabel",L)
    adm.Size = UDim2.new(1,-20,0,20); adm.Position = UDim2.new(0,10,0,295)
    adm.BackgroundTransparency = 1; adm.Text = "••••••••••••••"; adm.TextColor3 = Color3.fromRGB(50,50,50)
    adm.Font = Enum.Font.Code; adm.TextSize = 13
    local adRev = false
    adm.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then
            adRev = not adRev
            adm.Text = adRev and "RzSh1ne" or "••••••••••••••"
            adm.TextColor3 = adRev and Color3.fromRGB(255,50,50) or Color3.fromRGB(50,50,50)
            if adRev then task.wait(10); adm.Text = "••••••••••••••"; adm.TextColor3 = Color3.fromRGB(50,50,50); adRev = false end
        end
    end)

    local function ul()
        local k = tb.Text:gsub("%s+","")
        if k == "" then sl.Text = "❌ Vui lòng nhập key!"; sl.TextColor3 = Color3.fromRGB(255,100,100); return end
        if k == "RzSh1ne" then
            if sv then
                local s = Instance.new("StringValue",game:GetService("ReplicatedStorage"))
                s.Name = "Sh1neKey"; s.Value = hs:JSONEncode({key=k,exp=os.time()+172800})
            end
            g:Destroy(); MainMenu(); return
        end
        if k:find("^Sh1ne%-") and #k >= 12 then
            if sv then
                local s = Instance.new("StringValue",game:GetService("ReplicatedStorage"))
                s.Name = "Sh1neKey"; s.Value = hs:JSONEncode({key=k,exp=os.time()+172800})
            end
            g:Destroy(); MainMenu(); return
        end
        if k == "Sh1ne" then sl.Text = "❌ Key 'Sh1ne' không dùng được!\nVui lòng lấy key từ web bên phải."
        else sl.Text = "❌ Key không hợp lệ!\nPhải có định dạng: Sh1ne-...!!-XXXX" end
        sl.TextColor3 = Color3.fromRGB(255,100,100)
    end

    ub.MouseButton1Click:Connect(ul)
    tb.FocusLost:Connect(function(ep) if ep then ul() end end)
end

-- ==============================
--  MENU CHÍNH (ANIMATION + ĐẸP)
-- ==============================
function MainMenu()
    for _,v in pairs(cg:GetChildren()) do
        if v.Name:find("Sh1ne") then v:Destroy() end
    end

    local g = Instance.new("ScreenGui",cg); g.Name = "Sh1neMenu"
    local mf = Instance.new("Frame",g)
    mf.Size = UDim2.new(0,0,0,0); mf.Position = UDim2.new(0.5,-250,0.5,-200)
    mf.BackgroundColor3 = Color3.fromRGB(15,5,30); mf.BorderSizePixel = 0; mf.ClipsDescendants = true
    Instance.new("UICorner",mf).CornerRadius = UDim.new(0,15)
    Instance.new("UIStroke",mf).Color = Color3.fromRGB(180,0,255); Instance.new("UIStroke",mf).Thickness = 2.5

    -- NỀN ĐẠI DƯƠNG
    local bg = Instance.new("ImageLabel",mf)
    bg.Size = UDim2.new(1,0,1,0); bg.BackgroundTransparency = 1
    bg.Image = "rbxassetid://8992230221"; bg.ScaleType = Enum.ScaleType.Crop

    local ov = Instance.new("Frame",mf)
    ov.Size = UDim2.new(1,0,1,0); ov.BackgroundColor3 = Color3.fromRGB(0,0,0)
    ov.BackgroundTransparency = 1; ov.BorderSizePixel = 0

    -- Title Bar
    local tb = Instance.new("Frame",mf)
    tb.Size = UDim2.new(1,0,0,50); tb.BackgroundColor3 = Color3.fromRGB(0,0,0)
    tb.BackgroundTransparency = 1; tb.BorderSizePixel = 0

    local tt = Instance.new("TextLabel",tb)
    tt.Size = UDim2.new(1,0,1,0); tt.BackgroundTransparency = 1
    tt.Text = "Sh1ne"; tt.TextColor3 = Color3.fromRGB(255,255,255)
    tt.Font = Enum.Font.GothamBold; tt.TextSize = 22; tt.TextTransparency = 1

    -- ANIMATION
    tws:Create(mf,TweenInfo.new(0.6,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,500,0,400)}):Play()
    task.wait(0.1)
    tws:Create(ov,TweenInfo.new(0.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundTransparency=0.5}):Play()
    tws:Create(tb,TweenInfo.new(0.4,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundTransparency=0.35}):Play()
    tws:Create(tt,TweenInfo.new(0.4,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{TextTransparency=0}):Play()

    -- KÉO THẢ
    local dr,ds,sp = false,nil,nil
    tb.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dr=true;ds=i.Position;sp=mf.Position
        end
    end)
    uis.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dr=false end
    end)
    uis.InputChanged:Connect(function(i)
        if dr and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d=i.Position-ds
            mf.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y)
        end
    end)

    -- TABS
    local tb2 = Instance.new("Frame",mf)
    tb2.Size = UDim2.new(0,130,1,-50); tb2.Position = UDim2.new(0,0,0,50)
    tb2.BackgroundColor3 = Color3.fromRGB(0,0,0); tb2.BackgroundTransparency = 0.45; tb2.BorderSizePixel = 0

    local tc = Instance.new("Frame",mf)
    tc.Size = UDim2.new(1,-130,1,-50); tc.Position = UDim2.new(0,130,0,50)
    tc.BackgroundTransparency = 1

    local tabs = {}
    local pages = {}
    local curTab = nil
    local curPage = nil

    local function AddTab(name,icon)
        local b = Instance.new("TextButton",tb2)
        b.Size = UDim2.new(1,-10,0,40); b.Position = UDim2.new(0,5,0,#tabs*45+10)
        b.Text = "  "..icon.."  "..name; b.TextColor3 = Color3.fromRGB(180,180,180)
        b.BackgroundColor3 = Color3.fromRGB(255,255,255); b.BackgroundTransparency = 0.9
        b.Font = Enum.Font.GothamBold; b.TextSize = 14; b.TextXAlignment = Enum.TextXAlignment.Left
        b.AutoButtonColor = false
        Instance.new("UICorner",b).CornerRadius = UDim.new(0,8)

        local p = Instance.new("ScrollingFrame",tc)
        p.Size = UDim2.new(1,-20,1,-20); p.Position = UDim2.new(0,10,0,10)
        p.BackgroundTransparency = 1; p.BorderSizePixel = 0; p.Visible = false
        p.ScrollBarThickness = 4; p.ScrollBarImageColor3 = Color3.fromRGB(255,215,0)
        p.CanvasSize = UDim2.new(0,0,0,0)
        local pl = Instance.new("UIListLayout",p)
        pl.Padding = UDim.new(0,8); pl.HorizontalAlignment = Enum.HorizontalAlignment.Center
        Instance.new("UIPadding",p).PaddingTop = UDim.new(0,10)

        b.MouseButton1Click:Connect(function()
            if curPage then curPage.Visible = false end
            if curTab then curTab.BackgroundTransparency = 0.9; curTab.TextColor3 = Color3.fromRGB(180,180,180) end
            p.Visible = true; curPage = p
            b.BackgroundTransparency = 0.7; b.TextColor3 = Color3.fromRGB(255,215,0); curTab = b
        end)

        table.insert(tabs,b); table.insert(pages,p)
        return b,p
    end

    local function AddBtn(parent,name,color)
        local b = Instance.new("TextButton",parent)
        b.Size = UDim2.new(1,-20,0,42); b.Text = name
        b.TextColor3 = Color3.fromRGB(255,255,255); b.BackgroundColor3 = Color3.fromRGB(255,255,255)
        b.BackgroundTransparency = 0.85; b.Font = Enum.Font.GothamBold; b.TextSize = 15
        b.AutoButtonColor = false
        Instance.new("UICorner",b).CornerRadius = UDim.new(0,10)
        local s = Instance.new("UIStroke",b); s.Thickness = 1.5; s.Color = color
        return b,s
    end

    -- Tab 1
    local t1,p1 = AddTab("MAIN","🏠")
    p1.Visible = true; curPage = p1; curTab = t1
    t1.BackgroundTransparency = 0.7; t1.TextColor3 = Color3.fromRGB(255,215,0)

    local spd = 16

    -- SPEED INPUT
    local spB,spS = AddBtn(p1,"⚡ SPEED",Color3.fromRGB(0,255,255))
    local spF = Instance.new("Frame",p1)
    spF.Size = UDim2.new(1,-20,0,70); spF.BackgroundColor3 = Color3.fromRGB(255,255,255)
    spF.BackgroundTransparency = 0.8; spF.Visible = false
    Instance.new("UICorner",spF).CornerRadius = UDim.new(0,10)
    Instance.new("UIStroke",spF).Color = Color3.fromRGB(0,255,255); Instance.new("UIStroke",spF).Thickness = 1

    Instance.new("TextLabel",spF).Text = "Nhập tốc độ (ko giới hạn):"
    Instance.new("TextLabel",spF).Size = UDim2.new(1,0,0,20); Instance.new("TextLabel",spF).BackgroundTransparency = 1
    Instance.new("TextLabel",spF).TextColor3 = Color3.fromRGB(220,220,220); Instance.new("TextLabel",spF).Font = Enum.Font.Gotham; Instance.new("TextLabel",spF).TextSize = 13

    local spBox = Instance.new("TextBox",spF)
    spBox.Size = UDim2.new(0.6,0,0,30); spBox.Position = UDim2.new(0.05,0,0.4,0)
    spBox.PlaceholderText = "VD: 50"; spBox.Text = ""; spBox.TextColor3 = Color3.fromRGB(255,255,255)
    spBox.BackgroundColor3 = Color3.fromRGB(40,40,50); spBox.Font = Enum.Font.Gotham; spBox.TextSize = 16
    Instance.new("UICorner",spBox).CornerRadius = UDim.new(0,5)

    local spA = Instance.new("TextButton",spF)
    spA.Size = UDim2.new(0.3,0,0,30); spA.Position = UDim2.new(0.68,0,0.4,0)
    spA.Text = "ÁP DỤNG"; spA.TextColor3 = Color3.fromRGB(0,0,0); spA.BackgroundColor3 = Color3.fromRGB(0,255,200)
    spA.Font = Enum.Font.GothamBold; spA.TextSize = 14; spA.AutoButtonColor = false
    Instance.new("UICorner",spA).CornerRadius = UDim.new(0,5)

    local spVis = false
    spB.MouseButton1Click:Connect(function()
        spVis = not spVis; spF.Visible = spVis
        p1.CanvasSize = spVis and UDim2.new(0,0,0,450) or UDim2.new(0,0,0,0)
        if spVis then spBox:CaptureFocus() end
    end)

    local function applySp()
        local v = tonumber(spBox.Text)
        if v and v>=1 then spd=v
            local c=plr.Character; if c and c:FindFirstChild("Humanoid") then c.Humanoid.WalkSpeed=spd end
            spBox.PlaceholderText = "Đã set: "..spd
        end
    end
    spA.MouseButton1Click:Connect(applySp)
    spBox.FocusLost:Connect(function(ep) if ep then applySp() end end)

    -- XUYÊN TƯỜNG
    local xt = false
    local xB,xS = AddBtn(p1,"🧱 XUYÊN TƯỜNG",Color3.fromRGB(0,255,150))
    xB.MouseButton1Click:Connect(function()
        xt=not xt; xB.Text=xt and "🧱 XUYÊN TƯỜNG (ON)" or "🧱 XUYÊN TƯỜNG"
        xS.Color=xt and Color3.fromRGB(0,255,0) or Color3.fromRGB(0,255,150)
    end)
    rs.Heartbeat:Connect(function()
        if xt and plr.Character then
            for _,p in pairs(plr.Character:GetDescendants()) do
                if p:IsA("BasePart") and p.Name~="HumanoidRootPart" then p.CanCollide=false end
            end
            local rp=plr.Character:FindFirstChild("HumanoidRootPart")
            if rp then rp.CanCollide=true end
        end
    end)

    -- FLY
    local fl,flp,flv,flg = false,nil,nil,nil
    local fB,fS = AddBtn(p1,"🕊️ FLY",Color3.fromRGB(255,150,0))
    fB.MouseButton1Click:Connect(function()
        fl=not fl
        if fl then
            fB.Text="🕊️ FLY (ON)"; fS.Color=Color3.fromRGB(0,255,0)
            local c=plr.Character
            if c then
                local rp=c:FindFirstChild("HumanoidRootPart"); local hu=c:FindFirstChild("Humanoid")
                if rp and hu then
                    for _,v in pairs(rp:GetChildren()) do if v:IsA("BodyVelocity") or v:IsA("BodyGyro") then v:Destroy() end end
                    flg=Instance.new("BodyGyro",rp); flg.MaxTorque=Vector3.new(4e5,4e5,4e5); flg.P=5000; flg.CFrame=rp.CFrame
                    flv=Instance.new("BodyVelocity",rp); flv.MaxForce=Vector3.new(4e5,4e5,4e5)
                    flv.P=5000
                    flv.Velocity=Vector3.zero
                    hu.PlatformStand=true
                    flp=rs.Heartbeat:Connect(function()
                        if not fl then return end
                        local c2=plr.Character; if not c2 then return end
                        local r=c2:FindFirstChild("HumanoidRootPart"); if not r then return end
                        local cam=workspace.CurrentCamera; local md=Vector3.zero; local fs=math.max(spd,1)
                        if uis:IsKeyDown(Enum.KeyCode.W) then md+=cam.CFrame.LookVector end
                        if uis:IsKeyDown(Enum.KeyCode.S) then md-=cam.CFrame.LookVector end
                        if uis:IsKeyDown(Enum.KeyCode.A) then md-=cam.CFrame.RightVector end
                        if uis:IsKeyDown(Enum.KeyCode.D) then md+=cam.CFrame.RightVector end
                        if uis:IsKeyDown(Enum.KeyCode.Space) then md+=Vector3.new(0,1,0) end
                        if uis:IsKeyDown(Enum.KeyCode.LeftShift) then md-=Vector3.new(0,1,0) end
                        if flv and flv.Parent then flv.Velocity=md.Magnitude>0 and md.Unit*fs or Vector3.zero end
                        if flg and flg.Parent then flg.CFrame=cam.CFrame end
                    end)
                end
            end
        else
            fB.Text="🕊️ FLY"; fS.Color=Color3.fromRGB(255,150,0)
            if flp then flp:Disconnect(); flp=nil end
            if flv then flv:Destroy(); flv=nil end
            if flg then flg:Destroy(); flg=nil end
            local c=plr.Character; if c and c:FindFirstChild("Humanoid") then c.Humanoid.PlatformStand=false end
        end
    end)

    -- AUTO JUMP
    local aj,ajp = false,nil
    local aB,aS = AddBtn(p1,"🦘 AUTO JUMP",Color3.fromRGB(0,200,255))
    aB.MouseButton1Click:Connect(function()
        aj=not aj
        if aj then
            aB.Text="🦘 AUTO JUMP (ON)"; aS.Color=Color3.fromRGB(0,255,0)
            local last=0
            ajp=rs.Heartbeat:Connect(function()
                if not aj or os.clock()-last<0.3 then return end
                local c=plr.Character; if c then local h=c:FindFirstChild("Humanoid")
                    if h and h.FloorMaterial~=Enum.Material.Air then h.Jump=true; last=os.clock() end
                end
            end)
        else
            aB.Text="🦘 AUTO JUMP"; aS.Color=Color3.fromRGB(0,200,255)
            if ajp then ajp:Disconnect(); ajp=nil end
        end
    end)

    -- HITBOX
    local hb,hbf,hbp = false,Instance.new("Folder",workspace),nil; hbf.Name="HitVis"
    local hB,hS = AddBtn(p1,"📦 HITBOX",Color3.fromRGB(255,100,255))
    hB.MouseButton1Click:Connect(function()
        hb=not hb
        if hb then
            hB.Text="📦 HITBOX (ON)"; hS.Color=Color3.fromRGB(0,255,0)
            hbp=rs.Heartbeat:Connect(function()
                for _,c in pairs(hbf:GetChildren()) do c:Destroy() end
                for _,o in pairs(workspace:GetDescendants()) do
                    if o:IsA("BasePart") then
                        local n=o.Name:lower()
                        if n=="baseplate" or n=="floor" or n=="ground" or (o.Size.Y<1 and o.Position.Y<2) then continue end
                        local pp=false
                        for _,pl in pairs(game.Players:GetPlayers()) do if pl.Character and o:IsDescendantOf(pl.Character) then pp=true; break end end
                        if not pp then
                            local clr=Color3.fromRGB(0,255,100)
                            if n:find("fence") or n:find("rao") or n:find("wall") then clr=Color3.fromRGB(255,255,0)
                            elseif n:find("cactus") or n:find("spike") or n:find("xuong") then clr=Color3.fromRGB(255,0,0)
                            elseif o.Transparency>=0.8 then clr=Color3.fromRGB(0,150,255) end
                            local bx=Instance.new("BoxHandleAdornment",hbf)
                            bx.Size=o.Size; bx.Adornee=o; bx.AlwaysOnTop=true; bx.Transparency=0.4; bx.Color3=clr
                        end
                    end
                end
            end)
        else
            hB.Text="📦 HITBOX"; hS.Color=Color3.fromRGB(255,100,255)
            if hbp then hbp:Disconnect(); hbp=nil end
            for _,c in pairs(hbf:GetChildren()) do c:Destroy() end
        end
    end)

    -- JUMP BUTTON
    local jb = false
    local jB,jS = AddBtn(p1,"⬆️ JUMP BUTTON",Color3.fromRGB(255,200,0))
    
    local jg = Instance.new("ScreenGui",cg); jg.Name="Sh1neJump"
    local hld = Instance.new("TextButton",jg)
    hld.Size=UDim2.new(0,85,0,85); hld.Position=UDim2.new(0.88,-42,0.8,-42)
    hld.BackgroundColor3=Color3.fromRGB(255,200,0); hld.BackgroundTransparency=0.5
    hld.Text="⬆️\nGIỮ"; hld.TextColor3=Color3.fromRGB(255,255,255)
    hld.Font=Enum.Font.GothamBold; hld.TextSize=15; hld.Visible=false; hld.ZIndex=999
    Instance.new("UICorner",hld).CornerRadius=UDim.new(1,0)
    Instance.new("UIStroke",hld).Color=Color3.fromRGB(255,255,0); Instance.new("UIStroke",hld).Thickness=3

    local hold = false
    hld.MouseButton1Down:Connect(function() hold=true; hld.BackgroundColor3=Color3.fromRGB(0,255,0) end)
    hld.MouseButton1Up:Connect(function() hold=false; hld.BackgroundColor3=Color3.fromRGB(255,200,0) end)
    hld.InputEnded:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
            hold=false; hld.BackgroundColor3=Color3.fromRGB(255,200,0)
        end
    end)

    jB.MouseButton1Click:Connect(function()
        jb=not jb; hld.Visible=jb
        jB.Text=jb and "⬆️ JUMP BUTTON (ON)" or "⬆️ JUMP BUTTON"
        jS.Color=jb and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,200,0)
    end)

    rs.Heartbeat:Connect(function()
        if jb and hold and plr.Character then
            local c=plr.Character; local h=c:FindFirstChild("Humanoid")
            if h and h.FloorMaterial~=Enum.Material.Air then h.Jump=true end
        end
    end)

    -- Tab 2,3,4
    local t2,p2 = AddTab("PLAYER","👤",1)
    AddBtn(p2,"🔜 Coming Soon...",Color3.fromRGB(255,200,0))

    local t3,p3 = AddTab("VISUAL","👁️",2)
    AddBtn(p3,"🔜 Coming Soon...",Color3.fromRGB(200,100,255))

    local t4,p4 = AddTab("MISC","🔧",3)
    AddBtn(p4,"🔜 Coming Soon...",Color3.fromRGB(0,200,200))

    -- VƯƠNG MIỆN
    local cg2 = Instance.new("ScreenGui",cg); cg2.Name="Sh1neCrown"
    local cf = Instance.new("Frame",cg2)
    cf.Size=UDim2.new(0,0,0,0); cf.Position=UDim2.new(1,-70,0.5,-27)
    cf.BackgroundColor3=Color3.fromRGB(0,20,50); cf.BackgroundTransparency=0.2
    Instance.new("UICorner",cf).CornerRadius=UDim.new(1,0)
    Instance.new("UIStroke",cf).Color=Color3.fromRGB(0,200,255); Instance.new("UIStroke",cf).Thickness=3
    tws:Create(cf,TweenInfo.new(0.5,Enum.EasingStyle.Bounce,Enum.EasingDirection.Out),{Size=UDim2.new(0,55,0,55)}):Play()

    local cb2 = Instance.new("TextButton",cf)
    cb2.Size=UDim2.new(1,0,1,0); cb2.BackgroundTransparency=1
    cb2.Text="👑"; cb2.TextColor3=Color3.fromRGB(255,215,0); cb2.Font=Enum.Font.GothamBold; cb2.TextSize=30; cb2.AutoButtonColor=false

    local cdr,cds,csp,cct,mv,clk = false,nil,nil,0,true,false
    cb2.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 then cct=os.clock(); cdr=true; cds=i.Position; csp=cf.Position end
        if i.UserInputType==Enum.UserInputType.MouseButton2 then clk=not clk; cf.UIStroke.Color=clk and Color3.fromRGB(255,0,0) or Color3.fromRGB(0,200,255) end
    end)
    uis.InputEnded:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 and cdr then
            if os.clock()-cct<0.25 then mv=not mv; mf.Visible=mv; cb2.Text=mv and "👑" or "🌊" end
            cdr=false
        end
    end)
    uis.InputChanged:Connect(function(i)
        if cdr and not clk and i.UserInputType==Enum.UserInputType.MouseMovement then
            local d=i.Position-cds; cf.Position=UDim2.new(csp.X.Scale,csp.X.Offset+d.X,csp.Y.Scale,csp.Y.Offset+d.Y)
        end
    end)
end

-- ==============================
--  CHECK SAVED KEY
-- ==============================
local function CheckSaved()
    local s = game:GetService("ReplicatedStorage"):FindFirstChild("Sh1neKey")
    if s then
        local ok,data = pcall(function() return hs:JSONDecode(s.Value) end)
        if ok and data and data.key then
            if data.key == "RzSh1ne" or os.time() < data.exp then return true end
            s:Destroy()
        end
    end
    return false
end

-- START
if CheckSaved() then MainMenu() else KeySystem() end
print("🌊 Sh1ne Hub Loaded!")