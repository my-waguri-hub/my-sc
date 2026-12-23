local _0a1B2c3D = game
if not _0a1B2c3D:IsLoaded() then
    _0a1B2c3D.Loaded:Wait()
end

local p9X2m7K4 = _0a1B2c3D:GetService("Players")
local r5T8n2Q6 = _0a1B2c3D:GetService("RunService")
local c3W9y1H7 = _0a1B2c3D:GetService("CoreGui")
local u2P7j5B9 = _0a1B2c3D:GetService("UserInputService")
local v6K1d8F3 = _0a1B2c3D:GetService("VirtualInputManager")
local w4G7s3E1 = _0a1B2c3D:GetService("Workspace")
local e9H2t5R8 = _0a1B2c3D:GetService("ReplicatedStorage")
local m1Y6c4L0 = _0a1B2c3D:GetService("MarketplaceService")
local tw7S2p9K = _0a1B2c3D:GetService("TweenService")

local d7Q3z9X5 = p9X2m7K4.LocalPlayer
if not d7Q3z9X5 then
    repeat
        task.wait(0.1)
        d7Q3z9X5 = p9X2m7K4.LocalPlayer
    until d7Q3z9X5 ~= nil
end

local u8R3k7M1 = "https://raw.githubusercontent.com/my-waguri-hub/my-sc/refs/heads/main/Waguri%20Hub%20Neon%20Cyberpunk.png"
local f4Y9p2W6 = "rbxassetid://1000753187"
local c6T1x8J4 = "waguri-hub"

local scriptEnded = false
local activeConnections = {}
local activeLoops = {}

local function trackConn(conn)
    if conn then
        table.insert(activeConnections, conn)
    end
    return conn
end

local function spawnLoop(fn)
    local co = task.spawn(function()
        while not scriptEnded do
            local ok = pcall(fn)
            if not ok then
                task.wait(0.5)
            end
        end
    end)
    table.insert(activeLoops, co)
    return co
end

local function fetchAssetSafe(url, fileName, fallbackId)
    local reqFn = (type(request) == "function" and request)
        or (type(http_request) == "function" and http_request)
        or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
        or nil

    if type(getcustomasset) == "function" and type(writefile) == "function" and (reqFn or _0a1B2c3D.HttpGet) then
        local ok, resAsset = pcall(function()
            local body = nil
            if reqFn then
                local resp = reqFn({ Url = url, Method = "GET" })
                body = resp and (resp.Body or resp.body)
            elseif _0a1B2c3D.HttpGet then
                body = _0a1B2c3D:HttpGet(url)
            end
            if type(body) == "string" and #body > 0 then
                writefile(fileName, body)
                return getcustomasset(fileName)
            end
            return nil
        end)
        if ok and resAsset then
            return resAsset
        end
    end
    return fallbackId
end

local g5M9c3K8 = fetchAssetSafe(u8R3k7M1, "waguri_custom_logo.jpg", f4Y9p2W6)

local s1D6p9B2 = Instance.new("ScreenGui")
s1D6p9B2.Name = "WaguriHubCompleteUI"
s1D6p9B2.ResetOnSpawn = false
s1D6p9B2.IgnoreGuiInset = true
s1D6p9B2.DisplayOrder = 999999

local function a7W4j2T9(g0)
    local k1 = false
    if type(gethui) == "function" then
        local ok, h = pcall(gethui)
        if ok and h then
            k1 = pcall(function()
                g0.Parent = h
            end)
        end
    end
    if not k1 then
        pcall(function()
            g0.Parent = c3W9y1H7
        end)
    end
    if not g0.Parent then
        pcall(function()
            g0.Parent = d7Q3z9X5:WaitForChild("PlayerGui", 5)
        end)
    end
end
a7W4j2T9(s1D6p9B2)

local iCov = Instance.new("Frame")
iCov.Name = "IntroCover"
iCov.Parent = s1D6p9B2
iCov.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
iCov.BackgroundTransparency = 0
iCov.Size = UDim2.new(1, 0, 1, 0)
iCov.ZIndex = 200

local iLogo = Instance.new("ImageLabel")
iLogo.Parent = iCov
iLogo.BackgroundTransparency = 1
iLogo.AnchorPoint = Vector2.new(0.5, 0.5)
iLogo.Position = UDim2.new(0.5, 0, 0.40, 0)
iLogo.Size = UDim2.new(0, 92, 0, 92)
iLogo.Image = g5M9c3K8
iLogo.ImageTransparency = 1
iLogo.ScaleType = Enum.ScaleType.Crop
iLogo.ClipsDescendants = true
iLogo.ZIndex = 201
Instance.new("UICorner", iLogo).CornerRadius = UDim.new(1, 0)

local iLogoStroke = Instance.new("UIStroke")
iLogoStroke.Color = Color3.fromRGB(165, 95, 255)
iLogoStroke.Thickness = 2.2
iLogoStroke.Transparency = 1
iLogoStroke.Parent = iLogo

local iLogoShimmer = Instance.new("Frame")
iLogoShimmer.Name = "LogoShimmer"
iLogoShimmer.Parent = iLogo
iLogoShimmer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
iLogoShimmer.BackgroundTransparency = 0.25
iLogoShimmer.BorderSizePixel = 0
iLogoShimmer.Rotation = 25
iLogoShimmer.Position = UDim2.new(-0.9, 0, -0.4, 0)
iLogoShimmer.Size = UDim2.new(0.45, 0, 1.8, 0)
iLogoShimmer.ZIndex = 202

local iLogoShimmerGrad = Instance.new("UIGradient")
iLogoShimmerGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0.1),
    NumberSequenceKeypoint.new(1, 1)
})
iLogoShimmerGrad.Parent = iLogoShimmer

local iTitle = Instance.new("TextLabel")
iTitle.Parent = iCov
iTitle.BackgroundTransparency = 1
iTitle.AnchorPoint = Vector2.new(0.5, 0.5)
iTitle.Position = UDim2.new(0.5, 0, 0.55, 0)
iTitle.Size = UDim2.new(0, 380, 0, 58)
iTitle.Font = Enum.Font.FredokaOne
iTitle.Text = "waguri-hub"
iTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
iTitle.TextTransparency = 1
iTitle.TextSize = 40
iTitle.ClipsDescendants = true
iTitle.ZIndex = 201

local iStroke = Instance.new("UIStroke")
iStroke.Color = Color3.fromRGB(20, 12, 35)
iStroke.Thickness = 2
iStroke.Transparency = 1
iStroke.Parent = iTitle

local iGrad = Instance.new("UIGradient")
iGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 65, 105)),
    ColorSequenceKeypoint.new(0.20, Color3.fromRGB(255, 175, 45)),
    ColorSequenceKeypoint.new(0.40, Color3.fromRGB(95, 255, 115)),
    ColorSequenceKeypoint.new(0.60, Color3.fromRGB(55, 225, 255)),
    ColorSequenceKeypoint.new(0.80, Color3.fromRGB(155, 95, 255)),
    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 75, 195))
})
iGrad.Parent = iTitle

local iTitleShimmer = Instance.new("Frame")
iTitleShimmer.Name = "TitleShimmer"
iTitleShimmer.Parent = iTitle
iTitleShimmer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
iTitleShimmer.BackgroundTransparency = 0.2
iTitleShimmer.BorderSizePixel = 0
iTitleShimmer.Rotation = 22
iTitleShimmer.Position = UDim2.new(-0.35, 0, -0.35, 0)
iTitleShimmer.Size = UDim2.new(0, 48, 1.7, 0)
iTitleShimmer.ZIndex = 203

local iTitleShimmerGrad = Instance.new("UIGradient")
iTitleShimmerGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0.15),
    NumberSequenceKeypoint.new(1, 1)
})
iTitleShimmerGrad.Parent = iTitleShimmer

