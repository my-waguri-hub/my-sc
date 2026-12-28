-- ==========================================
-- ADDON MANDIRI V4: SMOOTH DBD SOUND TRACK
-- ==========================================
pcall(function()
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local SoundService = game:GetService("SoundService")
	local CoreGui = game:GetService("CoreGui")

	local LocalPlayer = Players.LocalPlayer
	if not LocalPlayer then
		repeat task.wait(0.1) LocalPlayer = Players.LocalPlayer until LocalPlayer
	end

	local DBD_START_URL = "https://raw.githubusercontent.com/my-waguri-hub/my-sc/refs/heads/main/dbd_check_start.mp3"
	local DBD_HIT_URL = "https://raw.githubusercontent.com/my-waguri-hub/my-sc/refs/heads/main/dbd-great-skill-check-skillcheck.mp3"

	local enabled = true
	local startSound = nil
	local hitSound = nil
	local isPreparing = false

	local knownSkillCheckSounds = {}
	local savedVolumes = {}
	local wasCheckVisible = false
	local lastHitTime = 0

	local dbdGroup = SoundService:FindFirstChild("WaguriDBDGroup")
	if not dbdGroup then
		dbdGroup = Instance.new("SoundGroup")
		dbdGroup.Name = "WaguriDBDGroup"
		dbdGroup.Volume = 1
		dbdGroup.Parent = SoundService
	end

	local function getReqFunc()
		if type(request) == "function" then return request end
		if type(http_request) == "function" then return http_request end
		if type(syn) == "table" and type(syn.request) == "function" then return syn.request end
		return nil
	end

	local function loadAudioAsset(url, fileName)
		if type(getcustomasset) ~= "function" or type(writefile) ~= "function" then
			return nil
		end

		local ok, asset = pcall(function()
			local body = nil
			local reqFn = getReqFunc()
			if reqFn then
				local res = reqFn({ Url = url, Method = "GET" })
				body = res and (res.Body or res.body)
			elseif type(game.HttpGet) == "function" then
				body = game:HttpGet(url)
			end

			if type(body) == "string" and #body > 0 then
				writefile(fileName, body)
				return getcustomasset(fileName)
			end
			return nil
		end)

		return ok and asset or nil
	end

	local function buildSound(name, assetId, vol)
		local s = Instance.new("Sound")
		s.Name = name
		s.SoundId = assetId
		s.Volume = vol
		s.SoundGroup = dbdGroup
		s.RollOffMode = Enum.RollOffMode.Linear
		s.Parent = SoundService
		return s
	end

	-- Download & buat Sound sekali saja di awal (tanpa memblokir frame game)
	local function prepareSoundsOnce()
		if isPreparing or (startSound and hitSound) then return end
		isPreparing = true

		task.spawn(function()
			pcall(function()
				local sId = loadAudioAsset(DBD_START_URL, "waguri_dbd_check_start.mp3")
				local hId = loadAudioAsset(DBD_HIT_URL, "waguri_dbd_great_skill_check.mp3")

				if sId and not startSound then
					startSound = buildSound("WaguriDBDCheckStart", sId, 1.4)
				end
				if hId and not hitSound then
					hitSound = buildSound("WaguriDBDGreatSkillCheck", hId, 1.5)
				end
			end)
			isPreparing = false
		end)
	end

	local function playStartInstant()
		if not enabled or not startSound then return end
		pcall(function()
			startSound.TimePosition = 0
			startSound:Play()
		end)
	end

	local function playHitInstant()
		if not enabled or not hitSound then return end
		local now = os.clock()
		if (now - lastHitTime) < 0.12 then return end
		lastHitTime = now
		pcall(function()
			hitSound.TimePosition = 0
			hitSound:Play()
		end)
	end

	local function isOurSound(obj)
		return obj == startSound or obj == hitSound
	end

	local function isSkillCheckSound(obj)
		if not obj or not obj:IsA("Sound") or isOurSound(obj) then
			return false
		end
		local n = obj.Name:lower()
		local full = obj:GetFullName():lower()
		if n:find("skillcheck") or n:find("skill_check") or n:find("skill-check")
			or n:find("check") or n:find("great") or n:find("good") or n:find("alert") or n:find("tick") then
			if full:find("skill") or full:find("check") or full:find("gen") or full:find("generator")
				or full:find("survivor") or full:find("playergui") or full:find("ui") then
				return true
			end
		end
		return false
	end

	local function registerAndMuteIfNeeded(snd)
		if not isSkillCheckSound(snd) then return end
		knownSkillCheckSounds[snd] = true
		if enabled then
			pcall(function()
				if savedVolumes[snd] == nil then
					savedVolumes[snd] = snd.Volume
				end
				snd.Volume = 0
				snd:Stop()
			end)
		end
	end

	local function applyMuteList(muteState)
		for snd, _ in pairs(knownSkillCheckSounds) do
			if snd and snd.Parent then
				pcall(function()
					if muteState then
						if savedVolumes[snd] == nil then
							savedVolumes[snd] = snd.Volume
						end
						snd.Volume = 0
					elseif savedVolumes[snd] ~= nil then
						snd.Volume = savedVolumes[snd]
						savedVolumes[snd] = nil
					end
				end)
			else
				knownSkillCheckSounds[snd] = nil
				savedVolumes[snd] = nil
			end
		end
	end

	-- Kumpulkan sound skill check secara bertahap (chunked) di awal agar tidak bikin stuck
	task.spawn(function()
		prepareSoundsOnce()
		local all = game:GetDescendants()
		for i = 1, #all do
			local obj = all[i]
			if obj:IsA("Sound") then
				registerAndMuteIfNeeded(obj)
			end
			if i % 300 == 0 then
				task.wait()
			end
		end
	end)

	-- Tangkap sound baru secara instan tanpa loop berat
	game.DescendantAdded:Connect(function(obj)
		if obj:IsA("Sound") then
			registerAndMuteIfNeeded(obj)
		end
	end)

	local function isSurvivor()
		local team = LocalPlayer.Team
		local tName = team and team.Name:lower() or ""
		if tName == "" or tName:find("killer") or tName:find("spectator") or tName:find("lobby") then
			return false
		end
		return tName:find("survivor") ~= nil
	end

	-- UI Tombol ON/OFF kecil untuk tes langsung di layar
	local guiParent = (type(gethui) == "function" and gethui()) or CoreGui
	if guiParent:FindFirstChild("WaguriSoundTrackTestGui") then
		guiParent.WaguriSoundTrackTestGui:Destroy()
	end

	local testGui = Instance.new("ScreenGui")
	testGui.Name = "WaguriSoundTrackTestGui"
	testGui.ResetOnSpawn = false
	testGui.DisplayOrder = 1000001
	testGui.Parent = guiParent

	local toggleBtn = Instance.new("TextButton")
	toggleBtn.Name = "SoundTrackToggleBtn"
	toggleBtn.Parent = testGui
	toggleBtn.Size = UDim2.new(0, 136, 0, 34)
	toggleBtn.Position = UDim2.new(0.5, -68, 0.14, 0)
	toggleBtn.BackgroundColor3 = Color3.fromRGB(25, 65, 35)
	toggleBtn.TextColor3 = Color3.fromRGB(120, 255, 140)
	toggleBtn.Font = Enum.Font.GothamBold
	toggleBtn.TextSize = 12
	toggleBtn.Text = "Sound Track: ON"
	toggleBtn.Active = true
	toggleBtn.Draggable = true
	Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 8)

	local function setSoundTrackState(newState)
		enabled = newState and true or false
		if enabled then
			toggleBtn.Text = "Sound Track: ON"
			toggleBtn.TextColor3 = Color3.fromRGB(120, 255, 140)
			toggleBtn.BackgroundColor3 = Color3.fromRGB(25, 65, 35)
			prepareSoundsOnce()
			applyMuteList(true)
		else
			toggleBtn.Text = "Sound Track: OFF"
			toggleBtn.TextColor3 = Color3.fromRGB(255, 110, 110)
			toggleBtn.BackgroundColor3 = Color3.fromRGB(45, 22, 26)
			applyMuteList(false)
		end
	end

	toggleBtn.MouseButton1Click:Connect(function()
		setSoundTrackState(not enabled)
	end)

	UserInputService.InputBegan:Connect(function(input)
		if not enabled or not isSurvivor() then return end
		if wasCheckVisible and (
			input.KeyCode == Enum.KeyCode.Space or
			input.UserInputType == Enum.UserInputType.Touch or
			input.UserInputType == Enum.UserInputType.MouseButton1
		) then
			playHitInstant()
		end
	end)

	RunService.Heartbeat:Connect(function()
		if not enabled then
			wasCheckVisible = false
			return
		end

		local pGui = LocalPlayer:FindFirstChild("PlayerGui")
		local prompt = pGui and pGui:FindFirstChild("SkillCheckPromptGui")
		local check = prompt and prompt:FindFirstChild("Check")
		local visibleNow = isSurvivor() and check ~= nil and check.Visible == true and check.Parent ~= nil

		if visibleNow and not wasCheckVisible then
			playStartInstant()
		end

		wasCheckVisible = visibleNow
	end)

	_G.WaguriSetSoundTrack = setSoundTrackState
	_G.WaguriPlayDbdHitSound = playHitInstant

	print("[Addon V4] DBD Sound Track smooth siap dites!")
end)
