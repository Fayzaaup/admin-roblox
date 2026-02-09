-- =========================
-- ORION LIB
-- =========================
local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Orion/main/source"))()

-- =========================
-- WINDOW
-- =========================
local Window = OrionLib:MakeWindow({
	Name = "Multi Game Admin Panel",
	HidePremium = false,
	SaveConfig = true,
	ConfigFolder = "MultiGameAdmin"
})

-- =========================
-- STATE
-- =========================
local SelectedGame = "None"
local PendingScript = nil
local Loaded = {}

-- =========================
-- SCRIPT DATA
-- =========================
local GameScripts = {
	["Fish It"] = {
		["ChloeX"] = "https://raw.githubusercontent.com/MajestySkie/Chloe-X/main/Main/ChloeX",
		["Lynx Hub"] = "https://raw.githubusercontent.com/4LynxX/Lynx/refs/heads/main/NewGuiLynx.lua",
		["MengHub"] = "https://menghub.dannnnbiasalah.workers.dev/",
		["Nich Hub"] = "https://lua.cloudlabx.online/scripts/nich_hub_102.NiCH"
	}
}

-- =========================
-- FUNCTIONS
-- =========================
local function ExecuteScript(name, url)
	if Loaded[name] then
		OrionLib:MakeNotification({
			Name = "Info",
			Content = name .. " sudah di-load",
			Time = 3
		})
		return
	end

	local success = pcall(function()
		loadstring(game:HttpGet(url))()
	end)

	if success then
		Loaded[name] = true
		OrionLib:MakeNotification({
			Name = "Success",
			Content = name .. " berhasil di-load",
			Time = 3
		})
	else
		OrionLib:MakeNotification({
			Name = "Error",
			Content = name .. " gagal dijalankan",
			Time = 3
		})
	end
end

-- =========================
-- TAB : GAME SELECT
-- =========================
local GameTab = Window:MakeTab({
	Name = "Game Select",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})

GameTab:AddDropdown({
	Name = "Pilih Game",
	Default = "None",
	Options = {
		"Fish It",
		"FishCH (Coming Soon)",
		"Mount (Coming Soon)"
	},
	Callback = function(Value)
		SelectedGame = Value
	end
})

-- =========================
-- TAB : SCRIPT HUB
-- =========================
local ScriptTab = Window:MakeTab({
	Name = "Script Hub",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})

-- BUTTON FISH IT
for name, url in pairs(GameScripts["Fish It"]) do
	ScriptTab:AddButton({
		Name = "Fish It | " .. name,
		Callback = function()
			if SelectedGame ~= "Fish It" then
				OrionLib:MakeNotification({
					Name = "Warning",
					Content = "Pilih game Fish It terlebih dahulu",
					Time = 3
				})
				return
			end

			PendingScript = {name = name, url = url}

			OrionLib:MakeNotification({
				Name = "Permission",
				Content = "Siap menjalankan "..name.."? Buka tab Confirm",
				Time = 4
			})
		end
	})
end

-- COMING SOON BUTTON
ScriptTab:AddButton({
	Name = "FishCH | Coming Soon",
	Callback = function()
		OrionLib:MakeNotification({
			Name = "Coming Soon",
			Content = "FishCH belum tersedia",
			Time = 3
		})
	end
})

ScriptTab:AddButton({
	Name = "Mount | Coming Soon",
	Callback = function()
		OrionLib:MakeNotification({
			Name = "Coming Soon",
			Content = "Mount belum tersedia",
			Time = 3
		})
	end
})

-- =========================
-- TAB : CONFIRM EXECUTE
-- =========================
local ConfirmTab = Window:MakeTab({
	Name = "Confirm",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})

ConfirmTab:AddButton({
	Name = "✅ LANJUTKAN EXECUTE",
	Callback = function()
		if not PendingScript then
			OrionLib:MakeNotification({
				Name = "Info",
				Content = "Tidak ada script yang dipilih",
				Time = 3
			})
			return
		end

		ExecuteScript(PendingScript.name, PendingScript.url)
		PendingScript = nil
	end
})

ConfirmTab:AddButton({
	Name = "❌ BATAL",
	Callback = function()
		PendingScript = nil
		OrionLib:MakeNotification({
			Name = "Canceled",
			Content = "Eksekusi dibatalkan",
			Time = 3
		})
	end
})

-- =========================
-- INIT
-- =========================
OrionLib:Init()
