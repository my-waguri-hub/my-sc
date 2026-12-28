-- ==========================================
-- ADDON MANDIRI V2: DBD SOUND TRACK + ON/OFF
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
	local startSoundId = nil
	local hitSoundId = nil
	local startSound = nil
	local hitSound = nil

	-- Simpan volume asli sound bawaan: [SoundInstance] = originalVolume
	local savedVolumes = {}
	-- Simpan sound yang sempat berbunyi tepat saat skill check muncul agar bisa direndam
	local activeCheckSounds = {}
	local wasCheckVisible = false
	local lastHitTime = 0

	local function getReqFunc()
		if type(request) == "function" then return request end
		if type(http_request) == "function" then return http_request end
		if type(syn) == "table" and type(syn.request) == "function" then return syn.request end
		return nil
	end

	local function loadAudioAsset(url, fileName)
		if type(getcustomasset) ~= "function" or type(writefile) ~= "function" then
			warn("[DBD Sound] Executor tidak mendukung getcustomasset / writefile.")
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

		if ok and asset then
			return asset
		end
		warn("[DBD Sound] Gagal memuat audio: " .. tostring(fileName))
		return nil
	end

	local function ensureSounds()
		if not startSoundId then
			startSoundId = loadAudioAsset(DBD_START_URL, "waguri_dbd_check_start.mp3")
		end
		if not hitSoundId then
			hitSoundId = loadAudioAsset(DBD_HIT_URL, "waguri_dbd_great_skill_check.mp3")
		end

		if startSoundId and not startSound then
			local s = Instance.new("Sound")
			s.Name = "WaguriDBDCheckStart"
			s.SoundId = startSoundId
			s.Volume = 1.35
			s.Parent = SoundService
			startSound = s
		end

		if hitSoundId and not hitSound then
			local s = Instance.new("Sound")
			s.Name = "WaguriDBDGreatSkillCheck"
			s.SoundId = hitSoundId
			s.Volume = 1.5
			s.Parent = SoundService
			hitSound = s
		end
	end

	local function playStart()
		if not enabled then return end
		ensureSounds()
		if startSound then
			pcall(function()
				startSound:Stop()
				startSound.TimePosition = 0
				startSound:Play()
			end)
		end
	end

	local function playHit()
		if not enabled then return end
		local now = os.clock()
		if (now - lastHitTime) < 0.12 then return end
		lastHitTime = now
		ensureSounds()
		if hitSound then
			pcall(function()
				hitSound:Stop()
				hitSound.TimePosition = 0
				hitSound:Play()
			end)
		end
	end

	local function isOurSound(obj)
		return obj == startSound or obj == hitSound
	end

	local function isSkillCheckRelatedSound(obj)
		if not obj or not obj:IsA("Sound") or isOurSound(obj) then
			return false
		end
		local n = obj.Name:lower()
		local full = obj:GetFullName():lower()
		if n:find("skillcheck") or n:find("skill_check") or n:find("skill-check")
			or n:find("check") or n:find("great") or n:find("good") or n:find("alert") or n:find("tick") then
			if full:find("skill") or full:find("check") or full:find("gen") or full:find("survivor") or full:find("playergui") or full:find("ui") then
				return true
			end
		end
		return false
	end

	local function lowerSoundVolume(snd, targetVol)
		if not snd or not snd.Parent or not snd:IsA("Sound") or isOurSound(snd) then
			return
		end
		pcall(function()
			if savedVolumes[snd] == nil then
				savedVolumes[snd] = snd.Volume
			end
			local baseVol = savedVolumes[snd] or snd.Volume
			snd.Volume = math.min(baseVol, targetVol)
		end)
	end

	-- Kecilkan suara skill check bawaan & suara singkat yang memutar saat skill check muncul
	local function dampenSkillCheckSounds(duringCheckPopup)
		for _, d in ipairs(game:GetDescendants()) do
			if d:IsA("Sound") and not isOurSound(d) then
				if isSkillCheckRelatedSound(d) then
					lowerSoundVolume(d, 0.02)
				elseif duringCheckPopup and d.IsPlaying and d.TimeLength > 0 and d.TimeLength <= 4.5 then
					-- Suara efek pendek yang sedang berbunyi persis saat skill check muncul
					activeCheckSounds[d] = true
					lowerSoundVolume(d, 0.05)
				end
			end
		end
	end

	local function restoreAllSounds()
		for snd, origVol in pairs(savedVolumes) do
			if snd and snd.Parent then
				pcall(function()
					snd.Volume = origVol
				end)
			end
		end
		table.clear(savedVolumes)
		table.clear(activeCheckSounds)
	end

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
	toggleBtn.Size = UDim2.new(0, 132, 0, 34)
	toggleBtn.Position = UDim2.new(0.5, -66, 0.14, 0)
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
			task.spawn(function()
				ensureSounds()
				if enabled then
					dampenSkillCheckSounds(false)
				end
			end)
		else
			toggleBtn.Text = "Sound Track: OFF"
			toggleBtn.TextColor3 = Color3.fromRGB(255, 110, 110)
			toggleBtn.BackgroundColor3 = Color3.fromRGB(45, 22, 26)
			restoreAllSounds()
		end
	end

	toggleBtn.MouseButton1Click:Connect(function()
		setSoundTrackState(not enabled)
	end)

	-- Preload audio di awal
	task.spawn(function()
		ensureSounds()
		if enabled then
			dampenSkillCheckSounds(false)
		end
	end)

	-- Rendam otomatis sound baru yang muncul saat fitur aktif
	game.DescendantAdded:Connect(function(d)
		if not enabled then return end
		if d:IsA("Sound") and isSkillCheckRelatedSound(d) then
			lowerSoundVolume(d, 0.02)
			pcall(function() d:Stop() end)
			local low = d.Name:lower()
			if low:find("start") or low:find("appear") or low:find("alert") then
				playStart()
			elseif low:find("great") or low:find("hit") or low:find("success") then
				playHit()
			end
		end
	end)

	-- Saat tombol/layar ditekan saat skill check muncul
	UserInputService.InputBegan:Connect(function(input)
		if not enabled or not isSurvivor() then return end
		if wasCheckVisible and (
			input.KeyCode == Enum.KeyCode.Space or
			input.UserInputType == Enum.UserInputType.Touch or
			input.UserInputType == Enum.UserInputType.MouseButton1
		) then
			dampenSkillCheckSounds(true)
			playHit()
		end
	end)

	-- Pantau kemunculan SkillCheckPromptGui.Check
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
			dampenSkillCheckSounds(true)
			playStart()
		elseif visibleNow then
			-- Jaga agar sound bawaan skill check tetap kecil selama prompt terbuka
			for snd, _ in pairs(activeCheckSounds) do
				if snd and snd.Parent then
					lowerSoundVolume(snd, 0.05)
				end
			end
		elseif not visibleNow and wasCheckVisible then
			-- Kembalikan sound efek non-skillcheck yang sempat dikecilkan setelah skill check selesai
			for snd, origVol in pairs(savedVolumes) do
				if activeCheckSounds[snd] and snd and snd.Parent then
					pcall(function() snd.Volume = origVol end)
					savedVolumes[snd] = nil
					activeCheckSounds[snd] = nil
				end
			end
		end

		wasCheckVisible = visibleNow
	end)

	_G.WaguriSetSoundTrack = setSoundTrackState
	_G.WaguriPlayDbdHitSound = playHit

	print("[Addon V2] DBD Sound Track + Tombol ON/OFF siap dites!")
end)
