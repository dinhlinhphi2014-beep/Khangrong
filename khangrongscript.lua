-- Script Giao Diện Menu Khang Rồng VIP V8 (Đầy đủ chức năng + Cài đặt đổi màu giao diện)
-- Tác giả: Rukacayacc (Youtube: Rukamatacc | Tiktok: Macarongcodoc)

local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local LOCAL_LOGO_NAME = "khangrong.png"
local LOGO_IMAGE_URL = "https://raw.githubusercontent.com/dinhlinhphi2014-beep/Khangrong/main/khangrong.png"
local ROBLOX_LOGO_ID = "103957796402707"

local function isFn(fn)
	return type(fn) == "function"
end

pcall(function()
	if CoreGui:FindFirstChild("KhangRongMenuV8") then
		CoreGui.KhangRongMenuV8:Destroy()
	end
	if SoundService:FindFirstChild("KhangRongMusicV8") then
		SoundService.KhangRongMusicV8:Destroy()
	end
end)

local TrackList = {
	{ Name = "[Việt] Tinh Vệ (Bản Cũ)", ID = "120948854046067" },
	{ Name = "[Việt] Vetinh", ID = "139747933972576" },
	{ Name = "[Việt] tinhve", ID = "134140709844049" },
	{ Name = "[Việt] Ai Đưa Em Về", ID = "81287053410837" },
	{ Name = "[Việt] See Tình", ID = "121242950842428" },
	{ Name = "[Việt] Anh Tuyển Bạn Gái", ID = "139968910103444" },
	{ Name = "[Việt] Trả Cho Anh", ID = "71214605813266" },
	{ Name = "[Việt] Tượng Sinh Bát Quái", ID = "85305102717488" },
	{ Name = "[Việt] Phút Hơn Remix", ID = "103004860327851" },
	{ Name = "[Việt] Top Đặc Biệt", ID = "71225819538909" },
	{ Name = "[Trung] Tinh Vệ (Bản Trung)", ID = "93310151880263" },
	{ Name = "[Trung] Rain Love - 雨之恋", ID = "79277371759525" },
	{ Name = "[Trung] 等待 (Đợi Chờ Remix)", ID = "132049153370517" },
	{ Name = "[Phonk] TOMA FUNK PHONK", ID = "129098116998483" },
	{ Name = "[Phonk] FUNK FESTA", ID = "103409297553965" },
	{ Name = "[Phonk] 67 KID PHONK", ID = "125476440612900" },
	{ Name = "[Phonk] AURA = infinity", ID = "95131770144654" },
	{ Name = "[Phonk] TIKI TIKI FUNK (Sped Up)", ID = "128510578554487" },
	{ Name = "[Phonk] Tung Tung Tung Sahur", ID = "128438366056581" },
	{ Name = "[Phonk] BRAZILIAN PHONK", ID = "135862064486942" },
	{ Name = "[Phonk] MEGAPHONK", ID = "134434412138800" },
	{ Name = "[Phonk] MONTAGEM DRIFT ETERNO", ID = "136221009150327" },
	{ Name = "[Phonk] MONTAGEM BÊNÇÃO (Slowed)", ID = "140245756477343" },
}

local CurrentTrackIndex = 1

local BackgroundMusic = Instance.new("Sound")
BackgroundMusic.Name = "KhangRongMusicV8"
BackgroundMusic.SoundId = "rbxassetid://" .. TrackList[CurrentTrackIndex].ID
BackgroundMusic.Volume = 0.6
BackgroundMusic.Looped = true
BackgroundMusic.Parent = SoundService

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KhangRongMenuV8"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999999

local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "ESPFolderV8"
ESPFolder.Parent = ScreenGui