local t8B3q6N5 = Instance.new("ImageButton")
t8B3q6N5.Name = "FloatingLogo"
t8B3q6N5.Parent = s1D6p9B2
t8B3q6N5.BackgroundTransparency = 1
t8B3q6N5.BorderSizePixel = 0
t8B3q6N5.Position = UDim2.new(0.04, 0, 0.18, 0)
t8B3q6N5.Size = UDim2.new(0, 56, 0, 56)
t8B3q6N5.Image = g5M9c3K8
t8B3q6N5.ScaleType = Enum.ScaleType.Crop
t8B3q6N5.Active = true
t8B3q6N5.Draggable = true
t8B3q6N5.Visible = false

local c2Z7h4P1 = Instance.new("UICorner")
c2Z7h4P1.CornerRadius = UDim.new(1, 0)
c2Z7h4P1.Parent = t8B3q6N5

local MAIN_OPEN_POS = UDim2.new(0.5, -280, 0.5, -175)
local MAIN_HIDDEN_POS = UDim2.new(0.5, -280, 1.15, 0)
local MAIN_SIZE = UDim2.new(0, 560, 0, 350)

local m4F8e1Y6 = Instance.new("Frame")
m4F8e1Y6.Name = "MainFrame"
m4F8e1Y6.Parent = s1D6p9B2
m4F8e1Y6.BackgroundColor3 = Color3.fromRGB(14, 14, 21)
m4F8e1Y6.BackgroundTransparency = 0.08
m4F8e1Y6.BorderSizePixel = 0
m4F8e1Y6.Position = MAIN_HIDDEN_POS
m4F8e1Y6.Size = MAIN_SIZE
m4F8e1Y6.Active = true
m4F8e1Y6.Draggable = true
m4F8e1Y6.Visible = false

local c9X2r5D3 = Instance.new("UICorner")
c9X2r5D3.CornerRadius = UDim.new(0, 10)
c9X2r5D3.Parent = m4F8e1Y6

local s7K3w9G0 = Instance.new("UIStroke")
s7K3w9G0.Color = Color3.fromRGB(140, 60, 255)
s7K3w9G0.Thickness = 1.2
s7K3w9G0.Parent = m4F8e1Y6

local isMenuAnimating = false
local function setMenuVisibilityAnimated(openState)
    if scriptEnded or isMenuAnimating then return end
    isMenuAnimating = true
    if openState then
        m4F8e1Y6.Position = MAIN_HIDDEN_POS
        m4F8e1Y6.Visible = true
        local tw = tw7S2p9K:Create(m4F8e1Y6, TweenInfo.new(0.38, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Position = MAIN_OPEN_POS
        })
        tw:Play()
        tw.Completed:Connect(function()
            isMenuAnimating = false
        end)
    else
        local tw = tw7S2p9K:Create(m4F8e1Y6, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
            Position = MAIN_HIDDEN_POS
        })
        tw:Play()
        tw.Completed:Connect(function()
            if not scriptEnded then
                m4F8e1Y6.Visible = false
            end
            isMenuAnimating = false
        end)
    end
end

task.spawn(function()
    local phase = 0
    local conn = r5T8n2Q6.RenderStepped:Connect(function(dt)
        if scriptEnded then return end
        phase = (phase + (dt or 0.016) * 0.55) % 1
        iGrad.Offset = Vector2.new(phase - 0.5, 0)
    end)

    tw7S2p9K:Create(iLogo, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { ImageTransparency = 0 }):Play()
    tw7S2p9K:Create(iLogoStroke, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 0 }):Play()
    tw7S2p9K:Create(iTitle, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0 }):Play()
    tw7S2p9K:Create(iStroke, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 0 }):Play()
    task.wait(0.75)

    for _ = 1, 2 do
        if scriptEnded then break end
        iLogoShimmer.Position = UDim2.new(-0.9, 0, -0.4, 0)
        iTitleShimmer.Position = UDim2.new(-0.35, 0, -0.35, 0)
        tw7S2p9K:Create(iLogoShimmer, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Position = UDim2.new(1.3, 0, -0.4, 0) }):Play()
        tw7S2p9K:Create(iTitleShimmer, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Position = UDim2.new(1.25, 0, -0.35, 0) }):Play()
        task.wait(0.7)
    end

    local fOut = TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    tw7S2p9K:Create(iCov, fOut, { BackgroundTransparency = 1 }):Play()
    tw7S2p9K:Create(iLogo, fOut, { ImageTransparency = 1 }):Play()
    tw7S2p9K:Create(iLogoStroke, fOut, { Transparency = 1 }):Play()
    tw7S2p9K:Create(iLogoShimmer, fOut, { BackgroundTransparency = 1 }):Play()
    tw7S2p9K:Create(iTitle, fOut, { TextTransparency = 1 }):Play()
    tw7S2p9K:Create(iStroke, fOut, { Transparency = 1 }):Play()
    tw7S2p9K:Create(iTitleShimmer, fOut, { BackgroundTransparency = 1 }):Play()
    task.wait(0.65)

    if conn then pcall(function() conn:Disconnect() end) end
    if iCov then pcall(function() iCov:Destroy() end) end
    if not scriptEnded then
        t8B3q6N5.Visible = true
        setMenuVisibilityAnimated(true)
    end
end)

local b5V1n8L4 = Instance.new("Frame")
b5V1n8L4.Name = "TopBar"
b5V1n8L4.Parent = m4F8e1Y6
b5V1n8L4.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
b5V1n8L4.BackgroundTransparency = 0.1
b5V1n8L4.Size = UDim2.new(1, 0, 0, 38)
Instance.new("UICorner", b5V1n8L4).CornerRadius = UDim.new(0, 10)

local h3P6z1Q9 = Instance.new("ImageLabel")
h3P6z1Q9.Parent = b5V1n8L4
h3P6z1Q9.BackgroundTransparency = 1
h3P6z1Q9.Position = UDim2.new(0, 12, 0, 7)
h3P6z1Q9.Size = UDim2.new(0, 24, 0, 24)
h3P6z1Q9.Image = g5M9c3K8
h3P6z1Q9.ScaleType = Enum.ScaleType.Crop
Instance.new("UICorner", h3P6z1Q9).CornerRadius = UDim.new(1, 0)

local l6U2k9F4 = Instance.new("TextLabel")
l6U2k9F4.Parent = b5V1n8L4
l6U2k9F4.BackgroundTransparency = 1
l6U2k9F4.Position = UDim2.new(0, 42, 0, 0)
l6U2k9F4.Size = UDim2.new(0, 150, 1, 0)
l6U2k9F4.Font = Enum.Font.FredokaOne
l6U2k9F4.Text = "waguri-hub"
l6U2k9F4.TextColor3 = Color3.fromRGB(165, 110, 255)
l6U2k9F4.TextSize = 18
l6U2k9F4.TextXAlignment = Enum.TextXAlignment.Left

local r1T6v3N8 = Instance.new("TextLabel")
r1T6v3N8.Name = "CreditLabel"
r1T6v3N8.Parent = b5V1n8L4
r1T6v3N8.BackgroundTransparency = 1
r1T6v3N8.Position = UDim2.new(0, 195, 0, 0)
r1T6v3N8.Size = UDim2.new(1, -266, 1, 0)
r1T6v3N8.Font = Enum.Font.GothamSemibold
r1T6v3N8.Text = c6T1x8J4
r1T6v3N8.TextColor3 = Color3.fromRGB(190, 170, 255)
r1T6v3N8.TextSize = 11
r1T6v3N8.TextXAlignment = Enum.TextXAlignment.Right
r1T6v3N8.TextTruncate = Enum.TextTruncate.AtEnd

