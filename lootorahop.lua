-- ============================================================================
-- TzuanLogEnv (.lph) Luraph Deobfuscator — Luraph v15.2 (devirt + luaclean)
-- Discord https://discord.com/invite/usv255Pw4t
-- Time: 364886.25 ms | Strings: 464 | URLs: 6 | Webhooks: 0
-- ============================================================================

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
		local flag = false

		while not flag do
			tbl11.UI:Notify({
				Title = arg,
				Content = tostring(arg2),
				Icon = tbl.NotifyIcon,
				IconThemed = true,
				Duration = arg3 or 5,
			})

			flag = true
		end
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

	tbl11.ArmAutoLoad = function()
		if tbl9["Auto Execute Script"] == false then
			return
		end
		if tbl11.Queued then
			return
		end
		if type(qot_fn) ~= "function" then
			return
		end
		local loader = (type(getgenv) == "function" and type(getgenv().LootoraHopLoader) == "string" and getgenv().LootoraHopLoader ~= "" and getgenv().LootoraHopLoader)
			or LOOTORA_HOP_LOADER
		tbl11.Queued = true
		pcall(qot_fn, loader)
	end

	tbl11.QueueOnTeleport = function(arg)
		if arg and arg ~= Enum.TeleportState.Started then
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

				v67[str](travel.Remote)
			end

			n18 = bit32.bxor(n18, n15 - 1681004318)
			tbl21.Callback = callback
			button(v66, tbl21)

			v62 = v66
		end

		tbl18.Dropdown(v59, "Select Tool", "Vũ khí dùng để đánh (mặc định Melee)", tbl.ToolTypes)
		tbl18.Dropdown(v59, "Select Boss", "Boss muốn đánh / hop tới", tbl.SelectableBosses)
		tbl18.Toggle(v59, "Auto Execute Script", "Tự chạy lại script sau khi đổi server")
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

	tbl18.GetBackgroundAsset = function()
		local folder = "LootoraHop"
		local path = folder .. "/background_v1.jpg"
		local customAsset = getcustomasset or getsynasset
		if type(customAsset) ~= "function" or type(writefile) ~= "function" then
			return nil
		end
		local ok, asset = pcall(function()
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(folder) then
				makefolder(folder)
			end
			if type(isfile) ~= "function" or not isfile(path) then
				local dec = (crypt and crypt.base64decode)
					or (crypt and crypt.base64 and crypt.base64.decode)
					or base64_decode
					or base64decode
				local raw
				if type(dec) == "function" then
					raw = dec(LOOTORA_BG_B64)
				else
					local b = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
					local clean = string.gsub(LOOTORA_BG_B64, "[^" .. b .. "=]", "")
					raw = (clean:gsub(".", function(x)
						if x == "=" then return "" end
						local r, f = "", (b:find(x) - 1)
						for i = 6, 1, -1 do
							r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0")
						end
						return r
					end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(x)
						if #x ~= 8 then return "" end
						local c = 0
						for i = 1, 8 do
							c = c + (x:sub(i, i) == "1" and 2 ^ (8 - i) or 0)
						end
						return string.char(c)
					end))
				end
				writefile(path, raw)
			end
			return customAsset(path)
		end)
		if ok and type(asset) == "string" and asset ~= "" then
			return asset
		end
		return nil
	end

	tbl18.ApplyCustomBackground = function(win, asset)
		if not asset then
			return
		end
		pcall(function()
			if type(win) == "table" and type(win.SetBackgroundImage) == "function" then
				win:SetBackgroundImage(asset)
			end
		end)
		task.defer(function()
			pcall(function()
				local roots = {}
				if type(gethui) == "function" then
					table.insert(roots, gethui())
				end
				table.insert(roots, game:GetService("CoreGui"))
				if Players.LocalPlayer then
					table.insert(roots, Players.LocalPlayer:FindFirstChild("PlayerGui"))
				end

				local targetFrame = nil
				local bestArea = 0
				for _, root in ipairs(roots) do
					for _, gui in ipairs(root:GetChildren()) do
						if gui:IsA("ScreenGui") then
							local hasTitle = false
							for _, d in ipairs(gui:GetDescendants()) do
								if (d:IsA("TextLabel") or d:IsA("TextButton")) and type(d.Text) == "string" and string.find(d.Text, "Lootora Hop", 1, true) then
									hasTitle = true
									break
								end
							end
							if hasTitle then
								for _, d in ipairs(gui:GetDescendants()) do
									if (d:IsA("ImageLabel") or d:IsA("ImageButton")) and (string.find(string.lower(d.Name), "background") or d.Image == asset) then
										d.Image = asset
										d.ImageTransparency = 0.25
										d.ScaleType = Enum.ScaleType.Crop
										d.Visible = true
										return
									end
									if (d:IsA("Frame") or d:IsA("CanvasGroup")) and d.Visible then
										local sz = d.AbsoluteSize
										local area = sz.X * sz.Y
										if sz.X >= 420 and sz.X <= 750 and sz.Y >= 360 and sz.Y <= 680 and area > bestArea then
											bestArea = area
											targetFrame = d
										end
									end
								end
							end
						end
					end
				end

				if targetFrame and not targetFrame:FindFirstChild("LootoraCustomBG") then
					if targetFrame.BackgroundTransparency < 0.2 then
						targetFrame.BackgroundTransparency = 0.25
					end
					local bg = Instance.new("ImageLabel")
					bg.Name = "LootoraCustomBG"
					bg.Size = UDim2.fromScale(1, 1)
					bg.Position = UDim2.fromScale(0, 0)
					bg.BackgroundTransparency = 1
					bg.Image = asset
					bg.ImageTransparency = 0.28
					bg.ScaleType = Enum.ScaleType.Crop
					bg.ZIndex = math.max(0, targetFrame.ZIndex)
					local corner = targetFrame:FindFirstChildOfClass("UICorner")
					if corner then
						corner:Clone().Parent = bg
					end
					bg.Parent = targetFrame
				end
			end)
		end)
	end

	tbl18.Build = function()
		local bgAsset = tbl18.GetBackgroundAsset()
		local ui = tbl11.UI
		local createWindow = ui.CreateWindow
		local tbl21 = {}
		tbl21.Title = "Lootora Hop " .. tbl.Version
		tbl21.Icon = "rbxassetid://117874257607161"
		tbl21.IconThemed = true
		tbl21.IconSize = 40
		tbl21.Author = "Created by Lootora | discord.gg/bwZ5H67KSv"
		tbl21.Folder = "LootoraHop"
		tbl21.Size = UDim2.new(0, 500, 0, 460)
		tbl21.Transparent = true
		tbl21.Theme = "Dark"
		tbl21.SideBarWidth = 200
		tbl21.ScrollBarEnabled = true
		tbl21.Debug = false
		if bgAsset then
			tbl21.Background = bgAsset
			tbl21.BackgroundImageTransparency = 0.28
		end
		local v62 = createWindow(ui, tbl21)
		v62:SetToggleKey(Enum.KeyCode.RightControl)
		tbl18.BuildGeneral(v62)
		tbl18.BuildHop(v62)
		v62:SelectTab(1)
		tbl18.ApplyCustomBackground(v62, bgAsset)
		tbl18.Window = v62
	end

	if type(getgenv().LootoraHopStop) == "function" then
		pcall(getgenv().LootoraHopStop)
	end
	if type(getgenv().NightHubHopStop) == "function" then
		pcall(getgenv().NightHubHopStop)
	end

	getgenv().LootoraHopStop = function()
		local n15 = 1
		local flag = false

		while not flag do
			if n15 <= 1 then
				tbl.Running = false
				tbl14.CancelTween()

				if tbl18.Window then
					n15 = 2
					flag = false
				else
					n15 = 0
					flag = true
				end

				continue
			else
				pcall(tbl18.Window.Destroy, tbl18.Window)
				n15 = 0
			end

			flag = true
		end
	end

	if tbl20.Sender() then
		tbl11.JoinTeam()
		local readJson = tbl10.ReadJson
		local configFolder = tbl.ConfigFolder

		tbl9 = readJson(configFolder .. "/" .. Players.LocalPlayer.Name .. "-Config.json") or {}
		if tbl9["Auto Execute Script"] == nil then
			tbl9["Auto Execute Script"] = true
		end
		local v61 = tbl10.ReadJson(tbl.BlacklistFile)
		local str, tbl21

		if v61 then
			str = "JobIds"
			tbl21 = v61
		else
			str = "JobIds"
			tbl21 = {}
		end

		tbl10[str] = tbl21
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
		tbl11.UI = loadstring(game:HttpGet(tbl.UiUrl))()
		tbl18.Build()
		getgenv().NightHubHopStop = getgenv().LootoraHopStop
		Players.LocalPlayer.OnTeleport:Connect(tbl11.QueueOnTeleport)
		tbl11.ArmAutoLoad()
		task.spawn(tbl14.LoadMap)
		tbl17.Run(tbl17.BossStep)
		tbl17.Run(tbl17.GhoulStep)
		tbl17.Run(tbl17.TushitaStep)
		tbl17.Run(tbl17.TripleKatanaStep)
		tbl17.Run(tbl17.LegendarySwordStep)
		tbl17.Run(tbl15.Attack, 0.03)
		tbl17.Run(tbl14.Release, 0.5)

		tbl17.Run(function()
			local flag = false

			while not flag do
				tbl18.BossStatus:SetDesc(tbl13.StatusText())
				tbl18.FinderStatus:SetDesc(tbl20.ReportText())
				flag = true
			end
		end, 1)

		task.delay(5, function()
			local flag = false

			while not flag do
				tbl17.Run(tbl20.Report, 5)
				flag = true
			end
		end)

		return
	end

	warn("[Lootora Hop] Missing Http Request")
	return
end
