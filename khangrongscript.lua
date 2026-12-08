-- Script Giao Diện Menu Khang Rồng VIP V8 (Tự tải logo từ link & ghi vào Workspace + đầy đủ tính năng)
-- Tác giả: Rukacayacc (Youtube: Rukamatacc | Tiktok: Macarongcodoc)

local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local LOCAL_LOGO_NAME = "khangrong.png"
local LOGO_IMAGE_URL = "https://raw.githubusercontent.com/dinhlinhphi2014-beep/Khangrong/main/khangrong.png"
local ROBLOX_LOGO_ID = "103957796402707"

-- Dọn dẹp sạch sẽ toàn bộ menu cũ tránh xung đột trùng lặp
pcall(function()
	if CoreGui:FindFirstChild("KhangRongMenuV8") then
		CoreGui.KhangRongMenuV8:Destroy()
	end
	if SoundService:FindFirstChild("KhangRongMusicV8") then
		SoundService.KhangRongMusicV8:Destroy()
	end
end)

-- Bảng nhạc tuyển chọn độc quyền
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

-- ScreenGui cốt lõi với DisplayOrder cao nhất để đảm bảo luôn hiển thị lên trên cùng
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
	FOVRadius = 180,
	AimSmoothness = 0.25,
	CrosshairEnabled = false,
	CrosshairType = "Dot",
	CrosshairColorIndex = 1,
	ShowFOVCircle = true,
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

local FOVCorn = Instance.new("UICorner")
FOVCorn.CornerRadius = UDim.new(1, 0)
FOVCorn.Parent = FOVCircleGui

-- Anti-Ban an toàn
local oldNamecall
pcall(function()
	oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
		local method = getnamecallmethod()
		if Config.AntiBan and (method == "Kick" or method == "kick") and self == LocalPlayer then
			return nil
		end
		return oldNamecall(self, ...)
	end)
end)

-- NÚT NỔI LOGO + BADGE KR V8 + FALLBACK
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

local UICornerBadge = Instance.new("UICorner")
UICornerBadge.CornerRadius = UDim.new(0, 4)
UICornerBadge.Parent = BadgeLabel

local UIStrokeBadge = Instance.new("UIStroke")
UIStrokeBadge.Color = Color3.fromRGB(255, 215, 0)
UIStrokeBadge.Thickness = 1
UIStrokeBadge.Parent = BadgeLabel

local UICornerSquare = Instance.new("UICorner")
UICornerSquare.CornerRadius = UDim.new(0, 14)
UICornerSquare.Parent = SquareToggleBtn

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

local function DownloadLogoToWorkspace(url: string, fileName: string): boolean
	if url == "" or typeof(writefile) ~= "function" then
		return false
	end

	local bodyData: string? = nil

	if typeof(request) == "function" then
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