local Config = {
	SilentAim = false,
	Wallbang = false,
	AimDau = false,
	AimBot = false,
	AimLock = false,
	TriggerBot = false,
	DongBang = false,
	KillAura = false,
	ChemChuanXac = false,
	SocLoMode = false,
	GodMode = false,
	DinhVi = false,
	ESP = false,
	BoxESP = false,
	HeadBeamESP = false,
	HealthESP = false,
	DistanceESP = false,
	MapRadar = false,
	TangToc = false,
	NhayCao = false,
	NoClip = false,
	FlyMode = false,
	InfJump = false,
	TeleportBot = false,
	InfAmmo = false,
	Fullbright = false,
	FixLag = false,
	AntiCrash = true,
	AntiAFK = false,
	AntiBan = false,
	AntiCheat = false,
	HienFPS = false,
	Hitbox = false,
	MusicPlaying = false,
	FOVRadius = 180,
	AimSmoothness = 0.25,
	CrosshairEnabled = false,
	CrosshairType = "Dot",
	CrosshairColorIndex = 1,
	ShowFOVCircle = true,
	ThemeIndex = 1,
}

local UIThemes = {
	{
		Name = "Tím Neon",
		MainBg = Color3.fromRGB(15, 15, 22),
		HeaderBg = Color3.fromRGB(25, 25, 35),
		SidebarBg = Color3.fromRGB(20, 20, 28),
		Accent = Color3.fromRGB(100, 100, 255),
		TitleColor = Color3.fromRGB(255, 215, 0),
	},
	{
		Name = "Đỏ Rồng Lửa",
		MainBg = Color3.fromRGB(24, 12, 14),
		HeaderBg = Color3.fromRGB(40, 16, 20),
		SidebarBg = Color3.fromRGB(30, 14, 17),
		Accent = Color3.fromRGB(255, 65, 65),
		TitleColor = Color3.fromRGB(255, 200, 70),
	},
	{
		Name = "Xanh Ngọc",
		MainBg = Color3.fromRGB(12, 22, 20),
		HeaderBg = Color3.fromRGB(16, 36, 32),
		SidebarBg = Color3.fromRGB(14, 28, 25),
		Accent = Color3.fromRGB(0, 220, 150),
		TitleColor = Color3.fromRGB(160, 255, 220),
	},
	{
		Name = "Xanh Băng Giá",
		MainBg = Color3.fromRGB(12, 18, 28),
		HeaderBg = Color3.fromRGB(18, 28, 46),
		SidebarBg = Color3.fromRGB(15, 23, 36),
		Accent = Color3.fromRGB(50, 175, 255),
		TitleColor = Color3.fromRGB(180, 235, 255),
	},
	{
		Name = "Vàng Hoàng Kim",
		MainBg = Color3.fromRGB(22, 19, 12),
		HeaderBg = Color3.fromRGB(38, 32, 16),
		SidebarBg = Color3.fromRGB(28, 24, 14),
		Accent = Color3.fromRGB(255, 195, 20),
		TitleColor = Color3.fromRGB(255, 235, 120),
	},
}

-- Vòng tròn FOV
local FOVCircleGui = Instance.new("Frame")
FOVCircleGui.Name = "FOVCircle"
FOVCircleGui.Parent = ScreenGui
FOVCircleGui.BackgroundTransparency = 1
FOVCircleGui.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircleGui.Position = UDim2.new(0.5, 0, 0.5, 0)
FOVCircleGui.Size = UDim2.new(0, Config.FOVRadius * 2, 0, Config.FOVRadius * 2)
FOVCircleGui.Visible = false

local FOVStroke = Instance.new("UIStroke")
FOVStroke.Color = Color3.fromRGB(255, 50, 50)
FOVStroke.Thickness = 1.5
FOVStroke.Parent = FOVCircleGui
Instance.new("UICorner", FOVCircleGui).CornerRadius = UDim.new(1, 0)

-- Anti-Ban an toàn
if isFn(hookmetamethod) and isFn(getnamecallmethod) then
	local oldNamecall
	pcall(function()
		oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
			local method = getnamecallmethod()
			if Config.AntiBan and (method == "Kick" or method == "kick") and self == LocalPlayer then
				return nil
			end
			if oldNamecall then
				return oldNamecall(self, ...)
			end
		end)
	end)
end

