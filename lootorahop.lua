-- [[ Lootora Hub / Lootora Hop | Updated Full Build | discord.gg/bwZ5H67KSv ]]
local function __geniter_packed(f, s, var)
	local c = coroutine.wrap(function(a, b, v)
		coroutine.yield()

		for k, v2, v3, v4, v5, v6, v7, v8, v9, v10 in a, b, v do
			coroutine.yield(true, { k, v2, v3, v4, v5, v6, v7, v8, v9, v10 })
		end
	end)

	c(f, s, var)
	return c
end

local n = 931610372
local n2 = 1391026043

local function fn(arg)
	local v2 = typeof

	if v2(game) ~= "Instance" then
		return 316762602, false
	end

	if typeof(workspace) ~= "Instance" then
		return 316762602, false
	end

	if typeof(Vector3.new()) ~= "Vector3" then
		return 316762602, false
	end

	if typeof(CFrame.new()) ~= "CFrame" then
		return 316762602, false
	end
	local v4 = type
	local jobId = game.JobId

	if v4(jobId) ~= "string" then
		return 316762602, false
	end

	if type(game.PlaceId) ~= "number" then
		return 316762602, false
	end

	if type(task) ~= "table" then
		return 316762602, false
	end
	local v6 = type
	local spawn = task.spawn

	if v6(spawn) ~= "function" then
		return 316762602, false
	end
	local flag = false
	local spawn2 = task.spawn

	local function fn2()
		flag = true
	end

	spawn2(fn2)
	if not flag then
		return 316762602, false
	end
	return 316762602, true
end

local v2, v3 = fn(n2 + 2909753908)

