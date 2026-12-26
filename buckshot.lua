local _0a1B2c3D = game
if not _0a1B2c3D:IsLoaded() then
    _0a1B2c3D.Loaded:Wait()
end

local p9X2m7K4 = _0a1B2c3D:GetService("Players")
local r5T8n2Q6 = _0a1B2c3D:GetService("RunService")
local c3W9y1H7 = _0a1B2c3D:GetService("CoreGui")
local u2P7j5B9 = _0a1B2c3D:GetService("UserInputService")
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

local floatingShellGui = nil

local function endEntireScript()
    if scriptEnded then return end
    scriptEnded = true
    for _, conn in ipairs(activeConnections) do
        pcall(function() conn:Disconnect() end)
    end
    table.clear(activeConnections)
    for _, co in ipairs(activeLoops) do
        pcall(function() task.cancel(co) end)
    end
    table.clear(activeLoops)
    pcall(function()
        if floatingShellGui then floatingShellGui:Destroy() end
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
local pBuckshot = p3Z8q2K6("Buckshot")
pInfo.Visible = true

local allPages = { pInfo, pBuckshot }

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
n1W5d8X3("Buckshot Detector", pBuckshot)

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

----------------------------------------------------------------- BUCKSHOT NEXT PELURU DETECTOR (RINGAN & ANTI LAG)
local buckshotDetectorEn = false
local currentNextShellText = "next peluru : -"
local currentNextShellColor = Color3.fromRGB(215, 220, 240)
local lastSourceInfo = "Menunggu data"
local shellQueue = {}
local cachedValueObjects = {}
local lastCacheRebuild = 0

local shellFloatGui = Instance.new("ScreenGui")
shellFloatGui.Name = "WaguriBuckshotFloatingGui"
shellFloatGui.ResetOnSpawn = false
shellFloatGui.IgnoreGuiInset = true
shellFloatGui.DisplayOrder = 999995
a7W4j2T9(shellFloatGui)
floatingShellGui = shellFloatGui

local floatCard = Instance.new("Frame")
floatCard.Name = "NextShellFloatingCard"
floatCard.Parent = shellFloatGui
floatCard.AnchorPoint = Vector2.new(0.5, 0)
floatCard.Position = UDim2.new(0.5, 0, 0.12, 0)
floatCard.Size = UDim2.new(0, 230, 0, 38)
floatCard.BackgroundColor3 = Color3.fromRGB(16, 16, 25)
floatCard.BackgroundTransparency = 0.12
floatCard.BorderSizePixel = 0
floatCard.Active = true
floatCard.Draggable = true
floatCard.Visible = false
Instance.new("UICorner", floatCard).CornerRadius = UDim.new(0, 8)

local floatStroke = Instance.new("UIStroke")
floatStroke.Parent = floatCard
floatStroke.Color = Color3.fromRGB(150, 95, 255)
floatStroke.Thickness = 1.5

local floatLabel = Instance.new("TextLabel")
floatLabel.Name = "NextShellText"
floatLabel.Parent = floatCard
floatLabel.BackgroundTransparency = 1
floatLabel.Size = UDim2.new(1, -16, 1, 0)
floatLabel.Position = UDim2.new(0, 8, 0, 0)
floatLabel.Font = Enum.Font.GothamBlack
floatLabel.Text = "next peluru : -"
floatLabel.TextColor3 = Color3.fromRGB(220, 225, 245)
floatLabel.TextSize = 14
floatLabel.TextTruncate = Enum.TextTruncate.AtEnd

local function normalizeShellToken(raw)
    if type(raw) ~= "string" then return nil end
    local s = raw:lower():gsub("%s+", "")
    if s == "" then return nil end
    if s:find("live") or s:find("isi") or s:find("real") or s:find("loaded") or s == "red" or s == "true" or s == "1" then
        return "isi"
    end
    if s:find("blank") or s:find("kosong") or s:find("empty") or s:find("fake") or s == "blue" or s == "false" or s == "0" then
        return "kosong"
    end
    return nil
end

local function setNextShellState(statusVal, srcText)
    if srcText then
        lastSourceInfo = srcText
    end
    if statusVal == "isi" then
        currentNextShellText = "next peluru : isi"
        currentNextShellColor = Color3.fromRGB(255, 80, 95)
    elseif statusVal == "kosong" then
        currentNextShellText = "next peluru : kosong"
        currentNextShellColor = Color3.fromRGB(85, 215, 255)
    else
        currentNextShellText = "next peluru : -"
        currentNextShellColor = Color3.fromRGB(210, 215, 235)
    end
    floatLabel.Text = currentNextShellText
    floatLabel.TextColor3 = currentNextShellColor
    floatStroke.Color = currentNextShellColor
end

local function extractShellsFromTable(tbl)
    local out = {}
    if type(tbl) ~= "table" then return out end
    local count = 0
    for k, v in pairs(tbl) do
        count += 1
        if count > 40 then break end
        if type(v) == "table" then
            local tok = normalizeShellToken(tostring(v.Type or v.Shell or v.Kind or v.State or v.Name or v.Color or ""))
            if not tok and type(v.IsLive) == "boolean" then
                tok = v.IsLive and "isi" or "kosong"
            end
            if tok then
                table.insert(out, tok)
            end
        elseif type(v) == "boolean" then
            table.insert(out, v and "isi" or "kosong")
        elseif type(v) == "string" or type(v) == "number" then
            local tok = normalizeShellToken(tostring(v))
            if tok then
                table.insert(out, tok)
            end
        end
    end
    return out
end

local function rebuildValueCache()
    table.clear(cachedValueObjects)
    local roots = { d7Q3z9X5, e9H2t5R8 }
    for _, root in ipairs(roots) do
        if root then
            for _, inst in ipairs(root:GetDescendants()) do
                local n = inst.Name:lower()
                if (n:find("shell") or n:find("peluru") or n:find("chamber") or n:find("bullet") or n:find("round") or n:find("shotgun"))
                    and (inst:IsA("StringValue") or inst:IsA("BoolValue") or inst:IsA("IntValue") or inst:IsA("NumberValue") or inst:IsA("Folder") or inst:IsA("Configuration")) then
                    table.insert(cachedValueObjects, inst)
                end
            end
        end
    end
end

local function scanBuckshotFast()
    local nowClock = os.clock()

    -- 1. Cek attribute pada LocalPlayer & ReplicatedStorage (sangat ringan)
    for _, root in ipairs({ d7Q3z9X5, e9H2t5R8 }) do
        if root then
            for attrName, attrVal in pairs(root:GetAttributes()) do
                local nAttr = attrName:lower()
                if nAttr:find("shell") or nAttr:find("peluru") or nAttr:find("chamber") or nAttr:find("next") or nAttr:find("round") then
                    if type(attrVal) == "boolean" then
                        return attrVal and "isi" or "kosong", "Attr:" .. attrName
                    end
                    local tok = normalizeShellToken(tostring(attrVal))
                    if tok then
                        return tok, "Attr:" .. attrName
                    end
                end
            end
        end
    end

    -- 2. Rebuild cache objek nilai setiap 3 detik saja agar tidak lag
    if nowClock - lastCacheRebuild >= 3.0 then
        lastCacheRebuild = nowClock
        pcall(rebuildValueCache)
    end

    for _, inst in ipairs(cachedValueObjects) do
        if inst and inst.Parent then
            if inst:IsA("StringValue") or inst:IsA("BoolValue") or inst:IsA("IntValue") or inst:IsA("NumberValue") then
                local v = inst.Value
                if type(v) == "boolean" then
                    return v and "isi" or "kosong", "Val:" .. inst.Name
                end
                local tok = normalizeShellToken(tostring(v))
                if tok then
                    return tok, "Val:" .. inst.Name
                end
            end
            for attrName, attrVal in pairs(inst:GetAttributes()) do
                local nAttr = attrName:lower()
                if nAttr:find("shell") or nAttr:find("peluru") or nAttr:find("chamber") or nAttr:find("live") or nAttr:find("blank") then
                    if type(attrVal) == "boolean" then
                        return attrVal and "isi" or "kosong", "InstAttr:" .. inst.Name
                    end
                    local tok = normalizeShellToken(tostring(attrVal))
                    if tok then
                        return tok, "InstAttr:" .. inst.Name
                    end
                end
            end
        end
    end

    -- 3. Cek tabel antrean shell secara terbatas jika tersedia
    if type(getgc) == "function" then
        local checked = 0
        for _, obj in ipairs(getgc(true)) do
            checked += 1
            if checked > 2500 then break end
            if type(obj) == "table" then
                local candidate = obj.Shells or obj.Chamber or obj.Bullets or obj.Queue or obj.ShellQueue
                if type(candidate) == "table" then
                    local list = extractShellsFromTable(candidate)
                    if #list > 0 then
                        shellQueue = list
                        return list[1], "TableQueue(" .. tostring(#list) .. ")"
                    end
                end
            end
        end
    end

    if #shellQueue > 0 then
        return shellQueue[1], "CachedQueue"
    end

    return nil, "Data chamber belum terekspos"
end

-- Hook ringan pada RemoteEvent jika server mengirim informasi shell/chamber
local hookedRemotes = {}
local function attachRemoteListeners()
    for _, desc in ipairs(e9H2t5R8:GetDescendants()) do
        if desc:IsA("RemoteEvent") and not hookedRemotes[desc] then
            hookedRemotes[desc] = true
            trackConn(desc.OnClientEvent:Connect(function(...)
                if not buckshotDetectorEn or scriptEnded then return end
                local args = table.pack(...)
                for i = 1, args.n do
                    local v = args[i]
                    if type(v) == "table" then
                        local list = extractShellsFromTable(v)
                        if #list > 0 then
                            shellQueue = list
                            setNextShellState(list[1], "Remote:" .. desc.Name)
                            return
                        end
                    elseif type(v) == "boolean" then
                        setNextShellState(v and "isi" or "kosong", "Remote:" .. desc.Name)
                        return
                    elseif type(v) == "string" then
                        local tok = normalizeShellToken(v)
                        if tok then
                            setNextShellState(tok, "Remote:" .. desc.Name)
                            return
                        end
                    end
                end
            end))
        end
    end
end
pcall(attachRemoteListeners)

local detectorStatusLbl = Instance.new("TextLabel")
detectorStatusLbl.Name = "BuckshotStatusLabel"
detectorStatusLbl.Parent = pBuckshot
detectorStatusLbl.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
detectorStatusLbl.BackgroundTransparency = 0.1
detectorStatusLbl.Size = UDim2.new(1, -8, 0, 68)
detectorStatusLbl.Font = Enum.Font.GothamSemibold
detectorStatusLbl.Text = "Status: OFF | next peluru : -\nSumber: Menunggu data"
detectorStatusLbl.TextColor3 = Color3.fromRGB(0, 255, 200)
detectorStatusLbl.TextSize = 11
detectorStatusLbl.TextWrapped = true
Instance.new("UICorner", detectorStatusLbl).CornerRadius = UDim.new(0, 6)

local detectorHintLbl = Instance.new("TextLabel")
detectorHintLbl.Name = "BuckshotHintLabel"
detectorHintLbl.Parent = pBuckshot
detectorHintLbl.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
detectorHintLbl.BackgroundTransparency = 0.1
detectorHintLbl.Size = UDim2.new(1, -8, 0, 48)
detectorHintLbl.Font = Enum.Font.Gotham
detectorHintLbl.Text = "Floating teks 'next peluru : isi/kosong' bisa digeser. Jika tetap '-', berarti game menyimpan urutan peluru murni di server."
detectorHintLbl.TextColor3 = Color3.fromRGB(190, 195, 220)
detectorHintLbl.TextSize = 10
detectorHintLbl.TextWrapped = true
Instance.new("UICorner", detectorHintLbl).CornerRadius = UDim.new(0, 6)

t6R2j9M4(pBuckshot, "Deteksi Next Peluru", function(sT)
    buckshotDetectorEn = sT
    floatCard.Visible = sT
    if sT then
        pcall(rebuildValueCache)
        pcall(attachRemoteListeners)
    else
        setNextShellState(nil, "OFF")
    end
end)

spawnLoop(function()
    if buckshotDetectorEn and not scriptEnded then
        local detected, srcInfo = nil, nil
        pcall(function()
            detected, srcInfo = scanBuckshotFast()
        end)
        setNextShellState(detected, srcInfo)
    end
    if m4F8e1Y6.Visible and pBuckshot.Visible then
        detectorStatusLbl.Text = string.format(
            "Detector: %s | %s\nSumber: %s",
            buckshotDetectorEn and "ON" or "OFF",
            currentNextShellText,
            lastSourceInfo
        )
    end
    task.wait(0.6)
end)

print("waguri-hub v5.1 (Info Server + Smooth Buckshot Next Peluru Detector) loaded!")