-- Anti-AFK
LocalPlayer.Idled:Connect(function()
	if Config.AntiAFK then
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end
end)

-- Nút nổi logo + badge KR V8 + fallback
local SquareToggleBtn = Instance.new("ImageButton")
SquareToggleBtn.Name = "KhangRongSquareBtnV8"
SquareToggleBtn.Parent = ScreenGui
SquareToggleBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
SquareToggleBtn.BackgroundTransparency = 0.1
SquareToggleBtn.Position = UDim2.new(0, 25, 0, 130)
SquareToggleBtn.Size = UDim2.new(0, 55, 0, 55)
SquareToggleBtn.Image = ""
SquareToggleBtn.ImageColor3 = Color3.fromRGB(255, 255, 255)
SquareToggleBtn.ScaleType = Enum.ScaleType.Crop
SquareToggleBtn.Active = true
SquareToggleBtn.ZIndex = 10000

local BadgeLabel = Instance.new("TextLabel")
BadgeLabel.Name = "BadgeLabel"
BadgeLabel.Parent = ScreenGui
BadgeLabel.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
BadgeLabel.BorderSizePixel = 0
BadgeLabel.Position = UDim2.new(0, 32, 0, 115)
BadgeLabel.Size = UDim2.new(0, 42, 0, 14)
BadgeLabel.Font = Enum.Font.GothamBold
BadgeLabel.Text = "KR V8"
BadgeLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
BadgeLabel.TextSize = 10
BadgeLabel.ZIndex = 10002

Instance.new("UICorner", BadgeLabel).CornerRadius = UDim.new(0, 4)
local UIStrokeBadge = Instance.new("UIStroke")
UIStrokeBadge.Color = Color3.fromRGB(255, 215, 0)
UIStrokeBadge.Thickness = 1
UIStrokeBadge.Parent = BadgeLabel

Instance.new("UICorner", SquareToggleBtn).CornerRadius = UDim.new(0, 14)
local UIStrokeSquare = Instance.new("UIStroke")
UIStrokeSquare.Color = Color3.fromRGB(255, 215, 0)
UIStrokeSquare.Thickness = 2.5
UIStrokeSquare.Parent = SquareToggleBtn

local FallbackLabel = Instance.new("TextLabel")
FallbackLabel.Name = "FallbackLabel"
FallbackLabel.Parent = SquareToggleBtn
FallbackLabel.Size = UDim2.new(1, 0, 1, 0)
FallbackLabel.BackgroundTransparency = 1
FallbackLabel.Font = Enum.Font.GothamBold
FallbackLabel.Text = "KR\nV8"
FallbackLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
FallbackLabel.TextSize = 14
FallbackLabel.Visible = false
FallbackLabel.ZIndex = 10001

local function SyncBadgePosition()
	local pos = SquareToggleBtn.Position
	BadgeLabel.Position = UDim2.new(pos.X.Scale, pos.X.Offset + 7, pos.Y.Scale, pos.Y.Offset - 15)
end

local function DownloadLogoToWorkspace(url, fileName)
	if type(url) ~= "string" or url == "" or not isFn(writefile) then
		return false
	end

	local bodyData = nil
	if isFn(request) then
		local okReq, res = pcall(request, { Url = url, Method = "GET" })
		if okReq and type(res) == "table" and type(res.Body) == "string" and #res.Body > 0 then
			bodyData = res.Body
		end
	end

	if not bodyData then
		local okGet, raw = pcall(function()
			return game:HttpGet(url)
		end)
		if okGet and type(raw) == "string" and #raw > 0 then
			bodyData = raw
		end
	end

	if bodyData then
		local okWrite = pcall(writefile, fileName, bodyData)
		return okWrite == true
	end
	return false
end