if v3 then
	repeat
		wait()
	until game:IsLoaded()


	-- ============================================================================
	-- SECTION 1: KEY SYSTEM REMOVED (BYPASSED)
	-- ============================================================================
	local v4 = 261764609
	local v5 = {
		Valid = true,
		Finished = true,
		Details = {
			valid = true,
			version = "NightHub",
			subscriptionTier = "Pro",
		},
	}

	print("[Lootora Hop] Loading script...")
	print("[Lootora Hop]", "Ready!")

	pcall(function()
		local flag = false

		while not flag do
			game:GetService("StarterGui"):SetCore(
				"SendNotification",
				{ Title = "Lootora Hop", Text = "Loaded Lootora Hop! Waiting UI...", Duration = 5 }
			)
			flag = true
		end
	end)

	local Players = game:GetService("Players")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Workspace = game:GetService("Workspace")
	local HttpService = game:GetService("HttpService")
	game:GetService("TweenService")
	local RunService = game:GetService("RunService")
	local Lighting = game:GetService("Lighting")
	local TeleportService = game:GetService("TeleportService")

	local tbl = {
		Running = true,
		Version = "v1.3",
		ReportEvery = 30,
		ProofTime = 35,
		JoinedTime = 7200,
		Castle = Vector3.new(-5541, 314, -2961),
		FullMoon = "9709149431",
		NearMoon = "9709149052",
		Base = "https://nighthub.site",
		UiUrl = "https://nighthub.site/windui.lua",
		KeyFile = "NightHub/tester-key.txt",
		ConfigFolder = "Lootora Hop",
		BlacklistFile = "BlacklistJobId.json",
		BlacklistLimit = 200,
		NotifyIcon = "rbxassetid://81832031961382",
		AttackRange = 120,
		TweenSpeed = 300,
		BoatSpeed = 350,
		BoatRange = 2000,
		InstantRange = 50,
		SnapRange = 50,
		EntranceRange = 3000,
		MasteryNeeded = 350,
		SeaIndex = { Sea1 = 1, Sea2 = 2, Sea3 = 3 },
		Bosses = {
			"Cake Prince",
			"rip_indra",
			"rip_indra True Form",
			"Dough King",
			"Cursed Captain",
			"Soul Reaper",
			"Darkbeard",
			"Tyrant of the Skies",
			"Deandre",
			"Urban",
			"Diablo",
		},
		SelectableBosses = {
			"rip_indra",
			"Dough King",
			"Tyrant of the Skies",
			"Darkbeard",
			"Cursed Captain",
			"Soul Reaper",
			"Cake Prince",
			"Elite",
		},
	}

	tbl.BossGroups = {
		rip_indra = { "rip_indra", "rip_indra True Form" },
		Elite = { "Urban", "Deandre", "Diablo" },
	}

	tbl.BossApi = {
		rip_indra = "rip_indra",
		["Cursed Captain"] = "Cursed Captain",
		["Tyrant of the Skies"] = "Tyrant",
		["Dough King"] = "Dough King",
		["Soul Reaper"] = "Soul Reaper",
		["Cake Prince"] = "Cake Prince",
		Darkbeard = "Darkbeard",
		Elite = "Elite Hunter",
		Sword = "Legendary Sword",
	}

	tbl.IslandApi = {
		MysticIsland = "Mirage Island",
		KitsuneIsland = "Kitsune Island",
		PrehistoricIsland = "Prehistoric",
	}

	tbl.FinderQuery = {
		Fruit = { "Fruit" },
		Berry = { "Berr" },
		["Legendary Sword"] = { "Legendary Sword", "Shizu", "Saishi", "Oroshi" },
	}

	local realNames = { Shizu = "Shisui", Saishi = "Saddi", Oroshi = "Wando" }
	realNames.Berries = "Berry"
	tbl.RealNames = realNames
	tbl.LegendaryItems = { "God's Chalice", "Fist Of Darkness", "Hellfire Torch" }
	tbl.TripleKatana = { "Shizu", "Oroshi", "Saishi" }
	tbl.ToolTypes = { "Melee", "Sword", "Blox Fruit", "Gun" }
	local tbl2 = { Title = "Teleport To Travel Dressrosa", Desc = "Teleport to sea 2" }
	local v6 = bit32.bor(0, v4)
	local travels = {}
	tbl2.Remote = "TravelDressrosa"
	travels[1] = { Title = "Teleport To Travel Main", Desc = "Teleport to sea 1", Remote = "TravelMain" }
	travels[2] = tbl2
	travels[3] = { Title = "Teleport To Travel Zou", Desc = "Teleport to sea 3", Remote = "TravelZou" }
	tbl.Travels = travels
	local tbl3 = {}
	local v7 = bit32.bxor(7, v6)
	tbl3.Title = "Dough King"
	tbl3.Api = "Dough King"
	tbl3.Icon = "crown"
	local tbl4 = { Title = "Cake Prince" }
	local v8 = bit32.bor(v6, 2141604047)
	tbl4.Api = "Cake Prince"
	tbl4.Icon = "cake"
	local tbl5 = {}
	local v9 = tbl4
	local v10 = bit32.bxor(v2, v7)
	tbl5.Title = "Tyrant of the Skies"
	tbl5.Api = "Tyrant"
	tbl5.Icon = "cloud-lightning"
	local tbl6 = { Title = "Cursed Captain" }
	local v11 = bit32.band(v8, 262774338)
	tbl6.Api = "Cursed Captain"
	tbl6.Icon = "anchor"

	local tbl7 = { Title = "Prehistoric Island", Api = "Prehistoric" }
	local v13 = table.pack(bit32.band(v10 // 3, 4294967295))
	local v14 = table.pack(bit32.band(v11, 4294967295))
	local v15 = table.pack(bit32.band(v13[1], 65535))
	local v16 = table.pack(bit32.rshift(v13[1], 16))
	local v17 = table.pack(bit32.band(v14[1], 65535))
	local v18 = bit32.band(
		v15[1] * v17[1] + bit32.lshift(bit32.band(v15[1] * bit32.rshift(v14[1], 16) + v16[1] * v17[1], 65535), 16),
		4294967295
	)
	tbl7.Icon = "mountain"
	local tbl8 = { Title = "Fruit", Api = "Fruit" }
	local v19 = bit32.band(v11, v4)
	tbl8.Icon = "apple"

	tbl.HopTabs = {
		tbl3,
		{ Title = "Rip Indra", Api = "rip_indra", Icon = "zap" },
		v9,
		{ Title = "Soul Reaper", Api = "Soul Reaper", Icon = "skull" },
		tbl5,
		{ Title = "Elite", Api = "Elite Hunter", Icon = "target" },
		{ Title = "Darkbeard", Api = "Darkbeard", Icon = "ghost" },
		tbl6,
		{ Title = "Sword Legend", Api = "Legendary Sword", Icon = "sword" },
		{ Title = "Haki Legendary", Api = "Legendary Haki", Icon = "sparkles" },
		{ Title = "Castle Raid (Pirate Raid)", Api = "Pirate Raid", Icon = "castle" },
		{ Title = "Full Moon", Api = "Full Moon", Icon = "moon" },
		{ Title = "Near Moon", Api = "Near Full Moon", Icon = "moon-star" },
		{ Title = "Mirage Island", Api = "Mirage Island", Icon = "eye" },
		{ Title = "Kitsune Island", Api = "Kitsune Island", Icon = "flame" },
		tbl7,
		tbl8,
		{ Title = "Berry", Api = "Berry", Icon = "cherry" },
	}

	local n4 = v19 + v4

	tbl.Entrances = {
		{
			["Sky Arena 1"] = Vector3.new(-4654, 872, -1759),
			["Sky Arena 2"] = Vector3.new(-7894, 5547, -380),
			["UnderWater City 1"] = Vector3.new(3876, 35, -1939),
			["UnderWater City 2"] = Vector3.new(61163, 11, 1819),
		},
		{
			Mansion = Vector3.new(-288, 305, 613),
			["Swan Room"] = Vector3.new(2284, 15, 897),
			["Out Ship"] = Vector3.new(-6518, 83, -145),
			["In Ship"] = Vector3.new(923, 125, 32883),
		},
		{
			Mansion = Vector3.new(-12550, 337, -7476),
			["Castle On The Sea"] = Vector3.new(-5073, 314, -3152),
			["Hydra Island"] = Vector3.new(5681, 1013, -313),
			["Great Tree"] = Vector3.new(3028, 2280, -7324),
			["Temple Of Time"] = Vector3.new(28294, 14896, 103),
		},
	}

	tbl.TempleCenter = Vector3.new(28609, 14896, 106)
	tbl.TempleEntrance = Vector3.new(28294, 14896, 103)
	local cframe = CFrame.new

	tbl.TempleExit = cframe(28610, 14897, 105)
	tbl.GhoulShop = CFrame.new(919, 125, 33457)
	tbl.TushitaGate = CFrame.new(5717.06592, 18.8161335, 252.124573)
	local cframe2 = CFrame.new(0, 30, 0)
	local v23 = bit32.bxor(v18 // 11, n4)
	tbl.FarAbove = cframe2
	tbl.FruitOffset = CFrame.new(0, 5, 4)
	local tbl9 = {}
	local tbl10 = {}
	local tbl11 = {}
	local tbl12 = { Items = {}, Updated = 0 }
	local tbl13 = {}
	local tbl14 = { LastMove = 0 }
	local tbl15 = {}
	local tbl16 = { Buttons = {} }
	local tbl17 = {}
	local tbl18 = {}
	local Crypto = {}
	local tbl20 = { Offset = 0, Seq = 0, Tried = {}, SaidAt = {} }

	local reasons = {
		http = "Executor không hỗ trợ http request",
		offline = "Không kết nối được server finder, thử lại sau",
		key = "Key sai / hết hạn, finder đang dùng bản Free",
		banned = "Acc bị finder chặn 24h (báo server ảo)",
		ip = "Mạng có quá nhiều người dùng finder, đợi vài phút",
		slow = "Thao tác quá nhanh, đợi 30s",
		cool = "Thao tác quá nhanh, đợi 30s",
		poison = "Finder chưa nhận báo cáo server này, đợi 1 phút",
		job = "Finder mất phiên server này, đợi 1 phút",
		gone = "Server đã hết hạn, bấm Refresh lại",
		same = "Bạn đang ở server này rồi",
		joined = "Server này đã vào trước đó",
		token = "Mạng lag, thử lại",
		seq = "Mạng lag, thử lại",
		hash = "Mạng lag, thử lại",
	}

	local v24 = bit32.lshift(v23, 16)
	reasons.clock = "Đang đồng bộ giờ, thử lại"
	reasons.sig = "Script cũ, tải lại bản mới"
	reasons.premium = "Server mới, bản Free đợi 10s (Premium vào ngay)"
	reasons.full = "Server đã đầy"
	tbl20.Reasons = reasons

	tbl20.Why = function(arg)
		local reasons2 = tbl20.Reasons
		local v = tostring
		local v25, v26, str

		if arg then
			v25 = reasons2
			v26 = v
			str = arg
		else
			v25 = reasons2
			v26 = v
			str = ""
		end

		return v25[v26(str)] or "Finder lỗi: " .. tostring(arg)
	end

	local function appKey()
		local tbl21 = {
			99,
			57,
			107,
			60,
			109,
			59,
			105,
			63,
			111,
			62,
			104,
			56,
			98,
			106,
			110,
			108,
			60,
			59,
			106,
			57,
			99,
			107,
			63,
			109,
			62,
			110,
			56,
			108,
			105,
			98,
			111,
			104,
			107,
			109,
			98,
			63,
			59,
			104,
			57,
			60,
			108,
			56,
			99,
			111,
			62,
			105,
			106,
			107,
			63,
			110,
			60,
			98,
			104,
			59,
			109,
			57,
			105,
			56,
			107,
			62,
			108,
			63,
			110,
			99,
		}

		local tbl22 = { nil, 0, #tbl21 + 0, nil, 1 }
		local v = tbl22[3]
		local n7 = tbl22[2] + 1
		local v25 = tbl21
		local v26 = table.create(#tbl21)
		local v27 = n7
		tbl22[2] = v27
		local v28, concat

		if n7 <= v then
			local v29 = v27
			local char = string.char
			local bxor = bit32.bxor

			while true do
				v26[v29] = char(bxor(v25[v29], 90))
				local v30 = tbl22[3]
				local n8 = tbl22[2] + 1
				local v31 = n8
				tbl22[2] = v31

				if not (n8 <= v30) then
					break
				end

				v29 = v31
				char = string.char
				bxor = bit32.bxor
			end

			v28 = v26
			concat = table.concat
		else
			v28 = v26
			concat = table.concat
		end

		return concat(v28)
	end

	local n5 = v24 // 130
	tbl20.AppKey = appKey
	local n6 = bit32.bxor(469989937, v4) + 4158840089
	local v25 = table.pack(bit32.band(v4, 4294967295))
	local v26 = table.pack(bit32.band(v25[1], 65535))
	local v27 = bit32.band(
		56601 * v26[1] + bit32.lshift(bit32.band(56601 * bit32.rshift(v25[1], 16) + 63458 * v26[1], 65535), 16),
		4294967295
	)
	local v28 = table.pack(bit32.band(bit32.bnot(v4), 4294967295))
	local v29 = table.pack(bit32.band(v28[1], 65535))
	local n7 = n6
		+ v27
		+ bit32.band(
			56601 * v29[1] + bit32.lshift(bit32.band(56601 * bit32.rshift(v28[1], 16) + 63458 * v29[1], 65535), 16),
			4294967295
		)

	Crypto.K = {
		1116352408,
		1899447441,
		3049323471,
		3921009573,
		961987163,
		1508970993,
		2453635748,
		2870763221,
		3624381080,
		310598401,
		607225278,
		1426881987,
		1925078388,
		2162078206,
		2614888103,
		3248222580,
		3835390401,
		4022224774,
		264347078,
		604807628,
		770255983,
		1249150122,
		1555081692,
		1996064986,
		2554220882,
		2821834349,
		2952996808,
		3210313671,
		3336571891,
		3584528711,
		113926993,
		338241895,
		666307205,
		773529912,
		1294757372,
		1396182291,
		1695183700,
		1986661051,
		2177026350,
		2456956037,
		2730485921,
		2820302411,
		3259730800,
		3345764771,
		3516065817,
		3600352804,
		4094571909,
		275423344,
		430227734,
		506948616,
		659060556,
		883997877,
		958139571,
		1322822218,
		1537002063,
		1747873779,
		1955562222,
		2024104815,
		2227730452,
		2361852424,
		2428436474,
		2756734187,
		3204031479,
		3329325298,
	}

	Crypto.Since = 0

	Crypto.Breathe = function()
		local since = Crypto.Since
		if os.clock() - since < 0.004 then
			return
		end
		task.wait()
		Crypto.Since = os.clock()
	end

	Crypto.Sha = function(arg)
		local n9 = #arg * 8
		local tbl21 = { 1779033703, 3144134277, 1013904242, 2773480762, 1359893119, 2600822924, 528734635, 1541459225 }

		local pack = string.pack
		local str = arg
			.. "\128"
			.. string.rep("\0", (55 - #arg) % 64)
			.. pack(">I4I4", math.floor(n9 / 4294967296), n9 % 4294967296)
		local tbl22 = {}
		local v = str
		local tbl23 = { nil, -63, 64, #str + 0, nil }
		local v30 = tbl23[3]
		local v31 = tbl23[4]
		local n11 = tbl23[2] + v30
		local v32 = v30

		while true do
			local flag = v32 <= 0
			local flag2 = not flag
			local flag3 = n11 >= v31
			local flag4 = n11 <= v31
			local v33, v34, v35

			if flag then
				v33 = flag2
				v34 = flag3
				v35 = flag4
			else
				v33 = flag2
				v34 = flag
				v35 = flag4
			end

			v33 = v33 and v35
			v33 = v34 or v33
			tbl23[2] = n11

			if v33 then
				local v36 = n11
				local v37 = Crypto

				v37.Breathe()
				local tbl24 = { nil, 1, -1, 15, tbl23 }
				local v39 = tbl24[2]
				local v40 = tbl24[4]
				local n12 = tbl24[3] + v39

				while true do
					tbl24[3] = n12

					if not (n12 <= v40) then
						break
					end

					tbl22[n12] = string.unpack(">I4", v, v36 + n12 * 4)
					local v41 = tbl24[2]
					v40 = tbl24[4]
					n12 = tbl24[3] + v41
				end

				local tbl25 = { tbl24[5], 1, 15, 63, nil }

				while true do
					local v41 = tbl25[2]
					local v42 = tbl25[4]
					local n13 = tbl25[3] + v41
					tbl25[3] = n13

					if not (n13 <= v42) then
						break
					end

					local v43 = tbl22[n13 - 15]
					local rshift = bit32.rshift
					local bxor = bit32.bxor
					local v44 = tbl22[n13 - 2]
					local rshift2 = bit32.rshift
					tbl22[n13] = (
						tbl22[n13 - 16]
						+ bit32.bxor(bit32.rrotate(v43, 7), bit32.rrotate(v43, 18), rshift(v43, 3))
						+ tbl22[n13 - 7]
						+ bxor(bit32.rrotate(v44, 17), bit32.rrotate(v44, 19), rshift2(v44, 10))
					) % 4294967296
				end

				local v41 = tbl25[1]
				local value, v42, v43, v44, v45, v46, v47, v48 = table.unpack(tbl21)
				local tbl26 = { v41, 1, -1, nil, 63 }

				while true do
					local v49 = tbl26[2]
					local v50 = tbl26[5]
					local n13 = tbl26[3] + v49
					tbl26[3] = n13

					if not (n13 <= v50) then
						break
					end

					local rrotate = bit32.rrotate
					local v51 = bit32.bxor(bit32.rrotate(v45, 6), bit32.rrotate(v45, 11), rrotate(v45, 25))
					local band = bit32.band
					local bnot = bit32.bnot
					local v52 = Crypto.K[n13 + 1]
					local n14 = (v48 + v51 + bit32.bxor(bit32.band(v45, v46), band(bnot(v45), v47)) + v52 + tbl22[n13])
						% 4294967296
					local rrotate2 = bit32.rrotate
					local v53 = bit32.bxor(bit32.rrotate(value, 2), bit32.rrotate(value, 13), rrotate2(value, 22))
					local band2 = bit32.band
					local v54 = bit32.bxor(bit32.band(value, v42), bit32.band(value, v43), band2(v42, v43))
					local n15 = (v44 + n14) % 4294967296
					v44 = v43
					v43 = v42
					v42 = value
					value = (n14 + v53 + v54) % 4294967296
					v48 = v47
					v47 = v46
					v46 = v45
					v45 = n15
				end

				tbl23 = tbl26[1]
				local v49 = __geniter_packed({ value, v42, v43, v44, v45, v46, v47, v48 }, nil, nil)
				local v50 = table.pack(v49())

				if v50[1] then
					local v51 = (v50[2])[1]
					local v52 = (v50[2])[2]

					while true do
						tbl21[v51] = (tbl21[v51] + v52) % 4294967296
						local v53 = table.pack(v49())

						if not v53[1] then
							break
						end

						v51 = (v53[2])[1]
						v52 = (v53[2])[2]
					end
				end

				local v51 = tbl23[3]
				v31 = tbl23[4]
				n11 = tbl23[2] + v51
				v32 = v51
				continue
			end

			break
		end

		return string.pack(">I4I4I4I4I4I4I4I4", table.unpack(tbl21))
	end

	Crypto.Hex = function(arg)
		return (string.gsub(arg, ".", function(arg2)
			return string.format("%02x", string.byte(arg2))
		end))
	end

	Crypto.Xor = function(arg, arg2)
		local tbl21 = { nil, nil, 1, 0, #arg + 0 }
		local v = table.create(#arg)
		local v30 = tbl21[4]

		while true do
			local v31 = tbl21[5]
			local n8 = v30 + 1
			local v32 = n8
			tbl21[4] = v32

			if not (n8 <= v31) then
				break
			end

			local v33 = v32

			if v33 % 4096 == 0 then
				Crypto.Breathe()
			end

			local byte = string.byte
			v[v33] = string.char(bit32.bxor(string.byte(arg, v33), byte(arg2, v33)))
			v30 = tbl21[4]
		end

		return table.concat(v)
	end

	Crypto.Hmac = function(arg, arg2)
		local v = nil
		local n8 = 1

		while n8 <= 1 do
			local str = arg .. string.rep("\0", 64 - #arg)
			local sha = Crypto.Sha
			local str2 = Crypto.Xor(str, string.rep("6", 64)) .. arg2
			arg = str
			arg2 = sha
			v = str2
			n8 = 2
		end

		local v30 = arg2(v)
		return Crypto.Hex(Crypto.Sha(Crypto.Xor(arg, string.rep("\\", 64)) .. v30))
	end

	Crypto.Stream = function(arg, arg2, arg3)
		local tbl21 = { math.ceil(arg3 / 32) - 1 + 0, nil, nil, 1, -1 }
		local tbl22 = {}

		while true do
			local v = tbl21[1]
			local n8 = tbl21[5] + 1
			local v30 = n8
			tbl21[5] = v30

			if n8 <= v then
				table.insert(tbl22, Crypto.Sha(arg .. arg2 .. v30))
			else
				break
			end
		end

		return string.sub(table.concat(tbl22), 1, arg3)
	end

	Crypto.Random = function(arg)
		local v = nil
		local str = nil
		local n8 = 1

		while n8 <= 1 do
			v = HttpService:GenerateGUID(false)
			str = Players.LocalPlayer.UserId .. game.JobId .. os.clock()
			n8 = 2
		end

		return string.sub(Crypto.Hex(Crypto.Sha(v .. str)), 1, arg * 2)
	end

	local function seal(arg, arg2)
		local flag = true

		while flag do
			local v = Crypto.Random(12)
			local v30 = Crypto.Hex(Crypto.Xor(arg2, Crypto.Stream(arg, v, #arg2)))
			arg2 = v .. string.sub(Crypto.Hmac(arg, v .. v30), 1, 32) .. v30
			flag = false
		end

		return arg2
	end

	local v30 = bit32.bxor(n7, 16655230)
	Crypto.Seal = seal

	Crypto.Open = function(arg, arg2)
		if type(arg2) ~= "string" then
			return
		end
		local n8 = #arg2

		if not (n8 < 56) then
			local v = n8

			while true do
				if v >= 56 then
					local str = string.sub(arg2, 1, 24)
					local str2 = string.sub(arg2, 57)

					if string.sub(Crypto.Hmac(arg, str .. str2), 1, 32) ~= string.sub(arg2, 25, 56) then
						return
					end

					local v31 = string.gsub(str2, "%x%x", function(arg3)
						return string.char(tonumber(arg3, 16))
					end)

					local ok, result =
						pcall(HttpService.JSONDecode, HttpService, Crypto.Xor(v31, Crypto.Stream(arg, str, #v31)))
					if ok then
						return result
					end
					return
				else
					local n9 = #arg2
					if n9 < 56 then
						break
					end
					v = n9
				end
			end
		end
	end

	tbl20.Sender = function()
		local v = nil
		local v31 = request
		local request_

		if v31 then
			request_ = v31
		else
			request_ = http_request

			if not request_ then
				request_ = type(syn) == "table" and syn.request
			end
		end

		local v32 = type

		if v32(request_) == "function" then
			local v33 = v32
			local flag = type(isfunctionhooked) == "function"

			if flag then
				local v34 = flag
				local ok, result = pcall(isfunctionhooked, request_)

				if ok then
					v = result

					if v ~= true then
						repeat
							if v33(v34) ~= "table" then
								return request_
							end
						until v == true
					end
				else
					while true do
						if v33(v34) ~= "table" then
							return request_
						elseif v == true then
							break
						end
					end
				end

				while true do
					if type(restorefunction) == "function" then
						pcall(restorefunction, request_)
					end

					if type(clonefunction) == "function" then
						return clonefunction(request_)
					end

					while true do
						if v33(v34) ~= "table" then
							return request_
						elseif v == true then
							break
						end
					end
				end
			end

			return request_
		end
	end

	tbl20.License = function()
		local key = type(getgenv) == "function" and getgenv().NightHubKey
		if type(key) == "string" and key ~= "" then
			return key
		end
		return ""
	end

	tbl20.Send = function(arg, arg2, arg3)
		local v = arg2
		local v31 = arg
		local v32 = arg3
		local v33 = tbl20.Sender()

		if not v33 then
			return nil, "http"
		end

		v["X-NH-Client"] = "BF1"

		v["Content-Type"] = "text/plain"
		local ok, result = pcall(v33, { Url = v31, Method = "POST", Headers = v, Body = v32 })

		if not ok then
			return nil, "offline"
		end

		local v34 = result

		if type(v34) ~= "table" then
			return nil, "offline"
		end
		local v35 = pcall
		local jsonDecode = HttpService.JSONDecode
		local v36 = HttpService
		local body = v34.Body
		local v37

		if body then
			local v38, v39 = v35(jsonDecode, v36, body)
			if not v38 then
				return nil, "offline"
			end
			v37 = v39

			if type(v37) == "table" then
				if v37.code == "clock" and tonumber(v37.t) then
					tbl20.Offset = tonumber(v37.t) - DateTime.now().UnixTimestamp
				end

				return v37
			end
		else
			local v38, v39 = v35(jsonDecode, v36, "")
			if not v38 then
				return nil, "offline"
			end
			v37 = v39

			if type(v37) == "table" then
				if v37.code == "clock" and tonumber(v37.t) then
					tbl20.Offset = tonumber(v37.t) - DateTime.now().UnixTimestamp
				end

				return v37
			end
		end

		return nil, "offline"
	end

	local function start()
		local v = nil
		local str, v32, n11

		if gethwid then
			local v33 = select
			local v34 = pcall

			str = v33(2, v34(gethwid)) or ""
			v32 = tbl20.License()
		else
			str = ""
			v32 = tbl20.License()
		end

		local v33 = tbl20
		local v34, badKey

		if v32 == v33.BadKey then
			v34 = v33
			badKey = ""
		else
			v34 = v33
			badKey = tbl20.License()
		end

		local v35 = nil
		local v36 = nil
		local tbl21 = { nil, 1, v, 2, 0 }
		local v37 = tbl21[5]
		local exitTo = nil
		local n14, v38, v39

		while true do
			local n15 = v37 + 1
			local v40 = n15
			tbl21[5] = v40

			if not (n15 <= 2) then
				break
			end

			local v41 = v40
			local v42 = tbl20.AppKey()

			local offset = tbl20.Offset
			local seal2 = Crypto.Seal
			local str2 = tostring(DateTime.now().UnixTimestamp + offset)
			local v43 = v42

			local v44 = seal2(
				v43,
				HttpService:JSONEncode({
					u = tostring(Players.LocalPlayer.UserId),
					p = tostring(game.PlaceId),
					j = game.JobId,
					n = Crypto.Random(16),
					k = badKey,
					h = tostring(str),
				})
			)

			v38, v39 = tbl20.Send(
				tbl.Base .. "/BF/Servers/Session",
				{ ["X-NH-Ts"] = str2, ["X-NH-Sig"] = Crypto.Hmac(v43, "S|" .. str2 .. "|" .. v44) },
				v44
			)

			if not v38 then
				exitTo = 1
				break
			end

			v35 = v39
			v36 = v38

			if v36.code ~= "clock" then
				exitTo = 2
				break
			else
				if v41 == 1 then
					task.wait()
				end

				v37 = tbl21[5]
			end
		end

		if exitTo == 1 then
			v35 = v39
			v36 = v38
			if not v36 then
				return nil, v35
			end
		elseif exitTo == 2 then
			if not v36 then
				return nil, v35
			end
		elseif not v36 then
			return nil, v35
		end

		local code = v36.code

		if code == "key" and badKey ~= "" then
			tbl20.BadKey = badKey
			tbl20.KeyError = true
			return tbl20.Start()
		end

		if v36.ok then
			local open = Crypto.Open
			local v41 = tbl20

			local d = v36.d
			local v43 = open(v41.AppKey(), d)

			if not v43 then
				return nil, "offline"
			end

			local v44 = v43

			while v44.token do
				if v34 then
					tbl20.Token = v44.token
					local v45 = tbl20

					v45.SessionKey = v44.key
					tbl20.Seq = 0
					tbl20.PostedAt = nil
					tbl20.Premium = badKey ~= ""
					return true
				end
			end

			return nil, "offline"
		end

		local code2 = v36.code
		local str2, v41

		if code2 then
			str2 = code2
			v41 = nil
		else
			v41 = nil
			str2 = "offline"
		end

		return v41, str2
	end

	tbl20.Start = start

	tbl20.Call = function(arg, arg2, arg3, arg4)
		local v = arg
		local v33 = arg4
		local v34 = arg3
		local v35 = arg2

		while tbl20.Starting do
			task.wait(0.1)
		end

		if not tbl20.Token then
			tbl20.Starting = true
			local ok, result, result2 = pcall(tbl20.Start)
			tbl20.Starting = false
			if not ok then
				tbl20.Error = "offline"
				return nil, "offline"
			end
			local str = result2

			if not result then
				local v36 = tbl20
				local str2, v37

				if str then
					str2 = "Error"
					v37 = v36
				else
					str2 = "Error"
					v37 = v36
					str = "offline"
				end

				v37[str2] = str
				return nil, tbl20.Error
			end
		end

		local v36 = tbl20

		v36.Seq = v36.Seq + 1
		local token = tbl20.Token
		local sessionKey = tbl20.SessionKey
		local v38 = tbl20

		local seq = v38.Seq
		local v39, v40, v41, str

		if v35 then
			v39 = seq
			v40 = sessionKey
			v41 = token
			str = Crypto.Seal(v40, HttpService:JSONEncode(v35))
		else
			v39 = seq
			v40 = sessionKey
			v41 = token

			str = ""
		end

		local offset = tbl20.Offset
		local str2 = tostring(DateTime.now().UnixTimestamp + offset)

		local hmac_ = Crypto.Hmac
		local concat = table.concat
		local tbl21 = {}
		local str3, str4, v43, v44, v45, v46

		if v34 then
			str3 = v34
			str4 = "POST"
			v43 = tbl21
			v44 = concat
			v45 = hmac_
			v46 = str2
		else
			str4 = "POST"
			v43 = tbl21
			v44 = concat
			v45 = hmac_
			v46 = str2
			str3 = ""
		end

		local v47 = table.pack(Crypto.Hex(Crypto.Sha(str)))
		v43[1] = str4
		v43[2] = v
		v43[3] = v46
		v43[4] = v39
		v43[5] = str3

		do
			local values = table.pack(table.unpack(v47, 1, v47.n))
			table.move(values, 1, values.n, 6, v43)
		end

		local v48 = v45(v40, v44(v43, "|"))
		local base = tbl.Base
		local str5, str6, v49, v50, str7

		if v34 then
			str5 = "&hash="
			str6 = "?token="
			v49 = base
			v50 = v48

			str7 = "&server=" .. v34
		else
			str5 = "&hash="
			str6 = "?token="
			v49 = base
			v50 = v48
			str7 = ""
		end

		local v51, v52 = tbl20.Send(
			v49 .. v .. str6 .. v41 .. str5 .. v50 .. str7,
			{ ["X-NH-Ts"] = v46, ["X-NH-Seq"] = tostring(v39) },
			str
		)

		if v51 then
			local v53 = v51
			local flag = v53.code == "token" or v53.code == "seq"

			if not flag then
				flag = v53.code == "hash"
			end

			if flag and tbl20.Token == v41 then
				tbl20.Token = nil
			end

			local ok = v53.ok
			local flag2 = not ok
			local flag3

			if ok then
				flag3 = flag2
			else
				flag3 = not v33
			end

			if flag3 then
				if flag then
					flag3 = flag
				else
					flag3 = v53.code == "clock"
				end
			end

			if flag3 then
				return tbl20.Call(v, v35, v34, true)
			end

			if v53.ok then
				tbl20.Error = nil
				return Crypto.Open(v40, v53.d) or {}
			end

			if v53.code ~= "gone" then
				local code = v53.code

				if code ~= "premium" then
					tbl20.Error = v53.code
				end
			end

			return nil, v53.code
		end

		tbl20.Error = v52
		return nil, v52
	end

	local v33 = bit32.bxor(n5 + 894276452, v30)

	tbl20.Sea = function()
		local n8 = nil
		local n9 = 2
		local flag = false

		while true do
			if flag then
				n8 = 0
				n9 = 1
				flag = false
				continue
			end

			if not (n9 <= 1) then
				local num = tonumber(string.match(tostring(Workspace:GetAttribute("MAP")), "%d"))

				if num then
					n8 = num
					n9 = 1
					flag = false
					continue
				else
					n9 = 0
					flag = true
				end

				continue
			end

			break
		end

		return n8
	end

	tbl20.IsFruit = function(arg)
		if not string.match(arg.Name, "Fruit%s*$") then
			return false
		end

		if not arg:IsA("Tool") then
			if not arg:IsA("Model") then
				return false
			end

			if arg:FindFirstChildOfClass("Humanoid") then
				return false
			end
		end

		local handle = arg:FindFirstChild("Handle")
		return handle ~= nil and handle:IsA("BasePart")
	end

	tbl20.FruitNames = function()
		local tbl21 = {}
		local v, v34, v35 = ipairs(Workspace:GetChildren())
		local v36 = __geniter_packed(v, v34, v35)

		local v39

		while true do
			local exitTo = nil

			while true do
				local v40 = table.pack(v36())

				if not v40[1] then
					break
				end

				v39 = (v40[2])[2]
				if tbl20.IsFruit(v39) then
					exitTo = 1
					break
				end
			end

			if exitTo == 1 then
				local attribute = v39:GetAttribute("OriginalName")
				local v40 = string.match(v39.Name, "^(.-)%s*Fruit%s*$")
				local str, v41, v42, v43

				if v40 then
					local v44 = v36

					str = v40
					v41 = v44
				else
					local v44 = v36
					str = ""
					local v45 = v44

					v41 = v45
				end

				if type(attribute) == "string" and attribute ~= "" then
					local v44 = v41

					local str2 = string.sub(attribute, 1, math.floor(#attribute / 2))
					local v47 = string.match(attribute, ":%s*(.+)$")

					if v47 then
						local v48 = v44

						str = v47
						v41 = v48
					else
						local v48 = v44

						str = str2
						v41 = v48

						str = attribute == str .. "-" .. str and str
					end

					str = str or string.match(attribute, "^(.-)%-") or attribute
				end

				local insert = table.insert
				local flag = str ~= ""
				local v44, v45, v46, v47

				if flag then
					local v48 = v41

					v44 = insert
					v45 = v48
				else
					local v48 = v41

					str = flag
					v44 = insert
					v45 = v48
				end

				str = str or "Fruit"
				v44(tbl21, str)
				v36 = v45

				continue
			end

			break
		end

		return tbl21
	end

	tbl20.Moon = function(arg, arg2)
		local sky = Lighting:FindFirstChildOfClass("Sky")

		if not sky then
			return false
		end

		if not string.find(sky.MoonTextureId, arg, 1, true) then
			return false
		end

		if arg2 and not (Lighting.ClockTime >= 18) and not (Lighting.ClockTime < 5) then
			return false
		end

		return true
	end

	tbl20.Raid = function()
		for _, v35 in ipairs({ Workspace:FindFirstChild("Enemies"), ReplicatedStorage }) do
			local v36 = ipairs
			local v37, children, v38, v39, n10, n11

			if v35 then
				v37 = v36
				children = v35:GetChildren()
			else
				v37 = v36
				children = v35
			end

			if not children then
				children = {}
			end

			local v40, v41, v42 = v37(children)

			for _, v45 in v40, v41, v42 do
				local isModel = v45:IsA("Model")
				local humanoidRootPart, v46, v47, n14, n15, v48, v49, v50, v51

				if isModel then
					humanoidRootPart = v45:FindFirstChild("HumanoidRootPart")
				else
					humanoidRootPart = isModel
				end

				if humanoidRootPart then
					if humanoidRootPart:IsA("BasePart") then
						if tbl13.IsAlive(v45) then
							if (humanoidRootPart.Position - tbl.Castle).Magnitude < 1000 then
								return true
							end

							continue
						end

						continue
					end

					continue
				end
			end
		end

		return false
	end

	tbl20.Scan = function()
		local n8 = 4219263961
		local n9 = 2757597030
		local n10 = 1526762706
		local tbl21 = {}
		local v = tbl20.Sea()
		local map = Workspace:FindFirstChild("Map")

		local function fn3(n11, arg, arg2)
			local insert = table.insert
			local v35 = tbl21
			local tbl22 = {}

			tbl22.n = n11
			local str

			if arg2 then
				str = "s"
			else
				arg2 = "Alive"
				str = "s"
			end

			tbl22[str] = arg2
			tbl22.z = v

			insert(v35, tbl22)
		end

		local v35 = pairs
		local v36 = tbl

		local v39 = fn3
		local v40 = v35
		local v41 = v36

		local v42, v43, v44 = v40(v41.BossApi)
		local v45 = __geniter_packed(v42, v43, v44)
		local v46 = table.pack(v45())

		if v46[1] then
			local v47 = (v46[2])[1]
			local v48 = (v46[2])[2]

			while true do
				if v47 ~= "Sword" and tbl13.Find(v47) then
					local v49 = bit32.bxor(n8, 4194811086)
					v39(v48, v49)
					n10 = n10 // 111 - 2781959208
				end

				local v49 = table.pack(v45())

				if v49[1] then
					v47 = (v49[2])[1]
					v48 = (v49[2])[2]
					continue
				end

				break
			end
		end

		local v47, v48, v49 = pairs(tbl.IslandApi)
		local v50 = map
		local v51 = v39
		local v52 = v50
		local v53 = __geniter_packed(v47, v48, v49)
		local v54 = table.pack(v53())

		if v54[1] then
			local v55 = (v54[2])[1]
			local v56 = (v54[2])[2]

			while true do
				if v52 and v52:FindFirstChild(v55) then
					local v57 = bit32.bxor(n10, 1518070725)
					v51(v56, v57)
				end

				local v57 = table.pack(v53())

				if v57[1] then
					v55 = (v57[2])[1]
					v56 = (v57[2])[2]
					continue
				end

				break
			end
		end

		local v55 = tbl20
		local v56 = table.pack(bit32.band(n8, 4294967295))
		local v57 = table.pack(bit32.band(n10, 4294967295))
		local v58 = table.pack(bit32.band(v56[1], 65535))
		local v59 = table.pack(bit32.rshift(v56[1], 16))
		local v60 = table.pack(bit32.band(v57[1], 65535))
		local v61 = bit32.band(
			v58[1] * v60[1] + bit32.lshift(bit32.band(v58[1] * bit32.rshift(v57[1], 16) + v59[1] * v60[1], 65535), 16),
			4294967295
		)
		local v62

		if v55.Moon(tbl.FullMoon, true) then
			v62 = v51
			v62("Full Moon", n9 + 1562234801)
		else
			v62 = v51
		end

		if tbl20.Moon(tbl.NearMoon, false) then
			v62("Near Full Moon", v61 + 1238655765)
		end

		if v == 3 and tbl20.Raid() then
			v62("Pirate Raid", 24864535)
		end

		local v63, v64, v65, str, flag, str2, str3

		if v == 2 then
			local v66 = v62
			local now = tick()
			local swordAt = tbl20.SwordAt
			local v67, ok, result, v68, v69, v70, v71, str4, v72, v73, flag2, v74, v75, v76

			if swordAt then
				local v77 = v66
				local v78 = now
				v62 = v77

				if v78 - swordAt > 60 then
					v67 = v62
					tbl20.SwordAt = tick()
					ok, result = pcall(tbl11.Remote, "LegendarySwordDealer", "1")
					v68 = tbl20

					if ok then
						v69 = v67
						v70 = result
						v62 = v69
						v71 = v68
						str4 = "SwordOffer"
						v72 = type

						flag2 = v72(v70) == "string"
					else
						v74 = v67
						v75 = ok
						v70 = result
						v62 = v74
						v71 = v68
						str4 = "SwordOffer"
						flag2 = v75
					end

					flag2 = flag2 and v70 ~= ""
					v70 = flag2 and v70 or nil
					v71[str4] = v70

					if v == 2 and tbl20.SwordOffer then
						v62("Legendary Sword", 24864535, tbl20.SwordOffer)
					end

					v63 = tbl20.FruitNames()

					if #v63 > 0 then
						v64 = v63
						v76 = v62
						v65 = v76
						str = string.sub(string.gsub(table.concat(v64, ", "), "[^%w ',&%.%-]", ""), 1, 60)
						flag = str ~= ""

						if flag then
							str2 = str
							str3 = "Fruit"
						else
							str2 = flag
							str3 = "Fruit"
						end

						str2 = str2 or "Alive"
						v65(str3, 24864535, str2)
					end
				else
					if v == 2 and tbl20.SwordOffer then
						v62("Legendary Sword", 24864535, tbl20.SwordOffer)
					end

					v63 = tbl20.FruitNames()

					if #v63 > 0 then
						v64 = v63
						v76 = v62
						v65 = v76
						str = string.sub(string.gsub(table.concat(v64, ", "), "[^%w ',&%.%-]", ""), 1, 60)
						flag = str ~= ""

						if flag then
							str2 = str
							str3 = "Fruit"
						else
							str2 = flag
							str3 = "Fruit"
						end

						str2 = str2 or "Alive"
						v65(str3, 24864535, str2)
					end
				end
			else
				local v77 = v66
				local v78 = now
				v62 = v77

				if v78 - 0 > 60 then
					v67 = v62
					tbl20.SwordAt = tick()
					ok, result = pcall(tbl11.Remote, "LegendarySwordDealer", "1")
					v68 = tbl20

					if ok then
						v69 = v67
						v70 = result
						v62 = v69
						v71 = v68
						str4 = "SwordOffer"
						v72 = type

						flag2 = v72(v70) == "string"
					else
						v74 = v67
						v75 = ok
						v70 = result
						v62 = v74
						v71 = v68
						str4 = "SwordOffer"
						flag2 = v75
					end

					v71[str4] = flag2 and v70 ~= "" and v70 or nil

					if v == 2 and tbl20.SwordOffer then
						v62("Legendary Sword", 24864535, tbl20.SwordOffer)
					end

					v63 = tbl20.FruitNames()

					if #v63 > 0 then
						v64 = v63
						v76 = v62
						v65 = v76
						str = string.sub(string.gsub(table.concat(v64, ", "), "[^%w ',&%.%-]", ""), 1, 60)
						flag = str ~= ""

						if flag then
							str2 = str
							str3 = "Fruit"
						else
							str2 = flag
							str3 = "Fruit"
						end

						str2 = str2 or "Alive"
						v65(str3, 24864535, str2)
					end

					return tbl21
				else
					if tbl20.SwordOffer then
						v62("Legendary Sword", 24864535, tbl20.SwordOffer)
					end

					local v79 = tbl20.FruitNames()

					if #v79 > 0 then
						v64 = v79
						v76 = v62
						v65 = v76
						str = string.sub(string.gsub(table.concat(v64, ", "), "[^%w ',&%.%-]", ""), 1, 60)
						flag = str ~= ""

						if flag then
							str2 = str
							str3 = "Fruit"
						else
							str2 = flag
							str3 = "Fruit"
						end

						str2 = str2 or "Alive"
						v65(str3, 24864535, str2)
						return tbl21
					end
				end
			end
		else
			if v == 2 and tbl20.SwordOffer then
				v62("Legendary Sword", 24864535, tbl20.SwordOffer)
			end

			v63 = tbl20.FruitNames()

			if #v63 > 0 then
				v64 = v63
				v65 = v62
				str = string.sub(string.gsub(table.concat(v64, ", "), "[^%w ',&%.%-]", ""), 1, 60)
				flag = str ~= ""

				if flag then
					str2 = str
					str3 = "Fruit"
				else
					str2 = flag
					str3 = "Fruit"
				end

				v65(str3, 24864535, str2 or "Alive")
			end

			return tbl21
		end

		return tbl21
	end

	tbl20.Sign = function(arg)
		local tbl21 = {}
		local v, v34, v35 = ipairs(arg)
		local v36 = __geniter_packed(v, v34, v35)

		while true do
			local v37 = table.pack(v36())

			if not v37[1] then
				break
			end

			local v38 = (v37[2])[2]
			table.insert(tbl21, v38.n .. "=" .. v38.s)
		end

		table.sort(tbl21)
		return table.concat(tbl21, ",")
	end

	local function post(reported)
		if game.JobId == "" then
			return
		end
		reported = reported or tbl20.Scan()

		if
			tbl20.Call(
				"/BF/Servers",
				{ j = game.JobId, pl = #Players:GetPlayers(), mx = Players.MaxPlayers, b = reported }
			)
		then
			tbl20.PostedAt = os.clock()
			tbl20.Signed = tbl20.Sign(reported)
			tbl20.Reported = reported
			return true
		end
	end

	tbl20.Post = post

	tbl20.Report = function()
		local v = tbl20.Scan()
		local signed = tbl20.Signed
		local v36

		if tbl20.Sign(v) == signed then
			v36 = v
			local now = os.clock()
			local postedAt = tbl20.PostedAt
			local v37

			if postedAt then
				v37 = now

				if v37 - postedAt < tbl.ReportEvery then
					return
				end

				if v37 then
					tbl20.Post(v36)
				else
					repeat
						if v37 - -1000 < tbl.ReportEvery then
							return
						end
					until v37

					tbl20.Post(v36)
				end

				return
			else
				v37 = now

				if v37 - -1000 < tbl.ReportEvery then
					return
				end

				if v37 then
					tbl20.Post(v36)
					return
				end

				repeat
					if v37 - -1000 < tbl.ReportEvery then
						return
					end
				until v37

				tbl20.Post(v36)
				return
			end
		else
			v36 = v
		end

		tbl20.Post(v36)
	end

	tbl20.ReportText = function()
		local tbl21 = {}
		local v = ipairs
		local reported = tbl20.Reported

		local v36, v37, tbl22

		if reported then
			v36 = tbl21
			v37 = v
			tbl22 = reported
		else
			v36 = tbl21
			v37 = v
			tbl22 = {}
		end

		local v38, v39, v40 = v37(tbl22)

		for _, v43 in v38, v39, v40 do
			local insert = table.insert
			local flag = v43.s ~= "Alive"
			local v44, str, v45, v46

			if flag then
				v44 = insert
				str = v43.n .. " (" .. v43.s .. ")"
			else
				v44 = insert
				str = flag
			end

			str = str or v43.n
			v44(v36, str)
		end

		local v43 = tbl20

		local str = v43.KeyError and "Free (key sai)"

		if not str then
			str = tbl20.Premium and "Premium"
		end

		str = str or "Free"
		local v45 = tbl20

		local str2 = v45.Error and "<font color='rgb(255,80,80)'>" .. tbl20.Why(tbl20.Error) .. "</font>"

		if not str2 then
			str2 = tbl20.Token and "<font color='rgb(3,252,23)'>Hoạt động</font>"
		end

		str2 = str2 or "Đang kết nối..."
		local postedAt = tbl20.PostedAt
		local str3

		if postedAt then
			local postedAt2 = tbl20.PostedAt
			str3 = math.floor(os.clock() - postedAt2) .. "s trước"
		else
			str3 = postedAt
		end

		str3 = str3 or "chưa báo"
		local flag = #v36 > 0
		local str4, str5, str6, str7, str8

		if flag then
			str4 = "\nServer này đang có: "
			str5 = "\nĐã báo server này: "
			str6 = "\nGói finder: "
			str7 = "Finder: "
			str8 = table.concat(v36, ", ")
		else
			str8 = flag
			str4 = "\nServer này đang có: "
			str5 = "\nĐã báo server này: "
			str6 = "\nGói finder: "
			str7 = "Finder: "
		end

		return str7 .. str2 .. str6 .. str .. str5 .. str3 .. str4 .. (str8 or "không có boss / sự kiện")
	end

	local function readServer(arg, arg2, arg3, arg4)
		local v = arg4
		local v36 = arg
		local v37 = arg2
		local v38 = arg3
		if type(v36) ~= "table" then
			return
		end

		if type(v36.s) ~= "string" then
			return
		end

		if type(v36.b) ~= "string" then
			return
		end
		local v39 = string.lower(v36.b)
		local flag = v39 == string.lower(v37)
		local v40 = ipairs
		local v41 = tbl.FinderQuery[v37]
		local v42, v43, v44, tbl21

		if v41 then
			v42 = v39
			v43 = flag
			v44 = v40
			tbl21 = v41
		else
			v42 = v39
			v43 = flag
			v44 = v40
			tbl21 = {}
		end

		local v45, v46, v47 = v44(tbl21)
		local v48 = v43
		local v49 = __geniter_packed(v45, v46, v47)

		while true do
			local v50 = table.pack(v49())

			if not v50[1] then
				break
			end

			local v51 = (v50[2])[2]
			local exitTo = nil

			while v48 do
				local v52 = table.pack(v49())

				if v52[1] then
					v51 = (v52[2])[2]
				else
					exitTo = 1
					break
				end
			end

			if exitTo == 1 then
				break
			end
			local v52 = v42
			local v53 = v43
			local v54 = v44
			local v55 = tbl21
			local v56 = v52
			local flag2 = string.find(v56, string.lower(v51), 1, true) ~= nil
			local v57 = v53
			local v58 = v54
			local v59 = v55
			v42 = v56
			v43 = v57
			v44 = v58
			tbl21 = v59
			v48 = flag2
		end

		if v48 then
			local num = tonumber(v36.z)
			local n13, n14, v50, v51, str

			if num then
				n13 = num

				if v38 ~= 0 and n13 ~= 0 and n13 ~= v38 then
					return
				end
			else
				n13 = 0

				if v38 == 0 then
					local num2 = tonumber(v36.age)

					if num2 then
						n14 = num2
					else
						n14 = 0
					end

					local st = type(v36.st) == "string" and v36.st ~= "Alive" and v36.st

					if not st then
						st = v42 ~= string.lower(v37) and v36.b
					end

					local v52 = st or nil
					local tbl22 = { Ref = v36.s, Api = v37, Age = n14 }
					local seen = tonumber(v36.ls)

					if seen then
						v50 = tbl22
						v51 = v52
						v50.Seen = seen
					else
						v50 = tbl22
						v51 = v52
						v50.Seen = 0
					end

					local players = tonumber(v36.pl)

					if players then
						v50.Players = players
					else
						v50.Players = 0
					end

					local max = math.max
					local num3 = tonumber(v36.mx)
					local str2, v53, n15

					if num3 then
						str2 = "Max"
						v53 = max
						n15 = num3
					else
						str2 = "Max"
						v53 = max
						n15 = 12
					end

					v50[str2] = v53(1, n15)
					v50.Sea = 0

					if v51 then
						str = "Detail"
						local v54 = tbl.RealNames[v51]
						v51 = v54 or v51
					else
						str = "Detail"
					end

					v50[str] = v51
					v50.First = v - n14
					v50.ListedAt = tick()
					return v50
				end
			end

			local num2 = tonumber(v36.age)

			if num2 then
				n14 = num2
			else
				n14 = 0
			end

			local st = type(v36.st) == "string" and v36.st ~= "Alive" and v36.st

			if not st then
				st = v42 ~= string.lower(v37) and v36.b
			end

			st = st or nil
			local v52 = n13
			local v53 = st
			local tbl22 = { Ref = v36.s, Api = v37, Age = n14 }
			local num3 = tonumber(v36.ls)
			local v54

			if num3 then
				local v55 = v52
				local v56 = v53
				local v57 = num3
				local v58 = v55
				local v59 = v57
				v50 = tbl22
				v54 = v58
				v51 = v56
				v50.Seen = v59
			else
				local v55 = v53
				v50 = tbl22
				v54 = v52
				v51 = v55
				v50.Seen = 0
			end

			local players = tonumber(v36.pl)

			if players then
				v50.Players = players
			else
				v50.Players = 0
			end

			local max = math.max
			local num4 = tonumber(v36.mx)
			local str2, v55, n15

			if num4 then
				local v56 = v50
				local v57 = v54
				local v58 = max
				local v59 = v56
				local v60 = v57
				str2 = "Max"
				v50 = v59
				v55 = v58
				v54 = v60
				n15 = num4
			else
				str2 = "Max"
				v55 = max
				n15 = 12
			end

			v50[str2] = v55(1, n15)
			v50.Sea = v54

			if v51 then
				str = "Detail"
				v51 = tbl.RealNames[v51] or v51
			else
				str = "Detail"
			end

			v50[str] = v51
			v50.First = v - n14
			v50.ListedAt = tick()
			return v50
		end
	end

	tbl20.ReadServer = readServer

	tbl20.Poisoned = function(arg)
		local v, v37, v38 = ipairs(arg and arg.list or {})
		local v39 = __geniter_packed(v, v37, v38)
		local v40 = table.pack(v39())

		if v40[1] then
			local v41 = (v40[2])[2]

			while true do
				if type(v41) == "table" and v41.st == nil then
					return true
				end

				local v42 = table.pack(v39())
				if v42[1] then
					v41 = (v42[2])[2]
					continue
				end
				break
			end
		end

		return false
	end

	tbl20.GetServers = function(arg)
		local v = arg

		if tbl20.Token then
			local now = os.clock()
			local postedAt = tbl20.PostedAt

			if postedAt then
				if now - postedAt > tbl.ProofTime then
					tbl20.Post()
				end
			elseif now - -1000 > tbl.ProofTime then
				tbl20.Post()
			end
		else
			local v37 = tbl20

			v37.Post()
		end

		local tbl21 = {}
		local v37 = tbl.FinderQuery[v]
		local v38, v39, List, v40, v41, v42, v43, v44, tbl22, tbl23, v45, num, v46, v47, v48, v49, n11, v50, list, v51, v52, v53, v54, v55, v56, v57, v58, str, readServer2, v59, v60, v61, n12, v62, v63, v64, v65, v66, v67, v68, v69, sort, n13, v70, v71, v72, n14, fn3, v73, v74, v75, list2, tbl24, v76, v77, v78, v79, sort2, n15, fn4, v80, v81, v82, v83

		if v37 then
			v38 = tbl21
			v38.q = v37
			local List2, v84 = tbl20.Call("/BF/Servers/List", v38)

			if tbl20.Poisoned(List2) then
				tbl20.Post()
				List, v40 = tbl20.Call("/BF/Servers/List", v38)

				v41 = v40
				v42 = List
				if tbl20.Poisoned(v42) then
					v43 = nil
					return v43, "poison"
				end

				if not v42 then
					return nil, v41
				end

				v44 = v42
				tbl22 = {}
				tbl23 = {}
				v45 = tbl20.Sea()
				num = tonumber(v44.at)

				if num then
					v46 = v44
					v47 = tbl22
					v48 = tbl23
					v49 = v45
					n11 = num
					v50 = ipairs
					list = v46.list

					if list then
						v51, v52, v53 = v50(list)
						v54 = __geniter_packed(v51, v52, v53)

						local t148_3009_d1_1 = table.pack(v54())

						if t148_3009_d1_1[1] then
							v57 = (t148_3009_d1_1[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v85 = table.pack(v54())

								if v85[1] then
									v57 = (v85[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end

							sort = table.sort
						else
							sort = table.sort
						end
					else
						v70, v71, v72 = v50({})
						v54 = __geniter_packed(v70, v71, v72)

						local v85 = table.pack(v54())

						if v85[1] then
							v57 = (v85[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v86 = table.pack(v54())

								if v86[1] then
									v57 = (v86[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					end

					fn3 = function(arg2, arg3)
						local players = arg2.Players

						local flag2 = arg3.Players >= arg3.Max
						if players >= arg2.Max == flag2 then
							return arg2.Age < arg3.Age
						end
						return flag2
					end

					sort(v47, fn3)
				else
					v47 = tbl22
					v74 = v44
					v48 = tbl23
					v49 = v45

					v75 = ipairs
					list2 = v74.list

					if list2 then
						tbl24 = list2
						v76 = v75
						n11 = 0
					else
						v76 = v75
						n11 = 0
						tbl24 = {}
					end

					v77, v78, v79 = v76(tbl24)
					v54 = __geniter_packed(v77, v78, v79)

					local v85 = table.pack(v54())

					if v85[1] then
						readServer2 = tbl20.ReadServer
						v59 = (v85[2])[2]
						v60 = v
						v61 = v49
						n12 = 0
						v62 = readServer2(v59, v60, v61, n12)

						if v62 then
							v63 = v54

							v66 = v62
							v67 = v63

							if v48[v66.Ref] then
								v54 = v67
							else
								v48[v66.Ref] = true
								table.insert(v47, v66)
								v54 = v67
							end
						end

						local v86 = table.pack(v54())

						if v86[1] then
							v57 = (v86[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v87 = table.pack(v54())

								if v87[1] then
									v57 = (v87[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					else
						sort2 = table.sort

						fn4 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort2(v47, fn4)
					end
				end

				return v47
			else
				local v85 = List2
				v81 = v84
				v82 = v85
				v41 = v81
				v83 = v82
				if tbl20.Poisoned(v83) then
					v43 = nil
					return v43, "poison"
				end

				if not v83 then
					return nil, v41
				end

				v44 = v83
				tbl22 = {}
				tbl23 = {}
				v45 = tbl20.Sea()
				num = tonumber(v44.at)

				if num then
					v46 = v44
					v47 = tbl22
					v48 = tbl23
					v49 = v45
					n11 = num
					v50 = ipairs
					list = v46.list

					if list then
						v51, v52, v53 = v50(list)
						v54 = __geniter_packed(v51, v52, v53)

						local t148_3009_d1_1 = table.pack(v54())

						if t148_3009_d1_1[1] then
							v57 = (t148_3009_d1_1[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v86 = table.pack(v54())

								if v86[1] then
									v57 = (v86[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end

							sort = table.sort

							fn3 = function(arg2, arg3)
								local players = arg2.Players

								local flag2 = arg3.Players >= arg3.Max
								if players >= arg2.Max == flag2 then
									return arg2.Age < arg3.Age
								end
								return flag2
							end

							sort(v47, fn3)
							return v47
						else
							sort = table.sort
						end
					else
						v70, v71, v72 = v50({})
						v54 = __geniter_packed(v70, v71, v72)

						local v86 = table.pack(v54())

						if v86[1] then
							v57 = (v86[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v87 = table.pack(v54())

								if v87[1] then
									v57 = (v87[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					end

					fn3 = function(arg2, arg3)
						local players = arg2.Players

						local flag2 = arg3.Players >= arg3.Max
						if players >= arg2.Max == flag2 then
							return arg2.Age < arg3.Age
						end
						return flag2
					end

					sort(v47, fn3)
					return v47
				else
					v47 = tbl22
					v74 = v44
					v48 = tbl23
					v49 = v45

					v75 = ipairs
					list2 = v74.list

					if list2 then
						tbl24 = list2
						v76 = v75
						n11 = 0
					else
						v76 = v75
						n11 = 0
						tbl24 = {}
					end

					v77, v78, v79 = v76(tbl24)
					v54 = __geniter_packed(v77, v78, v79)

					local v86 = table.pack(v54())

					if v86[1] then
						readServer2 = tbl20.ReadServer
						v59 = (v86[2])[2]
						v60 = v
						v61 = v49
						n12 = 0
						v62 = readServer2(v59, v60, v61, n12)

						if v62 then
							v63 = v54

							v66 = v62
							v67 = v63

							if v48[v66.Ref] then
								v54 = v67
							else
								v48[v66.Ref] = true
								table.insert(v47, v66)
								v54 = v67
							end
						end

						local v87 = table.pack(v54())

						if v87[1] then
							v57 = (v87[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v88 = table.pack(v54())

								if v88[1] then
									v57 = (v88[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					else
						sort2 = table.sort

						fn4 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort2(v47, fn4)
					end
				end

				return v47
			end
		else
			v38 = tbl21
			v38.q = { v }
			local List2, v84 = tbl20.Call("/BF/Servers/List", v38)

			if tbl20.Poisoned(List2) then
				tbl20.Post()
				List, v40 = tbl20.Call("/BF/Servers/List", v38)

				v41 = v40
				v42 = List
				if tbl20.Poisoned(v42) then
					v43 = nil
					return v43, "poison"
				end

				if not v42 then
					return nil, v41
				end

				v44 = v42
				tbl22 = {}
				tbl23 = {}
				v45 = tbl20.Sea()
				num = tonumber(v44.at)

				if num then
					v46 = v44
					v47 = tbl22
					v48 = tbl23
					v49 = v45
					n11 = num
					v50 = ipairs
					list = v46.list

					if list then
						v51, v52, v53 = v50(list)
						v54 = __geniter_packed(v51, v52, v53)

						local t148_3009_d1_1 = table.pack(v54())

						if t148_3009_d1_1[1] then
							v57 = (t148_3009_d1_1[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v85 = table.pack(v54())

								if v85[1] then
									v57 = (v85[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end

							sort = table.sort

							fn3 = function(arg2, arg3)
								local players = arg2.Players

								local flag2 = arg3.Players >= arg3.Max
								if players >= arg2.Max == flag2 then
									return arg2.Age < arg3.Age
								end
								return flag2
							end

							sort(v47, fn3)
							return v47
						else
							sort = table.sort
						end
					else
						v70, v71, v72 = v50({})
						v54 = __geniter_packed(v70, v71, v72)

						local v85 = table.pack(v54())

						if v85[1] then
							v57 = (v85[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v86 = table.pack(v54())

								if v86[1] then
									v57 = (v86[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					end

					fn3 = function(arg2, arg3)
						local players = arg2.Players

						local flag2 = arg3.Players >= arg3.Max
						if players >= arg2.Max == flag2 then
							return arg2.Age < arg3.Age
						end
						return flag2
					end

					sort(v47, fn3)
					return v47
				else
					v47 = tbl22
					v74 = v44
					v48 = tbl23
					v49 = v45

					v75 = ipairs
					list2 = v74.list

					if list2 then
						tbl24 = list2
						v76 = v75
						n11 = 0
					else
						v76 = v75
						n11 = 0
						tbl24 = {}
					end

					v77, v78, v79 = v76(tbl24)
					v54 = __geniter_packed(v77, v78, v79)

					local v85 = table.pack(v54())

					if v85[1] then
						readServer2 = tbl20.ReadServer
						v59 = (v85[2])[2]
						v60 = v
						v61 = v49
						n12 = 0
						v62 = readServer2(v59, v60, v61, n12)

						if v62 then
							v63 = v54

							v66 = v62
							v67 = v63

							if v48[v66.Ref] then
								v54 = v67
							else
								v48[v66.Ref] = true
								table.insert(v47, v66)
								v54 = v67
							end
						end

						local v86 = table.pack(v54())

						if v86[1] then
							v57 = (v86[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v87 = table.pack(v54())

								if v87[1] then
									v57 = (v87[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					else
						sort2 = table.sort

						fn4 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort2(v47, fn4)
					end
				end

				return v47
			end

			local v85 = List2
			v81 = v84
			v82 = v85
			v41 = v81
			v83 = v82
			if tbl20.Poisoned(v83) then
				return nil, "poison"
			end

			if not v83 then
				return nil, v41
			end

			v44 = v83
			tbl22 = {}
			tbl23 = {}
			v45 = tbl20.Sea()
			num = tonumber(v44.at)

			if num then
				v46 = v44
				v47 = tbl22
				v48 = tbl23
				v49 = v45
				n11 = num
				v50 = ipairs
				list = v46.list

				if list then
					v51, v52, v53 = v50(list)
					v54 = __geniter_packed(v51, v52, v53)

					local t148_3009_d1_1 = table.pack(v54())

					if t148_3009_d1_1[1] then
						v57 = (t148_3009_d1_1[2])[2]
						v58 = tbl20
						str = "ReadServer"

						while true do
							readServer2 = v58[str]
							v59 = v57
							v60 = v
							v61 = v49
							n12 = n11
							v62 = readServer2(v59, v60, v61, n12)

							if v62 then
								v63 = v54

								v66 = v62
								v67 = v63

								if v48[v66.Ref] then
									v54 = v67
								else
									v48[v66.Ref] = true
									table.insert(v47, v66)
									v54 = v67
								end
							end

							local v86 = table.pack(v54())

							if v86[1] then
								v57 = (v86[2])[2]
								v58 = tbl20
								str = "ReadServer"
								continue
							end

							break
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					else
						sort = table.sort
					end
				else
					v70, v71, v72 = v50({})
					v54 = __geniter_packed(v70, v71, v72)

					local v86 = table.pack(v54())

					if v86[1] then
						v57 = (v86[2])[2]
						v58 = tbl20
						str = "ReadServer"

						while true do
							readServer2 = v58[str]
							v59 = v57
							v60 = v
							v61 = v49
							n12 = n11
							v62 = readServer2(v59, v60, v61, n12)

							if v62 then
								v63 = v54

								v66 = v62
								v67 = v63

								if v48[v66.Ref] then
									v54 = v67
								else
									v48[v66.Ref] = true
									table.insert(v47, v66)
									v54 = v67
								end
							end

							local v87 = table.pack(v54())

							if v87[1] then
								v57 = (v87[2])[2]
								v58 = tbl20
								str = "ReadServer"
								continue
							end

							break
						end
					end

					sort = table.sort

					fn3 = function(arg2, arg3)
						local players = arg2.Players

						local flag2 = arg3.Players >= arg3.Max
						if players >= arg2.Max == flag2 then
							return arg2.Age < arg3.Age
						end
						return flag2
					end

					sort(v47, fn3)
					return v47
				end

				fn3 = function(arg2, arg3)
					local players = arg2.Players

					local flag2 = arg3.Players >= arg3.Max
					if players >= arg2.Max == flag2 then
						return arg2.Age < arg3.Age
					end
					return flag2
				end

				sort(v47, fn3)
				return v47
			else
				v47 = tbl22
				v74 = v44
				v48 = tbl23
				v49 = v45

				v75 = ipairs
				list2 = v74.list

				if list2 then
					tbl24 = list2
					v76 = v75
					n11 = 0
				else
					v76 = v75
					n11 = 0
					tbl24 = {}
				end

				v77, v78, v79 = v76(tbl24)
				v54 = __geniter_packed(v77, v78, v79)

				local v86 = table.pack(v54())

				if v86[1] then
					readServer2 = tbl20.ReadServer
					v59 = (v86[2])[2]
					v60 = v
					v61 = v49
					n12 = 0
					v62 = readServer2(v59, v60, v61, n12)

					if v62 then
						v63 = v54

						v66 = v62
						v67 = v63

						if v48[v66.Ref] then
							v54 = v67
						else
							v48[v66.Ref] = true
							table.insert(v47, v66)
							v54 = v67
						end
					end

					local v87 = table.pack(v54())

					if v87[1] then
						v57 = (v87[2])[2]
						v58 = tbl20
						str = "ReadServer"

						while true do
							v62 = v58[str](v57, v, v49, n11)

							if v62 then
								v63 = v54

								v66 = v62
								v67 = v63

								if v48[v66.Ref] then
									v54 = v67
								else
									v48[v66.Ref] = true
									table.insert(v47, v66)
									v54 = v67
								end
							end

							local v88 = table.pack(v54())

							if v88[1] then
								v57 = (v88[2])[2]
								v58 = tbl20
								str = "ReadServer"
								continue
							end

							break
						end
					end

					sort = table.sort

					fn3 = function(arg2, arg3)
						local players = arg2.Players

						local flag2 = arg3.Players >= arg3.Max
						if players >= arg2.Max == flag2 then
							return arg2.Age < arg3.Age
						end
						return flag2
					end

					sort(v47, fn3)
					return v47
				else
					sort2 = table.sort

					fn4 = function(arg2, arg3)
						local players = arg2.Players

						local flag2 = arg3.Players >= arg3.Max
						if players >= arg2.Max == flag2 then
							return arg2.Age < arg3.Age
						end
						return flag2
					end

					sort2(v47, fn4)
				end
			end

			return v47
		end
	end

	tbl20.Refind = function(arg)
		local v = nil
		local tbl21 = nil
		local n8 = 3

		while true do
			local n9

			if n8 <= 2 then
				local v37, v38, v39 = v(tbl21)
				local v40 = __geniter_packed(v37, v38, v39)
				local v41 = table.pack(v40())

				if v41[1] then
					local v42 = (v41[2])[2]

					while true do
						if math.abs(v42.First - arg.First) <= 3 then
							return v42
						else
							local v43 = table.pack(v40())
							if v43[1] then
								v42 = (v43[2])[2]
								continue
							end
							break
						end
					end
				end

				n9 = 0
				if n9 <= 0 then
					return
				end
				tbl21 = {}
				n8 = 2
			else
				local v37 = ipairs
				local v38 = tbl20.GetServers(arg.Api)

				if v38 then
					v = v37
					tbl21 = v38
					n8 = 2
				else
					v = v37
					n9 = 1
					if n9 <= 0 then
						break
					end
					tbl21 = {}
					n8 = 2
				end
			end
		end
	end

	tbl20.Resolve = function(arg)
		local ref = arg.Ref
		local listedAt = arg.ListedAt
		local ref2, tbl21, Join, v, j, v37

		if tick() - listedAt > 100 then
			local v38 = tbl20.Refind(arg)
			if not v38 then
				return nil, "gone"
			end
			ref2 = v38.Ref
			tbl21 = { s = ref2, u = tostring(Players.LocalPlayer.UserId), pn = Players.LocalPlayer.DisplayName }
			local Join2, v39 = tbl20.Call("/BF/Servers/Join", tbl21, ref2)

			if v39 == "premium" then
				tbl11.Notify("Server Joining", tbl20.Why("premium"), 5)
				task.wait(math.clamp(11 - arg.Age, 1, 11))
				Join, v = tbl20.Call("/BF/Servers/Join", tbl21, ref2)
				j = Join
				v37 = v
				j = j and j.j
			else
				j = Join2
				v37 = v39
				j = j and j.j
			end
		else
			ref2 = ref
			tbl21 = { s = ref2, u = tostring(Players.LocalPlayer.UserId), pn = Players.LocalPlayer.DisplayName }
			local Join2, v38 = tbl20.Call("/BF/Servers/Join", tbl21, ref2)

			if v38 == "premium" then
				tbl11.Notify("Server Joining", tbl20.Why("premium"), 5)
				task.wait(math.clamp(11 - arg.Age, 1, 11))
				Join, v = tbl20.Call("/BF/Servers/Join", tbl21, ref2)
				j = Join
				v37 = v
				j = j and j.j
			else
				j = Join2
				v37 = v38
				j = j and j.j
			end
		end

		return j, v37
	end

	tbl10.ReadJson = function(arg)
		if isfile(arg) then
			local ok, result = pcall(HttpService.JSONDecode, HttpService, readfile(arg))

			if not ok then
				return
			end

			local v = result
			if type(v) ~= "table" then
				return
			end
			return v
		end
	end

	tbl10.Save = function(arg, arg2)
		if arg then
			tbl9[arg] = arg2
		end

		if not isfolder(tbl.ConfigFolder) then
			makefolder(tbl.ConfigFolder)
		end

		writefile(tbl.ConfigFolder .. "/" .. Players.LocalPlayer.Name .. "-Config.json", HttpService:JSONEncode(tbl9))
	end

	tbl10.Blacklist = function(arg)
		if table.find(tbl10.JobIds, arg) then
			return
		end
		table.insert(tbl10.JobIds, arg)

		while #tbl10.JobIds > tbl.BlacklistLimit do
			table.remove(tbl10.JobIds, 1)
		end

		writefile(tbl.BlacklistFile, HttpService:JSONEncode(tbl10.JobIds))
	end

	tbl11.Remote = function(...)
		local commF = ReplicatedStorage.Remotes.CommF_
		local v = commF
		local invokeServer = commF.InvokeServer
		local v37 = table.pack(...)
		v37.n = 1 + v37.n
		table.move(v37, 1, v37.n, 2, v37)
		v37[1] = v
		return invokeServer(table.unpack(v37, 1, v37.n))
	end

	tbl11.Notify = function(arg, arg2, arg3)
		tbl11.UI:Notify({
			Title = arg,
			Content = tostring(arg2),
			Icon = tbl.NotifyIcon,
			IconThemed = false,
			Duration = arg3 or 5,
		})
	end

	tbl11.JoinTeam = function()
		while not Players.LocalPlayer.Team do
			local v = pcall
			local remote = tbl11.Remote
			local team = getgenv().Team
			local v37, v38, str

			if team then
				v37 = v
				v38 = remote
				str = "SetTeam"
			else
				v37 = v
				v38 = remote
				str = "SetTeam"
				team = "Marines"
			end

			v37(v38, str, team)
			task.wait(1)
		end
	end

	local LOOTORA_HOP_LOADER = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/ntduong16042009-oss/Lootora/refs/heads/main/lootorahop.lua"))()'
	local qot_fn = queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
	local clear_qot_fn = clear_teleport_queue
		or clearteleportqueue
		or (syn and syn.clear_teleport_queue)
		or (fluxus and fluxus.clear_teleport_queue)

	tbl11.IsAutoLoadEnabled = function()
		if tbl9["Auto Load Script"] ~= nil then
			return tbl9["Auto Load Script"] == true
		end
		if tbl9["Auto Execute Script"] ~= nil then
			return tbl9["Auto Execute Script"] == true
		end
		return true
	end

	tbl11.WriteAutoLoadFlag = function(state)
		pcall(function()
			if type(getgenv) == "function" then
				getgenv().LootoraAutoLoadEnabled = state
			end
			if type(writefile) ~= "function" then
				return
			end
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(tbl.ConfigFolder) then
				makefolder(tbl.ConfigFolder)
			end
			local lp = Players.LocalPlayer
			if lp then
				writefile(tbl.ConfigFolder .. "/" .. lp.Name .. "-AutoLoad.txt", state and "1" or "0")
			end
		end)
	end

	tbl11.ClearAutoLoad = function()
		if type(clear_qot_fn) == "function" then
			pcall(clear_qot_fn)
			tbl11.Queued = false
		end
	end

	tbl11.SetAutoLoad = function(enabled, silent)
		local state = (enabled == true)
		tbl9["Auto Load Script"] = state
		tbl9["Auto Execute Script"] = state
		pcall(tbl10.Save)
		tbl11.WriteAutoLoadFlag(state)
		if not state then
			tbl11.ClearAutoLoad()
		end
		if not silent and tbl11.UI then
			tbl11.Notify(
				"Auto Load Script",
				state and "Đã BẬT tự động load script khi hop server" or "Đã TẮT tự động load script khi hop server",
				3
			)
		end
	end

	tbl11.BuildTeleportPayload = function()
		local innerLoader = (
			type(getgenv) == "function"
			and type(getgenv().LootoraHopLoader) == "string"
			and getgenv().LootoraHopLoader ~= ""
			and getgenv().LootoraHopLoader
		) or LOOTORA_HOP_LOADER

		return string.format(
			[[task.spawn(function()
	repeat task.wait() until game:IsLoaded()
	local Players = game:GetService("Players")
	local HttpService = game:GetService("HttpService")
	local lp = Players.LocalPlayer
	while not lp do
		task.wait()
		lp = Players.LocalPlayer
	end
	local folder = %q
	local flagFile = folder .. "/" .. lp.Name .. "-AutoLoad.txt"
	local cfgFile = folder .. "/" .. lp.Name .. "-Config.json"
	if type(isfile) == "function" and type(readfile) == "function" then
		if isfile(flagFile) then
			local okF, rawF = pcall(readfile, flagFile)
			if okF and type(rawF) == "string" and string.match(rawF, "^%%s*0%%s*$") then
				return
			end
		end
		if isfile(cfgFile) then
			local okC, rawC = pcall(readfile, cfgFile)
			if okC and type(rawC) == "string" then
				local okJ, cfg = pcall(HttpService.JSONDecode, HttpService, rawC)
				if okJ and type(cfg) == "table" and (cfg["Auto Load Script"] == false or cfg["Auto Execute Script"] == false) then
					return
				end
			end
		end
	end
	%s
end)]],
			tbl.ConfigFolder,
			innerLoader
		)
	end

	tbl11.ArmAutoLoad = function()
		if not tbl11.IsAutoLoadEnabled() then
			tbl11.WriteAutoLoadFlag(false)
			tbl11.ClearAutoLoad()
			return
		end
		tbl11.WriteAutoLoadFlag(true)
		if tbl11.Queued then
			return
		end
		if type(qot_fn) ~= "function" then
			return
		end
		tbl11.Queued = true
		pcall(qot_fn, tbl11.BuildTeleportPayload())
	end

	tbl11.QueueOnTeleport = function(state)
		if state == Enum.TeleportState.Failed then
			return
		end
		tbl11.ArmAutoLoad()
	end

	tbl12.GetItems = function()
		local n8 = 3106098199
		local n9 = 606057013
		local n10 = 795753369
		local updated = tbl12.Updated
		if tick() - updated < 2 then
			return tbl12.Items
		end
		local service = tbl12.Service
		local v = bit32.band(n8, n10)

		if not service.IsInitialized then
			return tbl12.Items
		end

		local tbl21 = {}
		local tbl22 = {}
		local v37, v38, v39 = pairs(tbl12.Service:GetItems(tbl12.Keys.MASTERY))
		local n11 = n9 - v
		local v40 = __geniter_packed(v37, v38, v39)
		local v41 = table.pack(v40())

		if v41[1] then
			local v42 = (v41[2])[2]

			while true do
				tbl22[v42.ItemId] = v42.Value
				local v43 = table.pack(v40())

				if v43[1] then
					v42 = (v43[2])[2]
				else
					break
				end
			end
		end

		local v42 = tbl22
		local v43 = tbl21
		local v44, v45, v46 = pairs(tbl12.Service:GetItems(tbl12.Keys.QUANTITY))
		local v47 = __geniter_packed(v44, v45, v46)

		local v50

		while true do
			local v51 = table.pack(v47())

			if not v51[1] then
				break
			end

			local v52 = (v51[2])[2]
			local exitTo = nil

			while true do
				local v53 = pcall
				local n14 = n11 + 292160393

				local function fn3()
					local v54 = nil
					local n15 = 0
					local flag = true

					while true do
						if flag then
							v54 = tbl12.ItemId.getDataFromId(v52.ItemId)

							if n14 + 47443440 == 16707468 then
								n15 = 1
								flag = false
							else
								n15 = 2
								flag = false
							end

							continue
						end

						if n15 <= 1 then
							n14 = bit32.bxor(n14, 2068712579)
							n15 = 2
							flag = false
							continue
						end

						break
					end

					return v54:unwrap()
				end

				local v54 = bit32.bxor(n10, 779944198)
				n14 = bit32.bxor(n14, v54)
				local v55
				v55, v50 = v53(fn3)

				if v55 then
					exitTo = 1
					break
				else
					local v56 = table.pack(v47())
					if v56[1] then
						v52 = (v56[2])[2]
						continue
					end
					break
				end
			end

			if exitTo == 1 then
				local v53 = v47

				local v58 = v50
				local v59 = v53

				if v58 then
					local storageKey = v58.StorageKey
					local tbl23 = {}
					local count = v52.Value
					local v64, v65, v66, v67, v68

					if count then
						local v69 = v59

						v64 = storageKey
						v65 = tbl23
						v66 = v69

						v65.Count = count
					else
						local v69 = v59

						v64 = storageKey
						v65 = tbl23
						v66 = v69

						v65.Count = 0
					end

					v65.Type = v58.Type
					local v69 = v42[v52.ItemId]
					local v70 = bit32.bxor(n10, 4294967295)
					local v71, v72, v73, v74, v75, n14, n15

					if v69 then
						v71 = v64
						v72 = v65
						v73 = v66

						v72.Mastery = v69
					else
						v71 = v64
						v72 = v65
						v73 = v66

						v72.Mastery = 0
					end

					v43[v71] = v72
					n10 = v70 + 1591506739
					v47 = v73
				else
					v47 = v59
				end

				continue
			end

			break
		end

		tbl12.Items = v43
		tbl12.Updated = tick()
		return v43
	end

	tbl12.GetItem = function(arg)
		local v = tbl12.GetItems()[arg]

		if v then
			local v37 = v
			if v37.Count < 1 then
				return
			end
			return v37
		end
	end

	tbl12.FindTool = function(arg)
		local flag = true

		while flag do
			local localPlayer = Players.LocalPlayer

			for _, v in ipairs({ localPlayer.Backpack, localPlayer.Character }) do
				for _, child in ipairs(v:GetChildren()) do
					if child:IsA("Tool") and child.Name:find(arg, 1, true) then
						return child
					end
				end
			end

			flag = false
		end
	end

	tbl12.HasLegendaryItem = function()
		for _, legendaryItem in ipairs(tbl.LegendaryItems) do
			if tbl12.FindTool(legendaryItem) then
				return true
			end
		end

		return false
	end

	tbl12.FirstMissing = function(arg)
		local flag = true

		while flag do
			for _, v in ipairs(arg) do
				if tbl12.GetItem(v) then
					continue
				end
				return v
			end

			flag = false
		end
	end

	tbl12.FirstUnmastered = function(arg)
		local flag = false

		while true do
			if flag then
				return
			else
				local v, v37, v38 = ipairs(arg)
				local v39 = __geniter_packed(v, v37, v38)

				while true do
					local v40 = table.pack(v39())

					if not v40[1] then
						break
					end

					local v41 = (v40[2])[2]
					local masteryNeeded = tbl.MasteryNeeded
					if tbl12.GetItem(v41).Mastery < masteryNeeded then
						return v41
					end
				end

				flag = true
			end
		end
	end

	tbl12.EquipTool = function(arg)
		local localPlayer = Players.LocalPlayer

		if localPlayer.Character then
			local v = localPlayer
			local humanoid = v.Character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				local v37 = v.Backpack:FindFirstChild(arg)
				if not v37 then
					return
				end

				humanoid:EquipTool(v37)
				return
			end
		end
	end

	local function equipWeapon(arg)
		local localPlayer = Players.LocalPlayer
		local character = localPlayer.Character
		local v, humanoid

		if character then
			v = localPlayer
			humanoid = v.Character:FindFirstChildOfClass("Humanoid")
		else
			v = localPlayer
			humanoid = character
		end

		if humanoid then
			local v37, v38, v39 = ipairs(v.Backpack:GetChildren())
			local v40 = __geniter_packed(v37, v38, v39)
			local v41 = table.pack(v40())

			if v41[1] then
				local v42 = (v41[2])[2]

				while true do
					if v42:IsA("Tool") and v42.ToolTip == arg then
						humanoid:EquipTool(v42)
						return
					end

					local v43 = table.pack(v40())
					if v43[1] then
						v42 = (v43[2])[2]
						continue
					end
					break
				end
			end

			return
		end
	end

	tbl12.EquipWeapon = equipWeapon

	tbl13.IsAlive = function(arg)
		arg = arg and arg:FindFirstChildOfClass("Humanoid")
		return arg ~= nil and arg.Health > 0
	end

	tbl13.Find = function(arg)
		if arg then
			local tbl21 = tbl.BossGroups[arg] or { arg }
			local v, v38, v39 = ipairs({ Workspace:FindFirstChild("Enemies"), ReplicatedStorage })
			local v40 = __geniter_packed(v, v38, v39)

			while true do
				local v43 = table.pack(v40())

				if not v43[1] then
					break
				end

				local v44 = (v43[2])[2]
				local v45 = ipairs
				local v46, children, v47, v48, v49

				if v44 then
					local v51 = v40

					v46 = v45
					children = v44:GetChildren()
					v47 = v51
				else
					local v50 = v40

					v46 = v45
					children = v44
					v47 = v50
				end

				children = children or {}
				local v50, v51, v52 = v46(children)
				v40 = v47

				local v53 = __geniter_packed(v50, v51, v52)
				local v54 = table.pack(v53())

				if v54[1] then
					local v55 = (v54[2])[2]

					while true do
						if v55:IsA("Model") and table.find(tbl21, v55.Name) and tbl13.IsBoss(v55) then
							return v55
						end

						local v56 = table.pack(v53())
						if v56[1] then
							v55 = (v56[2])[2]
							continue
						end
						break
					end
				end
			end

			return
		end
	end

	tbl13.IsBoss = function(arg)
		if not arg.Parent then
			return false
		end

		if arg:FindFirstChild("VehicleSeat") then
			return false
		end
		return arg:FindFirstChild("HumanoidRootPart") ~= nil and tbl13.IsAlive(arg)
	end

	tbl13.StatusText = function()
		local tbl21 = {}
		local v, v38, v39 = ipairs(tbl.Bosses)
		local v40 = __geniter_packed(v, v38, v39)

		while true do
			local v43 = table.pack(v40())

			if not v43[1] then
				break
			end

			local v44 = (v43[2])[2]
			local insert = table.insert
			local v45 = tbl13.Find(v44)
			local v46, str, v47, v48, v49

			if v45 then
				local v50 = v40

				v46 = insert
				str = " 🟢"
				v47 = v50
			else
				local v50 = v40

				v46 = insert
				str = v45
				v47 = v50
			end

			str = str or " 🔴"
			v46(tbl21, v44 .. str)
			v40 = v47
		end

		return table.concat(tbl21, "\n")
	end

	tbl14.GetRoot = function()
		local character = nil
		local n8 = 0
		local flag = true

		while true do
			if flag then
				character = Players.LocalPlayer.Character

				if character then
					n8 = 1
					flag = false
				else
					n8 = 2
					flag = false
				end

				continue
			end

			if n8 <= 1 then
				character = character:FindFirstChild("HumanoidRootPart")
				n8 = 2
				flag = false
				continue
			end

			break
		end

		return character
	end

	tbl14.GetDistance = function(arg, arg2)
		local v = nil
		local n8 = 0
		local flag = true

		while true do
			if flag then
				local v38 = arg2
				local v39 = v
				local v40 = v38

				if n8 <= 0 then
					local v41 = v39
					arg2 = v40
					v = v41
					local v42 = tbl14.GetRoot()

					if v42 then
						v = v42
						n8 = 4
						flag = false
					else
						n8 = 3
						flag = false
					end

					continue
				end

				local v41 = v39
				local v42 = v40
				v = v41
				if n8 <= 1 then
					return v42
				end
				arg2 = v42.Magnitude
				n8 = 1
				flag = true
			else
				local v38 = arg2
				local v39 = v
				local v40 = v38
				if n8 <= 3 then
					break
				end
				local v41 = v39
				local n9 = v40
				v = v41

				if n8 <= 4 then
					local n10 = v.Position - arg

					if n9 then
						local v42 = v
						local v43 = n10
						local v44 = v42
						n9 = 5
						local v45 = v44
						local v46 = v43
						v = v45
						n10 = v46
					end

					if n9 then
						local v42 = n9
						arg2 = n10
						n8 = v42
						flag = n8 <= 2
					else
						arg2 = n10
						n8 = 2
						flag = true
					end

					continue
				else
					arg2 = Vector3.new(n9.X, 0, n9.Z)
					n8 = 2
				end

				flag = true
			end
		end

		return math.huge
	end

	tbl14.Hold = function(arg)
		local head = arg:FindFirstChild("Head")

		if head then
			local v = head

			if not v:FindFirstChild("BodyVelocity") then
				local bodyVelocity = Instance.new("BodyVelocity")
				bodyVelocity.Velocity = Vector3.zero
				bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
				bodyVelocity.P = 1500
				bodyVelocity.Parent = v
			end
		end

		local v, v38, v39 = ipairs(arg:GetChildren())
		local v40 = __geniter_packed(v, v38, v39)
		local v41 = table.pack(v40())

		if v41[1] then
			local v42 = (v41[2])[2]

			while true do
				if v42:IsA("BasePart") then
					v42.CanCollide = false
				end

				local v43 = table.pack(v40())
				if v43[1] then
					v42 = (v43[2])[2]
					continue
				end
				break
			end
		end
	end

	tbl14.NearestEntrance = function(arg)
		local v = tbl.SeaIndex[Workspace:GetAttribute("MAP")]

		if v then
			local v39 = v

			if v39 == 3 and not tbl12.GetItem("Valkyrie Helm") then
				return
			end

			local v40, v41, v42 = pairs(tbl.Entrances[v39])
			local huge = math.huge
			local v43 = nil
			local v44 = nil
			local v45 = __geniter_packed(v40, v41, v42)
			local magnitude

			while true do
				local v46 = table.pack(v45())

				if not v46[1] then
					break
				end

				local v47 = (v46[2])[1]
				local v48 = (v46[2])[2]
				local exitTo = nil

				while true do
					magnitude = (v48 - arg).Magnitude

					if magnitude < huge then
						exitTo = 1
						break
					else
						local v49 = table.pack(v45())

						if v49[1] then
							v47 = (v49[2])[1]
							v48 = (v49[2])[2]
							continue
						end

						break
					end
				end

				if exitTo == 1 then
					huge = magnitude
					v43 = v48
					v44 = v47
					continue
				end

				break
			end

			return v43, v44
		end
	end

	tbl14.LeaveTemple = function(arg)
		local v = arg

		if tbl.SeaIndex[Workspace:GetAttribute("MAP")] ~= 3 then
			return false
		end

		local templeCenter = tbl.TempleCenter
		local position = v.Position

		if (templeCenter - position).Magnitude <= 3000 then
			return false
		end

		if tbl14.GetDistance(tbl.TempleCenter) > 3000 then
			return false
		end

		if tbl14.GetDistance(tbl.TempleExit.Position) > 10 then
			tbl14.MoveTo(tbl.TempleExit)
			return true
		end
		tbl11.Remote("RaceV4Progress", "Check")

		tbl11.Remote("RaceV4Progress", "TeleportBack")
		task.wait(0.5)
		return true
	end

	tbl14.UseEntrance = function(arg, arg2)
		local v = arg2
		local v40 = arg
		if v < tbl.EntranceRange then
			return false
		end
		local now = os.clock()

		local entranceOffUntil = tbl14.EntranceOffUntil
		local flag

		if entranceOffUntil then
			flag = now < entranceOffUntil
		else
			flag = now < 0
		end

		if flag then
			return false
		end
		local v42 = tbl14.GetRoot()

		if not v42 then
			return false
		end

		local v43 = v42

		if tbl14.EntranceAt then
			local entranceAt = tbl14.EntranceAt
			if os.clock() - entranceAt < 2.5 then
				return true
			end
			local magnitude = (v43.Position - tbl14.EntranceFrom).Magnitude

			tbl14.EntranceAt = nil
			if not (magnitude > 100) then
				tbl14.EntranceOffUntil = os.clock() + 60
				return false
			end
		end

		local v44, v45 = tbl14.NearestEntrance(v40)

		if not v44 then
			return false
		end

		local v46 = v44
		local v47 = v45
		if (v46 - v40).Magnitude + tbl.InstantRange > v then
			return false
		end
		local v48 = v43
		local v49 = v47
		local v50 = tbl14
		local v51 = tbl14
		local position = v48.Position
		v50.EntranceAt = os.clock()
		v51.EntranceFrom = position
		local v52 = v49
		local v53 = tbl14
		local v54 = v46
		local v55 = v52
		v53.CancelTween()
		local remote = tbl11.Remote
		local flag2 = v55 == "Great Tree"
		local v56, str, templeEntrance, v57

		if flag2 then
			v56 = remote
			local v58 = v54
			str = "requestEntrance"
			templeEntrance = tbl.TempleEntrance
			v57 = v58
		else
			local v58 = v54
			v56 = remote
			str = "requestEntrance"
			templeEntrance = flag2
			v57 = v58
		end

		v56(str, templeEntrance or v57)
		return true
	end

	local function fn3(arg)
		local RunService2 = game:GetService("RunService")
		local Players2 = game:GetService("Players")
		local genv = getgenv()
		local v = nil

		local tbl21 = {
			Enum.HumanoidStateType.Freefall,
			Enum.HumanoidStateType.FallingDown,
			Enum.HumanoidStateType.Ragdoll,
			Enum.HumanoidStateType.Swimming,
			Enum.HumanoidStateType.Seated,
			Enum.HumanoidStateType.Jumping,
		}

		local function fn4(arg2)
			local flag = type(arg2) == "number" and arg2 == arg2
			return flag and math.abs(arg2) < math.huge
		end

		local function fn5(arg2)
			local str = "Vector3"
			return typeof(arg2) == str and fn4(arg2.X) and fn4(arg2.Y) and fn4(arg2.Z) and fn4(arg2.Magnitude)
		end

		local function fn6(arg2)
			local v40 = arg2
			local kind = typeof(v40)
			local localPlayer = Players2.LocalPlayer
			if kind == "CFrame" then
				return v40.Position, false
			end
			local v41 = kind
			local v42 = localPlayer
			if v41 == "Vector3" then
				return v40, false
			end

			if v41 ~= "Instance" then
				return nil, false, "Move Failed: Invalid Target"
			end

			if v40 == v42 then
				return nil, false, "Move Failed: Self Target"
			end

			if v42 and v42.Character then
				if v40 == v42.Character then
					return nil, false, "Move Failed: Self Target"
				end

				if v40:IsDescendantOf(v42.Character) then
					return nil, false, "Move Failed: Self Target"
				end
			end

			if v40:IsA("Player") then
				if v40.Parent ~= Players2 then
					return nil, true, "Move Paused: Target Unavailable"
				end
				local character = v40.Character
				if not character then
					return nil, true, "Move Paused: Target Character Unavailable"
				end
				v40 = character
			end

			if not v40:IsDescendantOf(workspace) then
				return nil, false, "Move Paused: Target Unavailable"
			end

			if v40:IsA("BasePart") then
				local model = v40:FindFirstAncestorOfClass("Model")
				local humanoid = model and model:FindFirstChildOfClass("Humanoid")

				if humanoid then
					local health = humanoid.Health

					if health <= 0 then
						return nil, true, "Move Paused: Target Dead"
					end
				end

				return v40.Position, humanoid ~= nil
			end

			if not v40:IsA("Model") then
				return nil, false, "Move Failed: Invalid Target"
			end

			local humanoid = v40:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = v40:FindFirstChild("HumanoidRootPart")

			if humanoid then
				local v43 = humanoidRootPart
				if humanoid.Health <= 0 then
					return nil, true, "Move Paused: Target Dead"
				end

				if not v43 then
					return nil, true, "Move Paused: Target Root Unavailable"
				end

				if v43:IsA("BasePart") then
					return v43.Position, true
				end
				return nil, true, "Move Paused: Target Root Unavailable"
			end

			if v40:FindFirstChildWhichIsA("BasePart", true) then
				return v40:GetPivot().Position, false
			end
			return nil, false, "Move Paused: Target Empty"
		end

		local n12 = 63618727

		local function fn7(arg2)
			local n13 = 2850494061

			local v40 = arg2
			local str = nil

			local function fn8(arg3, arg4, ...)
				local v41 = pcall
				local v42 = table.pack(...)
				v42.n = 1 + v42.n
				table.move(v42, 1, v42.n, 2, v42)
				v42[1] = arg3

				if not v41(table.unpack(v42, 1, v42.n)) then
					str = "Move Cleanup Failed: Restore Error"
				end

				return (bit32.bxor(arg4, 508598322))
			end

			local cs = v40.cs

			local v41 = __geniter_packed(cs, nil, nil)
			local v42 = table.pack(v41())

			if v42[1] then
				local v43 = (v42[2])[2]

				while true do
					local flag = bit32.bxor(fn8(v43.Disconnect, 194105083, v43), 179070917) == 326331158
					local v44 = table.pack(v41())

					if v44[1] then
						v43 = (v44[2])[2]
					else
						break
					end
				end
			end

			local clear = table.clear
			local v43 = bit32.band(n13, n12)
			clear(v40.cs)
			local v44 = __geniter_packed({ "ao", "lv", "at" }, nil, nil)
			local v45

			while true do
				local v46 = table.pack(v44())

				if not v46[1] then
					break
				end

				local v47 = (v46[2])[2]
				local exitTo = nil

				while true do
					v45 = v40[v47]

					if v45 then
						exitTo = 1
						break
					else
						local v48 = table.pack(v44())
						if v48[1] then
							v47 = (v48[2])[2]
							continue
						end
						break
					end
				end

				if exitTo == 1 then
					fn8(v45.Destroy, 194105083, v45)
					v40[v47] = nil
					continue
				end

				break
			end

			local v46 = __geniter_packed(v40.pc, nil, nil)
			local v47 = table.pack(v46())

			if v47[1] then
				local v48 = (v47[2])[1]
				local v49 = (v47[2])[2]

				while true do
					local n17 = 391101384

					local function fn9()
						local exitTo = nil
						local v50, str2, v51

						while true do
							v50 = v48
							local n18 = n17 == 302364151 and 2

							if n18 then
								local v52 = n18
								str2 = "CanCollide"
								v51 = v52

								if not (v51 <= 1) then
									exitTo = 1
									break
								end

								if v51 <= 0 then
									continue
								else
									exitTo = 2
									break
								end
							end

							break
						end

						if exitTo ~= 1 then
							if exitTo == 2 then
								v48.CanCollide = v49
								return
							elseif not v50.CanCollide then
								v48.CanCollide = v49
								return
							end

							return
						end

						if v51 <= 2 then
							n17 = bit32.bxor(n17, 779953605)

							if not v50[str2] then
								v48.CanCollide = v49
							end
						elseif v51 <= 3 then
							if v50[str2] then
								return
							end

							v48.CanCollide = v49
							return
						end
					end

					n17 = 397878414
					fn8(fn9, 194105083)
					local v50 = table.pack(v46())

					if not v50[1] then
						break
					end

					v48 = (v50[2])[1]
					v49 = (v50[2])[2]
				end
			end

			table.clear(v40.pc)
			local h = v40.h

			if h then
				local function fn9()
					if not h.AutoRotate then
						h.AutoRotate = v40.ar
					end
				end

				fn8(fn9, 194105083)

				local function fn10()
					local v48 = h

					if not v48.PlatformStand then
						h.PlatformStand = v40.pl
					end
				end

				fn8(fn10, 194105083)

				for k, v48 in v40.hs do
					local n19 = 105856278

					local function fn11()
						local stateEnabled = h:GetStateEnabled(k)

						if bit32.bxor(n19, 458723982) ~= 390317022 then
							n19 = bit32.bxor(n19, 617828555)
						end

						if not stateEnabled then
							h:SetStateEnabled(k, v48)
						end
					end

					n19 = bit32.bxor(n19, v43 - 4287144955)
					fn8(fn11, 194105083)
				end
			end

			table.clear(v40.hs)
			v40.c = nil
			v40.h = nil
			v40.r = nil
			v40.q = nil

			return str == nil, str
		end

		n12 = 234625107

		local function fn8(arg2, arg3, arg4)
			if not arg2.on then
				return arg2.st ~= "Error", arg2.er
			end

			arg2.on = false

			if arg2.cn then
				arg2.cn:Disconnect()
				arg2.cn = nil
			end

			local v41, v42 = fn7(arg2)
			local str, str2, v43, v44

			if v41 then
				local v45 = v41
				local v46 = v42
				str = "st"
				str2 = "er"
				v43 = v45
				v44 = v46
			else
				local v45 = v41
				local v46 = v42
				arg3 = v41
				str = "st"
				str2 = "er"
				v43 = v45
				v44 = v46
			end

			arg3 = arg3 or "Error"
			arg4 = v44 or arg4
			arg2[str] = arg3
			arg2[str2] = arg4

			if genv.__BFCustomTween == arg2.hd then
				genv.__BFCustomTween = nil
			end

			if arg2.st == "Error" then
				warn(arg2.er)
			end

			return v43, arg2.er
		end

		local function fn9(arg2, arg3)
			if arg3:IsA("BasePart") then
				if not arg3:IsDescendantOf(arg2.c) then
					return
				end

				local flag = arg2.pc[arg3] == nil

				if flag then
					arg2.pc[arg3] = arg3.CanCollide
				end

				arg3.CanCollide = false
				return
			end
		end

		local function fn10(arg2, arg3, arg4, arg5)
			local v41 = arg2
			local v42 = arg3
			local v43 = arg4
			local v44 = arg5
			local autoRotate = v43.AutoRotate
			local platformStand = v43.PlatformStand
			v41.c = v42
			v41.h = v43
			v41.r = v44
			v41.ar = autoRotate
			v41.pl = platformStand
			local v45 = v43

			for _, v46 in tbl21 do
				v41.hs[v46] = v45:GetStateEnabled(v46)
				v45:SetStateEnabled(v46, false)
			end

			v45.AutoRotate = false
			v45.PlatformStand = false
			v45:Move(Vector3.zero, false)
			v45:ChangeState(Enum.HumanoidStateType.Running)
			local lookVector = v44.CFrame.LookVector

			local n19 = lookVector * Vector3.new(1, 0, 1)
			local v52 = fn5(n19)
			local v53, str, flag

			if v52 then
				v53 = n19
				str = "f"
				flag = v53.Magnitude > 0.001
			else
				v53 = n19
				str = "f"
				flag = v52
			end

			v41[str] = flag and v53.Unit or Vector3.new(0, 0, -1)
			v41.at = Instance.new("Attachment")

			local at = v41.at
			v41.at.Name = "BFCT_Attachment"
			at.Parent = v44
			v41.lv = Instance.new("LinearVelocity")
			local lv = v41.lv
			local at2 = v41.at
			v41.lv.Name = "BFCT_LinearVelocity"
			lv.Attachment0 = at2
			local lv2 = v41.lv
			local vector = Enum.VelocityConstraintMode.Vector
			v41.lv.RelativeTo = Enum.ActuatorRelativeTo.World
			lv2.VelocityConstraintMode = vector
			local lv3 = v41.lv
			local lv4 = v41.lv
			local lv5 = v41.lv
			lv3.ForceLimitsEnabled = false
			lv4.VectorVelocity = Vector3.zero
			lv5.Parent = v44
			v41.ao = Instance.new("AlignOrientation")
			local ao = v41.ao
			local ao2 = v41.ao
			local at3 = v41.at
			ao.Name = "BFCT_AlignOrientation"
			ao2.Attachment0 = at3
			local ao3 = v41.ao
			v41.ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
			ao3.RigidityEnabled = true
			local ao4 = v41.ao
			v41.ao.CFrame = CFrame.lookAt(Vector3.zero, v41.f)
			ao4.Parent = v44
			local cs = v41.cs
			local n21 = #v41.cs + 1
			local descendantAdded = v42.DescendantAdded
			local v54 = descendantAdded
			local connect = descendantAdded.Connect

			local function fn11(arg6)
				if v41.on then
					if v41.c ~= v42 then
						return
					end

					if not pcall(fn9, v41, arg6) then
						fn8(v41, "Error", "Move Failed: Noclip Update Error")
					end

					return
				end
			end

			cs[n21] = connect(v54, fn11)
			local descendants, v56, v57 = v42:GetDescendants()
			local v58 = __geniter_packed(descendants, v56, v57)
			local v59 = table.pack(v58())

			if v59[1] then
				local v60 = (v59[2])[2]

				while true do
					fn9(v41, v60)
					local v61 = table.pack(v58())

					if v61[1] then
						v60 = (v61[2])[2]
					else
						break
					end
				end
			end
		end

		local function fn11(y, m)
			local G, Z, j, X, F, R, P, U, e = 102, y, m
			while true do
				if G <= 57 then
					if G <= 28 then
						if G <= 13 then
							if G <= 6 then
								if G <= 2 then
									if G <= 0 then
										y = Z.q
										if y then
											G, F = 2, "q"
										else
											G, F, P = 28, "q", y
										end
									elseif G <= 1 then
										Z.us = os.clock()
										local y = F.SeatPart:FindFirstChild("SeatWeld")
										F.Sit = false
										if y then
											G, P = 58, y
										else
											G = 94
										end
									else
										G, P = 28, Z.sm > 0
									end
								elseif G <= 4 then
									if G <= 3 then
										local y = CFrame.lookAt(
											Vector3.new(0.0, 0.0, 0.0),
											Z.f,
											(Vector3.new(0.0, 1.0, 0.0))
										) + X
										Z.lv.VectorVelocity, Z.ao.CFrame = Vector3.new(0.0, 0.0, 0.0), y.Rotation
										R.AssemblyLinearVelocity, R.AssemblyAngularVelocity =
											Vector3.new(0.0, 0.0, 0.0), Vector3.new(0.0, 0.0, 0.0)
										R.CFrame = y
										Z.lc = X
										G = Z.q and 67 or 6
									else
										G, P = 83, Z.q:Lerp(X, 1 - math.exp(-j / Z.sm))
									end
								elseif G <= 5 then
									G, X = 42, "Arrived"
								else
									return
								end
							elseif G <= 9 then
								if G <= 7 then
									G = U and 98 or 89
								elseif G <= 8 then
									fn8(Z, "Error", "Move Failed: Controller Removed")
									return
								else
									R.CFrame = R.CFrame + Vector3.new(0, 8, 0)
									G = 23
								end
							elseif G <= 11 then
								if G <= 10 then
									G, U = 111, Z.c ~= X
								else
									G = F.SeatPart and 44 or 45
								end
							elseif G <= 12 then
								fn8(Z, "Error", j)
								return
							else
								fn8(Z, "Error", "Move Failed: Invalid Position")
								return
							end
						elseif G <= 20 then
							if G <= 16 then
								if G <= 14 then
									local y = X + P(U, F, 0)
									if fn5(y) then
										G, X = 0, y
									else
										G = 57
									end
								elseif G <= 15 then
									return
								elseif e then
									G, F = 97, e
								else
									G = 39
								end
							elseif G <= 18 then
								if G <= 17 then
									return
								else
									G = Z.ao and 112 or 8
								end
							elseif G <= 19 then
								Z.st = "WaitingForCharacter"
								Z.er = "Move Paused: Character Unavailable"
								return
							else
								G, F = 40, (X:FindFirstChildOfClass("Humanoid"))
							end
						elseif G <= 24 then
							if G <= 22 then
								if G <= 21 then
									local y = P <= F
									if y then
										G = 35
									else
										G, X = 35, y
									end
								else
									G = fn5(Z.lc) and 90 or 62
								end
							elseif G <= 23 then
								G = 45
							else
								local y, x = X - R.Position, F * j
								local u = y.Magnitude
								if fn4(u) then
									G, j, F, P = 21, y, x, u
								else
									G = 68
								end
							end
						elseif G <= 26 then
							if G <= 25 then
								G, U = 7, Z.h ~= F
							else
								G = fn5(R.Position) and 114 or 110
							end
						elseif G <= 27 then
							F:ChangeState(Enum.HumanoidStateType.Running)
							G = 78
						else
							G = P and 4 or 83
						end
					elseif G <= 42 then
						if G <= 35 then
							if G <= 31 then
								if G <= 29 then
									if P then
										G, P = 103, F
									else
										G = 103
									end
								elseif G <= 30 then
									fn10(Z, X, F, R)
									Z.lc = nil
									G = 31
								else
									local y = Z.at
									local D = not y
									if y then
										G = 56
									else
										G, P = 63, D
									end
								end
							elseif G <= 33 then
								if G <= 32 then
									m = math.min(j, 0.1)
									local y = Players2.LocalPlayer
									G, j, X = y and 38 or 54, m, y
								else
									G = Z.lv.Parent ~= R and 80 or 18
								end
							elseif G <= 34 then
								local y = not P
								if P then
									G = 10
								else
									G, U = 111, y
								end
							else
								G = X and 95 or 87
							end
						elseif G <= 38 then
							if G <= 36 then
								G = (R.Position - Z.rb).Magnitude > 50 and 59 or 49
							elseif G <= 37 then
								Z.f = j.Unit
								G = 3
							else
								G, X = 54, X.Character
							end
						elseif G <= 40 then
							if G <= 39 then
								G = F and 100 or 97
							elseif X then
								G = 77
							else
								G, R = 66, X
							end
						elseif G <= 41 then
							G = P and 96 or 19
						else
							G = X and 91 or 84
						end
					elseif G <= 49 then
						if G <= 45 then
							if G <= 43 then
								G = P - U > 0.5 and 74 or 23
							elseif G <= 44 then
								local y, p = os.clock(), tbl14.SailBeat
								if p then
									G, P, U = 43, y, p
								else
									G, P = 51, y
								end
							elseif X then
								G = 53
							else
								G, P = 29, X
							end
						elseif G <= 47 then
							if G <= 46 then
								G, P = 34, not F.SeatPart
							else
								local y = R.Position
								Z.q = nil
								Z.st = "WaitingForTarget"
								Z.er = P
								G, X = 48, y
							end
						elseif G <= 48 then
							G = Z.lc and 22 or 62
						else
							Z.rbn = Z.rbn + 1
							G = Z.rbn > 3 and 108 or 62
						end
					elseif G <= 53 then
						if G <= 51 then
							if G <= 50 then
								G, P = 106, F.Health > 0
							else
								G, U = 43, 0
							end
						elseif G <= 52 then
							G = P and 82 or 33
						else
							G, P = 29, X:IsDescendantOf(workspace)
						end
					elseif G <= 55 then
						if G <= 54 then
							if X then
								G = 20
							else
								G, F = 40, X
							end
						else
							G = genv.__BFCustomTween ~= Z.hd and 75 or 93
						end
					elseif G <= 56 then
						G, P = 63, Z.at.Parent ~= R
					else
						fn8(Z, "Error", "Move Failed: Invalid Offset")
						return
					end
				elseif G <= 86 then
					if G <= 71 then
						if G <= 64 then
							if G <= 60 then
								if G <= 58 then
									P:Destroy()
									G = 94
								elseif G <= 59 then
									Z.rb = R.Position
									Z.rbn = 1
									G = 62
								else
									G, F = 24, Z.sp
								end
							elseif G <= 62 then
								if G <= 61 then
									Z[F] = X
									local y = Z.q
									Z.er = nil
									G, X = 48, y
								else
									local y = Z.slow
									if y then
										G = 105
									else
										G, F = 71, y
									end
								end
							elseif G <= 63 then
								G = P and 52 or 115
							else
								fn8(Z, "Error", "Move Failed: Controller Removed")
								return
							end
						elseif G <= 67 then
							if G <= 65 then
								return
							elseif G <= 66 then
								G = F and 11 or 45
							else
								local y = P <= F + 0.001
								if y then
									G, j = 5, "st"
								else
									G, j, X = 42, "st", y
								end
							end
						elseif G <= 69 then
							if G <= 68 then
								fn8(Z, "Error", "Move Failed: Invalid Distance")
								return
							else
								Z.rb = R.Position
								Z.rbn = 1
								G = 62
							end
						elseif G <= 70 then
							G, e = 16, Z.ht
						else
							G = F and 24 or 60
						end
					elseif G <= 78 then
						if G <= 74 then
							if G <= 72 then
								G = Z.rb and 36 or 69
							elseif G <= 73 then
								G, P = 109, not R.Anchored
							else
								local y, O = os.clock(), Z.us
								if O then
									G, P, U = 104, y, O
								else
									G, P = 101, y
								end
							end
						elseif G <= 76 then
							if G <= 75 then
								fn8(Z, "Replaced")
								return
							else
								G = fn5(X) and 86 or 13
							end
						elseif G <= 77 then
							G, R = 66, (X:FindFirstChild("HumanoidRootPart"))
						else
							F:Move(Vector3.new(0.0, 0.0, 0.0), false)
							local y, O, p = fn6(Z.t)
							G, X, F, P = y and 76 or 26, y, O, p
						end
					elseif G <= 82 then
						if G <= 80 then
							if not (G <= 79) then
								fn8(Z, "Error", "Move Failed: Controller Removed")
								return
							end

							for y, O in Z.pc, nil, nil do
								if y:IsDescendantOf(X) then
									y.CanCollide = false
								else
									if not y.CanCollide then
										y.CanCollide = O
									end
									Z.pc[y] = nil
								end
							end
							F.AutoRotate = false
							F.PlatformStand = false
							local y = tbl21
							for O, O in y, nil, nil do
								if F:GetStateEnabled(O) then
									F:SetStateEnabled(O, false)
								end
							end
							G = F:GetState() ~= Enum.HumanoidStateType.Running and 27 or 78
						elseif G <= 81 then
							G, F = 14, 0
						else
							fn8(Z, "Error", "Move Failed: Controller Removed")
							return
						end
					elseif G <= 84 then
						if G <= 83 then
							if P then
								G, X = 61, P
							else
								G = 61
							end
						else
							G, X = 91, "Moving"
						end
					elseif G <= 85 then
						G = P and 88 or 113
					else
						G = 26
					end
				elseif G <= 100 then
					if G <= 93 then
						if G <= 89 then
							if G <= 87 then
								G, X = 95, R.Position + j * (F / P)
							elseif G <= 88 then
								G, P = 113, (R:IsA("BasePart"))
							else
								G, U = 98, Z.r ~= R
							end
						elseif G <= 91 then
							if G <= 90 then
								G = (R.Position - Z.lc).Magnitude > 25 and 72 or 62
							else
								Z[j] = X
								G = 6
							end
						elseif G <= 92 then
							local y, O = fn7(Z)
							if y then
								G = 41
							else
								G, j = 12, O
							end
						else
							G = fn4(j) and 99 or 65
						end
					elseif G <= 96 then
						if G <= 94 then
							F:ChangeState(Enum.HumanoidStateType.Jumping)
							G = R and 9 or 23
						elseif G <= 95 then
							local y = j * Vector3.new(1, 0, 1)
							if y.Magnitude > 1 then
								G, j = 37, y
							else
								G = 3
							end
						else
							G = 30
						end
					elseif G <= 98 then
						if G <= 97 then
							G = F and 14 or 81
						else
							G = U and 92 or 31
						end
					elseif G <= 99 then
						G = j <= 0 and 17 or 32
					else
						G, F = 97, 25
					end
				elseif G <= 107 then
					if G <= 103 then
						if G <= 101 then
							G, U = 104, 0
						elseif G <= 102 then
							G = Z.on and 55 or 15
						else
							G = P and 50 or 106
						end
					elseif G <= 105 then
						if G <= 104 then
							G = P - U > 0.5 and 1 or 23
						else
							G, F = 71, math.min(Z.sp, 180)
						end
					elseif G <= 106 then
						if P then
							G, P = 85, R
						else
							G = 85
						end
					else
						local y, O = Vector3.new, Z.ht ~= nil
						if O then
							G, P, U = 70, y, 0
						else
							G, P, U, e = 16, y, 0, O
						end
					end
				elseif G <= 111 then
					if G <= 109 then
						if G <= 108 then
							Z.slow = true
							G = 62
						else
							G = P and 46 or 34
						end
					elseif G <= 110 then
						fn8(Z, "Error", "Move Failed: Invalid Character Position")
						return
					else
						G = U and 7 or 25
					end
				elseif G <= 113 then
					if G <= 112 then
						G = Z.ao.Parent ~= R and 64 or 79
					else
						G = P and 73 or 109
					end
				elseif G <= 114 then
					G = X and 107 or 47
				else
					G, P = 52, not Z.lv
				end
			end
		end

		local function fn12(arg2, arg3)
			local v41 = arg2
			local tbl22 = arg3

			if v41 == nil then
				if v and v.on then
					return fn8(v, "Stopped")
				end

				return true
			end

			if tbl22 ~= nil and type(tbl22) ~= "table" then
				return nil, "Move Failed: Invalid Options"
			end

			tbl22 = tbl22 or {}
			local speed = tbl22.Speed == nil and 200 or tbl22.Speed
			local height = tbl22.Height
			local smoothTime = tbl22.SmoothTime

			local flag = smoothTime == nil
			local v42, sm

			if flag then
				v42 = height
				sm = 0.075
			else
				sm = flag
				v42 = height
			end

			sm = sm or tbl22.SmoothTime

			if not fn4(speed) then
				return nil, "Move Failed: Invalid Speed"
			end

			if speed <= 0 then
				return nil, "Move Failed: Invalid Speed"
			end

			if v42 ~= nil then
				if not fn4(v42) then
					return nil, "Move Failed: Invalid Height"
				end

				if not fn5(Vector3.new(0, v42, 0)) then
					return nil, "Move Failed: Invalid Height"
				end
			end

			if not fn4(sm) then
				return nil, "Move Failed: Invalid Smooth Time"
			end

			if sm < 0 then
				return nil, "Move Failed: Invalid Smooth Time"
			end
			local kind = typeof(v41)

			if kind ~= "Vector3" then
				local v45 = kind

				if v45 ~= "CFrame" then
					if v45 ~= "Instance" then
						return nil, "Move Failed: Invalid Target"
					end

					if not v41:IsA("Player") and not v41:IsA("Model") and not v41:IsA("BasePart") then
						return nil, "Move Failed: Invalid Target"
					end
				end
			end

			local v45 = pcall
			local v46 = fn6

			local v48, v49, v50, v51 = v45(v46, v41)

			if not v48 then
				return nil, "Move Failed: Target Read Error"
			end

			local v52 = v51
			local v53 = v49
			if v52 == "Move Failed: Self Target" then
				return nil, v52
			end

			if v53 then
				if not fn5(v53) then
					return nil, "Move Failed: Invalid Position"
				end
				local v54 = fn5
				local vector = Vector3.new
				local n22, n23, v55, v56

				if v42 then
					n22 = v42
					n23 = 0
					v55 = vector
					v56 = v54
				else
					n23 = 0
					v55 = vector
					v56 = v54
					n22 = 0
				end

				if not v56(v53 + v55(n23, n22, 0)) then
					return nil, "Move Failed: Invalid Position"
				end
			end

			if not RunService2:IsClient() then
				return nil, "Move Failed: Client Required"
			end

			if v and v.on and genv.__BFCustomTween == v.hd then
				if v.t ~= v41 then
					v.q = nil
				elseif v.ht ~= v42 then
					v.q = nil
				end

				if v.st == "Arrived" then
					local v54 = v
					local v55 = v

					v.rb = nil
					v54.rbn = nil
					v55.slow = nil
				end

				local v54 = v
				local v55 = v
				local v56 = v
				v.t = v41
				v54.sp = speed

				v55.ht = v42
				v56.sm = sm
				return v.hd
			end

			local bfCustomTween = genv.__BFCustomTween

			if bfCustomTween ~= nil then
				local v54 = bfCustomTween
				if type(v54) ~= "table" then
					return nil, "Move Failed: Controller Slot Occupied"
				end

				if type(v54.Stop) ~= "function" then
					return nil, "Move Failed: Controller Slot Occupied"
				end

				local ok, result = pcall(v54.Stop, v54)
				if not ok then
					return nil, "Move Failed: Previous Controller Cleanup"
				end

				if not result then
					return nil, "Move Failed: Previous Controller Cleanup"
				end
			end

			local tbl23 = { on = true, t = v41, sp = speed, ht = v42, sm = sm, cs = {} }

			tbl23.pc = {}

			tbl23.hs = {}
			tbl23.st = "Starting"
			tbl23.er = nil
			local freeze = table.freeze
			local tbl24 = {}

			local function stop()
				local v57 = fn8
				local v58 = tbl23

				return v57(v58, "Stopped")
			end

			tbl24.Stop = stop

			local function getState()
				local v59 = tbl23

				return v59.st, tbl23.er
			end

			tbl24.GetState = getState
			tbl23.hd = freeze(tbl24)
			local v59 = genv
			local hd = tbl23.hd
			v = tbl23

			v59.__BFCustomTween = hd
			local v60 = pcall

			local function fn13()
				local v61 = tbl23
				local preSimulation = RunService2.PreSimulation

				v61.cn = preSimulation:Connect(function(y)
					local p, h = 1, y
					while true do
						if p <= 0 then
							return
						elseif p <= 1 then
							p = pcall(fn11, tbl23, h) and 0 or 2
						else
							fn8(tbl23, "Error", "Move Failed: Frame Update Error")
							p = 0
						end
					end
				end)
			end

			if v60(fn13) then
				return tbl23.hd
			end
			fn8(tbl23, "Error", "Move Failed: Frame Connection Error")
			return nil, tbl23.er
		end

		return fn12, 272943381
	end

	local v40 = bit32.bxor(v2, 76246587)
	local v41, v42 = fn3(v40)

	local function flat(arg, arg2)
		return ((arg - arg2) * Vector3.new(1, 0, 1)).Magnitude
	end

	local v44 = bit32.bor(v33 // 175, v42)
	tbl14.Flat = flat

	tbl14.Go = function(arg)
		local v = tbl14.GetRoot()
		local flag = not v
		local flag2

		if v then
			flag2 = (arg - v.Position).Magnitude >= 200
		else
			flag2 = flag
		end

		local v45 = flag2
		local v46 = v41
		local tbl21 = { Height = 0 }
		local min = math.min
		local tweenSpeed = tbl.TweenSpeed
		local v47, v48, str, n9

		if v45 then
			v47 = v46
			v48 = tbl21
			str = "Speed"
			n9 = 250
		else
			v47 = v46
			v48 = tbl21
			str = "Speed"
			n9 = 320
		end

		v48[str] = min(tweenSpeed, n9)
		return v47(arg, v48)
	end

	tbl14.FlyAboveSea = function(arg, arg2)
		local flag = tbl14.Flat(arg, arg2.Position) > 100
		local vector, v, v45, str, flag2

		if flag then
			vector = flag
			v = arg
			v45 = arg2

			flag2 = v45.Position.Y < 70
		else
			v = arg
			v45 = arg2

			vector = flag
			flag2 = flag
		end

		if flag2 then
			tbl14.Go(Vector3.new(v45.Position.X, 80, v45.Position.Z))
		else
			local go = tbl14.Go
			local v47

			if vector then
				v47 = go

				vector = Vector3.new(v.X, 80, v.Z)
			else
				v47 = go
			end

			v47(vector or v)
		end

		task.wait(0.5)
	end

	local seaThreeDealers = { ["-91,-54"] = Vector3.new(-4512, 15, -2659) }
	seaThreeDealers["-20,-281"] = Vector3.new(-993, 10, -14033)
	seaThreeDealers["-9,105"] = Vector3.new(-413, 9, 5266)
	seaThreeDealers["-191,-167"] = Vector3.new(-9533, 6, -8327)

	seaThreeDealers["-3,106"] = Vector3.new(-139, 9, 5341)
	seaThreeDealers["78,-53"] = Vector3.new(3931, 7, -2639)
	seaThreeDealers["-324,34"] = Vector3.new(-16193, 11, 1741)
	tbl14.SeaThreeDealers = seaThreeDealers

	tbl14.FindDealer = function(arg)
		local v = arg

		if not tbl14.Dealers then
			local v46 = tbl14
			local flag = Workspace:GetAttribute("MAP") == "Sea3"
			local str, v47, v48

			if flag then
				str = "Dealers"
				v47 = v46

				v48 = table.clone(tbl14.SeaThreeDealers)
			else
				v48 = flag
				str = "Dealers"
				v47 = v46
			end

			v47[str] = v48 or {}
		end

		local findFirstChild = ReplicatedStorage.FindFirstChild
		local v46 =
			__geniter_packed({ Workspace:FindFirstChild("NPCs"), findFirstChild(ReplicatedStorage, "NPCs") }, nil, nil)

		while true do
			local v49 = table.pack(v46())

			if not v49[1] then
				break
			end

			local v50 = (v49[2])[2]
			local children, v51, v52, v53

			if v50 then
				local v54 = v46

				children = v50:GetChildren()
				v51 = v54
			else
				local v54 = v46
				children = v50
				local v55 = v54

				v51 = v55
			end

			children = children or {}
			local v54 = children
			v46 = v51

			local v55 = __geniter_packed(v54, nil, nil)

			while true do
				local v58 = table.pack(v55())

				if not v58[1] then
					break
				end

				local v59 = (v58[2])[2]
				local flag = v59.Name == "Boat Dealer"
				local position, v60, v61, v62, v63, v64, v65, v66, v67

				if flag then
					local v68 = v46

					local v71 = v55

					position = v59:GetPivot().Position
					v60 = v68

					v63 = v71
				else
					local v68 = v46

					local v71 = v55

					position = flag
					v60 = v68

					v63 = v71
				end

				if position then
					if position.Y > -1000 then
						tbl14.Dealers[math.floor(position.X / 50) .. "," .. math.floor(position.Z / 50)] = position
						v46 = v60

						v55 = v63
					else
						v46 = v60

						v55 = v63
					end
				else
					v46 = v60

					v55 = v63
				end
			end
		end

		local huge = math.huge
		local v49 = nil
		local v50 = __geniter_packed(tbl14.Dealers, nil, nil)
		local t139_704_d1_1 = table.pack(v50())

		if t139_704_d1_1[1] then
			local v51 = (t139_704_d1_1[2])[2]

			while true do
				local v52 = huge
				local v53 = v49
				local v54 = v52
				local magnitude = (v51 - v).Magnitude

				if magnitude < v54 then
					huge = magnitude
					v49 = v51
					local v55 = table.pack(v50())
					if v55[1] then
						v51 = (v55[2])[2]
						continue
					end
					break
				else
					local v55 = v53
					huge = v54
					v49 = v55
					local v56 = table.pack(v50())
					if v56[1] then
						v51 = (v56[2])[2]
						continue
					end
					break
				end
			end
		end

		return v49
	end

	tbl14.FindBoat = function()
		local boats = Workspace:FindFirstChild("Boats")
		local v

		if boats then
			boats = boats:GetChildren()
			v = nil
		else
			v = nil
		end

		local v47 = boats
		local v48 = v
		local v49 = v47
		local tbl21, v50

		if v49 then
			local v51 = v48
			tbl21 = v49
			v50 = v51
		else
			local v51 = v48
			tbl21 = {}
			v50 = v51
		end

		for _, v53 in tbl21 do
			local owner = v53:FindFirstChild("Owner")
			local v54, v55, flag

			if owner then
				flag = owner.Value == Players.LocalPlayer
			else
				flag = owner
			end

			flag = flag and v53:FindFirstChildWhichIsA("VehicleSeat", true)

			if flag and flag.CFrame.UpVector.Y >= 0.5 and flag.Position.Y >= 2 then
				return v53
			end

			if not v50 then
				v50 = flag

				v50 = v50 and v53 or nil
			end
		end

		return v50
	end

	tbl14.SitBoat = function(arg, arg2, arg3)
		local v = arg2
		local v47 = arg3
		local v48 = nil
		local v49 = arg
		local n11 = os.clock() + 6

		while (v49.Position - v47.Position).Magnitude > 15 and os.clock() < n11 and v.Health > 0 do
			tbl14.Go(v49.Position + Vector3.new(0, 3, 0))
			task.wait(0.1)
		end

		v41(nil)

		if (v49.Position - v47.Position).Magnitude > 15 then
			return false
		end

		if v49.Occupant and v49.Occupant ~= v then
			return false
		end

		local tbl21 = { v48, 3, 1, nil, 0 }

		while true do
			local n13 = tbl21[5] + 1
			tbl21[5] = n13

			if not (n13 <= 3) then
				break
			end

			v.PlatformStand = false

			if v.SeatPart and v.SeatPart ~= v49 then
				v.Sit = false
				task.wait(0.2)
			end

			v47.AssemblyLinearVelocity = Vector3.zero
			v47.CFrame = v49.CFrame * CFrame.new(0, 2.5, 0)
			pcall(v49.Sit, v49, v)
			local n15 = os.clock() + 2

			while true do
				task.wait(0.1)
				if not (v.SeatPart == v49 and v49:FindFirstChild("SeatWeld") or os.clock() > n15) then
					continue
				end
				break
			end

			if v.SeatPart == v49 and v49:FindFirstChild("SeatWeld") then
				return true
			end
		end

		return false
	end

	tbl14.BoatFails = {}

	tbl14.BoatKey = function()
		local beli = Players.LocalPlayer:FindFirstChild("Data") and Players.LocalPlayer.Data:FindFirstChild("Beli")
		local ok, result = pcall(require, ReplicatedStorage.Modules.BoatInfo)
		local str

		if ok then
			str = "Dinghy"
			local v = result

			if type(v) == "table" then
				local team = Players.LocalPlayer.Team

				local flag = team and Players.LocalPlayer.Team.Name == "Pirates"

				if flag then
					flag = "Pirate"
				end

				flag = flag or "Marine"
				local ok2 = pcall(v.getForDealer, flag) and v.getForDealer(flag) or {}
				local v47 = str

				for _, v50 in ok2 do
					local v51 = v.List[v50]
					local cost, v52, v53, n15, n16

					if v51 then
						cost = v51.Cost
					else
						cost = v51
					end

					if not cost then
						cost = math.huge
					end

					if v51 then
						local v54 = tbl14.BoatFails[v50]
						local v55, v56, v57, v58, n17, n18, v59, v60, speed, v61, v62, v63, v64, v65, v66, tbl21, v67, v68, n19, n20, v69, speed2, flag2, v70, v71, n21, n22, v72, v73, v74, v75, v76, v77, tbl22, v78, speed3

						if v54 then
							local v80 = v54

							if v80 < 2 and beli and beli.Value >= cost then
								speed = v51.Speed

								if speed then
									v62 = speed

									v65 = v.List[v47]

									if v65 then
										tbl21 = v65
									else
										tbl21 = {}
									end

									speed2 = tbl21.Speed

									if speed2 then
										flag2 = v62 > speed2
									else
										flag2 = v62 > 0
									end

									if flag2 then
										v72 = v50

										v47 = v72
									end
								else
									v76 = v.List[v47]

									if v76 then
										tbl22 = v76
									else
										tbl22 = {}
									end

									speed3 = tbl22.Speed

									if speed3 and 0 > speed3 then
										v72 = v50

										v47 = v72
									end
								end
							end
						else
							if beli and beli.Value >= cost then
								speed = v51.Speed

								if speed then
									v62 = speed

									v65 = v.List[v47]

									if v65 then
										tbl21 = v65
									else
										tbl21 = {}
									end

									speed2 = tbl21.Speed

									if speed2 then
										flag2 = v62 > speed2
									else
										flag2 = v62 > 0
									end

									if flag2 then
										v72 = v50

										v47 = v72
									end
								else
									v76 = v.List[v47]

									if v76 then
										tbl22 = v76
									else
										tbl22 = {}
									end

									speed3 = tbl22.Speed

									if speed3 and 0 > speed3 then
										v72 = v50

										v47 = v72
									end
								end
							end
						end
					end
				end

				str = v47
			end
		else
			str = "Dinghy"
			return str
		end

		return str
	end

	tbl14.BuyBoat = function()
		local v = tbl14.BoatKey()
		local ok, result = pcall(tbl11.Remote, "BuyBoat", v)
		local flag = not ok
		local v47, flag2

		if ok then
			v47 = v
			flag2 = result ~= 1
		else
			v47 = v
			flag2 = flag
		end

		if flag2 then
			local boatFails = tbl14.BoatFails
			local v48 = tbl14.BoatFails[v47]

			if v48 then
				boatFails[v47] = v48 + 1
			else
				boatFails[v47] = 1
			end
		end
	end

	tbl14.PullBoat = function(pullingBoat, arg, arg2)
		if tbl14.PullingBoat == pullingBoat then
			return
		end

		while true do
			local v = tbl14

			if not v.PullConnection then
				break
			end

			local v47 = v
			tbl14.PullConnection:Disconnect()
			if v47 then
				break
			end
		end

		local now = os.clock()
		tbl14.PullingBoat = pullingBoat
		tbl14.PullConnection = RunService.Heartbeat:Connect(function(y)
			local b, D, T, r = 8, y
			while true do
				if b <= 6 then
					if b <= 2 then
						if b <= 0 then
							b = r and 11 or 2
						elseif b <= 1 then
							tbl14.PullConnection:Disconnect()
							tbl14.PullConnection, tbl14.PullingBoat = nil, nil
							return
						else
							b, r = 11, not pullingBoat.Parent
						end
					elseif b <= 4 then
						if b <= 3 then
							b = isnetworkowner(arg) and 7 or 4
						else
							return
						end
					elseif b <= 5 then
						return
					else
						b = isnetworkowner and 3 or 13
					end
				elseif b <= 9 then
					if b <= 7 then
						b = 13
					elseif b <= 8 then
						y = Vector3.new(arg2.Position.X - arg.Position.X, 0, arg2.Position.Z - arg.Position.Z)
						local O = y.Magnitude < 30
						if O then
							b, T, r = 0, y, O
						else
							b, T = 12, y
						end
					else
						b, r = 10, os.clock() - now > 25
					end
				elseif b <= 11 then
					if b <= 10 then
						b = r and 1 or 6
					else
						b = r and 10 or 9
					end
				elseif b <= 12 then
					b, r = 0, arg.Occupant
				else
					pullingBoat:PivotTo(pullingBoat:GetPivot() + T.Unit * math.min(T.Magnitude, 300 * D))
					b = 5
				end
			end
		end)
	end

	local n9 = v44 + 4075124436

	local function sail(arg, arg2)
		local state = 1
		local n10, n11, n12, v47, v48, bodyPosition, n13, character, humanoid, v49, v50, vehicleSeat, huge, v51, v52, n14, bodyVelocity, maxForce, tbl21, connection, v53, n15, v54, v55, v56, now, n16, v57, v58, str, v59, __fit9574, __fis9574, __fic9574, v60, v61, v62, n17, v63, n18

		while true do
			if state == 1 then
				n10 = 2987371421

				v47 = arg
				v48 = arg2
				bodyPosition = nil

				character = Players.LocalPlayer.Character
				humanoid = character and character:FindFirstChildOfClass("Humanoid")

				if character then
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

					v49 = humanoidRootPart
				else
					v49 = character
				end

				local flag2 = not humanoid or not v49

				if flag2 then
					return
				end

				if humanoid.Health <= 0 then
					return
				end
				v50 = tbl14.FindBoat()

				if v50 then
					state = 2
				else
					vehicleSeat = v50
					state = 3
				end
			elseif state == 2 then
				vehicleSeat = v50:FindFirstChildWhichIsA("VehicleSeat", true)
				state = 3
			else
				if state == 3 then
					local humanoid2 = v50 and v50:FindFirstChild("Humanoid")
					local flag = vehicleSeat ~= nil
					local flag2

					if flag then
						local flag3 = not humanoid2

						if humanoid2 then
							flag2 = humanoid2.Value > 0
						else
							flag2 = flag3
						end
					else
						flag2 = flag
					end

					flag2 = flag2 and v50 ~= tbl14.BadBoat

					if flag2 then
						flag2 = humanoid.SeatPart == vehicleSeat or vehicleSeat.Position.Y > -50
					end

					if flag2 then
						huge = tbl14.Flat(vehicleSeat.Position, v49.Position)
					else
						huge = flag2
					end

					huge = huge or math.huge

					if flag2 and huge > 60 then
						local flag3 = huge <= 2000

						if flag3 then
							local v = flag3
							local occupant = vehicleSeat.Occupant
							n10 = bit32.lshift(n10, 6)

							if occupant == nil and humanoid.SeatPart ~= vehicleSeat then
								if not isnetworkowner then
									tbl14.FlyAboveSea(vehicleSeat.Position + Vector3.new(0, 20, 0), v49)
									return
								end

								if not isnetworkowner(vehicleSeat) then
									tbl14.FlyAboveSea(vehicleSeat.Position + Vector3.new(0, 20, 0), v49)
									return
								end

								tbl14.PullBoat(v50, vehicleSeat, v49)
								tbl14.FlyAboveSea(vehicleSeat.Position + Vector3.new(0, 20, 0), v49)
								return
							end

							if type(v) ~= "number" then
								n10 -= 3520805795
							else
								state = 2
								continue
							end
						end
					end

					local flag3 = huge > 2000 and tbl14.FindDealer(v49.Position)

					if
						flag3
						and flag2
						and huge < math.min((flag3 - v49.Position).Magnitude + 2500, tbl14.Flat(v47, v49.Position))
					then
						tbl14.FlyAboveSea(vehicleSeat.Position + Vector3.new(0, 20, 0), v49)
						return
					end

					if huge > 2000 then
						if not flag3 then
							tbl14.FlyAboveSea(v47, v49)
							return
						end

						if (flag3 - v49.Position).Magnitude > 80 then
							tbl14.FlyAboveSea(flag3 + Vector3.new(0, 30, 0), v49)
							return
						else
							v41(nil)
							tbl14.BuyBoat()

							task.wait(1)
							return
						end
					else
						if humanoid.SeatPart ~= vehicleSeat then
							local magnitude = (vehicleSeat.Position + Vector3.new(0, 3, 0) - v49.Position).Magnitude
							if magnitude > 12 then
								tbl14.FlyAboveSea(vehicleSeat.Position + Vector3.new(0, 3, 0), v49)
								return
							end

							if magnitude > 12 then
								state = 9
								continue
							end
						end

						if humanoid.SeatPart ~= vehicleSeat then
							tbl14.SitBoat(vehicleSeat, humanoid, v49)
							return
						end
						n14 = os.clock() + 2
						state = 4
					end
				else
					local flag

					if state == 4 then
						local seatWeld = vehicleSeat:FindFirstChild("SeatWeld")
						local flag2 = not seatWeld
						local flag3

						if seatWeld then
							flag3 = flag2
						else
							flag3 = humanoid.SeatPart == vehicleSeat
						end

						flag3 = flag3 and os.clock() < n14

						if flag3 then
							task.wait(0.1)
							state = 4
						else
							if not vehicleSeat:FindFirstChild("SeatWeld") then
								humanoid.Sit = false
								return
							end
							bodyVelocity = vehicleSeat:FindFirstChildOfClass("BodyVelocity")

							bodyPosition = vehicleSeat:FindFirstChildOfClass("BodyPosition")
							maxForce = bodyVelocity and bodyVelocity.MaxForce
							huge = bodyPosition and bodyPosition.MaxForce
							local vector = Vector3.new(v47.X, 160, v47.Z)
							local tbl22 = {}
							local n19 = 0
							local boatSpeed = tbl.BoatSpeed
							local heartbeat = RunService.Heartbeat

							tbl21 = {}
							connection = heartbeat:Connect(function(y)
								local v, m, G, Z, j, X, F, R = 22, y
								while true do
									if v <= 10 then
										if v <= 4 then
											if v <= 1 then
												if v <= 0 then
													n19 = os.clock()
													tbl22, v = v50:GetDescendants(), 4
												else
													y = X(F, R)
													local h = G.Y > y
													if h then
														v, X = 3, y
													else
														v, X, F = 15, y, h
													end
												end
											elseif v <= 2 then
												v, R = 1, 0
											elseif v <= 3 then
												v, F = 15, math.max(X, G.Y - 200 * m)
											else
												local y = tbl22
												for h, h in y, nil, nil do
													if h:IsA("BasePart") and h.CanCollide then
														h.CanCollide = false
													end
												end
												y = vehicleSeat.Position
												v, G, Z, j, X, F = 5, y, Vector3.new, vector.X - y.X, 0, vector
											end
										elseif v <= 7 then
											if v <= 5 then
												local y = Z(j, X, F.Z - G.Z)
												local h, b, T = y.Magnitude > 1, math.max, tbl14.BoatLift
												if T then
													v, Z, j, X, F, R = 1, y, h, b, 160, T
												else
													v, Z, j, X, F = 2, y, h, b, 160
												end
											elseif v <= 6 then
												return
											else
												v = bodyPosition and 17 or 18
											end
										elseif v <= 8 then
											v, F = 11, math.min(X, G.Y + 200 * m)
										elseif v <= 9 then
											bodyVelocity.MaxForce = Vector3.new(1 / 0, 1 / 0, 1 / 0)
											v = 7
										else
											local y, h, b = Vector3.new(G.X, F, G.Z) + m, vehicleSeat, CFrame.lookAt
											if j then
												v, m, G, j, X = 14, y, h, "CFrame", b
											else
												v, m, G, Z, X = 19, y, h, "CFrame", b
											end
										end
									elseif v <= 16 then
										if v <= 13 then
											if v <= 11 then
												if j then
													v = 21
												else
													v, m = 20, j
												end
											elseif v <= 12 then
												G[Z] = X(m, m + j)
												vehicleSeat.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
												vehicleSeat.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
												v = 6
											else
												v, m = 10, Vector3.new(0.0, 0.0, 0.0)
											end
										elseif v <= 14 then
											v, Z, j = 19, j, Z.Unit
										elseif v <= 15 then
											v = F and 11 or 8
										else
											v, j = 12, vehicleSeat.CFrame.LookVector
										end
									elseif v <= 19 then
										if v <= 17 then
											bodyPosition.MaxForce = Vector3.new(0.0, 0.0, 0.0)
											v = 18
										elseif v <= 18 then
											v = os.clock() - n19 > 2 and 0 or 4
										else
											v = j and 12 or 16
										end
									elseif v <= 20 then
										v = m and 10 or 13
									elseif v <= 21 then
										v, m = 20, Z.Unit * math.min(Z.Magnitude, boatSpeed * m)
									else
										tbl14.SailBeat = os.clock()
										v = bodyVelocity and 9 or 7
									end
								end
							end)
							local connection2 = RunService.Stepped:Connect(function()
								local y = 1
								while true do
									if y <= 1 then
										if y <= 0 then
											local h = character
											for E, E in h:GetChildren() do
												if E:IsA("BasePart") and E.CanCollide then
													tbl21[E] = true
													E.CanCollide = false
												end
											end
											y = 3
										else
											y = humanoid.SeatPart ~= vehicleSeat and 2 or 0
										end
									elseif y <= 2 then
										return
									else
										return
									end
								end
							end)
							local n20 = os.clock() + 300
							local v = nil
							flag = false

							local function fn4()
								local n22 = 1458603215
								local n23 = 1162215300

								if not v48() then
									return "Off", (bit32.bxor(n23, 1224737423))
								end

								if humanoid.Health <= 0 then
									return "Died", n22 - 1252689860
								end

								if flag then
									return nil, 205913355
								end

								if humanoid.SeatPart ~= vehicleSeat then
									return "Unseated", 205913355
								end
								local n25 = vehicleSeat.Position - v49.Position

								local flag4 = n25.Magnitude >= 30
								local now2

								if flag4 then
									now2 = v or os.clock()
								else
									now2 = flag4
								end

								v = now2 or nil

								if v and os.clock() - v > 1 then
									return "Detached", 205913355
								end

								if os.clock() >= n20 then
									return "Timeout", 205913355
								end

								if tbl14.Flat(v47, vehicleSeat.Position) <= 200 then
									return "Arrived", 205913355
								end
								return nil, 205913355
							end

							v53 = fn4
							n15 = 0
							v54 = connection2

							local v67
							v67, v55 = v53(-4014822789)
							local now2 = os.clock()
							local v68 = tbl14.Flat(v47, vehicleSeat.Position)
							local v69 = tbl14
							v56 = bit32.bxor(n10, n9)
							v69.BoatLift = 0
							now = nil
							n16 = 0
							v57 = v68
							v58 = now2
							str = v67

							state = 5
						end
					elseif state == 5 then
						if str then
							tbl14.BoatLift = 0
							connection:Disconnect()
							v54:Disconnect()
							__fit9574, __fis9574, __fic9574 = tbl21
							if type(__fit9574) ~= "table" then
								state = 8
								continue
							end
							__fit9574, __fis9574, __fic9574 = pairs(__fit9574)
							state = 8
						else
							task.wait(0.2)
							local v
							v, v60 = v53(v56 - 2509126899)

							if os.clock() - v58 > 3 then
								str = v
								local v65 = tbl14.Flat(v47, vehicleSeat.Position)
								v61 = bit32.bxor(v56, v55)
								local flag2 = v57 - v65 < 60

								if flag2 then
									v62 = v65
									n17 = math.min(n16 + 1, 3)
								else
									n17 = flag2
									v62 = v65
								end

								n17 = n17 or math.max(n16 - 1, 0)
								tbl14.BoatLift = ({ 0, 450, 800, 1200 })[n17 + 1]
								local now2 = os.clock()
								local flag3 = n17 >= 2
								local flag4

								if flag3 then
									v63 = now2
									flag4 = os.clock() - n15 > 15
								else
									flag4 = flag3
									v63 = now2
								end

								if flag4 then
									flag = true
									local now3 = os.clock()
									humanoid.Sit = false
									pcall(humanoid.ChangeState, humanoid, Enum.HumanoidStateType.Jumping)
									task.wait(0.6)

									if (vehicleSeat.Position - v49.Position).Magnitude <= 15 then
										n15 = now3
										v49.AssemblyLinearVelocity = Vector3.zero
										v49.CFrame = vehicleSeat.CFrame * CFrame.new(0, 2.5, 0)
									else
										n15 = now3
									end

									pcall(vehicleSeat.Sit, vehicleSeat, humanoid)
									n18 = os.clock() + 2
									state = 6
								else
									state = 7
								end
							else
								str = v
								state = 5
							end
						end
					elseif state == 6 then
						local flag2 = os.clock() < n18
						local flag3

						if flag2 then
							flag3 = not (humanoid.SeatPart == vehicleSeat and vehicleSeat:FindFirstChild("SeatWeld"))
						else
							flag3 = flag2
						end

						if flag3 then
							task.wait(0.1)
							state = 6
						else
							flag = false

							local now2 = os.clock()
							local v65 = tbl14.Flat(v47, vehicleSeat.Position)
							local v66 = bit32.bxor(v55, 485971824)
							local v67, v68 = v53(v66)
							v62 = v65

							v63 = now2
							str = v67
							state = 7
						end
					elseif state == 7 then
						now = n17 >= 3 and (now or os.clock()) or nil

						if now and os.clock() - now > 6 then
							tbl14.BadBoat = v50
							str = "Stuck"
						end

						v56 = bit32.bxor(v61, 205913355)
						local v = v63
						n16 = n17
						v57 = v62
						v58 = v
						state = 5
					elseif state == 8 then
						local v = __fit9574(__fis9574, __fic9574)
						__fic9574 = v

						if v == nil then
							if bodyVelocity and maxForce then
								bodyVelocity.MaxForce = maxForce
							end

							if bodyPosition and huge then
								state = 9
							else
								state = 10
							end
						else
							v.CanCollide = true
							state = 8
						end
					elseif state == 9 then
						bodyPosition.MaxForce = huge
						state = 10
					elseif state == 10 then
						tbl14.Go(Vector3.new(vehicleSeat.Position.X, 80, vehicleSeat.Position.Z))
						humanoid.Sit = false
						return
					end
				end
			end
		end
	end

	local v = bit32.bxor(v42, 124384239)
	n9 = bit32.bxor(n9, v)
	tbl14.Sail = sail

	tbl14.CancelTween = function()
		local flag = true

		while flag do
			v41(nil)
			flag = false
		end
	end

	local function release()
		local lastMove = tbl14.LastMove
		if tick() - lastMove < 2 then
			return
		end

		if tbl14.Sailing then
			return
		end
		v41(nil)
		local character = Players.LocalPlayer.Character

		if character then
			local v48 = character
			local bodyVelocity = v48:FindFirstChild("Head") and v48.Head:FindFirstChild("BodyVelocity")

			if bodyVelocity then
				bodyVelocity:Destroy()
			end
		end
	end

	tbl14.Release = release

	tbl14.MoveTo = function(arg)
		local v49 = arg
		local character = Players.LocalPlayer.Character

		if character then
			local v50 = character
			local humanoidRootPart = v50:FindFirstChild("HumanoidRootPart")

			if not humanoidRootPart then
				return
			end

			local v51 = humanoidRootPart
			local humanoid = v50:FindFirstChildOfClass("Humanoid")

			if not humanoid then
				return
			end

			local v52 = humanoid
			tbl14.LastMove = tick()
			tbl14.Target = v49.Position
			if tbl14.Sailing then
				return
			end

			if tbl14.LeaveTemple(v49) then
				return
			end
			local getDistance = tbl14.GetDistance
			local position = v49.Position

			local v54 = getDistance(position, true)
			local snapRange = tbl.SnapRange

			if tbl14.GetDistance(v49.Position) <= snapRange then
				local v55 = v50
				local v56 = v52
				local v57 = v55
				v41(nil)
				tbl14.Hold(v57)
				v56.Sit = false
				v57:PivotTo(v49)
				return
			end

			local v55 = v54
			if tbl14.UseEntrance(v49.Position, v55) then
				return
			end

			if v55 > tbl.BoatRange and v51.Position.Y < 2500 and v49.Position.Y < 2500 then
				tbl14.Sailing = true
				local spawn = task.spawn

				local function fn4()
					local v56 = v49

					local position2 = v56.Position

					local function fn5()
						local lastMove = tbl14.LastMove
						local flag2 = tick() - lastMove < 3 and tbl14.Target ~= nil
						return flag2 and tbl14.Flat(tbl14.Target, position2) < 1000
					end

					while fn5() do
						local v57 = tbl14.GetRoot()

						if v57 then
							local boatRange = tbl.BoatRange
							if tbl14.Flat(position2, v57.Position) <= boatRange then
								break
							end
							local ok, result = pcall(tbl14.Sail, position2, fn5)

							if not ok then
								warn("[Lootora Hop] Sail " .. tostring(result))
								task.wait(1)
							end

							task.wait(0.1)
							continue
						end

						break
					end

					tbl14.Sailing = false
				end

				spawn(fn4)
				return
			end

			local head = v50:FindFirstChild("Head")
			local bodyVelocity = head and head:FindFirstChild("BodyVelocity")

			if bodyVelocity then
				bodyVelocity:Destroy()
			end

			tbl14.Go(v49.Position)
			return
		end
	end

	tbl15.Setup = function()
		local net = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net")
		tbl15.RegisterHit = net:WaitForChild("RE/RegisterHit")

		tbl15.RegisterAttack = net:WaitForChild("RE/RegisterAttack")
		local v49 = tbl15

		local combatRemoteThread = require(ReplicatedStorage.Modules.Flags).COMBAT_REMOTE_THREAD
		local v51, str, flag

		if combatRemoteThread then
			v51 = v49
			str = "RemoteThread"
			flag = combatRemoteThread
		else
			v51 = v49
			str = "RemoteThread"
			flag = false
		end

		v51[str] = flag
		if type(getsenv) ~= "function" then
			return
		end
		local v52, v53, v54 = ipairs(Players.LocalPlayer.PlayerScripts:GetChildren())
		local v55 = __geniter_packed(v52, v53, v54)

		local n11, result

		while true do
			local v58 = table.pack(v55())

			if not v58[1] then
				break
			end

			local v59 = (v58[2])[2]
			local exitTo = nil

			while true do
				local ok
				ok, result = pcall(getsenv, v59)

				if ok then
					exitTo = 1
					break
				else
					local v60 = table.pack(v55())
					if v60[1] then
						v59 = (v60[2])[2]
						continue
					end
					break
				end
			end

			if exitTo == 1 then
				local v60 = v55

				local v63 = result
				local v64 = v60

				if type(v63) == "table" then
					if type(v63._G) == "table" then
						if v63._G.SendHitsToServer then
							tbl15.SendHits = v63._G.SendHitsToServer
							v55 = v64
						else
							v55 = v64
						end
					else
						v55 = v64
					end
				else
					v55 = v64
				end

				continue
			end

			break
		end
	end

	tbl15.GetTarget = function(arg, arg2)
		if tbl13.IsAlive(arg) then
			if arg:FindFirstChild("VehicleSeat") then
				return
			end

			while true do
				local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")

				if not humanoidRootPart then
					break
				end

				local upperTorso = humanoidRootPart
				local v49 = tbl
				if (upperTorso.Position - arg2.Position).Magnitude > v49.AttackRange then
					return
				end
				arg2 = v49
				local tbl21 = {}
				upperTorso = arg:FindFirstChild("UpperTorso") or upperTorso
				tbl21[1] = arg
				tbl21[2] = upperTorso
				if type(arg2) ~= "number" then
					return tbl21
				end
			end

			return
		end
	end

	tbl15.FruitAt = 0

	local function attackFruit()
		local now = tick()
		local lastMove = tbl14.LastMove

		if now - lastMove > 1 then
			return
		end
		local fruitAt = tbl15.FruitAt
		if tick() - fruitAt < 0.12 then
			return
		end
		local v50 = tbl14.GetRoot()
		local v51, parent

		if v50 then
			v51 = v50
			parent = v50.Parent
		else
			v51 = v50
			parent = v50
		end

		if parent then
			local tool = parent:FindFirstChildOfClass("Tool")

			if not tool then
				return
			end

			local v52 = tool
			if v52.ToolTip ~= "Blox Fruit" then
				return
			end

			local v53, v54, v55 = ipairs(Workspace.Enemies:GetChildren())
			local huge = math.huge
			local v56 = nil
			local v57 = __geniter_packed(v53, v54, v55)

			local t1410_1173_d1_1 = table.pack(v57())

			if t1410_1173_d1_1[1] then
				local v60 = (t1410_1173_d1_1[2])[2]

				while true do
					local v61 = tbl15.GetTarget(v60, v51)

					if v61 then
						local v63 = huge
						local v64 = v56
						local v65 = v57

						local v67 = v61
						local v68 = v63
						local v69 = v64
						local magnitude = (v61[2].Position - v51.Position).Magnitude
						local v70 = v65

						if magnitude then
							if magnitude < v68 then
								local v73 = v67
								huge = magnitude
								v57 = v70

								v56 = v73[2]
								local v74 = table.pack(v57())
								if v74[1] then
									v60 = (v74[2])[2]
									continue
								end
							else
								huge = v68
								v56 = v69
								v57 = v70

								local v73 = table.pack(v57())
								if v73[1] then
									v60 = (v73[2])[2]
									continue
								end
							end
						else
							huge = v68
							v56 = v69
							v57 = v70

							local v73 = table.pack(v57())
							if v73[1] then
								v60 = (v73[2])[2]
								continue
							end
						end

						break
					else
						local v62 = table.pack(v57())
						if v62[1] then
							v60 = (v62[2])[2]
							continue
						end
						break
					end
				end
			end

			local v60 = v56

			if not v60 then
				return
			end

			local v61 = v60
			tbl15.FruitAt = tick()
			local leftClickRemote = v52:FindFirstChild("LeftClickRemote")

			if leftClickRemote then
				local v62 = leftClickRemote

				if v62:IsA("RemoteEvent") then
					local n13 = v61.Position - v51.Position
					if n13.Magnitude < 1 then
						return
					end
					v62:FireServer(n13.Unit, 1)
					return
				end
			end

			local humanoid = parent:FindFirstChildOfClass("Humanoid")
			local remoteFunction = humanoid and humanoid:FindFirstChildOfClass("RemoteFunction")

			if remoteFunction and not tbl15.Tapping then
				tbl15.Tapping = true
				local spawn = task.spawn

				local function fn4()
					pcall(remoteFunction.InvokeServer, remoteFunction, "TAP")
					local v62 = tbl15

					v62.Tapping = false
				end

				spawn(fn4)
			end

			return
		end
	end

	tbl15.AttackFruit = attackFruit

	tbl15.Attack = function()
		if tbl9["Select Tool"] == "Blox Fruit" then
			return tbl15.AttackFruit()
		end
		local v49 = tbl9
		local selectTool = v49["Select Tool"]

		if selectTool == "Gun" then
			return tbl15.AttackGun()
		end
		local v56 = v49
		local lastMove = tbl14.LastMove
		if tick() - lastMove > 1 then
			return
		end
		local v57 = tbl14.GetRoot()

		if v57 then
			local v58 = v57
			local tbl21 = {}
			local v59, v60, v61 = ipairs(Workspace.Enemies:GetChildren())
			local v62 = __geniter_packed(v59, v60, v61)

			while true do
				local v63 = table.pack(v62())

				if not v63[1] then
					break
				end

				local v64 = v58
				local v65 = tbl21
				local v66 = v64
				local v67 = tbl15.GetTarget((v63[2])[2], v66)

				if v67 then
					local v68 = v65
					v58 = v66
					tbl21 = v68
					table.insert(tbl21, v67)
				else
					local v68 = v65
					v58 = v66
					tbl21 = v68
				end
			end

			local v63 = tbl21

			if #v63 == 0 then
				return
			end

			while true do
				tbl15.RegisterAttack:FireServer(0)

				if not tbl15.RemoteThread then
					break
				end

				if tbl15.SendHits then
					tbl15.SendHits(v63[1][2], v63)
					return
				end

				if v56 then
					break
				end
			end

			tbl15.RegisterHit:FireServer(v63[1][2], v63)
			return
		end
	end

	tbl15.GunReadyAt = 0

	tbl15.FireGun = function(arg, arg2)
		local v49 = arg2
		local v50 = arg
		local v51 = nil
		local CombatUtil = require(ReplicatedStorage.Modules.CombatUtil)
		local CombatController = require(ReplicatedStorage.Controllers.CombatController)
		if CombatUtil:IsGunReloading(v50) then
			return 0.1
		end
		local v52 = CombatUtil
		local getupvalue = debug.getupvalue

		local v59 = getupvalue(CombatController.Attack, 9)

		if type(v59) ~= "function" then
			return nil, "Shoot Function Changed"
		end

		local v60 = v59
		if debug.info(v60, "n") ~= "shootGun" then
			return nil, "Shoot Function Changed"
		end
		local tbl21 = { 19, 12, v51, nil, 1 }
		local n14 = tbl21[2] + 1
		tbl21[2] = n14
		local v61 = n14
		local v62 = type
		local v63 = debug

		while true do
			if v62(v63.getupvalue(v60, v61)) ~= "number" then
				return nil, "Validator Changed"
			else
				local n15 = tbl21[2] + 1
				local v64 = n15
				tbl21[2] = v64

				if n15 <= 19 then
					v61 = v64
					v62 = type
					v63 = debug
					continue
				end

				break
			end
		end

		local v64 = debug.getupvalue(v60, 13)
		local v65 = debug.getupvalue(v60, 14)
		local v66 = debug.getupvalue(v60, 15)
		local v67 = debug.getupvalue(v60, 16)
		local v68 = v64
		local v69 = debug.getupvalue(v60, 17)
		local v70 = debug.getupvalue(v60, 18)
		local n15 = (v66 * v65 + v68 * v67) % v69 * v69
		local n16 = v68 * v65
		local n17 = debug.getupvalue(v60, 19) + 1
		local v71 = v70
		local v72 = v69
		local n18 = (n15 + n16) % v71
		local n19 = math.floor(n18 / v72)
		debug.setupvalue(v60, 13, n18 - n19 * v72)
		debug.setupvalue(v60, 15, n19)
		debug.setupvalue(v60, 19, n17)
		ReplicatedStorage.Remotes.Validator2:FireServer(math.floor(n18 / v71 * 16777215), n17)
		require(ReplicatedStorage.Modules.Net):RemoteEvent("ShootGunEvent"):FireServer(v49.Position, { v49 })
		local weaponData = v52:GetWeaponData(v52:GetWeaponName(v50))
		local clamp = math.clamp
		local v73 = tonumber
		local v74, n20

		if weaponData then
			v74 = clamp
			n20 = v73(weaponData.Cooldown) or 0.3
		else
			v74 = clamp
			n20 = v73(weaponData) or 0.3
		end

		return v74(n20, 0.05, 1)
	end

	tbl15.AttackGun = function()
		local lastMove = tbl14.LastMove

		if tick() - lastMove > 1 then
			return
		end
		local gunReadyAt = tbl15.GunReadyAt

		if tick() < gunReadyAt then
			return
		end

		if type(debug.getupvalue) ~= "function" then
			return
		end

		if type(debug.setupvalue) ~= "function" then
			return
		end

		local v54 = tbl14.GetRoot()

		if v54 then
			local v55 = v54
			local parent = v55.Parent

			local v62 = v55

			local v65 = v62
			local v66 = parent

			if v66 then
				local tool = v66:FindFirstChildOfClass("Tool")

				if not tool then
					return
				end

				local v69 = tool
				if v69.ToolTip ~= "Gun" then
					return
				end
				local v70, v71, v72 = ipairs(Workspace.Enemies:GetChildren())
				local huge = math.huge
				local v73 = nil

				for _, v76 in v70, v71, v72 do
					local v77 = tbl15.GetTarget(v76, v65)
					local v78, v79, v80, v81, magnitude, v82, v83, v84, v85, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97

					if v77 then
						local v98 = huge
						local v99 = v73

						local v101 = v77
						local v102 = v98
						local v103 = v99

						local humanoidRootPart = v76:FindFirstChild("HumanoidRootPart")

						if humanoidRootPart then
							huge = v102
							v73 = v103
							v80 = humanoidRootPart

							if v80 then
								magnitude = (v80.Position - v65.Position).Magnitude
							else
								magnitude = v80
							end

							if magnitude then
								if magnitude < huge then
									v85 = v65
									v86 = v69

									v89 = magnitude
									v90 = v80

									v65 = v85
									v69 = v86

									huge = v89
									v73 = v90
								else
									v93 = v65
									v94 = v69

									v97 = huge
									v65 = v93
									v69 = v94

									huge = v97
								end
							end
						else
							local v104 = v101[2]

							huge = v102
							v73 = v103
							local v105 = v104
							local magnitude2

							if v105 then
								magnitude2 = (v105.Position - v65.Position).Magnitude
							else
								magnitude2 = v105
							end

							if magnitude2 then
								if magnitude2 < huge then
									v85 = v65
									v86 = v69

									v89 = magnitude2
									v90 = v105

									v65 = v85
									v69 = v86

									huge = v89
									v73 = v90
								else
									v93 = v65
									v94 = v69

									v97 = huge
									v65 = v93
									v69 = v94

									huge = v97
								end
							end
						end
					else
						v80 = v77

						if v80 then
							magnitude = (v80.Position - v65.Position).Magnitude
						else
							magnitude = v80
						end

						if magnitude then
							if magnitude < huge then
								v85 = v65
								v86 = v69

								v89 = magnitude
								v90 = v80

								v65 = v85
								v69 = v86

								huge = v89
								v73 = v90
							else
								v93 = v65
								v94 = v69

								v97 = huge
								v65 = v93
								v69 = v94

								huge = v97
							end
						end
					end
				end

				local v76 = v73

				if not v76 then
					return
				end

				local ok, result, result2 = pcall(tbl15.FireGun, v69, v76)
				local flag = not ok
				local v77, v78, v79, v80

				if ok then
					local v81 = result
					v77 = result2
					local v82 = v81
					v78 = v77
					v79 = ok
					v80 = v82
				else
					local v81 = ok
					local v82 = result2
					local v83 = flag
					local v84 = v81
					local v85 = v82
					v78 = v83
					v79 = v84
					v80 = result
					v77 = v85
				end

				if v78 or type(v80) ~= "number" then
					local v81 = v79
					local v82 = v80
					local v83 = v77
					local v84 = v81
					tbl15.GunReadyAt = tick() + 2
					local v85 = warn
					local v86, v87, str

					if v84 then
						local v88 = v82
						v86 = v85
						v87 = v88
						str = "[Lootora Hop] Gun:"
					else
						v83 = v84
						local v88 = v82
						v86 = v85
						v87 = v88
						str = "[Lootora Hop] Gun:"
					end

					v86(str, v83 or v87)
					return
				end

				tbl15.GunReadyAt = tick() + v80
				return
			end
		end
	end

	local function teleport(arg)
		tbl11.ArmAutoLoad()
		tbl10.Blacklist(arg)

		task.spawn(function()
			local serverBrowser = ReplicatedStorage:FindFirstChild("__ServerBrowser")

			if serverBrowser and pcall(serverBrowser.InvokeServer, serverBrowser, "teleport", arg) then
				return
			end

			pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, arg, Players.LocalPlayer)
		end)
	end

	tbl16.Teleport = teleport

	tbl16.Join = function(arg, arg2)
		local v49 = arg
		local flag = arg2
		local v50, v51 = tbl20.Resolve(v49)
		local str, v52

		if v50 then
			str = v51
			v52 = v50
			local lower = string.lower

			if lower(v52) == string.lower(game.JobId) then
				str = "same"
			end
		else
			str = v51
			v52 = v50
		end

		if v52 and not flag and table.find(tbl10.JobIds, v52) then
			str = "joined"
		end

		local flag2 = not v52
		local flag3

		if v52 then
			flag3 = str == "same"
		else
			flag3 = flag2
		end

		if flag3 or str == "joined" then
			if not flag then
				flag = str ~= "gone" and str ~= "joined" and str ~= "same"
			end

			if flag then
				local notify = tbl11.Notify

				local why = tbl20.Why
				local str2, v53, str3, v54

				if str then
					str2 = str
					v53 = why
					str3 = "Server Joining"
					v54 = notify
				else
					v53 = why
					str3 = "Server Joining"
					v54 = notify
					str2 = "gone"
				end

				v54(str3, v53(str2), 4)
			end

			return false, str
		end

		local notify = tbl11.Notify
		local str2 = string.sub(v52, 1, 8)
		local players = v49.Players
		notify(
			"Server Joining",
			"Đang vào server "
				.. str2
				.. " | báo "
				.. tbl18.AgeText(v49.Seen)
				.. " trước | "
				.. players
				.. "/"
				.. v49.Max
				.. " người",
			4
		)
		tbl16.Teleport(v52)
		return true
	end

	local function say(arg, arg2, arg3, arg4)
		local now = tick()
		local v49 = tbl20.SaidAt[arg]
		local n13, v50, v51, n14, v52

		if v49 then
			n13 = now - v49

			if arg4 then
				v50 = arg4
				v51 = n13
				n14 = v50
				v52 = v51
			else
				n14 = 30
				v52 = n13
			end
		else
			n13 = now - 0

			if arg4 then
				v50 = arg4
				v51 = n13
				n14 = v50
				v52 = v51
			else
				n14 = 30
				v52 = n13
			end
		end

		if v52 < n14 then
			return
		end
		tbl20.SaidAt[arg] = tick()
		tbl11.Notify(arg2, arg3, 5)
	end

	tbl16.Say = say

	tbl16.Usable = function(arg)
		if arg.Players >= arg.Max then
			return false
		end
		local v49, v50, v51 = ipairs(tbl20.Tried)
		local v52 = __geniter_packed(v49, v50, v51)
		local v53 = table.pack(v52())

		if v53[1] then
			local v54 = (v53[2])[2]

			while true do
				if v54.Api == arg.Api and math.abs(v54.First - arg.First) <= 3 then
					local until_ = v54.Until
					if tick() < until_ then
						return false
					end
				end

				local v55 = table.pack(v52())
				if v55[1] then
					v54 = (v55[2])[2]
					continue
				end
				break
			end
		end

		return true
	end

	tbl16.Hop = function(arg, arg2)
		local v49 = arg
		local v50 = arg2

		if v49 then
			if v49 == "" then
				return
			end

			if not v50 and not tbl9["Auto Kill Boss [HOP]"] then
				return
			end

			if not v50 and tbl9["Stop when have legendary items"] and tbl12.HasLegendaryItem() then
				return
			end

			local v51 = tbl10

			v51.Blacklist(game.JobId)
			local getServers = tbl20.GetServers
			local v53 = tbl.BossApi[v49]

			local v59, v60

			if v53 then
				local v61 = getServers
				v59 = v53
				v60 = v61
			else
				local v61 = getServers
				v59 = v49
				v60 = v61
			end

			local v61, v62 = v60(v59)

			if v61 then
				local v63, v64, v65 = ipairs(v61)
				local v66 = __geniter_packed(v63, v64, v65)
				local v67 = table.pack(v66())
				local v68, v69

				if v67[1] then
					local v70 = (v67[2])[2]
					local exitTo = nil

					while true do
						if tbl16.Usable(v70) then
							exitTo = 1
							break
						else
							local v71 = table.pack(v66())
							if v71[1] then
								v70 = (v71[2])[2]
								continue
							end
							break
						end
					end

					local flag

					if exitTo == 1 then
						local v71 = tbl16

						local v73, v74 = v71.Join(v70)
						local v75, v76, flag2, v77

						if v73 then
							local v78 = v66
							v75 = v73
							v76 = v74
							flag2 = v73
							v77 = v78
						else
							local v78 = v66
							v76 = v74
							v75 = v73
							flag2 = v76 == "gone"
							v77 = v78
						end

						local flag3 = flag2 or v76 == "joined"
						local flag4, v78

						if flag3 then
							flag4 = flag3
							v78 = v77
						else
							v78 = v77
							flag4 = v76 == "same"
						end

						local v79

						if flag4 then
							v79 = v78
							table.insert(tbl20.Tried, { Api = v70.Api, First = v70.First, Until = tick() + 300 })
						else
							v79 = v78
						end

						if v75 then
							task.wait(10)
						else
							local v80 = table.pack(v79())

							if not v80[1] then
								v68 = tbl20

								flag = #v68.Tried > 200

								if flag then
									tbl20.Tried = {}
								end

								tbl16.Say(
									"none",
									"Hop " .. v49,
									"Chưa có server " .. v49 .. " mới, đang đợi finder..."
								)
								task.wait(8)
								return
							end

							local v81 = (v80[2])[2]
							local exitTo2 = nil

							while not tbl16.Usable(v81) do
								local v82 = table.pack(v79())

								if v82[1] then
									v81 = (v82[2])[2]
								else
									exitTo2 = 1
									break
								end
							end

							if exitTo2 == 1 then
								v68 = tbl20

								flag = #v68.Tried > 200

								if flag then
									tbl20.Tried = {}
								end

								tbl16.Say(
									"none",
									"Hop " .. v49,
									"Chưa có server " .. v49 .. " mới, đang đợi finder..."
								)
								task.wait(8)
								return
							end

							local v82 = tbl16

							local v84, v85 = v82.Join(v81)
							local v86, v87, flag5, v88

							if v84 then
								local v89 = v79
								v86 = v84
								v87 = v85
								flag5 = v84
								v88 = v89
							else
								local v89 = v79
								v87 = v85
								v86 = v84
								flag5 = v87 == "gone"
								v88 = v89
							end

							local flag6 = flag5 or v87 == "joined"
							local flag7, v89

							if flag6 then
								flag7 = flag6
								v89 = v88
							else
								v89 = v88
								flag7 = v87 == "same"
							end

							local v90

							if flag7 then
								v90 = v89
								table.insert(tbl20.Tried, { Api = v81.Api, First = v81.First, Until = tick() + 300 })
							else
								v90 = v89
							end

							if not v86 then
								local v91 = table.pack(v90())

								if not v91[1] then
									v68 = tbl20

									flag = #v68.Tried > 200

									if flag then
										tbl20.Tried = {}
									end

									tbl16.Say(
										"none",
										"Hop " .. v49,
										"Chưa có server " .. v49 .. " mới, đang đợi finder..."
									)
									task.wait(8)
									return
								end

								local v92 = (v91[2])[2]
								local exitTo3 = nil

								while not tbl16.Usable(v92) do
									local v93 = table.pack(v90())

									if v93[1] then
										v92 = (v93[2])[2]
									else
										exitTo3 = 1
										break
									end
								end

								if exitTo3 == 1 then
									v68 = tbl20

									flag = #v68.Tried > 200

									if flag then
										tbl20.Tried = {}
									end

									tbl16.Say(
										"none",
										"Hop " .. v49,
										"Chưa có server " .. v49 .. " mới, đang đợi finder..."
									)
									task.wait(8)
									return
								end

								local v93 = tbl16

								local v95, v96 = v93.Join(v92)
								local v97, v98, flag8, v99

								if v95 then
									local v100 = v90
									v97 = v95
									v98 = v96
									flag8 = v95
									v99 = v100
								else
									local v100 = v90
									v98 = v96
									v97 = v95
									flag8 = v98 == "gone"
									v99 = v100
								end

								local flag9 = flag8 or v98 == "joined"
								local flag10, v100

								if flag9 then
									flag10 = flag9
									v100 = v99
								else
									v100 = v99
									flag10 = v98 == "same"
								end

								local v101

								if flag10 then
									v101 = v100
									table.insert(
										tbl20.Tried,
										{ Api = v92.Api, First = v92.First, Until = tick() + 300 }
									)
								else
									v101 = v100
								end

								if not v97 then
									local v102 = table.pack(v101())

									if not v102[1] then
										v68 = tbl20

										flag = #v68.Tried > 200

										if flag then
											tbl20.Tried = {}
										end

										tbl16.Say(
											"none",
											"Hop " .. v49,
											"Chưa có server " .. v49 .. " mới, đang đợi finder..."
										)
										task.wait(8)
										return
									end

									local v103 = (v102[2])[2]
									local exitTo4 = nil

									while not tbl16.Usable(v103) do
										local v104 = table.pack(v101())

										if v104[1] then
											v103 = (v104[2])[2]
										else
											exitTo4 = 1
											break
										end
									end

									if exitTo4 == 1 then
										v68 = tbl20

										flag = #v68.Tried > 200

										if flag then
											tbl20.Tried = {}
										end

										tbl16.Say(
											"none",
											"Hop " .. v49,
											"Chưa có server " .. v49 .. " mới, đang đợi finder..."
										)
										task.wait(8)
										return
									end

									local v104 = tbl16

									local v106, v107 = v104.Join(v103)
									local v108, v109, flag11, v110

									if v106 then
										local v111 = v101
										v108 = v106
										v109 = v107
										flag11 = v106
										v110 = v111
									else
										local v111 = v101
										v109 = v107
										v108 = v106
										flag11 = v109 == "gone"
										v110 = v111
									end

									local flag12 = flag11 or v109 == "joined"
									local flag13, v111

									if flag12 then
										flag13 = flag12
										v111 = v110
									else
										v111 = v110
										flag13 = v109 == "same"
									end

									local v112

									if flag13 then
										v112 = v111
										table.insert(
											tbl20.Tried,
											{ Api = v103.Api, First = v103.First, Until = tick() + 300 }
										)
									else
										v112 = v111
									end

									if not v108 then
										local v113 = table.pack(v112())

										if v113[1] then
											repeat
												local v114 = table.pack(v112())
											until not v114[1]

											v68 = tbl20

											flag = #v68.Tried > 200

											if flag then
												tbl20.Tried = {}
											end

											tbl16.Say(
												"none",
												"Hop " .. v49,
												"Chưa có server " .. v49 .. " mới, đang đợi finder..."
											)
											task.wait(8)
											return
										end

										v68 = tbl20

										flag = #v68.Tried > 200

										if flag then
											tbl20.Tried = {}
										end

										tbl16.Say(
											"none",
											"Hop " .. v49,
											"Chưa có server " .. v49 .. " mới, đang đợi finder..."
										)
										task.wait(8)
										return
									end
								end
							end

							task.wait(10)
						end

						return
					end

					v68 = tbl20

					flag = #v68.Tried > 200

					if flag then
						tbl20.Tried = {}
					end

					tbl16.Say("none", "Hop " .. v49, "Chưa có server " .. v49 .. " mới, đang đợi finder...")
					task.wait(8)
					return
				end

				v68 = tbl20

				if #v68.Tried > 200 then
					tbl20.Tried = {}
				end

				tbl16.Say("none", "Hop " .. v49, "Chưa có server " .. v49 .. " mới, đang đợi finder...")
				task.wait(8)
				return
			end

			tbl16.Say("err", "Hop " .. v49, tbl20.Why(v62))
			task.wait(10)
			return
		end
	end

	tbl16.ClearTab = function(arg)
		local v49 = ipairs
		local v50 = tbl16.Buttons[arg]
		local v51, tbl21

		if v50 then
			v51 = v49
			tbl21 = v50
		else
			v51 = v49
			tbl21 = {}
		end

		local v52, v53, v54 = v51(tbl21)
		local v55 = __geniter_packed(v52, v53, v54)
		local v56 = table.pack(v55())

		if v56[1] then
			local v57 = (v56[2])[2]

			while true do
				pcall(v57.Destroy, v57)
				local v58 = table.pack(v55())

				if v58[1] then
					v57 = (v58[2])[2]
				else
					break
				end
			end
		end

		tbl16.Buttons[arg] = {}
	end

	tbl16.AddButton = function(arg, arg2, arg3)
		local v49 = arg
		local v50 = arg2
		local v51 = arg3
		local flag = v50.Players >= v50.Max
		local v52, str

		if flag then
			v52 = flag
			str = "<font color='rgb(255,80,80)'>"
		else
			v52 = flag
			str = ""
		end

		local players = v50.Players
		local max = v50.Max

		local str2, str3, v53, str4

		if v52 then
			local v54 = players
			str2 = "/"
			str3 = " người"
			v53 = v54
			str4 = " (đầy)</font>"
		else
			local v54 = players
			str2 = "/"
			str4 = v52
			str3 = " người"
			v53 = v54
		end

		local str5 = str .. v53 .. str2 .. max .. str3 .. (str4 or "")
		local ageText = tbl18.AgeText
		local tbl21 = {}
		local v54 = str5
		local str6 = "Có từ: "
			.. tbl18.AgeText(v50.Age)
			.. " trước  |  Báo gần nhất: "
			.. ageText(v50.Seen)
			.. " trước"
		local flag2 = v50.Sea > 0
		local v55, str7

		if flag2 then
			v55 = str6
			str7 = "  |  Sea " .. v50.Sea
		else
			v55 = str6
			str7 = flag2
		end

		str7 = str7 or ""
		tbl21[1] = v55
		tbl21[2] = v54 .. str7
		local tab = v49.Tab
		local v56 = tab
		local button = tab.Button
		local v57 = v56
		local tbl22 = {}
		local detail = v50.Detail

		if detail then
			local v58 = button
			local v59 = v57
			local v60 = tbl22
			local v61 = detail
			local str8

			if v52 then
				str8 = "  [ĐẦY]"
			else
				str8 = ""
			end

			v60.Title = "#" .. v51 .. "  " .. v61 .. str8
			v60.Desc = table.concat(tbl21, "\n")

			local function callback()
				tbl16.Join(v50, true)
			end

			v60.Callback = callback
			local v63 = v58(v59, v60)
			table.insert(tbl16.Buttons[v49.Title], v63)
			return
		end

		local v58 = button
		local v59 = v57
		local v60 = tbl22
		local title = v49.Title

		v60.Title = "#" .. v51 .. "  " .. title .. (v52 and "  [ĐẦY]" or "")
		v60.Desc = table.concat(tbl21, "\n")

		local function callback()
			tbl16.Join(v50, true)
		end

		v60.Callback = callback
		local v62 = v58(v59, v60)
		table.insert(tbl16.Buttons[v49.Title], v62)
	end

	tbl16.Refresh = function(arg)
		local v49 = arg
		if v49.Busy then
			return
		end
		local now = tick()
		local refreshedAt = v49.RefreshedAt
		local v50, v51

		if refreshedAt then
			if now - refreshedAt < 4 then
				tbl11.Notify("Refresh", "Đợi vài giây rồi bấm lại", 3)
				return
			end
			v49.Busy = true
			v50 = tick
		else
			if now - 0 < 4 then
				tbl11.Notify("Refresh", "Đợi vài giây rồi bấm lại", 3)
				return
			end
			v49.Busy = true
			v50 = tick
		end

		v49.RefreshedAt = v50()
		local now2 = tick()
		local ok, result, result2 = pcall(tbl20.GetServers, v49.Api)
		v49.Busy = false

		local v61, str, v62, clearTab

		if ok then
			v61 = now2
			str = result2
			v62 = result
			clearTab = tbl16.ClearTab
		else
			v61 = now2
			warn("[Lootora Hop]", result)
			str = "offline"
			v62 = nil
			clearTab = tbl16.ClearTab
		end

		clearTab(v49.Title)

		if v62 then
			local v63, v64, v65 = ipairs(v62)
			local v66 = __geniter_packed(v63, v64, v65)
			local v67 = table.pack(v66())

			if v67[1] then
				local v68 = (v67[2])[1]
				local v69 = (v67[2])[2]

				while true do
					tbl16.AddButton(v49, v69, v68)
					local v70 = table.pack(v66())

					if not v70[1] then
						break
					end

					v68 = (v70[2])[1]
					v69 = (v70[2])[2]
				end
			end

			if #v62 == 0 then
				tbl11.Notify("Refresh " .. v49.Title, "Chưa có server nào, thử lại sau 30s", 6)
				return
			end
			tbl11.Notify(
				"Refresh " .. v49.Title,
				string.format("%d server (%.1fs), bấm vào server để vào", #v62, tick() - v61),
				6
			)
			return
		end

		tbl11.Notify("Refresh " .. v49.Title, tbl20.Why(str), 7)
	end

	tbl14.LoadMap = function()
		local ok, result = pcall(require, ReplicatedStorage.Global)

		if ok then
			if type(result) ~= "table" then
				return
			end

			if type(result.fakeIslandMap) ~= "table" then
				return
			end
			local tbl21 = {}

			local v49 = __geniter_packed(result.fakeIslandMap, nil, nil)
			local t462_662_d1_1 = table.pack(v49())

			if t462_662_d1_1[1] then
				local v50 = (t462_662_d1_1[2])[2]

				while true do
					local part = Instance.new("Part")
					part.Transparency = 1
					part.CanCollide = false
					part.CanQuery = false
					part.Anchored = true
					part.Size = Vector3.zero
					part.CFrame = CFrame.new(v50.Position)
					part:AddTag("LoDPosition")
					part.Parent = Workspace.CurrentCamera
					table.insert(tbl21, part)
					local v51 = table.pack(v49())

					if v51[1] then
						v50 = (v51[2])[2]
					else
						break
					end
				end
			end

			local v50 = tbl21

			local function fn4()
				local v51 = __geniter_packed(result.fakeIslandMap, nil, nil)
				local v52 = table.pack(v51())

				if not v52[1] then
					return true
				end

				local v53 = (v52[2])[2]

				while v53.CurrentState do
					if v53.CurrentlyLoading then
						return false
					end
					local v54 = table.pack(v51())
					if not v54[1] then
						return true
					end

					v53 = (v54[2])[2]
					continue
				end

				return false
			end

			local now = os.clock()

			local v52 = fn4
			local n19 = now + 60

			while true do
				task.wait(1)
				if not (v52(495573092) or os.clock() > n19) then
					continue
				end
				break
			end

			Workspace:SetAttribute("IslandLODDisabled", true)
			local newIslandLOD = Players.LocalPlayer.PlayerScripts:FindFirstChild("NewIslandLOD")

			if newIslandLOD then
				newIslandLOD.Disabled = true
			end

			local v53 = __geniter_packed(v50, nil, nil)
			local v54 = table.pack(v53())

			if v54[1] then
				local v55 = (v54[2])[2]

				while true do
					v55:Destroy()
					local v56 = table.pack(v53())

					if v56[1] then
						v55 = (v56[2])[2]
					else
						break
					end
				end
			end

			return
		end
	end

	tbl14.InMirror = function(arg)
		return (arg - Vector3.new(-2089.87, 4536.92, -14800.01)).Magnitude < 1100
	end

	tbl17.EnterCakeMirror = function(arg)
		local v49 = arg

		if v49.Name ~= "Cake Prince" and v49.Name ~= "Dough King" then
			return false
		end

		local humanoidRootPart = v49:FindFirstChild("HumanoidRootPart")
		local v50 = tbl14.GetRoot()

		if not humanoidRootPart then
			return false
		end

		local v51 = humanoidRootPart
		local v52 = v50

		if not v52 then
			return false
		end

		if tbl14.InMirror(v52.Position) then
			return false
		end
		local inMirror = tbl14.InMirror
		local position = v51.Position

		local v59, now, mirrorAt, v60, v61, v62, v63, now2, mirrorFailAt, v64, v65, v66, v67, v68, v69, v70, v71, cakeLoaf, v72, v73, v74, v75, v76, bigMirror, main, kind, v77, v78, v79, v80, delay, n16, fn4, v81, v82, v83, v84, v85, v86, v87, v88, now3, mirrorFailAt2, v89

		if inMirror(position) then
			v59 = v52
			now = os.clock()
			mirrorAt = tbl17.MirrorAt

			if mirrorAt then
				v60 = v59
				v61 = now
				v62 = v60
				if v61 - mirrorAt < 3 then
					return true
				end
				v63 = v62
				now2 = os.clock()
				mirrorFailAt = tbl17.MirrorFailAt

				if mirrorFailAt then
					v65 = now2
					v66 = mirrorFailAt
					v67 = v63
					v68 = v65
					v69 = v67
					v70 = v66

					if not (v68 - v70 < 20) then
						v71 = v69
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v72 = v71
							v73 = cakeLoaf
							v74 = v72
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				else
					v82 = v63
					v83 = now2
					v84 = v82

					if not (v83 - -100 < 20) then
						v71 = v84
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v85 = v71
							v73 = cakeLoaf
							v74 = v85
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				end
			else
				v86 = v59
				v87 = now
				v88 = v86
				if v87 - -100 < 3 then
					return true
				end
				v63 = v88
				now3 = os.clock()
				mirrorFailAt2 = tbl17.MirrorFailAt

				if mirrorFailAt2 then
					v65 = now3
					v66 = mirrorFailAt2
					v67 = v63
					v68 = v65
					v69 = v67
					v70 = v66

					if not (v68 - v70 < 20) then
						v71 = v69
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v72 = v71
							v73 = cakeLoaf
							v74 = v72
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				else
					v89 = v63
					v83 = now3
					v84 = v89

					if not (v83 - -100 < 20) then
						v71 = v84
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v85 = v71
							v73 = cakeLoaf
							v74 = v85
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				end
			end
		else
			if tbl14.GetDistance(v51.Position) < 1000 then
				return false
			end
			v59 = v52
			now = os.clock()
			mirrorAt = tbl17.MirrorAt

			if mirrorAt then
				v60 = v59
				v61 = now
				v62 = v60
				if v61 - mirrorAt < 3 then
					return true
				end
				v63 = v62
				now2 = os.clock()
				mirrorFailAt = tbl17.MirrorFailAt

				if mirrorFailAt then
					v65 = now2
					v66 = mirrorFailAt
					v67 = v63
					v68 = v65
					v69 = v67
					v70 = v66

					if not (v68 - v70 < 20) then
						v71 = v69
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v72 = v71
							v73 = cakeLoaf
							v74 = v72
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				else
					v82 = v63
					v83 = now2
					v84 = v82

					if not (v83 - -100 < 20) then
						v71 = v84
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v85 = v71
							v73 = cakeLoaf
							v74 = v85
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				end
			else
				v86 = v59
				v87 = now
				v88 = v86
				if v87 - -100 < 3 then
					return true
				end
				v63 = v88
				now3 = os.clock()
				mirrorFailAt2 = tbl17.MirrorFailAt

				if mirrorFailAt2 then
					v65 = now3
					v66 = mirrorFailAt2
					v67 = v63
					v68 = v65
					v69 = v67

					if not (v68 - v66 < 20) then
						v71 = v69
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v72 = v71
							v73 = cakeLoaf
							v74 = v72
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				else
					v89 = v63
					v83 = now3
					v84 = v89

					if not (v83 - -100 < 20) then
						v71 = v84
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v85 = v71
							v73 = cakeLoaf
							v74 = v85
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81

						if cakeLoaf then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				end
			end
		end

		return false
	end

	tbl17.Kill = function(arg, arg2)
		local v49 = nil
		local str = nil

		while true do
			local v50 = v49
			local v51 = str
			local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")
			local flag = tbl9["Select Tool"] == "Blox Fruit"
			local v52, fruitOffset

			if flag then
				local v53 = v51
				v52 = humanoidRootPart
				local v54 = v50
				fruitOffset = tbl.FruitOffset
				v49 = v54
				str = v53
			else
				local v53 = v50
				local v54 = v51
				v52 = humanoidRootPart
				fruitOffset = flag
				v49 = v53
				str = v54
			end

			fruitOffset = fruitOffset or tbl.FarAbove

			if not tbl17.EnterCakeMirror(arg) then
				if not Players.LocalPlayer.Character:FindFirstChild("HasBuso") then
					tbl11.Remote("Buso")
				end

				local equipWeapon2 = tbl12.EquipWeapon
				local selectTool = tbl9["Select Tool"]

				if selectTool then
					v49 = equipWeapon2
					str = selectTool
				else
					v49 = equipWeapon2
					str = "Melee"
				end

				v49(str)

				if v52 then
					tbl14.MoveTo(v52.CFrame * fruitOffset)
				end
			end

			task.wait()
			local running = tbl.Running
			local flag2 = not running
			local flag3

			if running then
				flag3 = not tbl9[arg2]
			else
				flag3 = flag2
			end

			flag3 = flag3 or not arg.Parent or not tbl13.IsAlive(arg)
			if not flag3 then
				continue
			end
			break
		end
	end

	local function bossStep()
		local v50 = tbl9

		local v51 = v50
		local str, exitTo3, selectBoss, v52, str2, exitTo2, v53, v54, v55, kill, v56, v57

		if v51["Auto Kill Boss"] then
			str = "Auto Kill Boss"
			exitTo3 = nil

			while true do
				selectBoss = tbl9["Select Boss"]
				v52 = tbl13
				str2 = "Find"
				exitTo2 = nil

				while true do
					v53 = v52[str2](selectBoss)

					if v53 then
						exitTo2 = 1
						break
					else
						v54 = selectBoss

						if tbl9["Auto Kill Boss [HOP]"] then
							exitTo2 = 2
							break
						elseif not v51 then
							str = "Auto Kill Boss"
							selectBoss = tbl9["Select Boss"]
							v52 = tbl13
							str2 = "Find"
							continue
						end

						break
					end
				end

				if exitTo2 == 1 then
					exitTo3 = 1
					break
				elseif exitTo2 == 2 then
					tbl16.Hop(v54)

					if not v51 then
						str = "Auto Kill Boss"
						continue
					end

					exitTo3 = 2
					break
				end

				break
			end

			if exitTo3 ~= 1 then
				return
			end
		else
			if not tbl9["Auto Kill Boss [HOP]"] then
				return
			end
			str = "Auto Kill Boss [HOP]"
			local exitTo = nil

			while true do
				selectBoss = tbl9["Select Boss"]
				v52 = tbl13
				str2 = "Find"
				v53 = v52[str2](selectBoss)

				if v53 then
					exitTo = 1
					break
				else
					v54 = selectBoss

					if not tbl9["Auto Kill Boss [HOP]"] then
						if not v51 then
							str = "Auto Kill Boss"
							continue
						end

						exitTo = 2
						break
					end
				end

				break
			end

			if exitTo == 1 then
				v55 = v53

				if selectBoss == "Elite" then
					tbl11.Remote("EliteHunter")
					kill = tbl17.Kill
					v56 = v55
					v57 = str
				else
					kill = tbl17.Kill
					v56 = v55
					v57 = str
				end

				kill(v56, v57)
				return
			end

			if exitTo == 2 then
				return
			end
			tbl16.Hop(v54)
			if v51 then
				return
			end
			str = "Auto Kill Boss"
			exitTo3 = nil

			while true do
				selectBoss = tbl9["Select Boss"]
				v52 = tbl13
				str2 = "Find"
				exitTo2 = nil

				while true do
					v53 = v52[str2](selectBoss)

					if v53 then
						exitTo2 = 1
						break
					else
						v54 = selectBoss

						if tbl9["Auto Kill Boss [HOP]"] then
							exitTo2 = 2
							break
						elseif not v51 then
							str = "Auto Kill Boss"
							selectBoss = tbl9["Select Boss"]
							v52 = tbl13
							str2 = "Find"
							continue
						end

						break
					end
				end

				if exitTo2 == 1 then
					exitTo3 = 1
					break
				elseif exitTo2 == 2 then
					tbl16.Hop(v54)

					if not v51 then
						str = "Auto Kill Boss"
						continue
					end

					exitTo3 = 2
					break
				end

				break
			end

			if exitTo3 ~= 1 then
				if exitTo3 == 2 then
					return
				else
					return
				end
			end
		end

		v55 = v53

		if selectBoss == "Elite" then
			tbl11.Remote("EliteHunter")
			kill = tbl17.Kill
			v56 = v55
			v57 = str
		else
			kill = tbl17.Kill
			v56 = v55
			v57 = str
		end

		kill(v56, v57)
	end

	tbl17.BossStep = bossStep

	local function buyGhoul()
		tbl12.EquipTool("Hellfire Torch")
		task.wait(0.5)
		if tbl14.GetDistance(tbl.GhoulShop.Position) > 15 then
			tbl14.MoveTo(tbl.GhoulShop)
			return
		end
		tbl11.Remote("Ectoplasm", "BuyCheck", 4)
		tbl11.Remote("Ectoplasm", "Buy", 4)
	end

	tbl17.BuyGhoul = buyGhoul

	tbl17.GhoulStep = function()
		if tbl9["Auto Ghoul"] then
			if Workspace:GetAttribute("MAP") ~= "Sea2" then
				return
			end

			if Players.LocalPlayer.Data.Race.Value == "Ghoul" then
				return
			end

			if tbl12.FindTool("Hellfire Torch") then
				tbl17.BuyGhoul()
				return
			end
			local v51 = tbl13.Find("Cursed Captain")
			if v51 then
				tbl17.Kill(v51, "Auto Ghoul")
				return
			end
			tbl16.Hop("Cursed Captain", true)
			return
		end
	end

	tbl17.OpenTushitaDoor = function()
		local v51 = nil

		if tbl12.FindTool("Holy Torch") then
			tbl12.EquipTool("Holy Torch")
			local tbl21 = { v51, 0, 1, nil, 5 }
			local v52 = tbl21[2]

			while true do
				local n14 = v52 + 1
				local v53 = n14
				tbl21[2] = v53

				if not (n14 <= 5) then
					break
				end

				tbl11.Remote("TushitaProgress", "Torch", v53)
				v52 = tbl21[2]
			end

			return
		end

		if tbl13.Find("rip_indra") then
			tbl14.MoveTo(tbl.TushitaGate)
			return
		end

		if tbl9["Auto Tushita [HOP]"] then
			tbl16.Hop("rip_indra", true)
		end
	end

	local function tushitaStep()
		if tbl9["Auto Tushita"] then
			if tbl12.GetItem("Tushita") then
				return
			end
			local TushitaProgress = tbl11.Remote("TushitaProgress")

			if type(TushitaProgress) == "table" then
				if TushitaProgress.OpenedDoor then
					local Longma = tbl13.Find("Longma")
					if Longma then
						tbl17.Kill(Longma, "Auto Tushita")
						return
					end
					tbl11.Notify("Auto Tushita", "Longma Boss not spawn!", 5)
					task.wait(5.5)
					return
				end

				tbl17.OpenTushitaDoor()
				return
			end

			tbl17.OpenTushitaDoor()
			return
		end
	end

	tbl17.TushitaStep = tushitaStep

	tbl17.BuySword = function(arg)
		local LegendarySwordDealer = tbl11.Remote("LegendarySwordDealer", "1")

		if LegendarySwordDealer == arg then
			tbl11.Notify("Buy Sword Success!", LegendarySwordDealer, 2)
			tbl11.Remote("LegendarySwordDealer", "2")
			return
		end

		tbl16.Hop("Sword", true)
	end

	local function tripleKatanaStep()
		if tbl9["Auto True Triple Katana"] then
			local v53 = tbl12.FirstMissing(tbl.TripleKatana)
			if v53 then
				tbl17.BuySword(v53)
				return
			end
			local v54 = tbl12.FirstUnmastered(tbl.TripleKatana)
			if v54 then
				tbl11.Remote("LoadItem", v54)
				return
			end
			local remote = tbl11.Remote

			if remote("MysteriousMan", "1") == 0 then
				tbl11.Remote("MysteriousMan", "2")
			end

			return
		end
	end

	tbl17.TripleKatanaStep = tripleKatanaStep

	tbl17.LegendarySwordStep = function()
		if tbl9["Auto Buy Legendary Sword"] then
			local LegendarySwordDealer = tbl11.Remote("LegendarySwordDealer", "1")

			if not LegendarySwordDealer then
				return
			end

			tbl11.Notify("Buy Sword Success!", LegendarySwordDealer, 2)
			tbl11.Remote("LegendarySwordDealer", "2")
			task.wait(1)
			return
		end
	end

	tbl17.Run = function(arg, arg2)
		task.spawn(function()
			while tbl.Running do
				local ok, result = pcall(arg)

				if not ok then
					warn("[Lootora Hop]", result)
				end

				task.wait(arg2)
			end
		end)
	end

	tbl18.AgeText = function(arg)
		local str = arg <= 60 and "rgb(3, 252, 23)"

		if str then
			str = str or "rgb(255, 0, 0)"
		else
			str = arg <= 150 and "rgb(163, 181, 24)"

			if not (arg <= 0) then
				str = str or "rgb(255, 0, 0)"
			end
		end

		local str2 = arg < 60 and arg .. "s"

		if not str2 then
			str2 = arg < 3600 and math.floor(arg / 60) .. " phút"
		end

		return "<font color='"
			.. str
			.. "'>"
			.. (str2 or string.format("%dh%02d", arg // 3600, arg % 3600 // 60))
			.. "</font>"
	end

	local function toggle(arg, arg2, arg3)
		local toggle2 = arg.Toggle
		local v54 = arg
		local tbl21 = { Title = arg2, Desc = arg3 or "" }
		local v55 = tbl9[arg2]

		if v55 then
			tbl21.Value = v55
		else
			tbl21.Value = false
		end

		tbl21.Callback = function(arg4)
			local flag = false

			while not flag do
				tbl10.Save(arg2, arg4)
				flag = true
			end
		end

		toggle2(v54, tbl21)
	end

	tbl18.Toggle = toggle

	tbl18.Dropdown = function(arg, arg2, arg3, arg4)
		arg:Dropdown({
			Title = arg2,
			Desc = arg3,
			Values = arg4,
			Value = tbl9[arg2] or "",
			Callback = function(arg5)
				local flag = false

				while not flag do
					tbl10.Save(arg2, arg5)
					flag = true
				end
			end,
		})
	end

	tbl18.BuildGeneral = function(arg)
		local n15 = 1977727747
		local n16 = 3025055885
		local v55 = arg:Section({ Title = "General Tab", Opened = true })
		local v56 = v55:Tab({ Title = "Information", Icon = "info" })
		local v57 = v55:Tab({ Title = "Teleport", Icon = "map-pin" })
		local v58 = v55:Tab({ Title = "Farming", Icon = "swords" })
		v56:Paragraph({ Title = "Lootora Hop", Desc = "Created by: Lootora\nDiscord: https://discord.gg/bwZ5H67KSv" })
		v56:Code({ Title = "Discord Invite", Code = "https://discord.gg/bwZ5H67KSv" })
		tbl18.AutoLoadToggles = {}
		tbl18.AddAutoLoadToggle = function(targetTab)
			local toggleObj
			toggleObj = targetTab:Toggle({
				Title = "Auto Load Script",
				Desc = "Tự chạy lại script khi hop server (Tắt = hop không hiện script)",
				Value = tbl11.IsAutoLoadEnabled(),
				Callback = function(val)
					if tbl18.SyncingAutoLoad then
						return
					end
					tbl18.SyncingAutoLoad = true
					tbl11.SetAutoLoad(val, false)
					for _, other in ipairs(tbl18.AutoLoadToggles) do
						if other ~= toggleObj and type(other) == "table" then
							pcall(function()
								if type(other.Set) == "function" then
									other:Set(val)
								elseif type(other.SetValue) == "function" then
									other:SetValue(val)
								end
							end)
						end
					end
					tbl18.SyncingAutoLoad = false
				end,
			})
			table.insert(tbl18.AutoLoadToggles, toggleObj)
			return toggleObj
		end

		v56:Button({
			Title = "Copy Discord Link",
			Desc = "https://discord.gg/bwZ5H67KSv",
			Callback = function()
				local clip = setclipboard or toclipboard or (Clipboard and Clipboard.set)
				if type(clip) == "function" then
					pcall(clip, "https://discord.gg/bwZ5H67KSv")
					tbl11.Notify("Lootora Hop", "Đã copy link Discord: https://discord.gg/bwZ5H67KSv", 4)
				else
					tbl11.Notify("Lootora Hop", "Executor không hỗ trợ copy clipboard!", 4)
				end
			end,
		})
		tbl18.AddAutoLoadToggle(v56)
		local v59 = v58

		v56:Code({
			Title = "Infinite Yield",
			Code = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/edgeiy/infiniteyield/master/source"))()',
		})

		local n17 = 3231136193 + n16
		v56:Section({ Title = "Server Finder" })
		tbl18.FinderStatus = v56:Paragraph({ Title = "Trạng thái finder", Desc = tbl20.ReportText() })
		v56:Section({ Title = "Status Boss" })
		local v60 = tbl18
		local v61 = v56:Paragraph({ Title = "Boss Check", Desc = tbl13.StatusText() })
		v60.BossStatus = v61
		local v62 = v57

		for _, travel in ipairs(tbl.Travels) do
			local v64 = v62

			local v66 = v64
			local button = v66.Button
			local tbl21 = { Title = travel.Title, Desc = travel.Desc }
			local n18 = n17 + 2425399563

			local function callback()
				local v67 = tbl11
				local str

				if bit32.bxor(n18, 445081922) == 240319421 then
					n18 = bit32.bxor(n18, 843780113)
					str = "Remote"
				else
					str = "Remote"
				end

				tbl11.ArmAutoLoad()
				v67[str](travel.Remote)
			end

			n18 = bit32.bxor(n18, n15 - 1681004318)
			tbl21.Callback = callback
			button(v66, tbl21)

			v62 = v66
		end

		tbl18.Dropdown(v59, "Select Tool", "Vũ khí dùng để đánh (mặc định Melee)", tbl.ToolTypes)
		tbl18.Dropdown(v59, "Select Boss", "Boss muốn đánh / hop tới", tbl.SelectableBosses)
		tbl18.AddAutoLoadToggle(v59)
		tbl18.Toggle(v59, "Auto Kill Boss", "Tự bay tới và đánh boss đã chọn")
		tbl18.Toggle(v59, "Auto Kill Boss [HOP]", "Không có boss thì tự hop sang server có boss")
		tbl18.Toggle(
			v59,
			"Stop when have legendary items",
			"Dừng hop khi có God's Chalice / Fist Of Darkness / Hellfire Torch"
		)
		tbl18.Toggle(v59, "Auto Buy Legendary Sword", "Tự mua kiếm huyền thoại khi gặp lái buôn (Sea 2)")
		v59:Section({ Title = "Item" })
		tbl18.Toggle(v59, "Auto Tushita", "Mở cửa Tushita + đánh Longma")
		tbl18.Toggle(v59, "Auto Tushita [HOP]", "Hop tìm rip_indra để mở cửa Tushita")
		tbl18.Toggle(v59, "Auto True Triple Katana", "Mua + cày mastery 3 kiếm rồi đổi True Triple Katana")
		v59:Section({ Title = "Race" })
		tbl18.Toggle(v59, "Auto Ghoul", "Hop Cursed Captain lấy Hellfire Torch, đổi tộc Ghoul (Sea 2)")
	end

	tbl18.BuildHop = function(arg)
		local v55 = arg:Section({ Title = "Hop Tab", Opened = true })
		local v56, v57, v58 = ipairs(tbl.HopTabs)

		for _, v61 in v56, v57, v58 do
			local tab = v55.Tab
			local v62 = v55
			local tbl21 = { Title = v61.Title }
			local icon = v61.Icon
			local v63, v64, v65, icon2, v66, v67

			if icon then
				v63 = tab
				v64 = v62
				v65 = tbl21
				icon2 = icon
			else
				v63 = tab
				v64 = v62
				v65 = tbl21
				icon2 = "server"
			end

			v65.Icon = icon2
			v61.Tab = v63(v64, v65)
			tbl16.Buttons[v61.Title] = {}

			v61.Tab:Button({
				Title = "Refresh List",
				Desc = "Tìm server " .. v61.Title .. " (server mới nhất ở trên, server đầy ở cuối)",
				Callback = function()
					local flag = false

					while not flag do
						task.spawn(tbl16.Refresh, v61)
						flag = true
					end
				end,
			})
		end
	end

	local LOOTORA_BG_B64 = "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"
	local LOOTORA_ICON_ID = ""
	local LOOTORA_ICON_B64 = "iVBORw0KGgoAAAANSUhEUgAAAQAAAAEACAMAAABrrFhUAAADAFBMVEUBAhEHByjW1+sHCAzo6PP29fqwtdsPFUxvR+/JyegVJG0SGEQQEzMuJnMRDEZuVfJqmPXe4O4pG2u4vOBRZ+68wuMREzxUV+6nprYEBQx1pvkWHGUoJzGMV/QsNHVHNo0iFko0RZZDQk+pq8/GtvgmGFARDTVUd/JqaXUyOIlliPSQZPY7OklbhPIGBwzi2/iKt/sGBwwGBwxwZPUnJVWambBIRJODS/JxcXuDq/d5eIvEqvkGBww4J4IVI1ZsPO3Hx9ZmSLRxVtC+qvhILIpMaLGGhZNtZpEGBwxRTOywhvJNSHBLVrKnePc+QEpudvdNV45mWJDEmvtNeMgVFB1YV2tSc7Z0S8dtWK2FVNSOh7G5l/IYNHRNac9YhNRlOqRriNQzWKtEKXtTWdOZxf7S0twYDkAhHTQzRHYzVJhCN3RqeLFjeMykafgaIEhzl9R9sPukmMuzs7whDkU8Z7hNQq1gXm/BvdQxMzw7Rql6aKtpZ9gdQohAPlBZPKSLZNSWdsuSkZ2ak8IePoZbkPOFbLeCfJ2JebGec/KViMOinba9wd49acBDHoBQZ5tgOZ9qhLmMTtODm+WeoLylgdqq1P8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAUjz97AAABAHRSTlP+/v8A/////f///oj+/v3////9////iP//i//+///+/oj//////oj///7/////zv//SGj//v////////+0/v7///////7///8y//////////////////////////////////////+I/////////4j///////////////////////////////////////////////////8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAWT71DwAAFgtJREFUeNrtnYlDG0eWxqta3WokVwsJgg26CAZhg7gkCzCHCWAwhCPB933GXsd2somTTJLJNZnMzr27M3v9v/vq6FMt0ZK6QajzHBMLhKTvV997VV1V3Y0iXqJUKg+YMXpaxKka8a/8K41Th4X9Zd61hPVJp949dZr/mD+LfTU+hPg4o6Oj5ocsl0qepKFDtZeXp5AemKgrmpbP58dEDLUQY8aLzLnHYKOR1zStUMBY/7hTy+VSawDKy4Z2RNSKxoRfgreJ+xQZiHhPj+Ya/Ns9XgOee+nSxuDgBlAwIaDlcrMASjb1VDy8RUaFSOD2jEQioVIQlzY2tAKxMCg1AaBsMT5VD63evsodHNQe7dLgIPjAkDBVbhCAQz5teZt49gP++vxh9ccw7YMsD+w/QLYHLYUTQgEgaBVyKAJXANum+Ukln3eo9/Jp0HGGhcEziw2Wt70CGLDLV1XsQf7xaq5hhwRFoBrfHvAEYNtwP65A6ovGR96bv60oAIINzewXtw8HUDabn8pXT5jqagaJno1BMw/KhwEYMJsfuj31JKvXESQSlwZNEwzUBzBga35y0uXrCKgJahCwAzDSXx0bi5/85reZoKKLmaoNwNBfOfHZX10JzDSYqgVA9z/WePZ3CgCRBoOviUsWIFf98URH6ecmUC8ZhWDADUDZ1K92mHx9TKAZBMrVALYN/XlR/ToJgCgEJoHtKgBTtvZHnRecwGvVUQiRvQBw/agzgxHQiL0MIFsCdLR+hgAIYFsSIFsCVMbiuLMBYFUTI6IpK4CSPv6j/T/qYAKAoKCJQliyAOAGIGL8g1BHE+gRMwRTJoCSKACXOl+/tQyUDABTogBkcOcDYAR6TAsgwwAkryVCoJ8Wwh5RBkoCAJ8C1TQ1BPK5BXp4EiwLALwHyGdCIV8kAbcAB1DmFVBTwwMAkoCIYyIkMmAlH5IEMHoCkQOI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"

	local function decodeBase64Fast(data)
		local dec = (crypt and crypt.base64decode)
			or (crypt and crypt.base64 and crypt.base64.decode)
			or base64_decode
			or base64decode
		if type(dec) == "function" then
			local ok, res = pcall(dec, data)
			if ok and type(res) == "string" and #res > 0 then
				return res
			end
		end

		local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		local lut = {}
		for i = 1, #chars do
			lut[string.byte(chars, i)] = i - 1
		end

		local clean = string.gsub(data, "[^A-Za-z0-9+/=]", "")
		local len = #clean
		local out = table.create(math.ceil(len * 3 / 4))
		local n = 0

		for i = 1, len, 4 do
			local a = lut[string.byte(clean, i)] or 0
			local b = lut[string.byte(clean, i + 1)] or 0
			local cByte = string.byte(clean, i + 2)
			local dByte = string.byte(clean, i + 3)
			local c = (cByte and cByte ~= 61) and (lut[cByte] or 0) or 0
			local d = (dByte and dByte ~= 61) and (lut[dByte] or 0) or 0

			local triple = bit32.bor(
				bit32.lshift(a, 18),
				bit32.lshift(b, 12),
				bit32.lshift(c, 6),
				d
			)

			n = n + 1
			out[n] = string.char(bit32.band(bit32.rshift(triple, 16), 255))
			if cByte and cByte ~= 61 then
				n = n + 1
				out[n] = string.char(bit32.band(bit32.rshift(triple, 8), 255))
			end
			if dByte and dByte ~= 61 then
				n = n + 1
				out[n] = string.char(bit32.band(triple, 255))
			end
		end

		return table.concat(out)
	end

	tbl18.GetIconAsset = function()
		if type(LOOTORA_ICON_ID) == "string" and LOOTORA_ICON_ID ~= "" then
			return LOOTORA_ICON_ID
		end
		local customAsset = getcustomasset or getsynasset
		if type(customAsset) ~= "function" then
			return nil
		end

		local folder = "LootoraHop"
		local embeddedPath = folder .. "/icon_l_v2.png"
		local candidates = {
			folder .. "/icon.png",
			folder .. "/icon.jpg",
			folder .. "/icon.jpeg",
			embeddedPath,
		}

		local ok, asset = pcall(function()
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(folder) then
				makefolder(folder)
			end
			if type(LOOTORA_ICON_B64) == "string" and #LOOTORA_ICON_B64 > 64 and type(writefile) == "function" then
				if type(isfile) ~= "function" or not isfile(embeddedPath) then
					writefile(embeddedPath, decodeBase64Fast(LOOTORA_ICON_B64))
				end
			end
			if type(isfile) == "function" then
				for _, p in ipairs(candidates) do
					if isfile(p) then
						return customAsset(p)
					end
				end
			end
			return customAsset(embeddedPath)
		end)

		if ok and type(asset) == "string" and asset ~= "" then
			return asset
		end
		return nil
	end

	tbl18.GetBackgroundAsset = function()
		local folder = "LootoraHop"
		local path = folder .. "/background_v2.jpg"
		local customAsset = getcustomasset or getsynasset
		if type(customAsset) ~= "function" or type(writefile) ~= "function" then
			return nil
		end
		local ok, asset = pcall(function()
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(folder) then
				makefolder(folder)
			end
			if type(isfile) ~= "function" or not isfile(path) then
				writefile(path, decodeBase64Fast(LOOTORA_BG_B64))
			end
			return customAsset(path)
		end)
		if ok and type(asset) == "string" and asset ~= "" then
			return asset
		end
		return nil
	end

	local function styleReadableElement(d, targetFrame, iconAsset)
		if d == targetFrame or d.Name == "LootoraCustomBG" or d.Name == "LootoraBgDim" then
			return
		end

		if (d:IsA("ImageLabel") or d:IsA("ImageButton")) and iconAsset and d.Image == iconAsset then
			d.ImageColor3 = Color3.fromRGB(255, 255, 255)
			d.ImageTransparency = 0
			return
		end

		if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
			if d.Text ~= "" and d.TextTransparency < 0.85 then
				if d.TextTransparency > 0.1 then
					d.TextTransparency = 0.06
				end
				local c = d.TextColor3
				local maxC = math.max(c.R, c.G, c.B)
				local minC = math.min(c.R, c.G, c.B)
				if (maxC - minC) < 0.08 and maxC < 0.88 then
					d.TextColor3 = Color3.fromRGB(235, 238, 248)
				end
				d.TextStrokeColor3 = Color3.fromRGB(6, 8, 14)
				d.TextStrokeTransparency = 0.5
			end
			return
		end

		if (d:IsA("Frame") or d:IsA("CanvasGroup")) and d.BackgroundTransparency >= 0.42 and d.BackgroundTransparency <= 0.94 then
			local sz = d.AbsoluteSize
			if sz.X >= 110 and sz.Y >= 26 then
				d.BackgroundColor3 = Color3.fromRGB(17, 20, 30)
				d.BackgroundTransparency = 0.24
			end
		end
	end

	tbl18.CreateFloatingToggle = function(win, iconAsset)
		pcall(function()
			local UserInputService = game:GetService("UserInputService")
			local parentGui = (type(gethui) == "function" and gethui())
				or game:GetService("CoreGui")
				or (Players.LocalPlayer and Players.LocalPlayer:FindFirstChild("PlayerGui"))
			if not parentGui then
				return
			end

			local old = parentGui:FindFirstChild("LootoraHopToggleGui")
			if old then
				old:Destroy()
			end

			local sg = Instance.new("ScreenGui")
			sg.Name = "LootoraHopToggleGui"
			sg.ResetOnSpawn = false
			sg.IgnoreGuiInset = true
			sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			sg.DisplayOrder = 999
			sg.Parent = parentGui
			tbl18.ToggleGui = sg

			local btn = Instance.new("ImageButton")
			btn.Name = "ToggleIcon"
			btn.Size = UDim2.fromOffset(50, 50)
			btn.Position = UDim2.new(0, 18, 0.45, 0)
			btn.BackgroundColor3 = Color3.fromRGB(8, 9, 20)
			btn.AutoButtonColor = true
			btn.Parent = sg

			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0, 13)
			corner.Parent = btn

			local stroke = Instance.new("UIStroke")
			stroke.Thickness = 1.6
			stroke.Color = Color3.fromRGB(115, 108, 245)
			stroke.Transparency = 0.15
			stroke.Parent = btn

			if iconAsset then
				btn.Image = iconAsset
				btn.ImageColor3 = Color3.fromRGB(255, 255, 255)
				btn.ScaleType = Enum.ScaleType.Fit
				btn.BackgroundTransparency = 1
			else
				btn.Image = ""
				local lbl = Instance.new("TextLabel")
				lbl.Size = UDim2.fromScale(1, 1)
				lbl.BackgroundTransparency = 1
				lbl.Text = "L"
				lbl.Font = Enum.Font.GothamBlack
				lbl.TextSize = 26
				lbl.TextColor3 = Color3.fromRGB(242, 245, 255)
				lbl.Parent = btn

				local star = Instance.new("TextLabel")
				star.Size = UDim2.fromOffset(16, 16)
				star.Position = UDim2.new(1, -18, 0, 4)
				star.BackgroundTransparency = 1
				star.Text = "✦"
				star.Font = Enum.Font.GothamBold
				star.TextSize = 13
				star.TextColor3 = Color3.fromRGB(186, 172, 255)
				star.Parent = btn
			end

			local dragging, dragInput, dragStart, startPos, moved = false, nil, nil, nil, false

			btn.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = true
					moved = false
					dragStart = input.Position
					startPos = btn.Position
					input.Changed:Connect(function()
						if input.UserInputState == Enum.UserInputState.End then
							dragging = false
						end
					end)
				end
			end)

			btn.InputChanged:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
					dragInput = input
				end
			end)

			UserInputService.InputChanged:Connect(function(input)
				if input == dragInput and dragging and dragStart and startPos then
					local delta = input.Position - dragStart
					if delta.Magnitude > 5 then
						moved = true
					end
					btn.Position = UDim2.new(
						startPos.X.Scale,
						startPos.X.Offset + delta.X,
						startPos.Y.Scale,
						startPos.Y.Offset + delta.Y
					)
				end
			end)

			btn.Activated:Connect(function()
				if moved then
					return
				end
				local frame = tbl18.MainFrame
				if frame and frame.Parent then
					if frame.Visible and frame.AbsoluteSize.Y >= 60 then
						frame.Visible = false
					else
						frame.Visible = true
						if frame.AbsoluteSize.Y < 60 and type(win) == "table" and type(win.Open) == "function" then
							pcall(win.Open, win)
						end
					end
				elseif type(win) == "table" and type(win.Toggle) == "function" then
					pcall(win.Toggle, win)
				end
			end)
		end)
	end

	tbl18.ApplyCustomBackground = function(win, asset, iconAsset)
		if asset then
			pcall(function()
				if type(win) == "table" and type(win.SetBackgroundImage) == "function" then
					win:SetBackgroundImage(asset)
				end
			end)
		end

		task.defer(function()
			pcall(function()
				local roots = {}
				if type(gethui) == "function" then
					table.insert(roots, gethui())
				end
				table.insert(roots, game:GetService("CoreGui"))
				if Players.LocalPlayer then
					local pg = Players.LocalPlayer:FindFirstChild("PlayerGui")
					if pg then
						table.insert(roots, pg)
					end
				end

				local targetGui = nil
				local targetFrame = nil
				local nativeBg = nil
				local bestArea = 0

				for _, root in ipairs(roots) do
					for _, gui in ipairs(root:GetChildren()) do
						if gui:IsA("ScreenGui") and gui.Name ~= "LootoraHopToggleGui" then
							local hasTitle = false
							for _, d in ipairs(gui:GetDescendants()) do
								if (d:IsA("TextLabel") or d:IsA("TextButton")) and type(d.Text) == "string" and string.find(d.Text, "Lootora Hop", 1, true) then
									hasTitle = true
									break
								end
							end
							if hasTitle then
								targetGui = gui
								for _, d in ipairs(gui:GetDescendants()) do
									if asset and (d:IsA("ImageLabel") or d:IsA("ImageButton")) and (string.find(string.lower(d.Name), "background") or d.Image == asset) then
										nativeBg = d
									end
									if (d:IsA("Frame") or d:IsA("CanvasGroup")) and d.Visible then
										local sz = d.AbsoluteSize
										local area = sz.X * sz.Y
										if sz.X >= 420 and sz.X <= 780 and sz.Y >= 360 and sz.Y <= 700 and area > bestArea then
											bestArea = area
											targetFrame = d
										end
									end
								end
								break
							end
						end
					end
					if targetGui then
						break
					end
				end

				if targetFrame then
					tbl18.MainFrame = targetFrame
					targetFrame.BackgroundColor3 = Color3.fromRGB(11, 13, 20)
					targetFrame.BackgroundTransparency = 0.05
				end

				local isSibling = (not targetGui) or (targetGui.ZIndexBehavior == Enum.ZIndexBehavior.Sibling)

				if nativeBg and asset then
					nativeBg.Image = asset
					nativeBg.ImageColor3 = Color3.fromRGB(190, 200, 225)
					nativeBg.ImageTransparency = 0.52
					nativeBg.ScaleType = Enum.ScaleType.Crop
					nativeBg.Visible = true
				elseif targetFrame and asset and not targetFrame:FindFirstChild("LootoraCustomBG") then
					if not isSibling then
						for _, child in ipairs(targetFrame:GetDescendants()) do
							if child:IsA("GuiObject") then
								child.ZIndex = child.ZIndex + 2
							end
						end
					end

					local bg = Instance.new("ImageLabel")
					bg.Name = "LootoraCustomBG"
					bg.Size = UDim2.fromScale(1, 1)
					bg.Position = UDim2.fromScale(0, 0)
					bg.BackgroundTransparency = 1
					bg.Image = asset
					bg.ImageColor3 = Color3.fromRGB(190, 200, 225)
					bg.ImageTransparency = 0.50
					bg.ScaleType = Enum.ScaleType.Crop
					bg.ZIndex = isSibling and -10 or targetFrame.ZIndex
					local corner = targetFrame:FindFirstChildOfClass("UICorner")
					if corner then
						corner:Clone().Parent = bg
					end
					bg.Parent = targetFrame
				end

				if targetFrame and not targetFrame:FindFirstChild("LootoraBgDim") then
					local dim = Instance.new("Frame")
					dim.Name = "LootoraBgDim"
					dim.Size = UDim2.fromScale(1, 1)
					dim.Position = UDim2.fromScale(0, 0)
					dim.BackgroundColor3 = Color3.fromRGB(8, 10, 16)
					dim.BackgroundTransparency = 0.45
					dim.BorderSizePixel = 0
					dim.Active = false
					dim.ZIndex = isSibling and -9 or (targetFrame.ZIndex + 1)
					local corner = targetFrame:FindFirstChildOfClass("UICorner")
					if corner then
						corner:Clone().Parent = dim
					end
					dim.Parent = targetFrame
				end

				if targetGui then
					for _, d in ipairs(targetGui:GetDescendants()) do
						styleReadableElement(d, targetFrame, iconAsset)
					end
					if tbl18.ReadabilityConn then
						tbl18.ReadabilityConn:Disconnect()
					end
					tbl18.ReadabilityConn = targetGui.DescendantAdded:Connect(function(d)
						task.defer(styleReadableElement, d, targetFrame, iconAsset)
					end)
				end
			end)
		end)
	end

	tbl18.Build = function()
		local iconAsset = tbl18.GetIconAsset()
		local bgAsset = tbl18.GetBackgroundAsset()
		if iconAsset then
			tbl.NotifyIcon = iconAsset
		end

		local ui = tbl11.UI
		local createWindow = ui.CreateWindow
		local tbl21 = {}
		tbl21.Title = "Lootora Hop " .. tbl.Version
		tbl21.Icon = iconAsset or "rbxassetid://117874257607161"
		tbl21.IconThemed = (iconAsset == nil)
		tbl21.IconSize = 38
		tbl21.Author = "Created by Lootora | discord.gg/bwZ5H67KSv"
		tbl21.Folder = "LootoraHop"
		tbl21.Size = UDim2.new(0, 520, 0, 465)
		tbl21.Transparent = true
		tbl21.Theme = "Dark"
		tbl21.SideBarWidth = 200
		tbl21.ScrollBarEnabled = true
		tbl21.Debug = false
		if bgAsset then
			tbl21.Background = bgAsset
			tbl21.BackgroundImageTransparency = 0.52
		end

		local v62 = createWindow(ui, tbl21)
		v62:SetToggleKey(Enum.KeyCode.RightControl)
		pcall(function()
			if type(v62.EditOpenButton) == "function" then
				v62:EditOpenButton({
					Title = "Lootora Hop",
					Icon = iconAsset or tbl21.Icon,
					CornerRadius = UDim.new(0, 12),
					StrokeThickness = 1.5,
					Draggable = true,
				})
			end
		end)

		tbl18.BuildGeneral(v62)
		tbl18.BuildHop(v62)
		v62:SelectTab(1)
		tbl18.ApplyCustomBackground(v62, bgAsset, iconAsset)
		tbl18.CreateFloatingToggle(v62, iconAsset)
		tbl18.Window = v62
	end

	if type(getgenv().LootoraHopStop) == "function" then
		pcall(getgenv().LootoraHopStop)
	end
	if type(getgenv().NightHubHopStop) == "function" then
		pcall(getgenv().NightHubHopStop)
	end

	getgenv().LootoraHopStop = function()
		tbl.Running = false
		tbl14.CancelTween()
		if tbl18.ReadabilityConn then
			pcall(function()
				tbl18.ReadabilityConn:Disconnect()
			end)
			tbl18.ReadabilityConn = nil
		end
		if tbl18.ToggleGui then
			pcall(function()
				tbl18.ToggleGui:Destroy()
			end)
			tbl18.ToggleGui = nil
		end
		if tbl18.Window then
			pcall(tbl18.Window.Destroy, tbl18.Window)
			tbl18.Window = nil
		end
	end

	if tbl20.Sender() then
		tbl11.JoinTeam()
		local readJson = tbl10.ReadJson
		local configFolder = tbl.ConfigFolder

		tbl9 = readJson(configFolder .. "/" .. Players.LocalPlayer.Name .. "-Config.json") or {}
		local initAutoLoad = tbl11.IsAutoLoadEnabled()
		tbl9["Auto Load Script"] = initAutoLoad
		tbl9["Auto Execute Script"] = initAutoLoad
		tbl11.WriteAutoLoadFlag(initAutoLoad)
		local v61 = tbl10.ReadJson(tbl.BlacklistFile)
		tbl10["JobIds"] = v61 or {}

		pcall(require, ReplicatedStorage.Controllers.UI.Inventory)
		tbl12.ItemId = require(ReplicatedStorage.Economy.ItemId)
		tbl12.Service = require(ReplicatedStorage.ItemReplicationService)
		tbl12.Keys = require(ReplicatedStorage.ItemReplicationService.KEYS)

		if
			not Workspace.Map:FindFirstChild("Temple of Time")
			and ReplicatedStorage:FindFirstChild("MapStash")
			and ReplicatedStorage.MapStash:FindFirstChild("Temple of Time")
		then
			ReplicatedStorage.MapStash["Temple of Time"].Parent = Workspace.Map
		end

		tbl15.Setup()

	-- ============================================================================
	-- LOOTORA HUB ENHANCER (Settings, Webhook, VI/EN, No-Prem, Auto DF & Fruit Hop)
	-- ============================================================================
	local function __ApplyLootoraEnhancements()
		if type(tbl9["Language"]) ~= "string" or (tbl9["Language"] ~= "Tiếng Việt" and tbl9["Language"] ~= "English") then
			tbl9["Language"] = "Tiếng Việt"
		end
		if type(tbl9["Webhook URL"]) ~= "string" then
			tbl9["Webhook URL"] = ""
		end
		if tbl9["Enable Webhook"] == nil then
			tbl9["Enable Webhook"] = false
		end
		if tbl9["Webhook Periodic Status"] == nil then
			tbl9["Webhook Periodic Status"] = true
		end
		if tbl9["Webhook Notify Islands"] == nil then
			tbl9["Webhook Notify Islands"] = true
		end
		if tbl9["Webhook Notify Boss"] == nil then
			tbl9["Webhook Notify Boss"] = true
		end
		if tbl9["Webhook Notify Fruit"] == nil then
			tbl9["Webhook Notify Fruit"] = true
		end
		if type(tbl9["Filter Fruit"]) ~= "string" or tbl9["Filter Fruit"] == "" then
			tbl9["Filter Fruit"] = "All"
		end

		-- 1. Đa ngôn ngữ (Tiếng Việt / English)
		local function isEN()
			return tbl9["Language"] == "English"
		end

		local function L(vi, en)
			if isEN() then
				return en or vi
			end
			return vi
		end

		local uiRegistry = {}
		local function regUI(obj, viTitle, enTitle, viDesc, enDesc)
			if obj then
				table.insert(uiRegistry, {
					obj = obj,
					viT = viTitle,
					enT = enTitle,
					viD = viDesc,
					enD = enDesc,
				})
			end
			return obj
		end

		local State = {
			CurrentActionVI = "Đang khởi tạo & quét server...",
			CurrentActionEN = "Initializing & scanning server...",
			BossKills = 0,
			FruitsPicked = 0,
			FruitsStored = 0,
			FruitsRolled = 0,
			AlertedIslands = {},
			UnstoreableUntil = {},
			WebhookQueue = {},
			WebhookSending = false,
			LastRandomAt = 0,
			LastStatusWebhookAt = tick(),
			ServerJoinAt = tick(),
		}

		local function setAction(vi, en)
			State.CurrentActionVI = vi
			State.CurrentActionEN = en or vi
			if tbl18.ActivityStatusPara then
				pcall(function()
					tbl18.ActivityStatusPara:SetDesc(L(State.CurrentActionVI, State.CurrentActionEN))
				end)
			end
		end

		local function refreshLanguageUI()
			for _, item in ipairs(uiRegistry) do
				pcall(function()
					local o = item.obj
					if item.viT and type(o.SetTitle) == "function" then
						o:SetTitle(L(item.viT, item.enT))
					end
					if item.viD and type(o.SetDesc) == "function" then
						o:SetDesc(L(item.viD, item.enD))
					end
				end)
			end
			pcall(function()
				if tbl18.FinderStatus then
					tbl18.FinderStatus:SetDesc(tbl20.ReportText())
				end
				if tbl18.BossStatus then
					tbl18.BossStatus:SetDesc(tbl13.StatusText())
				end
				if tbl18.ActivityStatusPara then
					tbl18.ActivityStatusPara:SetDesc(L(State.CurrentActionVI, State.CurrentActionEN))
				end
			end)
		end

		local enReasons = {
			http = "Executor does not support HTTP request",
			offline = "Cannot connect to Server Finder, try again later",
			key = "Invalid/expired key, running unlocked mode",
			banned = "Account temporarily rate-limited (24h)",
			ip = "Too many requests on this network, wait a few minutes",
			slow = "Action too fast, wait 30s",
			cool = "Action too fast, wait 30s",
			poison = "Finder has not indexed this server yet, wait 1m",
			job = "Finder session expired for this server, wait 1m",
			gone = "Server expired, click Refresh List",
			same = "You are already in this server",
			joined = "Already visited this server earlier",
			token = "Network lag, please retry",
			seq = "Network lag, please retry",
			hash = "Network lag, please retry",
			clock = "Syncing clock, please retry",
			sig = "Outdated script version",
			premium = "New server (<10s), auto-joining...",
			full = "Server is full",
		}

		local origWhy = tbl20.Why
		tbl20.Why = function(code)
			if isEN() then
				local k = tostring(code or "")
				return enReasons[k] or ("Finder error: " .. k)
			end
			if tostring(code) == "premium" then
				return "Server mới (<10s), đang tự động vào không cần Premium..."
			end
			return origWhy(code)
		end

		local origReportText = tbl20.ReportText
		tbl20.ReportText = function()
			tbl20.Premium = true
			tbl20.KeyError = false
			local txt = origReportText()
			if type(txt) ~= "string" then
				return ""
			end
			txt = string.gsub(txt, "Gói finder: Free %(key sai%)", "Gói finder: Unlocked (No-Prem)")
			txt = string.gsub(txt, "Gói finder: Free", "Gói finder: Unlocked (No-Prem)")
			txt = string.gsub(txt, "Gói finder: Premium", "Gói finder: Unlocked (No-Prem)")
			if isEN() then
				txt = string.gsub(txt, "Hoạt động", "Active")
				txt = string.gsub(txt, "Đang kết nối%.%.%.", "Connecting...")
				txt = string.gsub(txt, "Gói finder:", "Finder Plan:")
				txt = string.gsub(txt, "Đã báo server này:", "Last Reported:")
				txt = string.gsub(txt, "s trước", "s ago")
				txt = string.gsub(txt, "chưa báo", "not yet")
				txt = string.gsub(txt, "Server này đang có:", "Current Server Has:")
				txt = string.gsub(txt, "không có boss / sự kiện", "no boss / event")
			end
			return txt
		end

		tbl18.AgeText = function(sec)
			sec = tonumber(sec) or 0
			local color = (sec <= 60 and "rgb(3, 252, 23)") or (sec <= 150 and "rgb(163, 181, 24)") or "rgb(255, 80, 80)"
			local label
			if sec < 60 then
				label = sec .. "s"
			elseif sec < 3600 then
				label = math.floor(sec / 60) .. L(" phút", "m")
			else
				label = string.format("%dh%02d", math.floor(sec / 3600), math.floor((sec % 3600) / 60))
			end
			return "<font color='" .. color .. "'>" .. label .. "</font>"
		end

		local origSetAutoLoad = tbl11.SetAutoLoad
		tbl11.SetAutoLoad = function(enabled, silent)
			origSetAutoLoad(enabled, true)
			if not silent and tbl11.UI then
				local st = (enabled == true)
				tbl11.Notify(
					"Auto Load Script",
					st and L("Đã BẬT tự động load script khi hop server", "ENABLED auto load script on server hop")
						or L("Đã TẮT tự động load script khi hop server", "DISABLED auto load script on server hop"),
					3
				)
			end
		end

		-- 2. Loại bỏ giới hạn Premium khi Hop Server
		tbl20.Premium = true
		tbl20.KeyError = false

		local origStart = tbl20.Start
		tbl20.Start = function(...)
			local ok, err = origStart(...)
			tbl20.Premium = true
			tbl20.KeyError = false
			return ok, err
		end

		tbl20.Resolve = function(entry, allowWaitNew)
			if type(entry) ~= "table" then
				return nil, "gone"
			end
			local ref = entry.Ref
			if entry.ListedAt and (tick() - entry.ListedAt > 100) then
				local refreshed = tbl20.Refind(entry)
				if not refreshed then
					return nil, "gone"
				end
				ref = refreshed.Ref
			end

			local lp = Players.LocalPlayer
			local payload = {
				s = ref,
				u = tostring(lp.UserId),
				pn = lp.DisplayName,
			}

			local res, code = tbl20.Call("/BF/Servers/Join", payload, ref)
			if res and res.j then
				return res.j, code
			end

			if code == "premium" then
				if allowWaitNew == false then
					return nil, "new_wait"
				end
				local maxTries = math.clamp(11 - (tonumber(entry.Age) or 0), 2, 11)
				for _ = 1, maxTries do
					if not tbl.Running then
						break
					end
					task.wait(1)
					res, code = tbl20.Call("/BF/Servers/Join", payload, ref)
					if res and res.j then
						return res.j, code
					end
					if code ~= "premium" then
						break
					end
				end
			end

			return res and res.j or nil, code
		end

		tbl16.Join = function(entry, isManual, allowWaitNew)
			local jobId, code = tbl20.Resolve(entry, allowWaitNew ~= false)
			if jobId and string.lower(jobId) == string.lower(game.JobId) then
				code = "same"
			end
			if jobId and not isManual and table.find(tbl10.JobIds, jobId) then
				code = "joined"
			end
			if not jobId or code == "same" or code == "joined" then
				if isManual and code ~= "new_wait" then
					tbl11.Notify(L("Vào Server", "Server Joining"), tbl20.Why(code or "gone"), 4)
				end
				return false, code
			end

			local shortId = string.sub(jobId, 1, 8)
			tbl11.Notify(
				L("Đang Hop Server", "Joining Server"),
				L(
					"Đang vào server " .. shortId .. " | báo " .. tbl18.AgeText(entry.Seen or 0) .. " trước | " .. tostring(entry.Players) .. "/" .. tostring(entry.Max) .. " người",
					"Joining " .. shortId .. " | seen " .. tbl18.AgeText(entry.Seen or 0) .. " ago | " .. tostring(entry.Players) .. "/" .. tostring(entry.Max) .. " players"
				),
				4
			)
			tbl16.Teleport(jobId)
			return true
		end

		local function hopPublicFallback()
			local sender = tbl20.Sender()
			if not sender then
				return false
			end
			local url = string.format(
				"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&excludeFullGames=true&limit=100",
				game.PlaceId
			)
			local ok, resp = pcall(sender, { Url = url, Method = "GET" })
			if not ok or type(resp) ~= "table" or type(resp.Body) ~= "string" then
				return false
			end
			local okJ, decoded = pcall(HttpService.JSONDecode, HttpService, resp.Body)
			if not okJ or type(decoded) ~= "table" or type(decoded.data) ~= "table" then
				return false
			end
			for _, srv in ipairs(decoded.data) do
				local id = type(srv) == "table" and srv.id
				local playing = tonumber(srv and srv.playing) or 0
				local maxP = tonumber(srv and srv.maxPlayers) or 12
				if type(id) == "string" and id ~= game.JobId and playing < maxP and not table.find(tbl10.JobIds, id) then
					tbl11.Notify(
						L("Hop Server Công Cộng", "Public Server Hop"),
						L("Đang chuyển sang server: ", "Hopping to server: ") .. string.sub(id, 1, 8),
						4
					)
					tbl16.Teleport(id)
					task.wait(8)
					return true
				end
			end
			return false
		end

		tbl16.Hop = function(targetName, forceHop, filterKeyword, usePublicFallback)
			if not targetName or targetName == "" then
				return false
			end
			if not forceHop and not tbl9["Auto Kill Boss [HOP]"] then
				return false
			end
			if not forceHop and tbl9["Stop when have legendary items"] and tbl12.HasLegendaryItem() then
				return false
			end

			tbl10.Blacklist(game.JobId)
			local apiName = tbl.BossApi[targetName] or targetName
			setAction(
				"Đang tìm & hop server: " .. tostring(apiName),
				"Searching & hopping server: " .. tostring(apiName)
			)

			local list, err = tbl20.GetServers(apiName)
			if type(list) == "table" and #list > 0 then
				local instantList = {}
				local freshList = {}

				for _, srv in ipairs(list) do
					if tbl16.Usable(srv) then
						local matchFilter = true
						if type(filterKeyword) == "string" and filterKeyword ~= "" and filterKeyword ~= "All" then
							local det = string.lower(tostring(srv.Detail or srv.Api or ""))
							matchFilter = string.find(det, string.lower(filterKeyword), 1, true) ~= nil
						end
						if matchFilter then
							if (tonumber(srv.Age) or 0) >= 10 then
								table.insert(instantList, srv)
							else
								table.insert(freshList, srv)
							end
						end
					end
				end

				for i = 1, math.min(#instantList, 6) do
					local srv = instantList[i]
					local joined, rCode = tbl16.Join(srv, false, false)
					if joined then
						task.wait(8)
						return true
					end
					if rCode == "gone" or rCode == "joined" or rCode == "same" then
						table.insert(tbl20.Tried, { Api = srv.Api, First = srv.First, Until = tick() + 300 })
					end
				end

				for i = 1, math.min(#freshList, 3) do
					local srv = freshList[i]
					local joined, rCode = tbl16.Join(srv, false, true)
					if joined then
						task.wait(8)
						return true
					end
					if rCode == "gone" or rCode == "joined" or rCode == "same" then
						table.insert(tbl20.Tried, { Api = srv.Api, First = srv.First, Until = tick() + 300 })
					end
				end
			elseif err then
				tbl16.Say("err", "Hop " .. tostring(targetName), tbl20.Why(err))
			end

			if #tbl20.Tried > 200 then
				tbl20.Tried = {}
			end

			if usePublicFallback then
				if hopPublicFallback() then
					return true
				end
			end

			tbl16.Say(
				"none",
				"Hop " .. tostring(targetName),
				L(
					"Chưa có server " .. tostring(targetName) .. " phù hợp, đang đợi Finder...",
					"No matching " .. tostring(targetName) .. " server yet, waiting for Finder..."
				)
			)
			task.wait(6)
			return false
		end

		tbl16.AddButton = function(tabInfo, srv, index)
			local isFull = srv.Players >= srv.Max
			local countText
			if isFull then
				countText = "<font color='rgb(255,80,80)'>" .. srv.Players .. "/" .. srv.Max .. L(" người (đầy)</font>", " players (full)</font>")
			else
				countText = srv.Players .. "/" .. srv.Max .. L(" người", " players")
			end

			local line1 = L("Có từ: ", "Age: ")
				.. tbl18.AgeText(srv.Age)
				.. L(" trước  |  Báo gần nhất: ", " ago  |  Last seen: ")
				.. tbl18.AgeText(srv.Seen)
				.. L(" trước", " ago")
			local line2 = countText .. ((srv.Sea and srv.Sea > 0) and ("  |  Sea " .. srv.Sea) or "")

			local labelName = srv.Detail or tabInfo.Title
			local fullTag = isFull and L("  [ĐẦY]", "  [FULL]") or ""

			local btn = tabInfo.Tab:Button({
				Title = "#" .. tostring(index) .. "  " .. tostring(labelName) .. fullTag,
				Desc = line1 .. "\n" .. line2,
				Callback = function()
					task.spawn(function()
						tbl16.Join(srv, true, true)
					end)
				end,
			})
			table.insert(tbl16.Buttons[tabInfo.Title], btn)
		end

		-- 3. Discord Webhook & Live Activity Status
		local function isValidWebhook(url)
			if type(url) ~= "string" then
				return false
			end
			url = string.match(url, "^%s*(.-)%s*$") or ""
			return string.find(url, "^https?://.+/api/webhooks/%d+/.+") ~= nil
		end

		local function getPlayerStatsText()
			local lp = Players.LocalPlayer
			if not lp then
				return "N/A"
			end
			local lvl, beli, frags = "?", "?", "?"
			pcall(function()
				local d = lp:FindFirstChild("Data")
				if d then
					if d:FindFirstChild("Level") then
						lvl = tostring(d.Level.Value)
					end
					if d:FindFirstChild("Beli") then
						beli = tostring(d.Beli.Value)
					end
					if d:FindFirstChild("Fragments") then
						frags = tostring(d.Fragments.Value)
					end
				end
			end)
			return string.format("**%s** (`Lv.%s` | Beli: `%s` | Frag: `%s`)", lp.Name, lvl, beli, frags)
		end

		local function processWebhookQueue()
			if State.WebhookSending then
				return
			end
			State.WebhookSending = true
			task.spawn(function()
				while #State.WebhookQueue > 0 and tbl.Running do
					local item = table.remove(State.WebhookQueue, 1)
					local sender = tbl20.Sender()
					if sender and isValidWebhook(item.url) then
						pcall(sender, {
							Url = item.url,
							Method = "POST",
							Headers = { ["Content-Type"] = "application/json" },
							Body = HttpService:JSONEncode(item.payload),
						})
					end
					task.wait(1.2)
				end
				State.WebhookSending = false
			end)
		end

		local function sendDiscordWebhook(titleVI, titleEN, detailVI, detailEN, colorDec, forceSend)
			if not forceSend and not tbl9["Enable Webhook"] then
				return false
			end
			local url = string.match(tostring(tbl9["Webhook URL"] or ""), "^%s*(.-)%s*$")
			if not isValidWebhook(url) then
				return false
			end

			local seaNum = tbl20.Sea()
			local seaStr = (seaNum and seaNum > 0) and ("Sea " .. tostring(seaNum)) or "Unknown Sea"
			local pCount = tostring(#Players:GetPlayers()) .. "/" .. tostring(Players.MaxPlayers)

			local embed = {
				title = L(titleVI, titleEN),
				description = L(detailVI, detailEN),
				color = colorDec or 3447003,
				fields = {
					{
						name = L("👤 Tài khoản", "👤 Account"),
						value = getPlayerStatsText(),
						inline = false,
					},
					{
						name = L("⚡ Trạng thái đang làm", "⚡ Current Activity"),
						value = L(State.CurrentActionVI, State.CurrentActionEN),
						inline = false,
					},
					{
						name = L("📊 Thống kê phiên", "📊 Session Summary"),
						value = string.format(
							"Boss: `%d` | Picked DF: `%d` | Stored DF: `%d` | Random DF: `%d`",
							State.BossKills,
							State.FruitsPicked,
							State.FruitsStored,
							State.FruitsRolled
						),
						inline = false,
					},
					{
						name = L("🌐 Server", "🌐 Server"),
						value = string.format("%s | Players: `%s`\nJobId: `%s`", seaStr, pCount, tostring(game.JobId)),
						inline = false,
					},
				},
				footer = {
					text = "Lootora Hub " .. tostring(tbl.Version) .. " • " .. os.date("%H:%M:%S %d/%m/%Y"),
				},
			}

			table.insert(State.WebhookQueue, {
				url = url,
				payload = {
					username = "Lootora Hub Notifier",
					embeds = { embed },
				},
			})
			processWebhookQueue()
			return true
		end

		local origKill = tbl17.Kill
		tbl17.Kill = function(bossModel, toggleKey)
			local bName = (typeof(bossModel) == "Instance" and bossModel.Name) or "Boss"
			setAction("Đang đánh Boss: " .. bName, "Fighting Boss: " .. bName)
			origKill(bossModel, toggleKey)
			if typeof(bossModel) == "Instance" and (not bossModel.Parent or not tbl13.IsAlive(bossModel)) then
				State.BossKills = State.BossKills + 1
				setAction("Đã đánh hạ Boss: " .. bName, "Defeated Boss: " .. bName)
				if tbl9["Webhook Notify Boss"] then
					sendDiscordWebhook(
						"⚔️ Đã Đánh Hạ Boss!",
						"⚔️ Boss Defeated!",
						"Đã tiêu diệt thành công **" .. bName .. "**!",
						"Successfully defeated **" .. bName .. "**!",
						16744192
					)
				end
			end
		end

		local function monitorEventsAndStatus()
			local map = Workspace:FindFirstChild("Map")
			local jobKey = tostring(game.JobId)

			if map then
				local islands = {
					{ child = "MysticIsland", vi = "🏝️ Đã Tìm Thấy Đảo Bí Ẩn (Mirage Island)!", en = "🏝️ Mirage Island Found!", name = "Mirage Island", color = 65535 },
					{ child = "KitsuneIsland", vi = "🦊 Đã Tìm Thấy Đảo Kitsune!", en = "🦊 Kitsune Island Found!", name = "Kitsune Island", color = 3447003 },
					{ child = "PrehistoricIsland", vi = "🌋 Đã Tìm Thấy Đảo Tiền Sử (Prehistoric)!", en = "🌋 Prehistoric Island Found!", name = "Prehistoric Island", color = 15158332 },
				}
				for _, info in ipairs(islands) do
					local alertId = jobKey .. ":" .. info.child
					if map:FindFirstChild(info.child) and not State.AlertedIslands[alertId] then
						State.AlertedIslands[alertId] = true
						tbl11.Notify("Lootora Hop", L(info.vi, info.en), 6)
						if tbl9["Webhook Notify Islands"] then
							sendDiscordWebhook(
								info.vi,
								info.en,
								"Phát hiện **" .. info.name .. "** đang xuất hiện tại server hiện tại!",
								"Detected **" .. info.name .. "** spawned in the current server!",
								info.color
							)
						end
					end
				end
			end

			local fmKey = jobKey .. ":FullMoon"
			if tbl20.Moon(tbl.FullMoon, true) and not State.AlertedIslands[fmKey] then
				State.AlertedIslands[fmKey] = true
				if tbl9["Webhook Notify Islands"] then
					sendDiscordWebhook(
						"🌕 Server Đang Trăng Tròn (Full Moon)!",
						"🌕 Full Moon Active!",
						"Server hiện tại đang có **Full Moon**!",
						"Current server has **Full Moon** active!",
						16776960
					)
				end
			end

			if not tbl9["Auto Kill Boss"]
				and not tbl9["Auto Kill Boss [HOP]"]
				and not tbl9["Auto Pick Up Fruit"]
				and not tbl9["Auto Hop Fruit"]
				and not tbl9["Auto Ghoul"]
				and not tbl9["Auto Tushita"]
				and not tbl9["Auto True Triple Katana"]
			then
				local fruitsNow = tbl20.FruitNames()
				if #fruitsNow > 0 then
					local joinedF = table.concat(fruitsNow, ", ")
					setAction("Đang treo tại server (Có DF: " .. joinedF .. ")", "Idle in server (Fruits: " .. joinedF .. ")")
				else
					setAction("Đang treo & quét sự kiện trong server", "Standing by & scanning server events")
				end
			end

			if tbl9["Enable Webhook"] and tbl9["Webhook Periodic Status"] then
				if tick() - State.LastStatusWebhookAt >= 180 then
					State.LastStatusWebhookAt = tick()
					local currentFruits = tbl20.FruitNames()
					local fStr = (#currentFruits > 0 and table.concat(currentFruits, ", ")) or L("Không có", "None")
					sendDiscordWebhook(
						"📡 Cập Nhật Trạng Thái Đang Làm",
						"📡 Live Activity Status Update",
						"Trái ác quỷ trên map: **" .. fStr .. "**",
						"Fruits on map: **" .. fStr .. "**",
						5793266
					)
				end
			end
		end

		-- 4. Devil Fruit: Auto Nhặt DF, Auto Store, Auto Random, Hop Server Fruits
		local specialFruitCodes = {
			["Falcon"] = "Bird-Bird: Falcon",
			["Bird: Falcon"] = "Bird-Bird: Falcon",
			["Phoenix"] = "Bird-Bird: Phoenix",
			["Bird: Phoenix"] = "Bird-Bird: Phoenix",
			["Buddha"] = "Human-Human: Buddha",
			["Human: Buddha"] = "Human-Human: Buddha",
			["T-Rex"] = "T-Rex-T-Rex",
			["Trex"] = "T-Rex-T-Rex",
		}

		local function isFruitTool(tool)
			if typeof(tool) ~= "Instance" or not tool:IsA("Tool") then
				return false
			end
			if string.match(tool.Name, "Fruit%s*$") then
				return true
			end
			local orig = tool:GetAttribute("OriginalName")
			if type(orig) == "string" and orig ~= "" then
				return true
			end
			if tool:FindFirstChild("EatRemote") then
				return true
			end
			return false
		end

		local function buildStoreCandidates(tool)
			local list = {}
			local seen = {}
			local function addCode(c)
				if type(c) == "string" and c ~= "" and not seen[c] then
					seen[c] = true
					table.insert(list, c)
				end
			end

			local orig = tool:GetAttribute("OriginalName")
			if type(orig) == "string" and orig ~= "" then
				addCode(orig)
			end

			local base = string.match(tool.Name, "^(.-)%s*Fruit%s*$") or tool.Name
			base = string.match(base, "^%s*(.-)%s*$") or base
			if specialFruitCodes[base] then
				addCode(specialFruitCodes[base])
			end
			if base ~= "" then
				addCode(base .. "-" .. base)
			end
			if base == "Buddha" then
				addCode("Buddha-Buddha")
			elseif base == "Portal" then
				addCode("Door-Door")
			elseif base == "Spirit" then
				addCode("Soul-Soul")
			end
			return list
		end

		local function storeSingleFruitTool(tool)
			if not isFruitTool(tool) then
				return false
			end
			local cooldownUntil = State.UnstoreableUntil[tool]
			if cooldownUntil and tick() < cooldownUntil then
				return false
			end

			local lp = Players.LocalPlayer
			if not lp then
				return false
			end

			local codes = buildStoreCandidates(tool)
			local toolFullName = tool.Name

			for _, code in ipairs(codes) do
				pcall(tbl11.Remote, "StoreFruit", code, tool)
				task.wait(0.15)
				if not tool.Parent or (not tool:IsDescendantOf(lp.Backpack) and (not lp.Character or not tool:IsDescendantOf(lp.Character))) then
					State.FruitsStored = State.FruitsStored + 1
					tbl11.Notify(
						L("Cất Trái Ác Quỷ", "Stored Devil Fruit"),
						L("Đã cất vào kho: ", "Stored in inventory: ") .. toolFullName,
						4
					)
					if tbl9["Webhook Notify Fruit"] then
						sendDiscordWebhook(
							"📦 Đã Store Trái Ác Quỷ!",
							"📦 Devil Fruit Stored!",
							"Đã cất **" .. toolFullName .. "** (`" .. code .. "`) vào kho thành công!",
							"Successfully stored **" .. toolFullName .. "** (`" .. code .. "`) into storage!",
							10181046
						)
					end
					return true
				end
			end

			if lp.Character and tool.Parent == lp.Backpack then
				local hum = lp.Character:FindFirstChildOfClass("Humanoid")
				if hum then
					pcall(hum.EquipTool, hum, tool)
					task.wait(0.15)
					for _, code in ipairs(codes) do
						pcall(tbl11.Remote, "StoreFruit", code, tool)
						task.wait(0.15)
						if not tool.Parent or not tool:IsDescendantOf(lp.Character) then
							State.FruitsStored = State.FruitsStored + 1
							tbl11.Notify(
								L("Cất Trái Ác Quỷ", "Stored Devil Fruit"),
								L("Đã cất vào kho: ", "Stored in inventory: ") .. toolFullName,
								4
							)
							if tbl9["Webhook Notify Fruit"] then
								sendDiscordWebhook(
									"📦 Đã Store Trái Ác Quỷ!",
									"📦 Devil Fruit Stored!",
									"Đã cất **" .. toolFullName .. "** (`" .. code .. "`) vào kho thành công!",
									"Successfully stored **" .. toolFullName .. "** (`" .. code .. "`) into storage!",
									10181046
								)
							end
							return true
						end
					end
					pcall(hum.UnequipTools, hum)
				end
			end

			State.UnstoreableUntil[tool] = tick() + 25
			return false
		end

		local function storeAllInventoryFruits()
			local lp = Players.LocalPlayer
			if not lp then
				return
			end
			local containers = {}
			if lp:FindFirstChild("Backpack") then
				table.insert(containers, lp.Backpack)
			end
			if lp.Character then
				table.insert(containers, lp.Character)
			end
			for _, container in ipairs(containers) do
				for _, child in ipairs(container:GetChildren()) do
					if isFruitTool(child) then
						storeSingleFruitTool(child)
					end
				end
			end
		end

		local function getWorkspaceFruits()
			local found = {}
			for _, obj in ipairs(Workspace:GetChildren()) do
				if tbl20.IsFruit(obj) then
					local handle = obj:FindFirstChild("Handle")
					if handle and handle:IsA("BasePart") then
						table.insert(found, { inst = obj, handle = handle })
					end
				end
			end
			local fruitsFolder = Workspace:FindFirstChild("Fruits")
			if fruitsFolder then
				for _, obj in ipairs(fruitsFolder:GetChildren()) do
					local handle = obj:FindFirstChild("Handle")
					if handle and handle:IsA("BasePart") and not obj:FindFirstChildOfClass("Humanoid") then
						table.insert(found, { inst = obj, handle = handle })
					end
				end
			end
			return found
		end

		local function snapshotPlayerFruits()
			local snap = {}
			local lp = Players.LocalPlayer
			if not lp then
				return snap
			end
			for _, container in ipairs({ lp:FindFirstChild("Backpack"), lp.Character }) do
				if container then
					for _, child in ipairs(container:GetChildren()) do
						if isFruitTool(child) then
							snap[child] = true
						end
					end
				end
			end
			return snap
		end

		local function collectWorkspaceFruit(entry)
			local fruitObj = entry.inst
			local handle = entry.handle
			if not fruitObj or not fruitObj.Parent or not handle or not handle.Parent then
				return false
			end

			local lp = Players.LocalPlayer
			local fLabel = fruitObj.Name
			local origAttr = fruitObj:GetAttribute("OriginalName")
			if type(origAttr) == "string" and origAttr ~= "" and fLabel == "Fruit" then
				fLabel = origAttr .. " (Spawned)"
			end

			setAction("Đang bay tới nhặt Trái Ác Quỷ: " .. fLabel, "Moving to pick up Devil Fruit: " .. fLabel)
			local beforeSnap = snapshotPlayerFruits()

			local startT = tick()
			while tbl.Running
				and (tbl9["Auto Pick Up Fruit"] or tbl9["Auto Hop Fruit"])
				and fruitObj.Parent
				and (fruitObj.Parent == Workspace or fruitObj.Parent.Name == "Fruits")
				and handle.Parent
				and (tick() - startT < 45)
			do
				local hrp = tbl14.GetRoot()
				if hrp then
					local dist = (hrp.Position - handle.Position).Magnitude
					if dist > 45 then
						tbl14.MoveTo(handle.CFrame * CFrame.new(0, 2, 0))
					else
						tbl14.CancelTween()
						pcall(function()
							if lp and lp.Character then
								lp.Character:PivotTo(handle.CFrame * CFrame.new(0, 1.2, 0))
							else
								hrp.CFrame = handle.CFrame * CFrame.new(0, 1.2, 0)
							end
						end)
						if type(firetouchinterest) == "function" then
							pcall(firetouchinterest, hrp, handle, 0)
							pcall(firetouchinterest, hrp, handle, 1)
						end
					end
				end
				task.wait(0.08)
			end

			tbl14.CancelTween()
			task.wait(0.25)

			local pickedNewTool = nil
			if lp then
				for _, container in ipairs({ lp:FindFirstChild("Backpack"), lp.Character }) do
					if container then
						for _, child in ipairs(container:GetChildren()) do
							if isFruitTool(child) and not beforeSnap[child] then
								pickedNewTool = child
								break
							end
						end
					end
					if pickedNewTool then
						break
					end
				end
			end

			if pickedNewTool then
				local realPickedName = pickedNewTool.Name
				State.FruitsPicked = State.FruitsPicked + 1
				tbl11.Notify(
					L("Đã Nhặt Trái Ác Quỷ!", "Devil Fruit Collected!"),
					L("Vừa nhặt được: ", "Picked up: ") .. realPickedName,
					5
				)
				if tbl9["Webhook Notify Fruit"] then
					sendDiscordWebhook(
						"🍎 Đã Nhặt Được Trái Ác Quỷ!",
						"🍎 Devil Fruit Picked Up!",
						"Đã nhặt thành công **" .. realPickedName .. "** trên map!",
						"Successfully picked up **" .. realPickedName .. "** from the map!",
						3066993
					)
				end
				if tbl9["Auto Store Fruit"] or tbl9["Auto Hop Fruit"] then
					storeSingleFruitTool(pickedNewTool)
				end
				return true
			end

			return false
		end

		local function fruitAutoStep()
			if tbl9["Auto Random Fruit"] and (tick() - State.LastRandomAt >= 10) then
				State.LastRandomAt = tick()
				local beforeRoll = snapshotPlayerFruits()
				pcall(tbl11.Remote, "Cousin", "Buy")
				task.wait(0.4)

				local lp = Players.LocalPlayer
				local rolledTool = nil
				if lp then
					for _, container in ipairs({ lp:FindFirstChild("Backpack"), lp.Character }) do
						if container then
							for _, child in ipairs(container:GetChildren()) do
								if isFruitTool(child) and not beforeRoll[child] then
									rolledTool = child
									break
								end
							end
						end
						if rolledTool then
							break
						end
					end
				end

				if rolledTool then
					State.FruitsRolled = State.FruitsRolled + 1
					setAction("Vừa Random được: " .. rolledTool.Name, "Rolled Devil Fruit: " .. rolledTool.Name)
					tbl11.Notify(
						L("Random Trái Ác Quỷ", "Random Devil Fruit"),
						L("Bạn vừa random ra: ", "You rolled: ") .. rolledTool.Name,
						5
					)
					if tbl9["Webhook Notify Fruit"] then
						sendDiscordWebhook(
							"🎲 Đã Random Trái Ác Quỷ!",
							"🎲 Rolled Devil Fruit!",
							"Đã random từ Zioles ra **" .. rolledTool.Name .. "**!",
							"Rolled **" .. rolledTool.Name .. "** from Zioles!",
							15844367
						)
					end
					if tbl9["Auto Store Fruit"] or tbl9["Auto Hop Fruit"] then
						storeSingleFruitTool(rolledTool)
					end
				end
			end

			if tbl9["Auto Pick Up Fruit"] or tbl9["Auto Hop Fruit"] then
				local mapFruits = getWorkspaceFruits()
				if #mapFruits > 0 then
					for _, fEntry in ipairs(mapFruits) do
						if not tbl.Running or (not tbl9["Auto Pick Up Fruit"] and not tbl9["Auto Hop Fruit"]) then
							break
						end
						collectWorkspaceFruit(fEntry)
					end
				end
			end

			if tbl9["Auto Store Fruit"] or tbl9["Auto Hop Fruit"] then
				storeAllInventoryFruits()
			end

			if tbl9["Auto Hop Fruit"] then
				if tick() - State.ServerJoinAt < 2.5 then
					return
				end
				local remaining = getWorkspaceFruits()
				if #remaining == 0 then
					storeAllInventoryFruits()
					local filterKey = tbl9["Filter Fruit"]
					setAction(
						"Không còn DF trên map, đang Hop sang server Fruits...",
						"No fruits left in server, hopping to next Fruit server..."
					)
					tbl16.Hop("Fruit", true, filterKey, true)
				end
			end
		end

		-- 5. Đồng bộ Toggle & Xây dựng Menu mới
		local syncedToggles = {}
		local syncingKey = {}

		local function setConfigAndSync(key, val, extraCallback)
			if syncingKey[key] then
				return
			end
			syncingKey[key] = true
			tbl10.Save(key, val)
			if syncedToggles[key] then
				for _, tObj in ipairs(syncedToggles[key]) do
					pcall(function()
						if type(tObj.Set) == "function" then
							tObj:Set(val)
						elseif type(tObj.SetValue) == "function" then
							tObj:SetValue(val)
						end
					end)
				end
			end
			if type(extraCallback) == "function" then
				pcall(extraCallback, val)
			end
			syncingKey[key] = false
		end

		local function addSyncedToggle(tab, key, viTitle, enTitle, viDesc, enDesc, extraCallback)
			syncedToggles[key] = syncedToggles[key] or {}
			local tObj = tab:Toggle({
				Title = L(viTitle, enTitle),
				Desc = L(viDesc, enDesc),
				Value = tbl9[key] == true,
				Callback = function(val)
					setConfigAndSync(key, val, extraCallback)
				end,
			})
			table.insert(syncedToggles[key], tObj)
			regUI(tObj, viTitle, enTitle, viDesc, enDesc)
			return tObj
		end

		local function onAutoHopFruitChanged(val)
			if val then
				setConfigAndSync("Auto Pick Up Fruit", true)
				setConfigAndSync("Auto Store Fruit", true)
				tbl11.Notify(
					"Auto Hop Fruit",
					L(
						"Đã tự động BẬT Auto Nhặt DF & Auto Store DF!",
						"Automatically ENABLED Auto Pick Up Fruit & Auto Store Fruit!"
					),
					4
				)
			end
		end

		local fruitFilterValues = {
			"All",
			"Kitsune",
			"Dragon",
			"Leopard",
			"Gas",
			"Yeti",
			"Dough",
			"T-Rex",
			"Mammoth",
			"Spirit",
			"Control",
			"Venom",
			"Shadow",
			"Buddha",
			"Portal",
			"Rumble",
			"Blizzard",
			"Phoenix",
			"Sound",
			"Magma",
			"Light",
			"Ice",
			"Fruit",
		}

		tbl18.BuildGeneral = function(win)
			local generalSec = win:Section({ Title = "General Tab", Opened = true })

			local settingsTab = generalSec:Tab({ Title = L("Cài Đặt (Settings)", "Settings"), Icon = "settings" })
			local infoTab = generalSec:Tab({ Title = L("Thông Tin", "Information"), Icon = "info" })
			local tpTab = generalSec:Tab({ Title = L("Dịch Chuyển", "Teleport"), Icon = "map-pin" })
			local farmTab = generalSec:Tab({ Title = L("Farming & DF", "Farming & DF"), Icon = "swords" })

			regUI(settingsTab, "Cài Đặt (Settings)", "Settings")
			regUI(infoTab, "Thông Tin", "Information")
			regUI(tpTab, "Dịch Chuyển", "Teleport")
			regUI(farmTab, "Farming & DF", "Farming & DF")

			-- [Tab 1] Settings trong General
			local langSec = settingsTab:Section({ Title = L("Ngôn Ngữ & Hệ Thống", "Language & System") })
			regUI(langSec, "Ngôn Ngữ & Hệ Thống", "Language & System")

			local langDrop = settingsTab:Dropdown({
				Title = L("Ngôn ngữ / Language", "Language / Ngôn ngữ"),
				Desc = L("Chuyển đổi giao diện Tiếng Việt hoặc Tiếng Anh", "Switch menu between Vietnamese and English"),
				Values = { "Tiếng Việt", "English" },
				Value = tbl9["Language"] or "Tiếng Việt",
				Callback = function(selected)
					if type(selected) == "table" then
						selected = selected[1]
					end
					if selected == "Tiếng Việt" or selected == "English" then
						tbl10.Save("Language", selected)
						refreshLanguageUI()
						tbl11.Notify(
							"Lootora Hop",
							L("Đã chuyển ngôn ngữ sang Tiếng Việt!", "Language switched to English!"),
							3
						)
					end
				end,
			})
			regUI(langDrop, "Ngôn ngữ / Language", "Language / Ngôn ngữ", "Chuyển đổi giao diện Tiếng Việt hoặc Tiếng Anh", "Switch menu between Vietnamese and English")

			tbl18.AutoLoadToggles = {}
			tbl18.AddAutoLoadToggle = function(targetTab)
				local toggleObj
				toggleObj = targetTab:Toggle({
					Title = "Auto Load Script",
					Desc = L(
						"Tự chạy lại script khi hop server (Tắt = hop không hiện script)",
						"Auto re-execute script on server hop (Off = do not load on hop)"
					),
					Value = tbl11.IsAutoLoadEnabled(),
					Callback = function(val)
						if tbl18.SyncingAutoLoad then
							return
						end
						tbl18.SyncingAutoLoad = true
						tbl11.SetAutoLoad(val, false)
						for _, other in ipairs(tbl18.AutoLoadToggles) do
							if other ~= toggleObj and type(other) == "table" then
								pcall(function()
									if type(other.Set) == "function" then
										other:Set(val)
									elseif type(other.SetValue) == "function" then
										other:SetValue(val)
									end
								end)
							end
						end
						tbl18.SyncingAutoLoad = false
					end,
				})
				regUI(
					toggleObj,
					"Auto Load Script",
					"Auto Load Script",
					"Tự chạy lại script khi hop server (Tắt = hop không hiện script)",
					"Auto re-execute script on server hop (Off = do not load on hop)"
				)
				table.insert(tbl18.AutoLoadToggles, toggleObj)
				return toggleObj
			end

			tbl18.AddAutoLoadToggle(settingsTab)

			local whSec = settingsTab:Section({ Title = L("Discord Webhook & Trạng Thái", "Discord Webhook & Live Status") })
			regUI(whSec, "Discord Webhook & Trạng Thái", "Discord Webhook & Live Status")

			tbl18.ActivityStatusPara = settingsTab:Paragraph({
				Title = L("Trạng thái đang làm", "Current Activity Status"),
				Desc = L(State.CurrentActionVI, State.CurrentActionEN),
			})
			regUI(tbl18.ActivityStatusPara, "Trạng thái đang làm", "Current Activity Status")

			local webhookInputObj = nil
			local inputCfg = {
				Title = "Discord Webhook URL",
				Desc = L("Dán link Webhook Discord để nhận thông báo", "Paste your Discord Webhook URL here"),
				Value = tbl9["Webhook URL"] or "",
				Placeholder = "https://discord.com/api/webhooks/...",
				Callback = function(txt)
					if type(txt) == "string" then
						local trimmed = string.match(txt, "^%s*(.-)%s*$") or ""
						tbl10.Save("Webhook URL", trimmed)
					end
				end,
			}
			pcall(function()
				if type(settingsTab.Input) == "function" then
					webhookInputObj = settingsTab:Input(inputCfg)
				elseif type(settingsTab.TextBox) == "function" then
					webhookInputObj = settingsTab:TextBox(inputCfg)
				end
			end)
			regUI(webhookInputObj, "Discord Webhook URL", "Discord Webhook URL", "Dán link Webhook Discord để nhận thông báo", "Paste your Discord Webhook URL here")

			local pasteBtn = settingsTab:Button({
				Title = L("Dán Webhook từ Clipboard", "Paste Webhook from Clipboard"),
				Desc = L("Tự lấy link Webhook bạn đã copy trong bộ nhớ tạm", "Read Webhook URL directly from clipboard"),
				Callback = function()
					local getClip = getclipboard or fromclipboard or (Clipboard and Clipboard.get)
					if type(getClip) == "function" then
						local ok, clipTxt = pcall(getClip)
						if ok and type(clipTxt) == "string" and isValidWebhook(clipTxt) then
							local trimmed = string.match(clipTxt, "^%s*(.-)%s*$")
							tbl10.Save("Webhook URL", trimmed)
							pcall(function()
								if webhookInputObj and type(webhookInputObj.Set) == "function" then
									webhookInputObj:Set(trimmed)
								elseif webhookInputObj and type(webhookInputObj.SetValue) == "function" then
									webhookInputObj:SetValue(trimmed)
								end
							end)
							tbl11.Notify("Webhook", L("Đã gắn Webhook từ Clipboard thành công!", "Webhook URL pasted from clipboard!"), 4)
						else
							tbl11.Notify("Webhook", L("Clipboard không chứa link Discord Webhook hợp lệ!", "Clipboard does not contain a valid Discord Webhook URL!"), 4)
						end
					else
						tbl11.Notify("Webhook", L("Executor không hỗ trợ đọc Clipboard, hãy nhập vào ô trên!", "Executor does not support reading clipboard, type in the box above!"), 4)
					end
				end,
			})
			regUI(pasteBtn, "Dán Webhook từ Clipboard", "Paste Webhook from Clipboard", "Tự lấy link Webhook bạn đã copy trong bộ nhớ tạm", "Read Webhook URL directly from clipboard")

			addSyncedToggle(
				settingsTab,
				"Enable Webhook",
				"Bật Thông Báo Discord Webhook",
				"Enable Discord Webhook",
				"Gửi thông báo về Discord khi chạy script",
				"Send status and event alerts to Discord"
			)
			addSyncedToggle(
				settingsTab,
				"Webhook Periodic Status",
				"Báo Cáo Status Đang Làm (Mỗi 3 Phút)",
				"Periodic Activity Status (Every 3m)",
				"Tự gửi trạng thái đang làm & thống kê tài khoản về Discord",
				"Send current task & session stats periodically"
			)
			addSyncedToggle(
				settingsTab,
				"Webhook Notify Islands",
				"Thông Báo Mirage / Đảo Hiếm / Full Moon",
				"Notify Mirage / Rare Islands / Full Moon",
				"Báo ngay khi tìm thấy Mirage Island, Kitsune, Prehistoric, Full Moon",
				"Alert when Mirage, Kitsune, Prehistoric, or Full Moon is found"
			)
			addSyncedToggle(
				settingsTab,
				"Webhook Notify Boss",
				"Thông Báo Khi Đã Đánh Hạ Boss",
				"Notify Boss Defeated",
				"Báo về Discord mỗi khi tiêu diệt xong Boss",
				"Alert on Discord whenever a Boss is defeated"
			)
			addSyncedToggle(
				settingsTab,
				"Webhook Notify Fruit",
				"Thông Báo Nhặt / Random / Store Trái Ác Quỷ",
				"Notify Devil Fruit Picked / Rolled / Stored",
				"Báo ngay tên Trái Ác Quỷ vừa nhặt, random hoặc cất vào kho",
				"Alert whenever a Devil Fruit is picked up, rolled, or stored"
			)

			local testWhBtn = settingsTab:Button({
				Title = L("Gửi Thử Webhook (Test)", "Send Test Webhook"),
				Desc = L("Kiểm tra kết nối Webhook và gửi trạng thái hiện tại", "Verify Webhook URL and send current status embed"),
				Callback = function()
					local okSend = sendDiscordWebhook(
						"✅ Kết Nối Lootora Webhook Thành Công!",
						"✅ Lootora Webhook Connected!",
						"Hệ thống thông báo Mirage, Boss, Trái Ác Quỷ và Trạng Thái Đang Làm đã sẵn sàng.",
						"Mirage, Boss, Devil Fruit, and Live Activity notifications are ready.",
						3066993,
						true
					)
					if okSend then
						tbl11.Notify("Webhook", L("Đã gửi tin nhắn test về Discord!", "Test embed sent to Discord!"), 4)
					else
						tbl11.Notify("Webhook", L("Link Webhook chưa hợp lệ! Hãy kiểm tra lại.", "Invalid Webhook URL! Please check again."), 4)
					end
				end,
			})
			regUI(testWhBtn, "Gửi Thử Webhook (Test)", "Send Test Webhook", "Kiểm tra kết nối Webhook và gửi trạng thái hiện tại", "Verify Webhook URL and send current status embed")

			-- [Tab 2] Information
			infoTab:Paragraph({
				Title = "Lootora Hop",
				Desc = "Created by: Lootora\nDiscord: https://discord.gg/bwZ5H67KSv",
			})
			infoTab:Code({ Title = "Discord Invite", Code = "https://discord.gg/bwZ5H67KSv" })

			local copyBtn = infoTab:Button({
				Title = L("Copy Link Discord", "Copy Discord Link"),
				Desc = "https://discord.gg/bwZ5H67KSv",
				Callback = function()
					local clip = setclipboard or toclipboard or (Clipboard and Clipboard.set)
					if type(clip) == "function" then
						pcall(clip, "https://discord.gg/bwZ5H67KSv")
						tbl11.Notify("Lootora Hop", L("Đã copy link Discord!", "Copied Discord invite link!"), 4)
					else
						tbl11.Notify("Lootora Hop", L("Executor không hỗ trợ copy clipboard!", "Clipboard not supported!"), 4)
					end
				end,
			})
			regUI(copyBtn, "Copy Link Discord", "Copy Discord Link")

			tbl18.AddAutoLoadToggle(infoTab)

			infoTab:Code({
				Title = "Infinite Yield",
				Code = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/edgeiy/infiniteyield/master/source"))()',
			})

			local finderSec = infoTab:Section({ Title = L("Server Finder (Đã mở khóa No-Prem)", "Server Finder (No-Prem Unlocked)") })
			regUI(finderSec, "Server Finder (Đã mở khóa No-Prem)", "Server Finder (No-Prem Unlocked)")

			tbl18.FinderStatus = infoTab:Paragraph({
				Title = L("Trạng thái Finder", "Finder Status"),
				Desc = tbl20.ReportText(),
			})
			regUI(tbl18.FinderStatus, "Trạng thái Finder", "Finder Status")

			infoTab:Section({ Title = "Status Boss" })
			tbl18.BossStatus = infoTab:Paragraph({
				Title = "Boss Check",
				Desc = tbl13.StatusText(),
			})

			-- [Tab 3] Teleport
			for _, travel in ipairs(tbl.Travels) do
				tpTab:Button({
					Title = travel.Title,
					Desc = travel.Desc,
					Callback = function()
						tbl11.ArmAutoLoad()
						tbl11.Remote(travel.Remote)
					end,
				})
			end

			-- [Tab 4] Farming & Devil Fruit
			local dfSec = farmTab:Section({ Title = L("Trái Ác Quỷ (Devil Fruit & Hop)", "Devil Fruit (Collect, Random & Hop)") })
			regUI(dfSec, "Trái Ác Quỷ (Devil Fruit & Hop)", "Devil Fruit (Collect, Random & Hop)")

			addSyncedToggle(
				farmTab,
				"Auto Pick Up Fruit",
				"Auto Nhặt Trái Ác Quỷ (Pick Up DF)",
				"Auto Pick Up Devil Fruit",
				"Tự dịch chuyển tới mọi Trái Ác Quỷ trên map để nhặt",
				"Teleport accurately to pick up any spawned/dropped Devil Fruit"
			)
			addSyncedToggle(
				farmTab,
				"Auto Store Fruit",
				"Auto Store DF (Cất DF Nhặt / Random)",
				"Auto Store Devil Fruit",
				"Tự động cất mọi Trái Ác Quỷ đang có trong túi vào kho",
				"Automatically store picked up or randomized fruits into inventory"
			)
			addSyncedToggle(
				farmTab,
				"Auto Random Fruit",
				"Auto Random Trái Ác Quỷ (Zioles)",
				"Auto Random Devil Fruit (Zioles)",
				"Tự động mua Random DF từ xa mỗi khi hồi thời gian",
				"Automatically roll random Devil Fruit via Cousin remote"
			)
			addSyncedToggle(
				farmTab,
				"Auto Hop Fruit",
				"Auto Hop Fruits (Nhặt + Store + Đổi Server)",
				"Auto Hop Fruits (Collect + Store + Hop)",
				"Tự bật Nhặt & Store, hết trái trên map sẽ hop ngay sang server có DF",
				"Auto-enables Pickup & Store, then hops to next Fruit server once cleared",
				onAutoHopFruitChanged
			)

			local bossSec = farmTab:Section({ Title = L("Săn Boss (Boss Farming)", "Boss Farming") })
			regUI(bossSec, "Săn Boss (Boss Farming)", "Boss Farming")

			local toolDrop = farmTab:Dropdown({
				Title = "Select Tool",
				Desc = L("Vũ khí dùng để đánh (mặc định Melee)", "Weapon type used for combat (default Melee)"),
				Values = tbl.ToolTypes,
				Value = tbl9["Select Tool"] or "Melee",
				Callback = function(v)
					if type(v) == "table" then
						v = v[1]
					end
					if type(v) == "string" then
						tbl10.Save("Select Tool", v)
					end
				end,
			})
			regUI(toolDrop, "Select Tool", "Select Tool", "Vũ khí dùng để đánh (mặc định Melee)", "Weapon type used for combat (default Melee)")

			local bossDrop = farmTab:Dropdown({
				Title = "Select Boss",
				Desc = L("Chọn Boss muốn đánh / hop tới", "Select Boss to farm / hop"),
				Values = tbl.SelectableBosses,
				Value = tbl9["Select Boss"] or tbl.SelectableBosses[1],
				Callback = function(v)
					if type(v) == "table" then
						v = v[1]
					end
					if type(v) == "string" then
						tbl10.Save("Select Boss", v)
					end
				end,
			})
			regUI(bossDrop, "Select Boss", "Select Boss", "Chọn Boss muốn đánh / hop tới", "Select Boss to farm / hop")

			tbl18.AddAutoLoadToggle(farmTab)
			addSyncedToggle(farmTab, "Auto Kill Boss", "Auto Kill Boss", "Auto Kill Boss", "Tự bay tới và đánh Boss đã chọn", "Fly to and kill selected Boss")
			addSyncedToggle(farmTab, "Auto Kill Boss [HOP]", "Auto Kill Boss [HOP]", "Auto Kill Boss [HOP]", "Không có Boss thì tự hop sang server có Boss", "Hop to a server with selected Boss if not spawned")
			addSyncedToggle(
				farmTab,
				"Stop when have legendary items",
				"Dừng Hop Khi Có Vật Phẩm Hiếm",
				"Stop Hop On Legendary Items",
				"Dừng hop khi có God's Chalice / Fist Of Darkness / Hellfire Torch",
				"Stop hopping when holding Chalice / Fist Of Darkness / Hellfire Torch"
			)
			addSyncedToggle(farmTab, "Auto Buy Legendary Sword", "Auto Mua Kiếm Huyền Thoại", "Auto Buy Legendary Sword", "Tự mua kiếm huyền thoại khi gặp lái buôn (Sea 2)", "Automatically buy legendary sword from dealer (Sea 2)")

			farmTab:Section({ Title = "Item" })
			addSyncedToggle(farmTab, "Auto Tushita", "Auto Tushita", "Auto Tushita", "Mở cửa Tushita + đánh Longma", "Open Tushita door & defeat Longma")
			addSyncedToggle(farmTab, "Auto Tushita [HOP]", "Auto Tushita [HOP]", "Auto Tushita [HOP]", "Hop tìm rip_indra để mở cửa Tushita", "Hop for rip_indra to unlock Tushita")
			addSyncedToggle(farmTab, "Auto True Triple Katana", "Auto True Triple Katana", "Auto True Triple Katana", "Mua + cày mastery 3 kiếm rồi đổi TTK", "Collect & master 3 legendary swords for TTK")

			farmTab:Section({ Title = "Race" })
			addSyncedToggle(farmTab, "Auto Ghoul", "Auto Ghoul", "Auto Ghoul", "Hop Cursed Captain lấy Hellfire Torch, đổi tộc Ghoul (Sea 2)", "Farm Hellfire Torch & unlock Ghoul race (Sea 2)")
		end

		tbl18.BuildHop = function(win)
			local hopSec = win:Section({ Title = "Hop Tab", Opened = true })

			for _, tabEntry in ipairs(tbl.HopTabs) do
				tabEntry.Tab = hopSec:Tab({
					Title = tabEntry.Title,
					Icon = tabEntry.Icon or "server",
				})
				tbl16.Buttons[tabEntry.Title] = {}

				if tabEntry.Api == "Fruit" then
					local fHopSec = tabEntry.Tab:Section({
						Title = L("Tự Động Hop & Nhặt Fruits", "Auto Fruit Server Hop & Collect"),
					})
					regUI(fHopSec, "Tự Động Hop & Nhặt Fruits", "Auto Fruit Server Hop & Collect")

					addSyncedToggle(
						tabEntry.Tab,
						"Auto Hop Fruit",
						"Auto Hop Theo Các Server Fruits",
						"Auto Hop Fruit Servers",
						"Tự bật Auto Nhặt + Store DF và nhảy liên tục qua các server có Fruit",
						"Auto-enables Pick Up + Store and hops across Fruit servers",
						onAutoHopFruitChanged
					)
					addSyncedToggle(
						tabEntry.Tab,
						"Auto Pick Up Fruit",
						"Auto Nhặt Fruits",
						"Auto Pick Up Fruits",
						"Tự bay tới vị trí Trái Ác Quỷ để nhặt ngay khi vào server",
						"Automatically teleport to fruit positions and collect them"
					)
					addSyncedToggle(
						tabEntry.Tab,
						"Auto Store Fruit",
						"Auto Store Fruits",
						"Auto Store Fruits",
						"Tự cất Trái Ác Quỷ vừa nhặt vào kho",
						"Automatically store collected fruits into inventory"
					)

					local filterDrop = tabEntry.Tab:Dropdown({
						Title = L("Lọc Trái Khi Hop (Filter Fruit)", "Filter Fruit Server"),
						Desc = L("Chọn 'All' để hop mọi server có DF, hoặc chọn tên trái cụ thể", "Select 'All' for any fruit server, or filter by specific fruit"),
						Values = fruitFilterValues,
						Value = tbl9["Filter Fruit"] or "All",
						Callback = function(v)
							if type(v) == "table" then
								v = v[1]
							end
							if type(v) == "string" then
								tbl10.Save("Filter Fruit", v)
							end
						end,
					})
					regUI(filterDrop, "Lọc Trái Khi Hop (Filter Fruit)", "Filter Fruit Server", "Chọn 'All' để hop mọi server có DF, hoặc chọn tên trái cụ thể", "Select 'All' for any fruit server, or filter by specific fruit")

					local hopNowBtn = tabEntry.Tab:Button({
						Title = L("⚡ Hop Ngay Sang Server Fruit Tiếp Theo", "⚡ Hop Next Fruit Server Now"),
						Desc = L("Tìm và vào ngay server có Fruit mới nhất (không cần Prem)", "Instantly join the best available Fruit server (No-Prem)"),
						Callback = function()
							task.spawn(function()
								tbl16.Hop("Fruit", true, tbl9["Filter Fruit"], true)
							end)
						end,
					})
					regUI(hopNowBtn, "⚡ Hop Ngay Sang Server Fruit Tiếp Theo", "⚡ Hop Next Fruit Server Now", "Tìm và vào ngay server có Fruit mới nhất (không cần Prem)", "Instantly join the best available Fruit server (No-Prem)")

					local listSec = tabEntry.Tab:Section({
						Title = L("Danh Sách Server Fruits", "Fruit Server List"),
					})
					regUI(listSec, "Danh Sách Server Fruits", "Fruit Server List")
				else
					local quickHopBtn = tabEntry.Tab:Button({
						Title = L("⚡ Hop Nhanh " .. tabEntry.Title, "⚡ Quick Hop " .. tabEntry.Title),
						Desc = L("Vào thẳng server " .. tabEntry.Title .. " khả dụng không cần Prem", "Instantly hop to an available " .. tabEntry.Title .. " server (No-Prem)"),
						Callback = function()
							task.spawn(function()
								tbl16.Hop(tabEntry.Api, true, nil, false)
							end)
						end,
					})
					regUI(quickHopBtn, "⚡ Hop Nhanh " .. tabEntry.Title, "⚡ Quick Hop " .. tabEntry.Title, "Vào thẳng server " .. tabEntry.Title .. " khả dụng không cần Prem", "Instantly hop to an available " .. tabEntry.Title .. " server (No-Prem)")
				end

				local refBtn = tabEntry.Tab:Button({
					Title = L("Làm Mới Danh Sách (Refresh List)", "Refresh List"),
					Desc = L(
						"Tìm server " .. tabEntry.Title .. " (server mới nhất ở trên, server đầy ở cuối)",
						"Fetch " .. tabEntry.Title .. " servers (newest on top, full at bottom)"
					),
					Callback = function()
						task.spawn(tbl16.Refresh, tabEntry)
					end,
				})
				regUI(
					refBtn,
					"Làm Mới Danh Sách (Refresh List)",
					"Refresh List",
					"Tìm server " .. tabEntry.Title .. " (server mới nhất ở trên, server đầy ở cuối)",
					"Fetch " .. tabEntry.Title .. " servers (newest on top, full at bottom)"
				)
			end
		end

		if tbl9["Auto Hop Fruit"] then
			tbl9["Auto Pick Up Fruit"] = true
			tbl9["Auto Store Fruit"] = true
		end

		tbl17.Run(fruitAutoStep, 0.35)
		tbl17.Run(monitorEventsAndStatus, 1.5)
	end

		tbl11.UI = loadstring(game:HttpGet(tbl.UiUrl))()
		__ApplyLootoraEnhancements()
		tbl18.Build()
		getgenv().NightHubHopStop = getgenv().LootoraHopStop
		Players.LocalPlayer.OnTeleport:Connect(tbl11.QueueOnTeleport)
		task.spawn(tbl14.LoadMap)
		tbl17.Run(tbl17.BossStep)
		tbl17.Run(tbl17.GhoulStep)
		tbl17.Run(tbl17.TushitaStep)
		tbl17.Run(tbl17.TripleKatanaStep)
		tbl17.Run(tbl17.LegendarySwordStep)
		tbl17.Run(tbl15.Attack, 0.03)
		tbl17.Run(tbl14.Release, 0.5)

		tbl17.Run(function()
			tbl18.BossStatus:SetDesc(tbl13.StatusText())
			tbl18.FinderStatus:SetDesc(tbl20.ReportText())
		end, 1)

		task.delay(5, function()
			tbl17.Run(tbl20.Report, 5)
		end)

		return
	end

	warn("[Lootora Hop] Missing Http Request")
	return
end
