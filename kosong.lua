-- ==========================================
-- ADDON MANDIRI: DBD SKILL CHECK SOUND TRACK.
-- ==========================================
pcall(function()
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local SoundService = game:GetService("SoundService")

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
	local mutedSounds = {}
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
		warn("[DBD Sound] Gagal mengunduh/memuat: " .. tostring(fileName))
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
			s.Volume = 1.2
			s.Parent = SoundService
			startSound = s
		end

		if hitSoundId and not hitSound then
			local s = Instance.new("Sound")
			s.Name = "WaguriDBDGreatSkillCheck"
			s.SoundId = hitSoundId
			s.Volume = 1.35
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

	local function isGameSkillCheckSound(obj)
		if not obj or not obj:IsA("Sound") then return false end
		if obj == startSound or obj == hitSound then return false end
		local n = obj.Name:lower()
		if n:find("skillcheck") or n:find("skill_check") or n:find("skill-check") or n:find("check") or n:find("great") or n:find("good") then
			local full = obj:GetFullName():lower()
			if full:find("skill") or full:find("check") or full:find("gen") or full:find("survivor") or full:find("playergui") then
				return true
			end
		end
		return false
	end

	local function setGameSoundsMuted(state)
		if state then
			for _, d in ipairs(game:GetDescendants()) do
				if isGameSkillCheckSound(d) and not mutedSounds[d] then
					pcall(function()
						mutedSounds[d] = d.Volume
						d.Volume = 0
					end)
				end
			end
		else
			for snd, vol in pairs(mutedSounds) do
				if snd and snd.Parent then
					pcall(function() snd.Volume = vol end)
				end
			end
			table.clear(mutedSounds)
		end
	end

	local function isSurvivor()
		local team = LocalPlayer.Team
		local tName = team and team.Name:lower() or ""
		if tName == "" or tName:find("killer") or tName:find("spectator") or tName:find("lobby") then
			return false
		end
		return tName:find("survivor") ~= nil
	end

	-- Muat audio sejak awal di background
	task.spawn(function()
		ensureSounds()
		if enabled then
			setGameSoundsMuted(true)
		end
	end)

	-- Cegah suara bawaan muncul belakangan saat skill check
	game.DescendantAdded:Connect(function(d)
		if not enabled then return end
		if d:IsA("Sound") and isGameSkillCheckSound(d) then
			pcall(function()
				if not mutedSounds[d] then
					mutedSounds[d] = d.Volume
				end
				d.Volume = 0
				d:Stop()
			end)
			local low = d.Name:lower()
			if low:find("start") or low:find("appear") or low:find("alert") then
				playStart()
			elseif low:find("great") or low:find("hit") or low:find("success") then
				playHit()
			end
		end
	end)

	-- Deteksi saat menekan skill check (Space / Touch / Klik)
	UserInputService.InputBegan:Connect(function(input)
		if not enabled or not isSurvivor() then return end
		if wasCheckVisible and (
			input.KeyCode == Enum.KeyCode.Space or
			input.UserInputType == Enum.UserInputType.Touch or
			input.UserInputType == Enum.UserInputType.MouseButton1
		) then
			playHit()
		end
	end)

	-- Deteksi kemunculan skill check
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
			setGameSoundsMuted(true)
			playStart()
		end
		wasCheckVisible = visibleNow
	end)

	-- API global untuk toggle ON/OFF dan dipanggil saat skill check ditekan
	_G.WaguriSetSoundTrack = function(state)
		enabled = state and true or false
		if enabled then
			task.spawn(function()
				ensureSounds()
				if enabled then setGameSoundsMuted(true) end
			end)
		else
			setGameSoundsMuted(false)
		end
	end

	_G.WaguriPlayDbdHitSound = function()
		playHit()
	end

	print("[Addon] DBD Sound Track aktif!")
end)