task.spawn(function()
	local loaded = false
	local hasCustomAsset = isFn(getcustomasset)
	local hasIsFile = isFn(isfile)

	local function tryLoadLocalFile()
		if hasCustomAsset and hasIsFile then
			local okEx, exists = pcall(isfile, LOCAL_LOGO_NAME)
			if okEx and exists then
				local okAs, asset = pcall(getcustomasset, LOCAL_LOGO_NAME)
				if okAs and asset then
					SquareToggleBtn.Image = tostring(asset)
					task.wait(0.4)
					return true
				end
			end
		end
		return false
	end

	loaded = tryLoadLocalFile()
	if not loaded and LOGO_IMAGE_URL ~= "" then
		if DownloadLogoToWorkspace(LOGO_IMAGE_URL, LOCAL_LOGO_NAME) then
			loaded = tryLoadLocalFile()
		end
	end

	if not loaded then
		SquareToggleBtn.Image = "rbxthumb://type=Asset&id=" .. ROBLOX_LOGO_ID .. "&w=150&h=150"
		task.wait(1.5)
		if SquareToggleBtn.IsLoaded then
			loaded = true
		else
			SquareToggleBtn.Image = "rbxassetid://" .. ROBLOX_LOGO_ID
			task.wait(1.5)
			loaded = SquareToggleBtn.IsLoaded
		end
	end

	if not loaded then
		SquareToggleBtn.Image = ""
		FallbackLabel.Visible = true
	end
end)

-- Khung Rada Mini
local RadarFrame = Instance.new("Frame")
RadarFrame.Name = "RadarFrame"
RadarFrame.Parent = ScreenGui
RadarFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
RadarFrame.BackgroundTransparency = 0.3
RadarFrame.BorderSizePixel = 0
RadarFrame.Position = UDim2.new(1, -160, 0, 40)
RadarFrame.Size = UDim2.new(0, 140, 0, 140)
RadarFrame.Visible = false
Instance.new("UICorner", RadarFrame).CornerRadius = UDim.new(1, 0)

local UIStrokeRadar = Instance.new("UIStroke")
UIStrokeRadar.Color = Color3.fromRGB(0, 255, 120)
UIStrokeRadar.Thickness = 1.5
UIStrokeRadar.Parent = RadarFrame

local RadarCenter = Instance.new("Frame")
RadarCenter.Parent = RadarFrame
RadarCenter.BackgroundColor3 = Color3.fromRGB(0, 255, 120)
RadarCenter.AnchorPoint = Vector2.new(0.5, 0.5)
RadarCenter.Position = UDim2.new(0.5, 0, 0.5, 0)
RadarCenter.Size = UDim2.new(0, 6, 0, 6)
Instance.new("UICorner", RadarCenter).CornerRadius = UDim.new(1, 0)

-- Tâm ảo custom
local CrosshairGui = Instance.new("Frame")
CrosshairGui.Name = "CrosshairContainer"
CrosshairGui.Parent = ScreenGui
CrosshairGui.BackgroundTransparency = 1
CrosshairGui.AnchorPoint = Vector2.new(0.5, 0.5)
CrosshairGui.Position = UDim2.new(0.5, 0, 0.5, 0)
CrosshairGui.Size = UDim2.new(0, 50, 0, 50)
CrosshairGui.Visible = false

local DotPart = Instance.new("Frame")
DotPart.Name = "Dot"
DotPart.Parent = CrosshairGui
DotPart.BackgroundColor3 = Color3.fromRGB(0, 255, 120)
DotPart.AnchorPoint = Vector2.new(0.5, 0.5)
DotPart.Position = UDim2.new(0.5, 0, 0.5, 0)
DotPart.Size = UDim2.new(0, 6, 0, 6)
DotPart.BorderSizePixel = 0
Instance.new("UICorner", DotPart).CornerRadius = UDim.new(1, 0)

local CrossLines = {}
local linePositions = {
	{ Size = UDim2.new(0, 14, 0, 2), Pos = UDim2.new(0.5, -16, 0.5, -1) },
	{ Size = UDim2.new(0, 14, 0, 2), Pos = UDim2.new(0.5, 2, 0.5, -1) },
	{ Size = UDim2.new(0, 2, 0, 14), Pos = UDim2.new(0.5, -1, 0.5, -16) },
	{ Size = UDim2.new(0, 2, 0, 14), Pos = UDim2.new(0.5, -1, 0.5, 2) },
}
for i, data in ipairs(linePositions) do
	local line = Instance.new("Frame")
	line.Name = "CrossLine" .. i
	line.Parent = CrosshairGui
	line.BackgroundColor3 = Color3.fromRGB(0, 255, 120)
	line.BorderSizePixel = 0
	line.Position = data.Pos
	line.Size = data.Size
	table.insert(CrossLines, line)