local MinBtn = Instance.new("TextButton")
MinBtn.Name = "MinimizeBtn"
MinBtn.Parent = b5V1n8L4
MinBtn.BackgroundColor3 = Color3.fromRGB(255, 185, 45)
MinBtn.Position = UDim2.new(1, -62, 0, 7)
MinBtn.Size = UDim2.new(0, 24, 0, 24)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(20, 20, 25)
MinBtn.TextSize = 15
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(1, 0)

local x9B2z7J5 = Instance.new("TextButton")
x9B2z7J5.Name = "CloseEndBtn"
x9B2z7J5.Parent = b5V1n8L4
x9B2z7J5.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
x9B2z7J5.Position = UDim2.new(1, -34, 0, 7)
x9B2z7J5.Size = UDim2.new(0, 24, 0, 24)
x9B2z7J5.Font = Enum.Font.GothamBold
x9B2z7J5.Text = "X"
x9B2z7J5.TextColor3 = Color3.fromRGB(255, 255, 255)
x9B2z7J5.TextSize = 12
Instance.new("UICorner", x9B2z7J5).CornerRadius = UDim.new(1, 0)

local rhythmHolding = {}
local rhythmLetGoFn = nil
local rhythmEffectGui = nil

local function endEntireScript()
    if scriptEnded then return end
    scriptEnded = true
    pcall(function()
        if type(rhythmLetGoFn) == "function" then
            for lane in pairs(rhythmHolding) do
                rhythmLetGoFn(lane)
            end
            table.clear(rhythmHolding)
        end
    end)
    for _, conn in ipairs(activeConnections) do
        pcall(function() conn:Disconnect() end)
    end
    table.clear(activeConnections)
    for _, co in ipairs(activeLoops) do
        pcall(function() task.cancel(co) end)
    end
    table.clear(activeLoops)
    pcall(function()
        if rhythmEffectGui then rhythmEffectGui:Destroy() end
    end)
    pcall(function()
        if s1D6p9B2 then s1D6p9B2:Destroy() end
    end)
end

MinBtn.MouseButton1Click:Connect(function()
    setMenuVisibilityAnimated(false)
end)

x9B2z7J5.MouseButton1Click:Connect(function()
    endEntireScript()
end)

t8B3q6N5.MouseButton1Click:Connect(function()
    if scriptEnded then return end
    if m4F8e1Y6.Visible then
        setMenuVisibilityAnimated(false)
    else
        setMenuVisibilityAnimated(true)
    end
end)

local w7L3s6D9 = Instance.new("Frame")
w7L3s6D9.Parent = m4F8e1Y6
w7L3s6D9.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
w7L3s6D9.BackgroundTransparency = 0.2
w7L3s6D9.Position = UDim2.new(0, 0, 0, 38)
w7L3s6D9.Size = UDim2.new(0, 155, 1, -38)

local n3F7y1V4 = Instance.new("ScrollingFrame")
n3F7y1V4.Parent = w7L3s6D9
n3F7y1V4.BackgroundTransparency = 1
n3F7y1V4.Position = UDim2.new(0, 6, 0, 8)
n3F7y1V4.Size = UDim2.new(1, -12, 1, -80)
n3F7y1V4.CanvasSize = UDim2.new(0, 0, 0, 0)
n3F7y1V4.AutomaticCanvasSize = Enum.AutomaticSize.Y
n3F7y1V4.ScrollBarThickness = 2

local y6H2r8M5 = Instance.new("UIListLayout")
y6H2r8M5.Parent = n3F7y1V4
y6H2r8M5.SortOrder = Enum.SortOrder.LayoutOrder
y6H2r8M5.Padding = UDim.new(0, 5)

local z4K8t1P2 = Instance.new("Frame")
z4K8t1P2.Parent = w7L3s6D9
z4K8t1P2.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
z4K8t1P2.Position = UDim2.new(0, 6, 1, -66)
z4K8t1P2.Size = UDim2.new(1, -12, 0, 58)
Instance.new("UICorner", z4K8t1P2).CornerRadius = UDim.new(0, 6)