-- Tự động dùng file có sẵn trong Workspace, hoặc tự tải từ link và ghi vào Workspace, rồi dự phòng ID Roblox
task.spawn(function()
	local loaded = false
	local hasCustomAsset = (typeof(getcustomasset) == "function")
	local hasIsFile = (typeof(isfile) == "function")

	local function tryLoadLocalFile(): boolean
		if hasCustomAsset and hasIsFile and isfile(LOCAL_LOGO_NAME) then
			local ok, asset = pcall(getcustomasset, LOCAL_LOGO_NAME)
			if ok and asset then
				SquareToggleBtn.Image = asset
				task.wait(0.4)
				return true
			end
		end
		return false
	end

	loaded = tryLoadLocalFile()

	if not loaded and LOGO_IMAGE_URL ~= "" then
		local downloaded = DownloadLogoToWorkspace(LOGO_IMAGE_URL, LOCAL_LOGO_NAME)
		if downloaded then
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
			if SquareToggleBtn.IsLoaded then
				loaded = true
			end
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

local UICornerRadar = Instance.new("UICorner")
UICornerRadar.CornerRadius = UDim.new(1, 0)
UICornerRadar.Parent = RadarFrame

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

local UICornerCenter = Instance.new("UICorner")
UICornerCenter.CornerRadius = UDim.new(1, 0)
UICornerCenter.Parent = RadarCenter

local RadarBlips = {}
local BoxESPFrames = {}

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
local DotCorner = Instance.new("UICorner")
DotCorner.CornerRadius = UDim.new(1, 0)
DotCorner.Parent = DotPart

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
local CircleCorner = Instance.new("UICorner")
CircleCorner.CornerRadius = UDim.new(1, 0)
CircleCorner.Parent = CirclePart

local CrosshairColors = {
	Color3.fromRGB(0, 255, 120),
	Color3.fromRGB(255, 0, 0),
	Color3.fromRGB(255, 215, 0),
	Color3.fromRGB(0, 191, 255),
	Color3.fromRGB(255, 105, 180),
}

local rotationAngle = 0
local function UpdateCrosshair()
	CrosshairGui.Visible = Config.CrosshairEnabled
	FOVCircleGui.Visible = Config.ShowFOVCircle and (Config.AimBot or Config.AimLock)
	FOVCircleGui.Size = UDim2.new(0, Config.FOVRadius * 2, 0, Config.FOVRadius * 2)

	if not Config.CrosshairEnabled then
		return
	end

	local activeColor = CrosshairColors[Config.CrosshairColorIndex]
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

local UICornerMain = Instance.new("UICorner")
UICornerMain.CornerRadius = UDim.new(0, 10)
UICornerMain.Parent = MainFrame

local UIStrokeMain = Instance.new("UIStroke")
UIStrokeMain.Color = Color3.fromRGB(100, 100, 255)
UIStrokeMain.Thickness = 1.5
UIStrokeMain.Parent = MainFrame

-- Kéo thả mượt mà + phân biệt chạm mở/đóng menu cho nút logo nổi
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

local UICornerHeader = Instance.new("UICorner")
UICornerHeader.CornerRadius = UDim.new(0, 10)
UICornerHeader.Parent = Header

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = Header
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.Size = UDim2.new(0, 300, 1, 0)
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

local ContentContainer = Instance.new("Frame")
ContentContainer.Name = "ContentContainer"
ContentContainer.Parent = MainFrame
ContentContainer.BackgroundTransparency = 1
ContentContainer.Position = UDim2.new(0, 130, 0, 45)
ContentContainer.Size = UDim2.new(1, -135, 1, -50)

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

local UICornerFPS = Instance.new("UICorner")
UICornerFPS.CornerRadius = UDim.new(0, 4)
UICornerFPS.Parent = FPSLabel

local lastTick = tick()
local frameCount = 0
RunService.RenderStepped:Connect(function()
	frameCount = frameCount + 1
	local currentTick = tick()
	if currentTick - lastTick >= 1 then
		local fps = math.floor(frameCount / (currentTick - lastTick))
		if Config.HienFPS then
			FPSLabel.Text = "FPS: " .. fps
		end
		frameCount = 0
		lastTick = currentTick
	end
end)

-- Hiệu ứng đổi màu cầu vồng (Rainbow RGB) cho nút nổi
task.spawn(function()
	local hue = 0
	while task.wait(0.03) do
		hue = (hue + 0.01) % 1
		UIStrokeSquare.Color = Color3.fromHSV(hue, 0.8, 1)
	end
end)

local function GetTargets()
	local targets = {}
	for _, obj in ipairs(workspace:GetChildren()) do
		if obj:IsA("Model") and obj ~= LocalPlayer.Character then
			local hum = obj:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 and (obj:FindFirstChild("Head") or obj:FindFirstChild("HumanoidRootPart")) then
				table.insert(targets, obj)
			end
		end
	end
	return targets
end

local function GetClosestTargetPart()
	Camera = workspace.CurrentCamera
	if not Camera then
		return nil
	end
	local viewportSize = Camera.ViewportSize
	local centerScreen = Vector2.new(viewportSize.X / 2, viewportSize.Y / 2)
	local closestPart = nil
	local shortestDist = Config.FOVRadius

	for _, char in ipairs(GetTargets()) do
		local targetPart = nil
		if Config.AimDau then
			targetPart = char:FindFirstChild("Head")
		else
			targetPart = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
		end

		if targetPart and targetPart:IsA("BasePart") then
			local pos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
			if onScreen or Config.Wallbang or Config.AimLock then
				local dist = (Vector2.new(pos.X, pos.Y) - centerScreen).Magnitude
				if dist < shortestDist or Config.AimLock then
					shortestDist = dist
					closestPart = targetPart
				end
			end
		end
	end
	return closestPart
end

local isAiming = false
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end
	if input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.Touch then
		isAiming = true
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.