end

local CirclePart = Instance.new("Frame")
CirclePart.Name = "Circle"
CirclePart.Parent = CrosshairGui
CirclePart.BackgroundTransparency = 1
CirclePart.AnchorPoint = Vector2.new(0.5, 0.5)
CirclePart.Position = UDim2.new(0.5, 0, 0.5, 0)
CirclePart.Size = UDim2.new(0, 22, 0, 22)
local CircleStroke = Instance.new("UIStroke")
CircleStroke.Color = Color3.fromRGB(0, 255, 120)
CircleStroke.Thickness = 1.5
CircleStroke.Parent = CirclePart
Instance.new("UICorner", CirclePart).CornerRadius = UDim.new(1, 0)

local CrosshairColors = {
	Color3.fromRGB(0, 255, 120),
	Color3.fromRGB(255, 0, 0),
	Color3.fromRGB(255, 215, 0),
	Color3.fromRGB(0, 191, 255),
	Color3.fromRGB(255, 105, 180),
}
local CrosshairTypes = { "Dot", "Cross", "CrossDot", "Circle", "SpinDot", "SpinCross", "SpinCircle" }
local crosshairTypeIdx = 1

local rotationAngle = 0
local function UpdateCrosshair()
	CrosshairGui.Visible = Config.CrosshairEnabled
	FOVCircleGui.Visible = Config.ShowFOVCircle and (Config.AimBot or Config.AimLock)
	FOVCircleGui.Size = UDim2.new(0, Config.FOVRadius * 2, 0, Config.FOVRadius * 2)

	if not Config.CrosshairEnabled then
		return
	end

	local activeColor = CrosshairColors[Config.CrosshairColorIndex] or CrosshairColors[1]
	DotPart.BackgroundColor3 = activeColor
	CircleStroke.Color = activeColor
	for _, line in ipairs(CrossLines) do
		line.BackgroundColor3 = activeColor
	end

	DotPart.Visible = (Config.CrosshairType == "Dot" or Config.CrosshairType == "CrossDot" or Config.CrosshairType == "SpinDot")
	CirclePart.Visible = (Config.CrosshairType == "Circle" or Config.CrosshairType == "SpinCircle" or Config.CrosshairType == "SquareCross")

	local showCross = (Config.CrosshairType == "Cross" or Config.CrosshairType == "CrossDot" or Config.CrosshairType == "SpinCross" or Config.CrosshairType == "Telescope")
	for _, line in ipairs(CrossLines) do
		line.Visible = showCross
	end

	if Config.CrosshairType == "SpinCross" or Config.CrosshairType == "SpinCircle" or Config.CrosshairType == "SpinDot" then
		rotationAngle = (rotationAngle + 3) % 360
		CrosshairGui.Rotation = rotationAngle
	else
		CrosshairGui.Rotation = 0
	end
end

-- Khung Menu Chính V8
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrameV8"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -230, 0.5, -160)
MainFrame.Size = UDim2.new(0, 460, 0, 320)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
local UIStrokeMain = Instance.new("UIStroke")
UIStrokeMain.Color = Color3.fromRGB(100, 100, 255)
UIStrokeMain.Thickness = 1.5
UIStrokeMain.Parent = MainFrame

local dragging = false
local dragMoved = false
local dragStart, startPos

SquareToggleBtn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragMoved = false
		dragStart = input.Position
		startPos = SquareToggleBtn.Position
	end
end)

SquareToggleBtn.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
		local delta = input.Position - dragStart
		if delta.Magnitude > 8 then
			dragMoved = true
			SquareToggleBtn.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
			SyncBadgePosition()
		end
	end