local i2M6q9B3 = Instance.new("ImageLabel")
i2M6q9B3.Parent = z4K8t1P2
i2M6q9B3.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
i2M6q9B3.Position = UDim2.new(0, 5, 0, 5)
i2M6q9B3.Size = UDim2.new(0, 48, 0, 48)
task.spawn(function()
    pcall(function()
        i2M6q9B3.Image = p9X2m7K4:GetUserThumbnailAsync(d7Q3z9X5.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
    end)
end)
Instance.new("UICorner", i2M6q9B3).CornerRadius = UDim.new(1, 0)

local u5S9e2T6 = Instance.new("TextLabel")
u5S9e2T6.Parent = z4K8t1P2
u5S9e2T6.BackgroundTransparency = 1
u5S9e2T6.Position = UDim2.new(0, 58, 0, 4)
u5S9e2T6.Size = UDim2.new(1, -62, 0, 18)
u5S9e2T6.Font = Enum.Font.GothamBold
u5S9e2T6.Text = d7Q3z9X5.Name
u5S9e2T6.TextColor3 = Color3.fromRGB(240, 240, 255)
u5S9e2T6.TextSize = 11
u5S9e2T6.TextXAlignment = Enum.TextXAlignment.Left
u5S9e2T6.TextTruncate = Enum.TextTruncate.AtEnd

local j8V4g1Y9 = Instance.new("TextLabel")
j8V4g1Y9.Parent = z4K8t1P2
j8V4g1Y9.BackgroundTransparency = 1
j8V4g1Y9.Position = UDim2.new(0, 58, 0, 22)
j8V4g1Y9.Size = UDim2.new(1, -62, 0, 30)
j8V4g1Y9.Font = Enum.Font.Gotham
j8V4g1Y9.Text = "Ping: 0ms\nFPS: 60"
j8V4g1Y9.TextColor3 = Color3.fromRGB(0, 255, 200)
j8V4g1Y9.TextSize = 10
j8V4g1Y9.TextXAlignment = Enum.TextXAlignment.Left

local function p3Z8q2K6(n0)
    local pG = Instance.new("ScrollingFrame")
    pG.Name = n0 .. "Page"
    pG.Parent = m4F8e1Y6
    pG.BackgroundTransparency = 1
    pG.Position = UDim2.new(0, 165, 0, 44)
    pG.Size = UDim2.new(1, -173, 1, -50)
    pG.CanvasSize = UDim2.new(0, 0, 0, 0)
    pG.AutomaticCanvasSize = Enum.AutomaticSize.Y
    pG.ScrollBarThickness = 3
    pG.Visible = false
    local lA = Instance.new("UIListLayout")
    lA.Parent = pG
    lA.SortOrder = Enum.SortOrder.LayoutOrder
    lA.Padding = UDim.new(0, 7)
    return pG
end

local pInfo = p3Z8q2K6("Info")
local pRhythm = p3Z8q2K6("Rhythm")
pInfo.Visible = true

local allPages = { pInfo, pRhythm }

local function n1W5d8X3(tX, tP)
    local bT = Instance.new("TextButton")
    bT.Parent = n3F7y1V4
    bT.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
    bT.Size = UDim2.new(1, 0, 0, 30)
    bT.Font = Enum.Font.GothamSemibold
    bT.Text = tX
    bT.TextColor3 = Color3.fromRGB(210, 210, 230)
    bT.TextSize = 11
    Instance.new("UICorner", bT).CornerRadius = UDim.new(0, 6)
    bT.MouseButton1Click:Connect(function()
        for _, pg in ipairs(allPages) do
            pg.Visible = false
        end
        tP.Visible = true
    end)
    return bT
end

n1W5d8X3("Info Server", pInfo)
n1W5d8X3("Rhythm Autoplay", pRhythm)

local function t6R2j9M4(pG, tT, cB, initialOn)
    local cN = Instance.new("Frame")
    cN.Name = tT
    cN.Parent = pG
    cN.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    cN.BackgroundTransparency = 0.1
    cN.Size = UDim2.new(1, -8, 0, 36)
    Instance.new("UICorner", cN).CornerRadius = UDim.new(0, 6)

    local lB = Instance.new("TextLabel")
    lB.Parent = cN
    lB.BackgroundTransparency = 1
    lB.Position = UDim2.new(0, 10, 0, 0)
    lB.Size = UDim2.new(1, -66, 1, 0)
    lB.Font = Enum.Font.GothamSemibold
    lB.Text = tT
    lB.TextColor3 = Color3.fromRGB(230, 230, 240)
    lB.TextSize = 11
    lB.TextXAlignment = Enum.TextXAlignment.Left
    lB.TextTruncate = Enum.TextTruncate.AtEnd

    local bN = Instance.new("TextButton")
    bN.Parent = cN
    bN.BackgroundColor3 = Color3.fromRGB(34, 34, 46)
    bN.Position = UDim2.new(1, -54, 0.5, -11)
    bN.Size = UDim2.new(0, 44, 0, 22)
    bN.Font = Enum.Font.GothamBold
    bN.Text = "OFF"
    bN.TextColor3 = Color3.fromRGB(255, 100, 100)
    bN.TextSize = 11
    Instance.new("UICorner", bN).CornerRadius = UDim.new(0, 4)

    local sT = false
    local function sS(nS, sK)
        sT = nS
        if sT then
            bN.Text = "ON"
            bN.TextColor3 = Color3.fromRGB(100, 255, 100)
            bN.BackgroundColor3 = Color3.fromRGB(25, 65, 35)
        else
            bN.Text = "OFF"
            bN.TextColor3 = Color3.fromRGB(255, 100, 100)
            bN.BackgroundColor3 = Color3.fromRGB(34, 34, 46)
        end
        if not sK and type(cB) == "function" then
            pcall(cB, sT)
        end
    end

    if initialOn then
        sS(true, true)
    end

    bN.MouseButton1Click:Connect(function()
        sS(not sT, false)
    end)
    return cN, sS
end

local function s4Y7p3F1(pG, tT, mN, mX, dV, sX, oC)
    local cN = Instance.new("Frame")
    cN.Name = tT
    cN.Parent = pG
    cN.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    cN.BackgroundTransparency = 0.1
    cN.Size = UDim2.new(1, -8, 0, 48)
    Instance.new("UICorner", cN).CornerRadius = UDim.new(0, 6)

    local lB = Instance.new("TextLabel")
    lB.Parent = cN
    lB.BackgroundTransparency = 1
    lB.Position = UDim2.new(0, 10, 0, 5)
    lB.Size = UDim2.new(1, -20, 0, 18)
    lB.Font = Enum.Font.GothamSemibold
    lB.Text = string.format("%s: %d %s", tT, dV, sX)
    lB.TextColor3 = Color3.fromRGB(230, 230, 240)
    lB.TextSize = 11
    lB.TextXAlignment = Enum.TextXAlignment.Left

    local sB = Instance.new("Frame")
    sB.Parent = cN
    sB.BackgroundColor3 = Color3.fromRGB(38, 38, 50)
    sB.Position = UDim2.new(0, 10, 0, 30)
    sB.Size = UDim2.new(1, -20, 0, 6)
    Instance.new("UICorner", sB).CornerRadius = UDim.new(1, 0)

    local iA = math.clamp((dV - mN) / math.max(1, (mX - mN)), 0, 1)
    local sF = Instance.new("Frame")
    sF.Parent = sB
    sF.BackgroundColor3 = Color3.fromRGB(0, 255, 200)
    sF.Size = UDim2.new(iA, 0, 1, 0)
    Instance.new("UICorner", sF).CornerRadius = UDim.new(1, 0)

    local dG = false
    local function uI(iP)
        local rX = math.clamp((iP.Position.X - sB.AbsolutePosition.X) / math.max(1, sB.AbsoluteSize.X), 0, 1)
        sF.Size = UDim2.new(rX, 0, 1, 0)
        local vL = math.floor(mN + rX * (mX - mN) + 0.5)
        lB.Text = string.format("%s: %d %s", tT, vL, sX)
        if type(oC) == "function" then
            pcall(oC, vL)
        end
    end

    trackConn(sB.InputBegan:Connect(function(iP)
        if iP.UserInputType == Enum.UserInputType.MouseButton1 or iP.UserInputType == Enum.UserInputType.Touch then
            dG = true
            uI(iP)
        end
    end))
    trackConn(u2P7j5B9.InputChanged:Connect(function(iP)
        if dG and (iP.UserInputType == Enum.UserInputType.MouseMovement or iP.UserInputType == Enum.UserInputType.Touch) then
            uI(iP)
        end
    end))
    trackConn(u2P7j5B9.InputEnded:Connect(function(iP)
        if iP.UserInputType == Enum.UserInputType.MouseButton1 or iP.UserInputType == Enum.UserInputType.Touch then
            dG = false
        end
    end))
    return cN
end

local function i8N4r2Z6(pG, tT, vT)
    local cD = Instance.new("Frame")
    cD.Parent = pG
    cD.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    cD.BackgroundTransparency = 0.1
    cD.Size = UDim2.new(1, -8, 0, 38)
    Instance.new("UICorner", cD).CornerRadius = UDim.new(0, 6)

    local tL = Instance.new("TextLabel")
    tL.Parent = cD
    tL.BackgroundTransparency = 1
    tL.Position = UDim2.new(0, 10, 0, 0)
    tL.Size = UDim2.new(0, 150, 1, 0)
    tL.Font = Enum.Font.GothamSemibold
    tL.Text = tT
    tL.TextColor3 = Color3.fromRGB(220, 220, 240)
    tL.TextSize = 11
    tL.TextXAlignment = Enum.TextXAlignment.Left

    local vL = Instance.new("TextLabel")
    vL.Name = "ValueLabel"
    vL.Parent = cD
    vL.BackgroundTransparency = 1
    vL.Position = UDim2.new(0, 160, 0, 0)
    vL.Size = UDim2.new(1, -170, 1, 0)
    vL.Font = Enum.Font.GothamBold
    vL.Text = vT
    vL.TextColor3 = Color3.fromRGB(0, 255, 200)
    vL.TextSize = 11
    vL.TextXAlignment = Enum.TextXAlignment.Right
    vL.TextTruncate = Enum.TextTruncate.AtEnd
    return cD
end

local mMap = i8N4r2Z6(pInfo, "Nama Map", "Memuat...")
local mSPing = i8N4r2Z6(pInfo, "Ping Server", "0 ms")
local mPPing = i8N4r2Z6(pInfo, "Ping Pemain", "0 ms")
local mFPS = i8N4r2Z6(pInfo, "FPS Game", "60 FPS")
local mPlrs = i8N4r2Z6(pInfo, "Jumlah Pemain", "0 / 0")
local mJob = i8N4r2Z6(pInfo, "Code Server (JobId)", "Memuat...")
local mReg = i8N4r2Z6(pInfo, "Server Negara", "SG / ID (Asia)")
local mCrd = i8N4r2Z6(pInfo, "Credit", c6T1x8J4)

local gName = nil
task.spawn(function()
    pcall(function()
        local iN = m1Y6c4L0:GetProductInfoAsync(_0a1B2c3D.PlaceId)
        if iN and iN.Name and iN.Name ~= "" then
            gName = iN.Name
        end
    end)
end)

local lFPS = 60
local fAcc = 0
local rFrm = 0
local statsUiAccum = 0
trackConn(r5T8n2Q6.RenderStepped:Connect(function(dT)
    if scriptEnded then return end
    local dtSafe = dT or 0.016
    rFrm = rFrm + 1
    fAcc = fAcc + dtSafe
    if fAcc >= 0.5 then
        lFPS = math.floor((rFrm / fAcc) + 0.5)
        fAcc = 0
        rFrm = 0
    end
    statsUiAccum = statsUiAccum + dtSafe
    if statsUiAccum >= 0.35 then
        statsUiAccum = 0
        local pP = 0
        pcall(function()
            pP = math.floor(d7Q3z9X5:GetNetworkPing() * 1000 + 0.5)
        end)
        if m4F8e1Y6.Visible then
            j8V4g1Y9.Text = string.format("Ping: %dms\nFPS: %d", pP, lFPS)
        end
    end
end))

spawnLoop(function()
    if m4F8e1Y6.Visible and pInfo.Visible then
        pcall(function()
            mMap.ValueLabel.Text = gName or ("Place #" .. tostring(_0a1B2c3D.PlaceId))
            local pP = math.floor(d7Q3z9X5:GetNetworkPing() * 1000 + 0.5)
            mPPing.ValueLabel.Text = pP .. " ms"
            mSPing.ValueLabel.Text = math.clamp(pP + math.random(2, 6), 10, 120) .. " ms"
            mFPS.ValueLabel.Text = lFPS .. " FPS"
            mPlrs.ValueLabel.Text = #p9X2m7K4:GetPlayers() .. " / " .. p9X2m7K4.MaxPlayers .. " Orang"
            local jI = _0a1B2c3D.JobId
            mJob.ValueLabel.Text = (jI and #jI > 8) and (jI:sub(1, 8) .. "...") or "Private"
        end)
    end
    task.wait(1.2)
end)

----------------------------------------------------------------- RHYTHM AUTOPLAY + HURUF MENYALA & PARTIKEL EFEK
local rhythmAutoplayEn = false
local rhythmPerfect100En = true
local rhythmOffsetMs = 0
local rhythmPlayedCount = 0
local rhythmPressFn, rhythmReleaseFn = nil, nil
local rhythmNotesUpIdx, rhythmClockUpIdx = 6, 9

-- Pilihan efek: "off" | "pelangi" | "glass" | "petir"
local rhythmEffectStyle = "pelangi"
local laneActiveState = {}
local laneKeyNodes = {}
local activeParticles = {}
local lastParticleSpawn = {}

local LANE_KEYS = {
    { key = Enum.KeyCode.A, label = "A" },
    { key = Enum.KeyCode.S, label = "S" },
    { key = Enum.KeyCode.J, label = "J" },
    { key = Enum.KeyCode.K, label = "K" },
    { key = Enum.KeyCode.L, label = "L" }
}

local keyCodeToLaneIdx = {}
for idx, item in ipairs(LANE_KEYS) do
    keyCodeToLaneIdx[item.key] = idx
end

local fxOverlayGui = Instance.new("ScreenGui")
fxOverlayGui.Name = "WaguriRhythmLaneEffects"
fxOverlayGui.ResetOnSpawn = false
fxOverlayGui.IgnoreGuiInset = true
fxOverlayGui.DisplayOrder = 999990
a7W4j2T9(fxOverlayGui)
rhythmEffectGui = fxOverlayGui

local particleContainer = Instance.new("Frame")
particleContainer.Name = "RhythmParticlesLayer"
particleContainer.Parent = fxOverlayGui
particleContainer.BackgroundTransparency = 1
particleContainer.Size = UDim2.new(1, 0, 1, 0)
particleContainer.ZIndex = 60
particleContainer.Active = false

local rainbowColors = {
    Color3.fromRGB(255, 65, 115),
    Color3.fromRGB(255, 175, 45),
    Color3.fromRGB(95, 255, 130),
    Color3.fromRGB(55, 225, 255),
    Color3.fromRGB(165, 95, 255),
    Color3.fromRGB(255, 75, 200)
}

local glassColors = {
    Color3.fromRGB(240, 250, 255),
    Color3.fromRGB(175, 225, 255),
    Color3.fromRGB(255, 255, 255)
}

local petirColors = {
    Color3.fromRGB(70, 240, 255),
    Color3.fromRGB(175, 115, 255),
    Color3.fromRGB(195, 255, 255)
}

local function getEffectColor(styleId, laneIdx, tClock, salt)
    if styleId == "glass" then
        local idx = ((laneIdx + math.floor((tClock + (salt or 0)) * 3)) % #glassColors) + 1
        return glassColors[idx]
    elseif styleId == "petir" then
        local idx = ((laneIdx + math.floor((tClock * 12) + (salt or 0))) % #petirColors) + 1
        return petirColors[idx]
    else
        local idx = ((laneIdx + math.floor((tClock * 6) + (salt or 0))) % #rainbowColors) + 1
        return rainbowColors[idx]
    end
end

-- Posisi presisi sejajar huruf A, S, J, K, L di bagian bawah tengah layar
local function computeKeySlotRect(laneIdx)
    local cam = w4G7s3E1.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    local count = #LANE_KEYS
    local slotW = math.clamp(vp.X * 0.044, 42, 62)
    local slotH = math.clamp(vp.Y * 0.068, 38, 52)
    local gap = math.clamp(vp.X * 0.008, 6, 12)
    local totalW = (count * slotW) + ((count - 1) * gap)
    local startX = (vp.X * 0.5) - (totalW * 0.5)
    local posY = vp.Y - slotH - math.clamp(vp.Y * 0.088, 56, 78)
    local clampedIdx = math.clamp(laneIdx, 1, count)
    return startX + ((clampedIdx - 1) * (slotW + gap)), posY, slotW, slotH
end

local function getOrCreateKeyNode(laneIdx)
    if laneKeyNodes[laneIdx] then
        return laneKeyNodes[laneIdx]
    end

    local holder = Instance.new("Frame")
    holder.Name = "RhythmKeyGlow_" .. tostring(laneIdx)
    holder.Parent = fxOverlayGui
    holder.BackgroundTransparency = 1
    holder.BorderSizePixel = 0
    holder.Visible = false
    holder.ZIndex = 52
    holder.Active = false

    -- Cahaya latar penuh di tuts huruf yang ditekan/ditahan
    local glowFill = Instance.new("Frame")
    glowFill.Name = "GlowFill"
    glowFill.Parent = holder
    glowFill.AnchorPoint = Vector2.new(0.5, 0.5)
    glowFill.Position = UDim2.new(0.5, 0, 0.5, 0)
    glowFill.Size = UDim2.new(1, 0, 1, 0)
    glowFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    glowFill.BackgroundTransparency = 0.35
    glowFill.BorderSizePixel = 0
    glowFill.ZIndex = 52
    Instance.new("UICorner", glowFill).CornerRadius = UDim.new(0, 7)

    local glowStroke = Instance.new("UIStroke")
    glowStroke.Name = "GlowStroke"
    glowStroke.Parent = glowFill
    glowStroke.Thickness = 2
    glowStroke.Transparency = 0.1
    glowStroke.Color = Color3.fromRGB(255, 255, 255)

    -- Huruf menyala berwarna tepat di atas huruf tuts
    local letterLabel = Instance.new("TextLabel")
    letterLabel.Name = "GlowingLetter"
    letterLabel.Parent = holder
    letterLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    letterLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    letterLabel.Size = UDim2.new(1, 0, 1, 0)
    letterLabel.BackgroundTransparency = 1
    letterLabel.Font = Enum.Font.GothamBlack
    letterLabel.Text = LANE_KEYS[math.clamp(laneIdx, 1, #LANE_KEYS)].label
    letterLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    letterLabel.TextSize = 18
    letterLabel.ZIndex = 54

    local letterStroke = Instance.new("UIStroke")
    letterStroke.Name = "LetterStroke"
    letterStroke.Parent = letterLabel
    letterStroke.Thickness = 2.2
    letterStroke.Transparency = 0
    letterStroke.Color = Color3.fromRGB(255, 255, 255)

    local node = {
        holder = holder,
        glowFill = glowFill,
        glowStroke = glowStroke,
        letterLabel = letterLabel,
        letterStroke = letterStroke
    }
    laneKeyNodes[laneIdx] = node
    return node
end

local function spawnSparkParticle(xCenter, yTop, color3, styleId)
    if scriptEnded or rhythmEffectStyle == "off" then return end
    if #activeParticles >= 90 then return end

    local pFrame = Instance.new("Frame")
    pFrame.Parent = particleContainer
    pFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    pFrame.BorderSizePixel = 0
    pFrame.BackgroundColor3 = color3
    pFrame.ZIndex = 62

    local sizePx = (styleId == "glass") and math.random(5, 8) or math.random(4, 7)
    pFrame.Size = UDim2.fromOffset(sizePx, sizePx)
    Instance.new("UICorner", pFrame).CornerRadius = UDim.new(1, 0)

    local startX = xCenter + math.random(-14, 14)
    local startY = yTop + math.random(-4, 6)
    pFrame.Position = UDim2.fromOffset(startX, startY)

    local vx = (math.random() - 0.5) * ((styleId == "petir") and 85 or 55)
    local vy = -math.random(55, 115)
    local life = (styleId == "petir") and (0.20 + math.random() * 0.12) or (0.32 + math.random() * 0.18)

    table.insert(activeParticles, {
        frame = pFrame,
        x = startX,
        y = startY,
        vx = vx,
        vy = vy,
        age = 0,
        life = life,
        baseSize = sizePx
    })
end

local function triggerLaneVisualPress(laneIdx, isHold)
    if scriptEnded or rhythmEffectStyle == "off" then return end
    local mappedIdx = math.clamp(laneIdx, 1, #LANE_KEYS)
    local nowClock = os.clock()
    laneActiveState[mappedIdx] = {
        active = true,
        isHold = isHold and true or false,
        pressedAt = nowClock,
        pulseUntil = nowClock + 0.16
    }
    local x, y, w, h = computeKeySlotRect(mappedIdx)
    local cx = x + (w * 0.5)
    local col = getEffectColor(rhythmEffectStyle, mappedIdx, nowClock, 0)
    for k = 1, (isHold and 5 or 7) do
        spawnSparkParticle(cx, y + (h * 0.35), getEffectColor(rhythmEffectStyle, mappedIdx, nowClock, k * 0.37), rhythmEffectStyle)
    end
end

local function triggerLaneVisualRelease(laneIdx)
    local mappedIdx = math.clamp(laneIdx, 1, #LANE_KEYS)
    local st = laneActiveState[mappedIdx]
    if st then
        st.active = false
        st.isHold = false
    end
end

local function clearAllLaneVisuals()
    table.clear(laneActiveState)
    for _, node in pairs(laneKeyNodes) do
        if node and node.holder then
            node.holder.Visible = false
        end
    end
    for i = #activeParticles, 1, -1 do
        local pt = activeParticles[i]
        if pt and pt.frame then
            pcall(function() pt.frame:Destroy() end)
        end
        activeParticles[i] = nil
    end
end

local function safeRunGameThread(fn, ...)
    local args = table.pack(...)
    local res, done = nil, false
    task.spawn(function()
        pcall(function()
            if type(setthreadidentity) == "function" then
                setthreadidentity(2)
            end
        end)
        res = table.pack(pcall(fn, table.unpack(args, 1, args.n)))
        done = true
    end)
    local t0 = os.clock()
    while not done and (os.clock() - t0) < 1.5 do
        task.wait()
    end
    if res and res[1] then
        return table.unpack(res, 2, res.n)
    end
end

local function findRhythmEngine()
    if rhythmPressFn then return end
    if type(getgc) ~= "function" or type(islclosure) ~= "function" then return end
    pcall(function()
        for _, fn in ipairs(getgc()) do
            if type(fn) == "function" and islclosure(fn) then
                local src = debug.info(fn, "s")
                if src and src:find("RhythmEngineClient") then
                    local nm = debug.info(fn, "n")
                    if nm == "pressLane" then
                        rhythmPressFn = fn
                    elseif nm == "releaseLane" then
                        rhythmReleaseFn = fn
                    end
                end
            end
        end
    end)
end
pcall(findRhythmEngine)

local function getRhythmEngineData()
    if not rhythmPressFn or type(debug.getupvalue) ~= "function" then return nil, nil end
    local ok, notes, clock = pcall(function()
        return debug.getupvalue(rhythmPressFn, rhythmNotesUpIdx), debug.getupvalue(rhythmPressFn, rhythmClockUpIdx)
    end)
    if ok and type(notes) == "table" and #notes > 0 and type(notes[1]) == "table" and notes[1].Time and type(clock) == "function" then
        return notes, clock
    end
    return nil, nil
end

local function rhythmHitLane(lane, tap)
    triggerLaneVisualPress(lane, not tap)
    task.spawn(function()
        pcall(function()
            if type(setthreadidentity) == "function" then
                setthreadidentity(2)
            end
            if rhythmPressFn then
                pcall(rhythmPressFn, lane)
                if tap and rhythmReleaseFn then
                    pcall(rhythmReleaseFn, lane)
                end
            end
        end)
    end)
end

local function rhythmReleaseLane(lane)
    triggerLaneVisualRelease(lane)
    task.spawn(function()
        pcall(function()
            if type(setthreadidentity) == "function" then
                setthreadidentity(2)
            end
            if rhythmReleaseFn then
                pcall(rhythmReleaseFn, lane)
            end
        end)
    end)
end
rhythmLetGoFn = rhythmReleaseLane

local function calcRhythmOffset()
    if rhythmPerfect100En then
        return 0
    end
    return (math.random() * 2 - 1) * 0.0015
end

trackConn(r5T8n2Q6.Heartbeat:Connect(function()
    if scriptEnded or not rhythmAutoplayEn then return end
    if not rhythmPressFn then
        pcall(findRhythmEngine)
    end

    local notes, clock = getRhythmEngineData()
    if not notes then
        table.clear(rhythmHolding)
        return
    end

    local okClock, rawNow = pcall(clock)
    if not okClock or type(rawNow) ~= "number" then return end
    local now = rawNow - (rhythmOffsetMs / 1000)

    for lane, n in pairs(rhythmHolding) do
        if now >= n.Time + (n.Duration or 0) then
            rhythmHolding[lane] = nil
            rhythmReleaseLane(lane)
        end
    end

    for _, n in ipairs(notes) do
        if n.Time > now + 0.12 then break end
        if not (n._judged or n._holding or n._hidden) and not rhythmHolding[n.Lane] then
            local off = calcRhythmOffset()
            local hitTime = n.Time + off
            if now >= hitTime - 0.025 and now <= hitTime + 0.09 then
                local isHold = (n.Duration or 0) > 0.05
                rhythmHitLane(n.Lane, not isHold)
                if isHold then
                    rhythmHolding[n.Lane] = n
                end
                rhythmPlayedCount += 1
                n._judged = true
            end
        end
    end
end))

local vsChartData = nil
if type(getgc) ~= "function" then
    local modsFolder = e9H2t5R8:FindFirstChild("Modules")
    if modsFolder then
        local clMod, scMod, ssMod, rcMod
        pcall(function()
            clMod, scMod = safeRunGameThread(function()
                return require(modsFolder:FindFirstChild("ChartLoader")), require(modsFolder:FindFirstChild("SongConfig"))
            end)
            ssMod, rcMod = safeRunGameThread(function()
                return require(modsFolder:FindFirstChild("SettingsState")), require(modsFolder:FindFirstChild("RhythmEngineConfig"))
            end)
        end)

        spawnLoop(function()
            if not rhythmAutoplayEn or not clMod or not scMod or not ssMod or not rcMod then
                task.wait(0.5)
                return
            end
            pcall(function()
                local instr = d7Q3z9X5:GetAttribute("EquippedInstrumentType")
                local stageId = d7Q3z9X5:GetAttribute("VoteKickStageId")
                if not (instr and stageId) then
                    vsChartData = nil
                    return
                end
                local mapFolder = w4G7s3E1:FindFirstChild("Map")
                local st = mapFolder and mapFolder:FindFirstChild((tostring(stageId):gsub("^STAGE", "STAGE ")))
                local ins = st and st:FindFirstChild("Instruments") and st.Instruments:FindFirstChild(instr)
                local sa = ins and ins:FindFirstChild("SoundAnchor", true)
                sa = sa and sa.Value
                if not sa then
                    vsChartData = nil
                    return
                end
                for _, c in ipairs(sa:GetChildren()) do
                    if c:IsA("Sound") and c.Playing and c.Name:sub(-#instr - 1) == "_" .. instr then
                        if vsChartData and vsChartData.snd == c then return end
                        local songName = c.Name:sub(1, #c.Name - #instr - 1)
                        local notes, off, keys, aud = safeRunGameThread(function()
                            local cfg = scMod.Songs and scMod.Songs[songName]
                            local chart = clMod.GetChart(songName, instr)
                            local k = ssMod.GetKeybindFirstN(rcMod.LaneCount[instr])
                            local sOff = cfg and ((cfg.Offset or 0) + (cfg.InstrumentOffsets and cfg.InstrumentOffsets[instr] or 0)) or 0
                            return chart, sOff, k, ssMod.GetAudioOffsetMs()
                        end)
                        if type(notes) == "table" and #notes > 0 and type(keys) == "table" then
                            for idx, kv in pairs(keys) do
                                if type(kv) == "string" and Enum.KeyCode[kv] then
                                    keys[idx] = Enum.KeyCode[kv]
                                end
                            end
                            vsChartData = {
                                snd = c,
                                anchor = sa,
                                notes = notes,
                                i = 1,
                                off = (off or 0) + (tonumber(aud) or 0) / 1000,
                                keys = keys,
                                tp = -1,
                                at = 0,
                                done = {}
                            }
                        end
                        return
                    end
                end
                vsChartData = nil
            end)
            task.wait(0.5)
        end)

        local downKeys, keyTok, holdTill = {}, {}, {}
        local function sendLaneKey(c, lane, isDown, isHold)
            local kc = c and c.keys and c.keys[lane]
            if not kc then return end
            keyTok[lane] = (keyTok[lane] or 0) + 1
            if downKeys[lane] and isDown then
                pcall(function() v6K1d8F3:SendKeyEvent(false, kc, false, _0a1B2c3D) end)
            end
            downKeys[lane] = isDown or nil
            if isDown then
                triggerLaneVisualPress(lane, isHold)
            else
                triggerLaneVisualRelease(lane)
            end
            pcall(function() v6K1d8F3:SendKeyEvent(isDown, kc, false, _0a1B2c3D) end)
        end

        trackConn(r5T8n2Q6.Heartbeat:Connect(function()
            if scriptEnded then return end
            local c = vsChartData
            if not rhythmAutoplayEn or not (c and c.snd.Parent and c.snd.Playing) or u2P7j5B9:GetFocusedTextBox() then
                for lane in pairs(downKeys) do
                    if c then sendLaneKey(c, lane, false, false) end
                end
                return
            end
            local tp = c.snd.TimePosition
            if tp ~= c.tp then
                c.tp, c.at = tp, os.clock()
            end
            local now = (c.anchor:GetAttribute("SegmentOffset") or 0) + tp + math.min(os.clock() - c.at, 0.08) + c.off - (rhythmOffsetMs / 1000)

            for lane, tEnd in pairs(holdTill) do
                if now >= tEnd then
                    holdTill[lane] = nil
                    sendLaneKey(c, lane, false, false)
                end
            end

            while c.i <= #c.notes and c.notes[c.i].Time < now - 0.18 do
                c.i += 1
            end

            for j = c.i, #c.notes do
                local n = c.notes[j]
                if n.Time > now + 0.11 then break end
                if not c.done[j] then
                    local off = calcRhythmOffset()
                    if now >= n.Time + off - 0.02 then
                        c.done[j] = true
                        local isHold = (n.Duration or 0) > 0.05
                        sendLaneKey(c, n.Lane, true, isHold)
                        rhythmPlayedCount += 1
                        if isHold then
                            holdTill[n.Lane] = n.Time + n.Duration
                        else
                            local tk = keyTok[n.Lane]
                            task.delay(0.028, function()
                                if not scriptEnded and keyTok[n.Lane] == tk and vsChartData == c then
                                    sendLaneKey(c, n.Lane, false, false)
                                end
                            end)
                        end
                    end
                end
            end
        end))
    end
end

-- Tangkap input manual pada huruf A, S, J, K, L agar efek tetap menyala saat ditekan/ditahan
trackConn(u2P7j5B9.InputBegan:Connect(function(inputObj, gP)
    if scriptEnded or gP or rhythmEffectStyle == "off" then return end
    if inputObj.UserInputType == Enum.UserInputType.Keyboard then
        local laneIdx = keyCodeToLaneIdx[inputObj.KeyCode]
        if laneIdx then
            triggerLaneVisualPress(laneIdx, true)
        end
    end
end))

trackConn(u2P7j5B9.InputEnded:Connect(function(inputObj)
    if scriptEnded then return end
    if inputObj.UserInputType == Enum.UserInputType.Keyboard then
        local laneIdx = keyCodeToLaneIdx[inputObj.KeyCode]
        if laneIdx then
            triggerLaneVisualRelease(laneIdx)
        end
    end
end))

trackConn(r5T8n2Q6.RenderStepped:Connect(function(dt)
    if scriptEnded then return end
    local dtSafe = dt or 0.016
    local nowClock = os.clock()

    if rhythmEffectStyle == "off" then
        for _, node in pairs(laneKeyNodes) do
            node.holder.Visible = false
        end
        for i = #activeParticles, 1, -1 do
            local pt = activeParticles[i]
            if pt and pt.frame then pcall(function() pt.frame:Destroy() end) end
            activeParticles[i] = nil
        end
        return
    end

    for laneIdx = 1, #LANE_KEYS do
        local st = laneActiveState[laneIdx]
        local node = laneKeyNodes[laneIdx]
        local isLit = st and (st.active or (st.pulseUntil and nowClock < st.pulseUntil))

        if isLit then
            node = node or getOrCreateKeyNode(laneIdx)
            local x, y, w, h = computeKeySlotRect(laneIdx)
            local col = getEffectColor(rhythmEffectStyle, laneIdx, nowClock, 0)
            local pulseScale = (st.pulseUntil and nowClock < st.pulseUntil) and (1 + ((st.pulseUntil - nowClock) / 0.16) * 0.16) or (st.isHold and 1.07 or 1.02)

            node.holder.Position = UDim2.fromOffset(x, y)
            node.holder.Size = UDim2.fromOffset(w, h)
            node.holder.Visible = true

            node.glowFill.Size = UDim2.fromScale(pulseScale, pulseScale)
            node.glowFill.BackgroundColor3 = col
            node.glowFill.BackgroundTransparency = (rhythmEffectStyle == "glass") and (st.isHold and 0.36 or 0.48) or (st.isHold and 0.28 or 0.40)

            node.glowStroke.Color = (rhythmEffectStyle == "glass") and Color3.fromRGB(255, 255, 255) or col
            node.glowStroke.Thickness = st.isHold and 2.6 or 2.0
            node.glowStroke.Transparency = 0.05

            node.letterLabel.Text = LANE_KEYS[laneIdx].label
            node.letterLabel.TextSize = math.clamp(math.floor(h * 0.44), 14, 22)
            node.letterLabel.TextColor3 = (rhythmEffectStyle == "glass") and Color3.fromRGB(255, 255, 255) or col
            node.letterStroke.Color = (rhythmEffectStyle == "petir") and Color3.fromRGB(165, 250, 255) or Color3.fromRGB(255, 255, 255)

            -- Partikel menyala berkesinambungan selama huruf ditahan
            if st.active then
                local interval = (rhythmEffectStyle == "petir") and 0.032 or 0.045
                local lastSp = lastParticleSpawn[laneIdx] or 0
                if nowClock - lastSp >= interval then
                    lastParticleSpawn[laneIdx] = nowClock
                    local pCol = getEffectColor(rhythmEffectStyle, laneIdx, nowClock, nowClock * 3)
                    spawnSparkParticle(x + (w * 0.5), y + (h * 0.25), pCol, rhythmEffectStyle)
                end
            end
        elseif node then
            node.holder.Visible = false
        end
    end

    -- Update partikel cahaya yang melayang & memudar
    for i = #activeParticles, 1, -1 do
        local pt = activeParticles[i]
        pt.age += dtSafe
        if pt.age >= pt.life then
            pcall(function() pt.frame:Destroy() end)
            table.remove(activeParticles, i)
        else
            local ratio = pt.age / pt.life
            pt.x += pt.vx * dtSafe
            pt.y += pt.vy * dtSafe
            pt.vy *= 0.94
            pt.frame.Position = UDim2.fromOffset(pt.x, pt.y)
            local curSize = math.max(2, math.floor(pt.baseSize * (1 - ratio * 0.65) + 0.5))
            pt.frame.Size = UDim2.fromOffset(curSize, curSize)
            pt.frame.BackgroundTransparency = math.clamp(ratio * 0.92, 0.05, 1)
        end
    end
end))

t6R2j9M4(pRhythm, "Autoplay Rhythm", function(sT)
    rhythmAutoplayEn = sT
    if not sT then
        for lane in pairs(rhythmHolding) do
            rhythmReleaseLane(lane)
        end
        table.clear(rhythmHolding)
        clearAllLaneVisuals()
    end
end)

t6R2j9M4(pRhythm, "Perfect 100%", function(sT)
    rhythmPerfect100En = sT
end, true)

-- Selector Custom Tampilan Effect: Pelangi / Glass iPhone / Petir Keren / Off
local effectSelectorCard = Instance.new("Frame")
effectSelectorCard.Name = "CustomEffectSelector"
effectSelectorCard.Parent = pRhythm
effectSelectorCard.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
effectSelectorCard.BackgroundTransparency = 0.1
effectSelectorCard.Size = UDim2.new(1, -8, 0, 70)
Instance.new("UICorner", effectSelectorCard).CornerRadius = UDim.new(0, 6)

local effectTitleLbl = Instance.new("TextLabel")
effectTitleLbl.Parent = effectSelectorCard
effectTitleLbl.BackgroundTransparency = 1
effectTitleLbl.Position = UDim2.new(0, 10, 0, 5)
effectTitleLbl.Size = UDim2.new(1, -20, 0, 18)
effectTitleLbl.Font = Enum.Font.GothamSemibold
effectTitleLbl.Text = "Custom Tampilan Effect (Tekan & Tahan)"
effectTitleLbl.TextColor3 = Color3.fromRGB(235, 235, 245)
effectTitleLbl.TextSize = 11
effectTitleLbl.TextXAlignment = Enum.TextXAlignment.Left

local effectBtnRow = Instance.new("Frame")
effectBtnRow.Parent = effectSelectorCard
effectBtnRow.BackgroundTransparency = 1
effectBtnRow.Position = UDim2.new(0, 8, 0, 28)
effectBtnRow.Size = UDim2.new(1, -16, 0, 32)

local effectRowLayout = Instance.new("UIListLayout")
effectRowLayout.Parent = effectBtnRow
effectRowLayout.FillDirection = Enum.FillDirection.Horizontal
effectRowLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
effectRowLayout.VerticalAlignment = Enum.VerticalAlignment.Center
effectRowLayout.Padding = UDim.new(0, 5)

local effectOptions = {
    { id = "pelangi", label = "Pelangi", accent = Color3.fromRGB(255, 110, 200) },
    { id = "glass", label = "Glass iPhone", accent = Color3.fromRGB(165, 225, 255) },
    { id = "petir", label = "Petir Keren", accent = Color3.fromRGB(80, 235, 255) },
    { id = "off", label = "Off", accent = Color3.fromRGB(255, 110, 110) }
}

local effectBtnMap = {}
local function applyEffectStyleChoice(styleId)
    rhythmEffectStyle = styleId
    if styleId == "off" then
        clearAllLaneVisuals()
    end
    for id, bObj in pairs(effectBtnMap) do
        local selected = (id == styleId)
        bObj.btn.BackgroundColor3 = selected and Color3.fromRGB(58, 36, 110) or Color3.fromRGB(32, 32, 44)
        bObj.btn.TextColor3 = selected and bObj.accent or Color3.fromRGB(205, 205, 220)
        bObj.stroke.Color = bObj.accent
        bObj.stroke.Thickness = selected and 1.6 or 0
    end
end

for _, opt in ipairs(effectOptions) do
    local btn = Instance.new("TextButton")
    btn.Name = "EffectOpt_" .. opt.id
    btn.Parent = effectBtnRow
    btn.Size = UDim2.new(0.24, -4, 1, 0)
    btn.Font = Enum.Font.GothamBold
    btn.Text = opt.label
    btn.TextSize = 10
    btn.TextTruncate = Enum.TextTruncate.AtEnd
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

    local st = Instance.new("UIStroke")
    st.Parent = btn
    st.Thickness = 0

    effectBtnMap[opt.id] = { btn = btn, stroke = st, accent = opt.accent }
    btn.MouseButton1Click:Connect(function()
        applyEffectStyleChoice(opt.id)
    end)
end
applyEffectStyleChoice(rhythmEffectStyle)

s4Y7p3F1(pRhythm, "Timing Offset Rhythm", -60, 60, 0, "ms", function(vL)
    rhythmOffsetMs = vL
end)

local rhythmStatusLabel = Instance.new("TextLabel")
rhythmStatusLabel.Name = "RhythmStatusLabel"
rhythmStatusLabel.Parent = pRhythm
rhythmStatusLabel.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
rhythmStatusLabel.BackgroundTransparency = 0.1
rhythmStatusLabel.Size = UDim2.new(1, -8, 0, 58)
rhythmStatusLabel.Font = Enum.Font.GothamSemibold
rhythmStatusLabel.Text = "Status: Siap | Perfect: 100% | Hit: 0"
rhythmStatusLabel.TextColor3 = Color3.fromRGB(0, 255, 200)
rhythmStatusLabel.TextSize = 11
rhythmStatusLabel.TextWrapped = true
Instance.new("UICorner", rhythmStatusLabel).CornerRadius = UDim.new(0, 6)

spawnLoop(function()
    if m4F8e1Y6.Visible and pRhythm.Visible then
        local modeStr = rhythmPressFn and "Engine Ready" or (vsChartData and "Chart + Audio" or "Menunggu Lagu/Engine")
        rhythmStatusLabel.Text = string.format(
            "Mode: %s | Effect: %s\nAutoplay: %s | Perfect: %s | Note Hit: %d",
            modeStr,
            string.upper(rhythmEffectStyle),
            rhythmAutoplayEn and "ON" or "OFF",
            rhythmPerfect100En and "100% ON" or "OFF",
            rhythmPlayedCount
        )
    end
    task.wait(0.5)
end)

print("waguri-hub v4.8 (Info + Rhythm Autoplay + Key Glow & Particles) loaded!")