end)

SquareToggleBtn.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		if dragging and not dragMoved then
			MainFrame.Visible = not MainFrame.Visible
		end
		dragging = false
	end
end)

local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Parent = MainFrame
Header.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
Header.BorderSizePixel = 0
Header.Size = UDim2.new(1, 0, 0, 40)
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 10)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = Header
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.Size = UDim2.new(0, 320, 1, 0)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "🐉 KHANG RỒNG VIP V8 🐉"
TitleLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

local Sidebar = Instance.new("ScrollingFrame")
Sidebar.Name = "Sidebar"
Sidebar.Parent = MainFrame
Sidebar.Active = true
Sidebar.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
Sidebar.BorderSizePixel = 0
Sidebar.Position = UDim2.new(0, 0, 0, 40)
Sidebar.Size = UDim2.new(0, 125, 1, -40)
Sidebar.CanvasSize = UDim2.new(0, 0, 0, 450)
Sidebar.ScrollBarThickness = 2

local UIListLayoutSidebar = Instance.new("UIListLayout")
UIListLayoutSidebar.Parent = Sidebar
UIListLayoutSidebar.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayoutSidebar.Padding = UDim.new(0, 6)

local ContentContainer = Instance.new("ScrollingFrame")
ContentContainer.Name = "ContentContainer"
ContentContainer.Parent = MainFrame
ContentContainer.BackgroundTransparency = 1
ContentContainer.Position = UDim2.new(0, 130, 0, 45)
ContentContainer.Size = UDim2.new(1, -135, 1, -50)
ContentContainer.CanvasSize = UDim2.new(0, 0, 0, 950)
ContentContainer.ScrollBarThickness = 2

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Parent = ContentContainer
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContentLayout.Padding = UDim.new(0, 6)

local FPSLabel = Instance.new("TextLabel")
FPSLabel.Name = "FPSLabel"
FPSLabel.Parent = ScreenGui
FPSLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
FPSLabel.BackgroundTransparency = 0.5
FPSLabel.BorderSizePixel = 0
FPSLabel.Position = UDim2.new(0, 15, 0, 195)
FPSLabel.Size = UDim2.new(0, 100, 0, 25)
FPSLabel.Font = Enum.Font.GothamBold
FPSLabel.Text = "FPS: 0"
FPSLabel.TextColor3 = Color3.fromRGB(0, 255, 120)
FPSLabel.TextSize = 12
FPSLabel.Visible = false
Instance.new("UICorner", FPSLabel).CornerRadius = UDim.new(0, 4)

local function ApplyTheme()
	local theme = UIThemes[Config.ThemeIndex] or UIThemes[1]
	MainFrame.BackgroundColor3 = theme.MainBg
	Header.BackgroundColor3 = theme.HeaderBg
	Sidebar.BackgroundColor3 = theme.SidebarBg
	UIStrokeMain.Color = theme.Accent
	TitleLabel.TextColor3 = theme.TitleColor
	BadgeLabel.BackgroundColor3 = theme.Accent
	BadgeLabel.TextColor3 = theme.TitleColor
	UIStrokeBadge.Color = theme.TitleColor
	SquareToggleBtn.BackgroundColor3 = theme.HeaderBg
	FallbackLabel.TextColor3 = theme.TitleColor
end

local function ClearContent()
	for _, child in ipairs(ContentContainer:GetChildren()) do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end
end

local function AddToggle(labelText, getVal, setVal)
	local active = getVal() == true
	local btn = Instance.new("TextButton")
	btn.Parent = ContentContainer
	btn.Size = UDim2.new(1, -12, 0, 32)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 12
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.BackgroundColor3 = active and Color3.fromRGB(0, 155, 85) or Color3.fromRGB(35, 35, 48)
	btn.Text = labelText .. ": " .. (active and "BẬT" or "TẮT")
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

	btn.MouseButton1Click:Connect(function()
		active = not active
		setVal(active)
		btn.BackgroundColor3 = 
