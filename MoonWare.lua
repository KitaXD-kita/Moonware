local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if _G.MoonWareCleanup then
	pcall(_G.MoonWareCleanup)
end


do
	local mwLicenseGui = Instance.new("ScreenGui")
	mwLicenseGui.Name = "MoonWareLicenseGate"
	mwLicenseGui.ResetOnSpawn = false
	mwLicenseGui.DisplayOrder = 999999

	local mwLicenseParent = game:GetService("CoreGui")

	if type(gethui) == "function" then
		local success, result = pcall(gethui)

		if success and result then
			mwLicenseParent = result
		end
	end

	mwLicenseGui.Parent = mwLicenseParent


	mwLicenseGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local function mwTween(object, duration, properties, style, direction, repeatCount, reverses)
		local tween = TweenService:Create(object, TweenInfo.new(
			duration,
			style or Enum.EasingStyle.Quad,
			direction or Enum.EasingDirection.Out,
			repeatCount or 0,
			reverses or false
			), properties)

		tween:Play()
		return tween
	end

	local mwPink = Color3.fromRGB(255, 169, 205)
	local mwRed = Color3.fromRGB(239, 119, 137)
	local mwMuted = Color3.fromRGB(172, 151, 165)
	local mwWhite = Color3.fromRGB(248, 235, 242)

	local mwLicenseShadow = Instance.new("Frame")
	mwLicenseShadow.Name = "LicenseShadow"
	mwLicenseShadow.AnchorPoint = Vector2.new(0.5, 0.5)
	mwLicenseShadow.Position = UDim2.new(0.5, 0, 0.5, 3)
	mwLicenseShadow.Size = UDim2.fromOffset(440, 252)
	mwLicenseShadow.BackgroundTransparency = 1
	mwLicenseShadow.BorderSizePixel = 0
	mwLicenseShadow.ZIndex = 1
	mwLicenseShadow.Parent = mwLicenseGui

	for layerIndex = 1, 7 do
		local spread = layerIndex * 2
		local shadowLayer = Instance.new("Frame")
		shadowLayer.AnchorPoint = Vector2.new(0.5, 0.5)
		shadowLayer.Position = UDim2.fromScale(0.5, 0.5)
		shadowLayer.Size = UDim2.new(1, spread * 2, 1, spread * 2)
		shadowLayer.BackgroundColor3 = Color3.new(0, 0, 0)
		shadowLayer.BackgroundTransparency = 0.94
		shadowLayer.BorderSizePixel = 0
		shadowLayer.Parent = mwLicenseShadow

		Instance.new("UICorner", shadowLayer).CornerRadius = UDim.new(0, 14 + spread)
	end

	local mwShadowScale = Instance.new("UIScale")
	mwShadowScale.Parent = mwLicenseShadow

	local mwLicenseFrame = Instance.new("Frame")
	mwLicenseFrame.Size = UDim2.fromOffset(440, 252)
	mwLicenseFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	mwLicenseFrame.Position = UDim2.fromScale(0.5, 0.5)
	mwLicenseFrame.BackgroundColor3 = Color3.fromRGB(19, 18, 23)
	mwLicenseFrame.BorderSizePixel = 0
	mwLicenseFrame.ClipsDescendants = true
	mwLicenseFrame.ZIndex = 2
	mwLicenseFrame.Parent = mwLicenseGui

	Instance.new("UICorner", mwLicenseFrame).CornerRadius = UDim.new(0, 14)

	local mwFrameScale = Instance.new("UIScale")
	mwFrameScale.Parent = mwLicenseFrame

	local mwLicenseBackground = Instance.new("UIGradient")
	mwLicenseBackground.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 26, 39)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(24, 20, 29)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(19, 18, 23))
	})
	mwLicenseBackground.Rotation = 115
	mwLicenseBackground.Parent = mwLicenseFrame

	local mwLicenseStroke = Instance.new("UIStroke")
	mwLicenseStroke.Color = Color3.fromRGB(255, 190, 220)
	mwLicenseStroke.Transparency = 0.45
	mwLicenseStroke.Thickness = 1.5
	mwLicenseStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	mwLicenseStroke.Parent = mwLicenseFrame

	local mwLicenseStrokeGradient = Instance.new("UIGradient")
	mwLicenseStrokeGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 190, 220)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(110, 62, 88)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 190, 220))
	})
	mwLicenseStrokeGradient.Parent = mwLicenseStroke

	TweenService:Create(
		mwLicenseStrokeGradient,
		TweenInfo.new(7, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
		{Rotation = 360}
	):Play()

	local mwLicenseGlow = Instance.new("Frame")
	mwLicenseGlow.Size = UDim2.fromOffset(230, 170)
	mwLicenseGlow.Position = UDim2.fromOffset(-60, -85)
	mwLicenseGlow.BackgroundColor3 = mwPink
	mwLicenseGlow.BackgroundTransparency = 0.93
	mwLicenseGlow.BorderSizePixel = 0
	mwLicenseGlow.Parent = mwLicenseFrame

	Instance.new("UICorner", mwLicenseGlow).CornerRadius = UDim.new(0, 100)

	mwTween(mwLicenseGlow, 3.2, {BackgroundTransparency = 0.86}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)

	local mwLicenseSheen = Instance.new("Frame")
	mwLicenseSheen.Size = UDim2.fromScale(1, 1)
	mwLicenseSheen.BackgroundColor3 = Color3.new(1, 1, 1)
	mwLicenseSheen.BorderSizePixel = 0
	mwLicenseSheen.Parent = mwLicenseFrame

	Instance.new("UICorner", mwLicenseSheen).CornerRadius = UDim.new(0, 14)

	local mwSheenGradient = Instance.new("UIGradient")
	mwSheenGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.9),
		NumberSequenceKeypoint.new(0.3, 1),
		NumberSequenceKeypoint.new(1, 1)
	})
	mwSheenGradient.Rotation = 90
	mwSheenGradient.Parent = mwLicenseSheen

	local mwLicenseIcon = Instance.new("ImageLabel")
	mwLicenseIcon.Size = UDim2.fromOffset(34, 34)
	mwLicenseIcon.Position = UDim2.fromOffset(18, 18)
	mwLicenseIcon.BackgroundTransparency = 1
	mwLicenseIcon.Image = "rbxassetid://84292051763908"
	mwLicenseIcon.ImageColor3 = mwPink
	mwLicenseIcon.ScaleType = Enum.ScaleType.Fit
	mwLicenseIcon.Parent = mwLicenseFrame

	local mwLicenseTitle = Instance.new("TextLabel")
	mwLicenseTitle.Size = UDim2.fromOffset(200, 29)
	mwLicenseTitle.Position = UDim2.fromOffset(58, 15)
	mwLicenseTitle.BackgroundTransparency = 1
	mwLicenseTitle.Text = "moonware"
	mwLicenseTitle.TextColor3 = mwPink
	mwLicenseTitle.Font = Enum.Font.Garamond
	mwLicenseTitle.TextSize = 27
	mwLicenseTitle.TextXAlignment = Enum.TextXAlignment.Left
	mwLicenseTitle.Parent = mwLicenseFrame

	local mwLicenseSubtitle = Instance.new("TextLabel")
	mwLicenseSubtitle.Size = UDim2.fromOffset(200, 14)
	mwLicenseSubtitle.Position = UDim2.fromOffset(59, 43)
	mwLicenseSubtitle.BackgroundTransparency = 1
	mwLicenseSubtitle.Text = "LICENSE VERIFICATION"
	mwLicenseSubtitle.TextColor3 = mwMuted
	mwLicenseSubtitle.Font = Enum.Font.GothamMedium
	mwLicenseSubtitle.TextSize = 10
	mwLicenseSubtitle.TextXAlignment = Enum.TextXAlignment.Left
	mwLicenseSubtitle.Parent = mwLicenseFrame

	local mwLicenseId = Instance.new("TextLabel")
	mwLicenseId.AnchorPoint = Vector2.new(1, 0)
	mwLicenseId.Size = UDim2.fromOffset(0, 24)
	mwLicenseId.AutomaticSize = Enum.AutomaticSize.X
	mwLicenseId.Position = UDim2.new(1, -18, 0, 23)
	mwLicenseId.BackgroundColor3 = Color3.fromRGB(45, 36, 48)
	mwLicenseId.BackgroundTransparency = 0.15
	mwLicenseId.BorderSizePixel = 0
	mwLicenseId.Text = "ROBLOX USER ID: " .. tostring(player.UserId)
	mwLicenseId.TextColor3 = mwMuted
	mwLicenseId.Font = Enum.Font.GothamMedium
	mwLicenseId.TextSize = 11
	mwLicenseId.Parent = mwLicenseFrame

	Instance.new("UICorner", mwLicenseId).CornerRadius = UDim.new(0, 12)

	local mwIdPadding = Instance.new("UIPadding")
	mwIdPadding.PaddingLeft = UDim.new(0, 11)
	mwIdPadding.PaddingRight = UDim.new(0, 11)
	mwIdPadding.Parent = mwLicenseId

	local mwIdStroke = Instance.new("UIStroke")
	mwIdStroke.Color = mwPink
	mwIdStroke.Transparency = 0.82
	mwIdStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	mwIdStroke.Parent = mwLicenseId

	local mwLicenseDivider = Instance.new("Frame")
	mwLicenseDivider.Size = UDim2.new(1, -36, 0, 1)
	mwLicenseDivider.Position = UDim2.fromOffset(18, 72)
	mwLicenseDivider.BackgroundColor3 = mwPink
	mwLicenseDivider.BackgroundTransparency = 0.7
	mwLicenseDivider.BorderSizePixel = 0
	mwLicenseDivider.Parent = mwLicenseFrame

	local mwDividerGradient = Instance.new("UIGradient")
	mwDividerGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(1, 1)
	})
	mwDividerGradient.Parent = mwLicenseDivider

	local mwStatusCard = Instance.new("Frame")
	mwStatusCard.Size = UDim2.new(1, -36, 0, 92)
	mwStatusCard.Position = UDim2.fromOffset(18, 86)
	mwStatusCard.BackgroundColor3 = Color3.fromRGB(34, 29, 37)
	mwStatusCard.BorderSizePixel = 0
	mwStatusCard.ClipsDescendants = true
	mwStatusCard.Parent = mwLicenseFrame

	Instance.new("UICorner", mwStatusCard).CornerRadius = UDim.new(0, 11)

	local mwCardGradient = Instance.new("UIGradient")
	mwCardGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(58, 44, 62)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(37, 31, 41)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 22, 30))
	})
	mwCardGradient.Rotation = 100
	mwCardGradient.Parent = mwStatusCard

	local mwCardStroke = Instance.new("UIStroke")
	mwCardStroke.Color = mwPink
	mwCardStroke.Transparency = 0.7
	mwCardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	mwCardStroke.Parent = mwStatusCard

	local mwCardStrokeGradient = Instance.new("UIGradient")
	mwCardStrokeGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(1, 0.85)
	})
	mwCardStrokeGradient.Rotation = 90
	mwCardStrokeGradient.Parent = mwCardStroke

	local mwStatusDot = Instance.new("Frame")
	mwStatusDot.AnchorPoint = Vector2.new(0.5, 0.5)
	mwStatusDot.Size = UDim2.fromOffset(8, 8)
	mwStatusDot.Position = UDim2.fromOffset(22, 21)
	mwStatusDot.BackgroundColor3 = mwPink
	mwStatusDot.BorderSizePixel = 0
	mwStatusDot.Parent = mwStatusCard

	Instance.new("UICorner", mwStatusDot).CornerRadius = UDim.new(0.5, 0)

	local mwStatusRipple = Instance.new("Frame")
	mwStatusRipple.AnchorPoint = Vector2.new(0.5, 0.5)
	mwStatusRipple.Position = UDim2.fromScale(0.5, 0.5)
	mwStatusRipple.Size = UDim2.fromScale(1, 1)
	mwStatusRipple.BackgroundColor3 = mwPink
	mwStatusRipple.BackgroundTransparency = 0.45
	mwStatusRipple.BorderSizePixel = 0
	mwStatusRipple.Parent = mwStatusDot

	Instance.new("UICorner", mwStatusRipple).CornerRadius = UDim.new(0.5, 0)

	mwTween(mwStatusRipple, 1.6, {Size = UDim2.fromScale(3.2, 3.2), BackgroundTransparency = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1)

	local mwLicenseStatus = Instance.new("TextLabel")
	mwLicenseStatus.Size = UDim2.new(1, -52, 0, 56)
	mwLicenseStatus.Position = UDim2.fromOffset(36, 13)
	mwLicenseStatus.BackgroundTransparency = 1
	mwLicenseStatus.Text = "VERIFYING YOUR LICENSE..."
	mwLicenseStatus.TextColor3 = mwWhite
	mwLicenseStatus.Font = Enum.Font.GothamMedium
	mwLicenseStatus.TextSize = 13
	mwLicenseStatus.TextWrapped = true
	mwLicenseStatus.TextXAlignment = Enum.TextXAlignment.Left
	mwLicenseStatus.TextYAlignment = Enum.TextYAlignment.Top
	mwLicenseStatus.Parent = mwStatusCard

	local mwLoadingTrack = Instance.new("Frame")
	mwLoadingTrack.Size = UDim2.new(1, -28, 0, 4)
	mwLoadingTrack.Position = UDim2.new(0, 14, 1, -16)
	mwLoadingTrack.BackgroundColor3 = Color3.fromRGB(65, 54, 68)
	mwLoadingTrack.BorderSizePixel = 0
	mwLoadingTrack.ClipsDescendants = true
	mwLoadingTrack.Parent = mwStatusCard

	Instance.new("UICorner", mwLoadingTrack).CornerRadius = UDim.new(0, 2)

	local mwLoadingShimmer = Instance.new("Frame")
	mwLoadingShimmer.Size = UDim2.fromScale(0.35, 1)
	mwLoadingShimmer.Position = UDim2.fromScale(-0.35, 0)
	mwLoadingShimmer.BackgroundColor3 = mwPink
	mwLoadingShimmer.BorderSizePixel = 0
	mwLoadingShimmer.Parent = mwLoadingTrack

	Instance.new("UICorner", mwLoadingShimmer).CornerRadius = UDim.new(0, 2)

	local mwShimmerGradient = Instance.new("UIGradient")
	mwShimmerGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5, 0),
		NumberSequenceKeypoint.new(1, 1)
	})
	mwShimmerGradient.Parent = mwLoadingShimmer

	mwTween(mwLoadingShimmer, 1.2, {Position = UDim2.fromScale(1, 0)}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1)

	local function mwRefreshStatus()
		local verifying = string.sub(mwLicenseStatus.Text, 1, 9) == "VERIFYING"
		local statusColor = verifying and mwPink or mwRed

		mwLoadingTrack.Visible = verifying
		mwLicenseStatus.TextTransparency = 1

		mwTween(mwLicenseStatus, 0.3, {TextTransparency = 0})
		mwTween(mwStatusDot, 0.3, {BackgroundColor3 = statusColor})
		mwTween(mwStatusRipple, 0.3, {BackgroundColor3 = statusColor})
		mwTween(mwCardStroke, 0.3, {Color = statusColor})
	end

	mwLicenseStatus:GetPropertyChangedSignal("Text"):Connect(mwRefreshStatus)
	mwRefreshStatus()

	local function mwCreateButton(name, position, width, primary)
		local button = Instance.new("TextButton")
		button.Size = UDim2.fromOffset(width, 38)
		button.Position = position
		button.BackgroundColor3 = primary and Color3.fromRGB(99, 53, 77) or Color3.fromRGB(45, 36, 48)
		button.BorderSizePixel = 0
		button.AutoButtonColor = false
		button.Text = name
		button.TextColor3 = primary and Color3.fromRGB(255, 200, 225) or mwWhite
		button.Font = Enum.Font.GothamBold
		button.TextSize = 12
		button.Parent = mwLicenseFrame

		Instance.new("UICorner", button).CornerRadius = UDim.new(0, 9)

		local buttonGradient = Instance.new("UIGradient")
		buttonGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(205, 205, 205))
		})
		buttonGradient.Rotation = 90
		buttonGradient.Parent = button

		local buttonStroke = Instance.new("UIStroke")
		buttonStroke.Color = mwPink
		buttonStroke.Transparency = primary and 0.5 or 0.85
		buttonStroke.Thickness = 1.2
		buttonStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		buttonStroke.Parent = button

		local buttonScale = Instance.new("UIScale")
		buttonScale.Parent = button

		local normalColor = button.BackgroundColor3
		local hoverColor = primary and Color3.fromRGB(128, 68, 100) or Color3.fromRGB(60, 48, 64)
		local restingStroke = buttonStroke.Transparency
		local hovered = false

		button.MouseEnter:Connect(function()
			hovered = true
			mwTween(button, 0.16, {BackgroundColor3 = hoverColor})
			mwTween(buttonStroke, 0.16, {Transparency = 0.3})
			mwTween(buttonScale, 0.3, {Scale = 1.04}, Enum.EasingStyle.Back)
		end)

		button.MouseLeave:Connect(function()
			hovered = false
			mwTween(button, 0.16, {BackgroundColor3 = normalColor})
			mwTween(buttonStroke, 0.16, {Transparency = restingStroke})
			mwTween(buttonScale, 0.2, {Scale = 1}, Enum.EasingStyle.Quart)
		end)

		button.MouseButton1Down:Connect(function()
			mwTween(buttonScale, 0.08, {Scale = 0.95})
		end)

		button.MouseButton1Up:Connect(function()
			mwTween(buttonScale, 0.35, {Scale = hovered and 1.04 or 1}, Enum.EasingStyle.Back)
		end)

		return button
	end

	local mwRetryButton = mwCreateButton(
		"RETRY",
		UDim2.fromOffset(18, 194),
		128,
		true
	)

	local mwDiscordButton = mwCreateButton(
		"COPY DISCORD",
		UDim2.fromOffset(156, 194),
		128
	)

	local mwExitButton = mwCreateButton(
		"EXIT",
		UDim2.fromOffset(294, 194),
		128
	)

	mwLicenseFrame.Position = UDim2.new(0.5, 0, 0.5, 26)
	mwLicenseShadow.Position = UDim2.new(0.5, 0, 0.5, 29)
	mwFrameScale.Scale = 0.9
	mwShadowScale.Scale = 0.9

	mwTween(mwLicenseFrame, 0.5, {Position = UDim2.fromScale(0.5, 0.5)}, Enum.EasingStyle.Quint)
	mwTween(mwLicenseShadow, 0.5, {Position = UDim2.new(0.5, 0, 0.5, 3)}, Enum.EasingStyle.Quint)
	mwTween(mwFrameScale, 0.5, {Scale = 1}, Enum.EasingStyle.Back)
	mwTween(mwShadowScale, 0.5, {Scale = 1}, Enum.EasingStyle.Back)

	local mwRetryRequested = false
	local mwCancelled = false

	mwRetryButton.MouseButton1Click:Connect(function()
		mwRetryRequested = true
	end)

	mwDiscordButton.MouseButton1Click:Connect(function()
		if type(setclipboard) == "function" then
			local success = pcall(
				setclipboard,
				"https://discord.gg/MqjnGY5nRE"
			)

			mwDiscordButton.Text = success and "COPIED!" or "COPY FAILED"
		else
			mwDiscordButton.Text = "NO CLIPBOARD"
		end
	end)

	mwExitButton.MouseButton1Click:Connect(function()
		mwCancelled = true
	end)

	local function mwCheckLicense()
		local httpFunction = request

		if type(httpFunction) ~= "function" and type(http) == "table" then
			httpFunction = http.request
		end

		if type(httpFunction) ~= "function" then
			return false, "HTTP REQUEST FUNCTION UNAVAILABLE."
		end

		local success, response = pcall(httpFunction, {
			Url = "https://moonware-api-test.moonwarestudios.workers.dev/license/check?userId=" .. tostring(player.UserId),
			Method = "GET",
			Headers = {
				["Accept"] = "application/json"
			}
		})

		if not success then
			return false, "COULD NOT CONNECT TO THE LICENSE SERVER."
		end

		if type(response) ~= "table" then
			return false, "INVALID RESPONSE FROM LICENSE SERVER."
		end

		local statusCode = tonumber(
			response.StatusCode or response.Status or response.status_code
		)

		if statusCode ~= 200 then
			return false, "LICENSE SERVER ERROR. HTTP " .. tostring(statusCode)
		end

		local body = response.Body or response.body

		if type(body) ~= "string" then
			return false, "LICENSE SERVER RETURNED AN INVALID RESPONSE."
		end

		local decoded, data = pcall(function()
			return HttpService:JSONDecode(body)
		end)

		if not decoded or type(data) ~= "table" then
			return false, "COULD NOT READ LICENSE SERVER RESPONSE."
		end

		if data.licensed == true and data.status == "active" then
			return true, "LICENSE VERIFIED."
		end

		if data.status == "revoked" then
			return false, "YOUR LICENSE HAS BEEN REVOKED. CONTACT SUPPORT."
		end

		if data.status == "not_found" then
			return false, "NO LICENSE FOUND FOR THIS ROBLOX ACCOUNT."
		end

		return false, "LICENSE COULD NOT BE VERIFIED. PLEASE CONTACT SUPPORT."
	end

	local mwLicensed = false

	while not mwLicensed and not mwCancelled do
		mwLicenseStatus.Text = "VERIFYING YOUR LICENSE..."
		mwRetryButton.Visible = false
		mwRetryRequested = false

		local success, message = mwCheckLicense()

		if success then
			mwLicensed = true
			break
		end

		mwLicenseStatus.Text = message .. "\n\nJoin our Discord if you need help."
		mwRetryButton.Visible = true

		repeat
			task.wait()
		until mwRetryRequested or mwCancelled
	end

	mwLicenseGui:Destroy()

	if not mwLicensed then
		return
	end
end

local defaults = {
	MenuKey = "Insert",
	ESP = false,
	ESPHealth = true,
	ESPDistance = true,
	ESPNames = true,
	ESPEnemyOnly = false,
	ESPTracers = false,
	CamLockEnemyOnly = false,
	AimAssistEnemyOnly = false,
	HitboxEnemyOnly = false,
	Fly = false,
	FlySpeed = 60,
	RunSpeed = false,
	WalkSpeed = 32,
	ColorBot = false,
	ColorBotHost = 0,
	ColorBotMinDelay = 130,
	ColorBotMaxDelay = 160,
	ColorBotRadius = 12,
	TriggerBot = false,
	TriggerBotDelay = 50,
GunSwap = false,
GunSwapSlots = {"", "", ""},
GunSwapDelay = 10,
	SilentAim = false,
	HitboxExpander = false,
	HitboxSize = 5,
	CamLock = false,
	CamLockMode = "First Person",
	CamLockSmoothness = 0,
	CamLockRandomParts = false,
	CamLockParts = {"Head"},
	ThirdPersonCamLock = false,
	AimAssist = false,
	AimStrength = 15,
	AimFOV = 120,
	AimDistance = 250,
	CamLockDistance = 25,
	FOV = 120,
	TargetMode = "Everyone",
	Whitelist = {},
	Blacklist = {},
	Keybinds = {},
	HoldKeybinds = {}
}

local function copyTable(source)
	local result = {}

	for key, value in pairs(source) do
		if type(value) == "table" then
			result[key] = copyTable(value)
		else
			result[key] = value
		end
	end

	return result
end

local config = copyTable(defaults)
local configFile = "moonware_config.json"

local function saveConfig()
	if type(writefile) ~= "function" then
		return false
	end

	return pcall(function()
		writefile(configFile, HttpService:JSONEncode(config))
	end)
end

local function loadConfig()
	if type(readfile) ~= "function" then
		return
	end

	local success, data = pcall(function()
		return HttpService:JSONDecode(readfile(configFile))
	end)

	if not success or type(data) ~= "table" then
		return
	end

	for key, default in pairs(defaults) do
		if type(data[key]) == type(default) then
			config[key] = data[key]
		end
	end
end

loadConfig()

-- A firing macro must never resume merely because a previous session saved it ON.
config.GunSwap = false

if config.ThirdPersonCamLock then
	config.CamLock = true
	config.CamLockMode = "Third Person"
	config.ThirdPersonCamLock = false
end

if config.CamLockMode ~= "Third Person" then
	config.CamLockMode = "First Person"
end

if config.ColorBotMinDelay <= 1 and config.ColorBotMaxDelay <= 1 then
	config.ColorBotMinDelay = 130
	config.ColorBotMaxDelay = 160
end

config.ColorBotMinDelay = math.clamp(config.ColorBotMinDelay, 0, 250)
config.ColorBotMaxDelay = math.clamp(config.ColorBotMaxDelay, 0, 250)

if not Enum.KeyCode[config.MenuKey] then
	config.MenuKey = "Insert"
end

local COLORS = {
	Background = Color3.fromRGB(19, 18, 23),
	Sidebar = Color3.fromRGB(25, 22, 29),
	Card = Color3.fromRGB(34, 29, 37),
	CardHover = Color3.fromRGB(45, 36, 48),
	Pink = Color3.fromRGB(255, 169, 205),
	PinkDark = Color3.fromRGB(99, 53, 77),
	White = Color3.fromRGB(248, 235, 242),
	Muted = Color3.fromRGB(172, 151, 165),
	Off = Color3.fromRGB(73, 65, 75),
	Green = Color3.fromRGB(148, 226, 174),
	Red = Color3.fromRGB(239, 119, 137),
	Track = Color3.fromRGB(65, 54, 68),
	Divider = Color3.fromRGB(53, 44, 56)
}

local connections = {}
local espObjects = {}
local featureControls = {}
local keybindControls = {}
local holdBindControls = {}
local sliderControls = {}
local optionControls = {}
local pages = {}
local pageButtons = {}
local transientConnections = {}

local running = true
local waitingForKey = nil
local releaseHeldKeys = nil
local flyConnection = nil
local originalSpeed = 16
local activePage = "Home"
local activeCamTarget = nil
local activeAssistTarget = nil
local cameraStepName = "MoonWareCamera"
local cameraStepBound = false
local triggerConnection = nil
local triggerTarget = nil
local triggerAcquiredAt = 0
local triggerLastShot = 0

local colorConnection = nil
local colorGeneration = 0
local colorLastShot = 0
local colorLastDetection = 0
local colorSeen = {}
local colorDiagnostics = 0

local gui
local window
local menuKeyLabel
local activeSlider = nil

local featureNames = {
	"CamLock",
	"AimAssist",
	"ColorBot",
	"TriggerBot",
	"GunSwap",
	"SilentAim",
	"HitboxExpander",
	"ESP",
	"Fly",
	"RunSpeed"
}

local featureLabels = {
	CamLock = "Cam Lock",
	AimAssist = "Aim Assist",
	ColorBot = "Color Bot",
	TriggerBot = "Trigger Bot",
	GunSwap = "Gun Swap",
	SilentAim = "Silent Aim",
	HitboxExpander = "Hitbox Expander",
	ESP = "Player ESP",
	Fly = "Fly",
	RunSpeed = "Walk Speed"
}

local pendingFeatures = {
	SilentAim = true
}


local activeHoldKeys = {}

local function featureActive(key)
	local assignedKey = config.HoldKeybinds[key]

	return config[key] == true
		and (assignedKey == nil or activeHoldKeys[key] == true)
end

local function track(connection)
	table.insert(connections, connection)
	return connection
end

local function create(class, properties, parent)
	local object = Instance.new(class)

	for key, value in pairs(properties) do
		object[key] = value
	end

	object.Parent = parent
	return object
end

local function round(object, radius)
	create("UICorner", {
		CornerRadius = UDim.new(0, radius)
	}, object)
end

local ANIMATION = {
	Hover = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Click = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Switch = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
	Open = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
	Close = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
}

local function animate(object, info, properties)
	local tween = TweenService:Create(object, info, properties)
	tween:Play()
	return tween
end

local hoverSound
local clickSound

local function playUISound(sound)
	if not sound then
		return
	end

	sound.TimePosition = 0
	sound:Play()
end

local function animateButton(button, normalColor, hoverColor)
	button.AutoButtonColor = false

	local scale = create("UIScale", {
		Scale = 1
	}, button)

	local stroke = create("UIStroke", {
		Color = COLORS.Pink,
		Transparency = 1,
		Thickness = 1.2
	}, button)

	create("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(205, 205, 205))
		}),
		Rotation = 90
	}, button)

	local restingTextColor = button.TextColor3
	local hovered = false

	button.MouseEnter:Connect(function()
		hovered = true

		animate(button, ANIMATION.Hover, {
			BackgroundColor3 = hoverColor,
			TextColor3 = COLORS.Pink
		})

		animate(scale, ANIMATION.Hover, {
			Scale = 1.018
		})

		animate(stroke, ANIMATION.Hover, {
			Transparency = 0.38
		})

		playUISound(hoverSound)
	end)

	button.MouseLeave:Connect(function()
		hovered = false

		animate(button, ANIMATION.Hover, {
			BackgroundColor3 = normalColor,
			TextColor3 = restingTextColor
		})

		animate(scale, ANIMATION.Hover, {
			Scale = 1
		})

		animate(stroke, ANIMATION.Hover, {
			Transparency = 1
		})
	end)

	button.MouseButton1Click:Connect(function()
		playUISound(clickSound)

		animate(scale, ANIMATION.Click, {
			Scale = 0.97
		})

		task.delay(0.1, function()
			if button.Parent then
				animate(scale, ANIMATION.Hover, {
					Scale = hovered and 1.018 or 1
				})
			end
		end)
	end)
end

local function getCharacter()
	local character = player.Character

	if not character then
		return nil, nil, nil
	end

	return character,
		character:FindFirstChildOfClass("Humanoid"),
		character:FindFirstChild("HumanoidRootPart")
end

local function getPlayerId(target)
	return tostring(target.UserId)
end

local function isWhitelisted(target)
	return config.Whitelist[getPlayerId(target)] == true
end

local function isBlacklisted(target)
	return config.Blacklist[getPlayerId(target)] == true
end

local function isEligible(target)
	if target == player or isWhitelisted(target) then
		return false
	end

	if config.TargetMode == "Blacklist Only" then
		return isBlacklisted(target)
	end

	return true
end

local function getDistance(target)
	local _, _, root = getCharacter()
	local targetRoot = target.Character
		and target.Character:FindFirstChild("HumanoidRootPart")

	if not root or not targetRoot then
		return nil
	end

	return (root.Position - targetRoot.Position).Magnitude
end

local function getTargetParts(target)
	if not target or not target.Parent or not isEligible(target) then
		return nil
	end

	local character = target.Character

	if not character then
		return nil
	end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	local head = character:FindFirstChild("Head")

	if not humanoid or not root or not head then
		return nil
	end

	if humanoid.Health <= 0 then
		return nil
	end

	return character, humanoid, root, head
end

local function canSeeTarget(target, position)
	local camera = workspace.CurrentCamera
	local character = target.Character
	local localCharacter = player.Character

	if not camera or not character then
		return false
	end

	local origin = camera.CFrame.Position
	local direction = position - origin

	if direction.Magnitude < 0.01 then
		return true
	end

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = localCharacter and {localCharacter} or {}
	params.IgnoreWater = true

	local result = workspace:Raycast(origin, direction, params)

	if not result then
		return true
	end

	return result.Instance:IsDescendantOf(character)
end

local function getAimPoint(target)
	local character, humanoid, root, head = getTargetParts(target)

	if not character then
		return nil
	end

	return head.Position, root
end

local silentAimTarget = nil
local silentAimPoint = nil

local function getSilentAimTarget(origin)
	local camera = workspace.CurrentCamera
	local _, humanoid, localRoot = getCharacter()

	if not camera or not localRoot or not humanoid or humanoid.Health <= 0 then
		return nil, nil
	end

	local viewport = camera.ViewportSize
	local center = Vector2.new(viewport.X / 2, viewport.Y / 2)
	local bestTarget = nil
	local bestPoint = nil
	local bestScreenDistance = math.max(1, config.FOV)

	for _, target in ipairs(Players:GetPlayers()) do
		local point, root = getAimPoint(target)

		if point and root then
			local distance = (origin - point).Magnitude

			if distance <= config.AimDistance then
				local screenPoint, visible = camera:WorldToViewportPoint(point)

				if visible and screenPoint.Z > 0 then
					local screenPosition = Vector2.new(screenPoint.X, screenPoint.Y)
					local screenDistance = (screenPosition - center).Magnitude

					if screenDistance <= bestScreenDistance
						and canSeeTarget(target, point) then
						bestScreenDistance = screenDistance
						bestTarget = target
						bestPoint = point
					end
				end
			end
		end
	end

	return bestTarget, bestPoint
end


local function getSilentAimDirection(origin)
	silentAimTarget = nil
	silentAimPoint = nil

	if not running or not config.SilentAim then
		return nil
	end

	if typeof(origin) ~= "Vector3" then
		return nil
	end

	local target, point = getSilentAimTarget(origin)

	if not target or not point then
		return nil
	end

	local direction = point - origin

	if direction.Magnitude < 0.01 then
		return nil
	end

	silentAimTarget = target
	silentAimPoint = point

	return direction.Unit
end

local function diagnoseSilentAim()
	local character = player.Character
	local tool = character and character:FindFirstChildOfClass("Tool")

	if not tool then
		print("[Moon Ware] Silent Aim: No equipped tool")
		return
	end

	print("[Moon Ware] Silent Aim equipped tool:", tool.Name)

	for _, descendant in ipairs(tool:GetDescendants()) do
		if descendant:IsA("RemoteEvent")
			or descendant:IsA("RemoteFunction")
			or descendant:IsA("BindableEvent")
			or descendant:IsA("BindableFunction")
			or descendant:IsA("LocalScript") then
			print(
				"[Moon Ware] Weapon component:",
				descendant:GetFullName(),
				descendant.ClassName
			)
		end
	end

	local camera = workspace.CurrentCamera

	if not camera then
		print("[Moon Ware] Silent Aim: Camera unavailable")
		return
	end

	local direction = getSilentAimDirection(camera.CFrame.Position)

	print(
		"[Moon Ware] Silent Aim target:",
		silentAimTarget and silentAimTarget.Name or "None"
	)

	print(
		"[Moon Ware] Silent Aim direction:",
		direction or "None"
	)
end



local camLockSelection = {target = nil, partName = nil, switchAt = 0}

local function getCamLockPoint(target)
	local character = target and target.Character
	if not character then return nil end

	local head = character:FindFirstChild("Head")
	if not config.CamLockRandomParts then
		return head and head.Position or nil
	end

	if camLockSelection.target ~= target or os.clock() >= camLockSelection.switchAt then
		camLockSelection.target = target
		local options = {}
		for _, partName in ipairs(config.CamLockParts) do
			if character:FindFirstChild(partName) then
				table.insert(options, partName)
			elseif partName == "UpperTorso" and character:FindFirstChild("Torso") then
				table.insert(options, "Torso")
			end
		end
		camLockSelection.partName = #options > 0 and options[math.random(1, #options)] or "Head"
		camLockSelection.switchAt = os.clock() + math.random(70, 130) / 100
	end

	local part = character:FindFirstChild(camLockSelection.partName or "Head") or head
	return part and part.Position or nil
end

local function getNearestCamTarget()
	local _, humanoid, localRoot = getCharacter()
	if not localRoot or not humanoid or humanoid.Health <= 0 then return nil end

	local function valid(target)
		local point, root = getAimPoint(target)
		if not point or not root then return false end
		if config.CamLockEnemyOnly and player.Team ~= nil
			and target.Team ~= nil and player.Team == target.Team then
			return false
		end
		return (localRoot.Position - root.Position).Magnitude <= config.CamLockDistance
			and canSeeTarget(target, point)
	end

	-- Preserve the current target while it remains eligible, avoiding flicker.
	if camLockSelection.target and valid(camLockSelection.target) then
		return camLockSelection.target
	end

	local bestTarget, bestDistance = nil, math.max(1, config.CamLockDistance)
	for _, target in ipairs(Players:GetPlayers()) do
		if valid(target) then
			local distance = getDistance(target)
			if distance and distance <= bestDistance then
				bestDistance = distance
				bestTarget = target
			end
		end
	end
	if bestTarget ~= camLockSelection.target then
		camLockSelection.target = bestTarget
		camLockSelection.switchAt = 0
	end
	return bestTarget
end

local function getNearestAssistTarget()
	local camera = workspace.CurrentCamera
	local _, humanoid, localRoot = getCharacter()

	if not camera or not localRoot or not humanoid or humanoid.Health <= 0 then
		return nil
	end

	local viewport = camera.ViewportSize
	local center = Vector2.new(viewport.X / 2, viewport.Y / 2)

	local bestTarget = nil
	local bestScreenDistance = math.max(1, config.AimFOV)

	for _, target in ipairs(Players:GetPlayers()) do
		local aimPoint, targetRoot = getAimPoint(target)

		if aimPoint and targetRoot
			and (not config.AimAssistEnemyOnly or player.Team == nil
				or target.Team == nil or player.Team ~= target.Team) then
			local worldDistance = (localRoot.Position - targetRoot.Position).Magnitude

			if worldDistance <= config.AimDistance then
				local screenPoint, visible = camera:WorldToViewportPoint(aimPoint)

				if visible and screenPoint.Z > 0 then
					local screenPosition = Vector2.new(screenPoint.X, screenPoint.Y)
					local screenDistance = (screenPosition - center).Magnitude

					if screenDistance <= bestScreenDistance then
						if canSeeTarget(target, aimPoint) then
							bestScreenDistance = screenDistance
							bestTarget = target
						end
					end
				end
			end
		end
	end

	return bestTarget
end

local function rotateCameraToward(position, alpha)
	local camera = workspace.CurrentCamera

	if not camera then
		return
	end

	local current = camera.CFrame
	local origin = current.Position
	local direction = position - origin

	if direction.Magnitude < 0.01 then
		return
	end

	local desired = CFrame.lookAt(origin, position)
	camera.CFrame = current:Lerp(desired, math.clamp(alpha, 0, 1))
end

local function updateCamera(dt)
	if not running then return end
	local camera = workspace.CurrentCamera
	if not camera or camera.CameraType == Enum.CameraType.Scriptable then return end

	if featureActive("CamLock") then
		local target = getNearestCamTarget()
		activeCamTarget = target
		activeAssistTarget = nil

		if target then
			local point = getCamLockPoint(target)
			if point then
				local smoothness = math.clamp(config.CamLockSmoothness, 0, 10)
				if config.CamLockMode == "Third Person" then
					-- Do not fight a locked/recentered cursor or the menu's input.
					if window and window.Visible then
						camLockSelection.cursorLastMouse = nil
						camLockSelection.cursorNoResponse = 0
					elseif UIS.MouseBehavior ~= Enum.MouseBehavior.Default then
						camLockSelection.cursorLastMouse = nil
						if not camLockSelection.lockedCursorWarning then
							camLockSelection.lockedCursorWarning = true
							warn("[Moon Ware] Third-person cursor lock is paused: Roblox has locked the mouse position.")
						end
					else
						local mover = type(mousemoverel) == "function" and mousemoverel
							or (type(Input) == "table" and type(Input.MouseMove) == "function" and Input.MouseMove)
						if not mover then
							if not camLockSelection.cursorWarningShown then
								camLockSelection.cursorWarningShown = true
								warn("[Moon Ware] Third-person cursor control is unavailable in this executor.")
							end
						elseif not camLockSelection.cursorNoResponseBlocked then
							local projected, onScreen = camera:WorldToScreenPoint(point)
							if onScreen and projected.Z > 0 then
								local currentMouse = UIS:GetMouseLocation()
								local lastMouse = camLockSelection.cursorLastMouse
								if lastMouse then
									local actualMotion = (currentMouse - lastMouse).Magnitude
									if actualMotion < 1.5 and (camLockSelection.cursorLastMove or 0) > 6 then
										camLockSelection.cursorNoResponse = (camLockSelection.cursorNoResponse or 0) + 1
									else
										camLockSelection.cursorNoResponse = 0
									end
								end
								camLockSelection.cursorLastMouse = currentMouse
								if (camLockSelection.cursorNoResponse or 0) >= 6 then
									camLockSelection.cursorNoResponseBlocked = true
									warn("[Moon Ware] Cursor movement did not change the observed mouse position; cursor lock paused to prevent jitter. Toggle Cam Lock to retry.")
								else
									local error = Vector2.new(projected.X, projected.Y) - currentMouse
									local distance = error.Magnitude
									-- Subpixel corrections on moving character rigs visibly oscillate.
									if distance > 7 then
										local response = 1 - math.exp(-math.min(dt, 0.05) * (13 / (1 + smoothness * 0.35)))
										local move = error * response
										if move.Magnitude > 26 then
											move = move.Unit * 26
										end
										local x, y = math.round(move.X), math.round(move.Y)
										camLockSelection.cursorLastMove = math.sqrt(x * x + y * y)
										if x ~= 0 or y ~= 0 then
											pcall(mover, x, y)
										end
									else
										camLockSelection.cursorLastMove = 0
									end
								end
							end
						end
					end
				else
					-- Preserve the existing immediate first-person behavior.
					local alpha = smoothness <= 1 and 1 or 1 - math.exp(-(55 / (0.5 + smoothness)) * math.min(dt, 0.1))
					rotateCameraToward(point, alpha)
				end
			end
		end
		return
	end

	activeCamTarget = nil
	camLockSelection.target = nil
	camLockSelection.cursorLastMouse = nil
	camLockSelection.cursorNoResponse = 0
	camLockSelection.cursorNoResponseBlocked = false
	camLockSelection.cursorLastMove = 0
	if featureActive("AimAssist") then
		local target = getNearestAssistTarget()
		activeAssistTarget = target
		if target then
			local point = getAimPoint(target)
			if point then
				local rate = math.clamp(config.AimStrength, 1, 100) * 0.3
				rotateCameraToward(point, 1 - math.exp(-rate * math.min(dt, 0.1)))
			end
		end
	else
		activeAssistTarget = nil
	end
end

local function startCameraSystem()
	if cameraStepBound then
		return
	end

	cameraStepBound = true

	RunService:BindToRenderStep(
		cameraStepName,
		Enum.RenderPriority.Camera.Value + 3,
		updateCamera
	)
end

local function stopCameraSystem()
	if cameraStepBound then
		RunService:UnbindFromRenderStep(cameraStepName)
		cameraStepBound = false
	end

	activeCamTarget = nil
	activeAssistTarget = nil
end

local cameraState = {
	active = false,
	minZoom = nil,
	maxZoom = nil,
	mode = nil
}

local function updateThirdPersonCamera()
	if config.CamLock then
		if not cameraState.active then
			cameraState.minZoom = player.CameraMinZoomDistance
			cameraState.maxZoom = player.CameraMaxZoomDistance
			cameraState.mode = player.CameraMode
			cameraState.active = true
		end

		if config.CamLockMode == "Third Person" then
			player.CameraMode = Enum.CameraMode.Classic
			player.CameraMaxZoomDistance = math.max(12, cameraState.maxZoom or 12)
			player.CameraMinZoomDistance = 8
		else
			player.CameraMinZoomDistance = cameraState.minZoom or 0.5
			player.CameraMaxZoomDistance = cameraState.maxZoom or 12
			player.CameraMode = Enum.CameraMode.LockFirstPerson
		end
	elseif cameraState.active then
		cameraState.active = false

		if cameraState.mode then
			player.CameraMode = cameraState.mode
		end

		if cameraState.minZoom then
			player.CameraMinZoomDistance = cameraState.minZoom
		end

		if cameraState.maxZoom then
			player.CameraMaxZoomDistance = cameraState.maxZoom
		end

		cameraState.minZoom = nil
		cameraState.maxZoom = nil
		cameraState.mode = nil
	end
end

local function refreshCameraSystem()
	updateThirdPersonCamera()

	if config.CamLock or config.AimAssist then
		startCameraSystem()
	else
		stopCameraSystem()
	end
end

local function isESPTeammate(target)
	if not config.ESPEnemyOnly then
		return false
	end

	if player.Team == nil or target.Team == nil then
		return false
	end

	return player.Team == target.Team
end

local function clearPlayerESP(target)
	local objects = espObjects[target]

	if not objects then
		return
	end

for _, connection in ipairs(objects.connections) do
	connection:Disconnect()
end

if objects.armorConnection then
	objects.armorConnection:Disconnect()
	objects.armorConnection = nil
end

	if objects.highlight then
		objects.highlight:Destroy()
	end

	if objects.billboard then
		objects.billboard:Destroy()
	end

	if objects.tracer then
		objects.tracer:Destroy()
	end

	espObjects[target] = nil
end

local function clearESP()
	for target in pairs(espObjects) do
		clearPlayerESP(target)
	end
end


local function getArmorValueObject(target)
	local playersFolder = workspace:FindFirstChild("Players")
	local targetFolder = playersFolder and playersFolder:FindFirstChild(target.Name)
	local bodyEffects = targetFolder and targetFolder:FindFirstChild("BodyEffects")
	local armor = bodyEffects and bodyEffects:FindFirstChild("Armor")

	if armor and (armor:IsA("IntValue") or armor:IsA("NumberValue")) then
		return armor
	end

	return nil
end

local function getArmorMaximum(armor)
	if not armor then
		return 200
	end

	local maximum = armor:GetAttribute("MaxValue")
		or armor:GetAttribute("MaxArmor")

	local parent = armor.Parent
	local maxValue = parent and (
		parent:FindFirstChild("MaxArmor")
		or parent:FindFirstChild("MaxValue")
	)

	if maxValue and (maxValue:IsA("IntValue") or maxValue:IsA("NumberValue")) then
		maximum = maxValue.Value
	end

	maximum = tonumber(maximum)

	if not maximum or maximum <= 0 then
		maximum = 200
	end

	return maximum
end

local function updateESPLabel(target, objects)
	if not running or not featureActive("ESP") then
		return
	end

	if not objects.label or not objects.humanoid then
		return
	end

	local humanoid = objects.humanoid
	local lines = {}

	if config.ESPNames then
		table.insert(lines, target.DisplayName)
	end

	if config.ESPDistance then
		local distance = getDistance(target)

		if distance then
			table.insert(lines, math.floor(distance) .. " studs")
		end
	end

	objects.label.Text = table.concat(lines, "\n")

	if objects.healthTrack and objects.healthFill then
		objects.healthTrack.Visible = config.ESPHealth

		local maximum = math.max(humanoid.MaxHealth, 1)
		local health = math.clamp(humanoid.Health / maximum, 0, 1)

		objects.healthFill.Size = UDim2.new(health, 0, 1, 0)

		if health > 0.6 then
			objects.healthFill.BackgroundColor3 = COLORS.Green
		elseif health > 0.3 then
			objects.healthFill.BackgroundColor3 = Color3.fromRGB(255, 190, 120)
		else
			objects.healthFill.BackgroundColor3 = COLORS.Red
		end
	end

	if objects.armorTrack and objects.armorFill then
		local armorObject = getArmorValueObject(target)

		if armorObject ~= objects.armorValueObject then
			if objects.armorConnection then
				objects.armorConnection:Disconnect()
				objects.armorConnection = nil
			end

			objects.armorValueObject = armorObject

			if armorObject then
				objects.armorConnection = armorObject.Changed:Connect(function()
					updateESPLabel(target, objects)
				end)
			end
		end

		local armor = armorObject and armorObject.Value or 0
		local maximum = getArmorMaximum(armorObject)
		local fraction = math.clamp(armor / maximum, 0, 1)

		objects.armorTrack.Visible = armorObject ~= nil and armor > 0
		objects.armorFill.Size = UDim2.new(fraction, 0, 1, 0)
	end
end


local function addESP(target)
	clearPlayerESP(target)

	if not running or not config.ESP or not isEligible(target)
		or isESPTeammate(target) then
		return
	end

	local character = target.Character

	if not character then
		return
	end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local head = character:FindFirstChild("Head")

	if not humanoid or not head then
		return
	end

	local highlight = create("Highlight", {
		Name = "MoonWareHighlight",
		Adornee = character,
		FillColor = COLORS.Pink,
		OutlineColor = COLORS.Pink,
		FillTransparency = 0.8,
		OutlineTransparency = 0,
		DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	}, character)

	local billboard = create("BillboardGui", {
		Name = "MoonWarePlayerInfo",
		Adornee = head,
		Size = UDim2.fromOffset(190, 66),
		StudsOffset = Vector3.new(0, 3.25, 0),
		AlwaysOnTop = true,
		MaxDistance = 2000
	}, playerGui)

	-- Player name and distance, underneath the bars.
	local label = create("TextLabel", {
		Size = UDim2.new(1, 0, 0, 44),
		Position = UDim2.fromOffset(0, 18),
		BackgroundTransparency = 1,
		TextColor3 = COLORS.Pink,
		TextStrokeColor3 = Color3.new(0, 0, 0),
		TextStrokeTransparency = 0.25,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top
	}, billboard)

	-- Armor bar (top).
	local armorTrack = create("Frame", {
		Name = "ArmorBarBackground",
		Size = UDim2.new(1, -30, 0, 4),
		Position = UDim2.fromOffset(15, 4),
		BackgroundColor3 = COLORS.Track,
		BorderSizePixel = 0,
		Visible = false
	}, billboard)

	local armorFill = create("Frame", {
		Name = "ArmorBarFill",
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = Color3.fromRGB(95, 175, 255),
		BorderSizePixel = 0
	}, armorTrack)

	-- Health bar (under armor).
	local healthTrack = create("Frame", {
		Name = "HealthBarBackground",
		Size = UDim2.new(1, -30, 0, 4),
		Position = UDim2.fromOffset(15, 10),
		BackgroundColor3 = COLORS.Track,
		BorderSizePixel = 0,
		Visible = false
	}, billboard)

	local healthFill = create("Frame", {
		Name = "HealthBarFill",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = COLORS.Green,
		BorderSizePixel = 0
	}, healthTrack)

	local tracer = create("Frame", {
		Name = "MoonWareTracer",
		Size = UDim2.fromOffset(0, 2),
		BackgroundColor3 = COLORS.Pink,
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Visible = false,
		ZIndex = 2
	}, gui)

	local objects = {
		highlight = highlight,
		billboard = billboard,
		label = label,
		healthTrack = healthTrack,
		healthFill = healthFill,
		armorTrack = armorTrack,
		armorFill = armorFill,
		armorValueObject = nil,
		armorConnection = nil,
		humanoid = humanoid,
		tracer = tracer,
		connections = {}
	}

	espObjects[target] = objects

	table.insert(
		objects.connections,
		humanoid.HealthChanged:Connect(function()
			updateESPLabel(target, objects)
		end)
	)

	table.insert(
		objects.connections,
		humanoid:GetPropertyChangedSignal("MaxHealth"):Connect(function()
			updateESPLabel(target, objects)
		end)
	)

	updateESPLabel(target, objects)
end

local function refreshESP()
	clearESP()

	if not featureActive("ESP") then
		return
	end

	for _, target in ipairs(Players:GetPlayers()) do
		if target ~= player then
			addESP(target)
		end
	end
end

local function stopFly()
	if flyConnection then
		flyConnection:Disconnect()
		flyConnection = nil
	end

	local _, humanoid, root = getCharacter()

	if humanoid then
		humanoid.PlatformStand = false
	end

	if root then
		root.AssemblyLinearVelocity = Vector3.zero
	end
end

local function startFly()
	if flyConnection then
		return
	end

	local character, humanoid, root = getCharacter()

	if not character or not humanoid or not root then
		return
	end

	humanoid.PlatformStand = true

	flyConnection = RunService.Heartbeat:Connect(function()
		if not running or not config.Fly or not root.Parent
			or humanoid.Health <= 0 then
			stopFly()
			return
		end

		local camera = workspace.CurrentCamera

		if not camera then
			return
		end

		local forward = camera.CFrame.LookVector
		local right = camera.CFrame.RightVector

		forward = Vector3.new(forward.X, 0, forward.Z)
		right = Vector3.new(right.X, 0, right.Z)

		local direction = Vector3.zero

		if UIS:IsKeyDown(Enum.KeyCode.W) then
			direction += forward
		end

		if UIS:IsKeyDown(Enum.KeyCode.S) then
			direction -= forward
		end

		if UIS:IsKeyDown(Enum.KeyCode.A) then
			direction -= right
		end

		if UIS:IsKeyDown(Enum.KeyCode.D) then
			direction += right
		end

		if UIS:IsKeyDown(Enum.KeyCode.Space) then
			direction += Vector3.yAxis
		end

		if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
			direction -= Vector3.yAxis
		end

		if direction.Magnitude > 0 then
			direction = direction.Unit
		end

		root.AssemblyLinearVelocity = direction * config.FlySpeed
	end)
end

local function diagnoseSpeed(humanoid)
	print("[Moon Ware] Requested WalkSpeed:", config.WalkSpeed)
	print("[Moon Ware] Immediate WalkSpeed:", humanoid.WalkSpeed)

	task.delay(0.5, function()
		if running and humanoid.Parent then
			print("[Moon Ware] WalkSpeed after 0.5s:", humanoid.WalkSpeed)
		end
	end)
end

local function applyRunSpeed()
	local _, humanoid = getCharacter()

	if not humanoid then
		return
	end

if featureActive("RunSpeed") then
		humanoid.WalkSpeed = config.WalkSpeed
		diagnoseSpeed(humanoid)
	else
		humanoid.WalkSpeed = originalSpeed
	end
end

local function getTriggerTarget()
	local camera = workspace.CurrentCamera
	local character, humanoid = getCharacter()

	if not camera or not character or not humanoid or humanoid.Health <= 0 then
		return nil, nil
	end

	local tool = character:FindFirstChildOfClass("Tool")

	if not tool or not tool.Enabled then
		return nil, nil
	end

	local viewport = camera.ViewportSize
	local ray = camera:ViewportPointToRay(viewport.X * 0.5, viewport.Y * 0.5)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = {character}
	params.IgnoreWater = true

	local result = workspace:Raycast(ray.Origin, ray.Direction * 1000, params)

	if not result then
		return nil, nil
	end

	local hit = result.Instance
	local model = hit:FindFirstAncestorOfClass("Model")

	while model do
		local target = Players:GetPlayerFromCharacter(model)

		if target then
			if getTargetParts(target) then
				return target, tool
			end

			return nil, nil
		end

		model = model.Parent and model.Parent:FindFirstAncestorOfClass("Model")
	end

	return nil, nil
end

local function stopTriggerBot()
	if triggerConnection then
		triggerConnection:Disconnect()
		triggerConnection = nil
	end

	triggerTarget = nil
	triggerAcquiredAt = 0
	triggerLastShot = 0
end

local function startTriggerBot()
	if triggerConnection then
		return
	end

	triggerConnection = RunService.Heartbeat:Connect(function()
		if not running or not config.TriggerBot then
			stopTriggerBot()
			return
		end

		local target, tool = getTriggerTarget()
		local now = os.clock()

		if not target then
			triggerTarget = nil
			triggerAcquiredAt = 0
			return
		end

		if target ~= triggerTarget then
			triggerTarget = target
			triggerAcquiredAt = now
		end

		local delaySeconds = math.clamp(config.TriggerBotDelay, 0, 300) / 1000

		if now - triggerAcquiredAt >= delaySeconds and now - triggerLastShot >= 0.15 then
			triggerLastShot = now
			pcall(function()
				tool:Activate()
			end)
		end
	end)
end

local function colorDistanceToSegment(point, startPoint, endPoint)
	local segment = endPoint - startPoint
	local lengthSquared = segment:Dot(segment)

	if lengthSquared < 0.0001 then
		return (point - startPoint).Magnitude
	end

	local fraction = math.clamp(
		(point - startPoint):Dot(segment) / lengthSquared,
		0,
		1
	)

	local closest = startPoint + segment * fraction
	return (point - closest).Magnitude
end

local function colorGetEndpoints(object)
	if object:IsA("Beam") or object:IsA("Trail") then
		local attachment0 = object.Attachment0
		local attachment1 = object.Attachment1

		if attachment0 and attachment1 then
			return attachment0.WorldPosition, attachment1.WorldPosition
		end
	elseif object:IsA("BasePart") then
		local size = object.Size
		local longest = math.max(size.X, size.Y, size.Z)
		local shortest = math.min(size.X, size.Y, size.Z)

		if longest < 2 or longest < shortest * 4 then
			return nil
		end

		local axis

		if longest == size.X then
			axis = object.CFrame.RightVector
		elseif longest == size.Y then
			axis = object.CFrame.UpVector
		else
			axis = object.CFrame.LookVector
		end

		local half = axis * longest * 0.5

		return object.Position - half, object.Position + half
	end

	return nil
end

local function colorFindShooter(object, startPoint, endPoint)
	local model = object:FindFirstAncestorOfClass("Model")

	while model do
		local target = Players:GetPlayerFromCharacter(model)

		if target then
			if getTargetParts(target) then
				return target
			end

			return nil
		end

		model = model.Parent and model.Parent:FindFirstAncestorOfClass("Model")
	end

	local bestTarget = nil
	local bestDistance = 18

	for _, target in ipairs(Players:GetPlayers()) do
		local character, humanoid, root, head = getTargetParts(target)

		if character and root and head then
			local startDistance = math.min(
				(head.Position - startPoint).Magnitude,
				(root.Position - startPoint).Magnitude
			)

			local endDistance = math.min(
				(head.Position - endPoint).Magnitude,
				(root.Position - endPoint).Magnitude
			)

			local distance = math.min(startDistance, endDistance)

			if distance < bestDistance then
				bestDistance = distance
				bestTarget = target
			end
		end
	end

	return bestTarget
end

local function stopColorBot()
	colorGeneration += 1

	if colorConnection then
		colorConnection:Disconnect()
		colorConnection = nil
	end

	table.clear(colorSeen)
	colorLastDetection = 0
	colorLastShot = 0

	print("[Moon Ware] Color Bot stopped")
end

local function colorInspect(object)
	if not running or not config.ColorBot then
		return
	end

	if colorSeen[object] then
		return
	end

	if not (
		object:IsA("Beam")
			or object:IsA("Trail")
			or object:IsA("BasePart")
		) then
		return
	end

	local character, humanoid, root = getCharacter()

	if not character or not root or not humanoid or humanoid.Health <= 0 then
		return
	end

	if object:IsDescendantOf(character) then
		return
	end

	colorSeen[object] = true

	task.delay(2, function()
		colorSeen[object] = nil
	end)

	local generation = colorGeneration

	task.defer(function()
		if not running or not config.ColorBot or generation ~= colorGeneration then
			return
		end

		if not object.Parent then
			return
		end

		local startPoint, endPoint = colorGetEndpoints(object)

		if not startPoint then
			return
		end

		local distance = colorDistanceToSegment(
			root.Position,
			startPoint,
			endPoint
		)

		if distance > math.clamp(config.ColorBotRadius, 2, 30) then
			return
		end

		local now = os.clock()

		if now - colorDiagnostics >= 0.15 then
			colorDiagnostics = now

			print(
				"[Moon Ware] Color Bot nearby object:",
				object:GetFullName(),
				"| Class:",
				object.ClassName,
				"| Distance:",
				math.floor(distance * 100) / 100
			)
		end

		local shooter = colorFindShooter(object, startPoint, endPoint)

		if not shooter then
			print("[Moon Ware] Color Bot: nearby object, shooter unidentified")
			return
		end

		if config.ColorBotHost == 0 or shooter.UserId ~= config.ColorBotHost then
			return
		end

		if now - colorLastDetection < 0.2 then
			return
		end

		colorLastDetection = now

		print(
			"[Moon Ware] Color Bot detected possible shot from:",
			shooter.Name
		)

		local minimum = math.clamp(config.ColorBotMinDelay, 0, 250)
		local maximum = math.clamp(config.ColorBotMaxDelay, 0, 250)

		if minimum > maximum then
			minimum, maximum = maximum, minimum
		end

		local delayMilliseconds = Random.new():NextInteger(
			math.floor(minimum),
			math.floor(maximum)
		)

		local delaySeconds = delayMilliseconds / 1000

		print(
			"[Moon Ware] Color Bot randomized delay:",
			delayMilliseconds,
			"ms"
		)

		task.delay(delaySeconds, function()
			if not running or not config.ColorBot or generation ~= colorGeneration then
				return
			end

			if shooter.UserId ~= config.ColorBotHost then
				return
			end

			if not getTargetParts(shooter) then
				return
			end

			local localCharacter, localHumanoid = getCharacter()

			if not localCharacter or not localHumanoid or localHumanoid.Health <= 0 then
				return
			end

			local tool = localCharacter:FindFirstChildOfClass("Tool")

			if not tool or not tool.Enabled then
				print("[Moon Ware] Color Bot: no enabled equipped tool")
				return
			end

			local shotTime = os.clock()

			if shotTime - colorLastShot < 0.25 then
				return
			end

			colorLastShot = shotTime

			local success, err = pcall(function()
				tool:Activate()
			end)

			if success then
				print("[Moon Ware] Color Bot: Tool:Activate() called")
			else
				warn("[Moon Ware] Color Bot activation failed:", err)
			end
		end)
	end)
end

local function startColorBot()
	if colorConnection then
		return
	end

	colorGeneration += 1
	colorLastShot = 0
	colorLastDetection = 0
	colorDiagnostics = 0
	table.clear(colorSeen)

	colorConnection = workspace.DescendantAdded:Connect(colorInspect)

	print("[Moon Ware] Color Bot started")
	print("[Moon Ware] Detection radius:", config.ColorBotRadius, "studs")
	print("[Moon Ware] Minimum delay:", config.ColorBotMinDelay, "ms")
	print("[Moon Ware] Maximum delay:", config.ColorBotMaxDelay, "ms")
end

-- Gun Swap is a held/toggled, slot-ordered firing sequence, not empty-ammo auto-swap.
local gunSwapController = {}
do
	local generation = 0
	local warningAt = 0

	local function ammoOf(tool)
		if not tool or not tool:IsA("Tool") then return nil end
		local ammo = tool:FindFirstChild("Ammo")
		if ammo and (ammo:IsA("IntValue") or ammo:IsA("NumberValue")) then
			return ammo.Value
		end
		return nil
	end

	local function scan()
		local inventory = {}
		local character = player.Character
		local backpack = player:FindFirstChildOfClass("Backpack")
		for _, container in ipairs({character, backpack}) do
			if container then
				for _, tool in ipairs(container:GetChildren()) do
					if tool:IsA("Tool") and ammoOf(tool) ~= nil then
						table.insert(inventory, tool)
					end
				end
			end
		end
		return inventory
	end

	function gunSwapController.names()
		local names, seen = {}, {}
		for _, tool in ipairs(scan()) do
			if not seen[tool.Name] then
				seen[tool.Name] = true
				table.insert(names, tool.Name)
			end
		end
		table.sort(names)
		return names
	end

	function gunSwapController.stop()
		generation += 1
	end

	function gunSwapController.start()
		gunSwapController.stop()
		if not running or not config.GunSwap then return end
		local token = generation
		task.spawn(function()
			local nextSlot = 1
			while running and config.GunSwap and generation == token do
				local character, humanoid = getCharacter()
				if not character or not humanoid or humanoid.Health <= 0 then
					task.wait(0.2)
				else
					local inventory = scan()
					local chosen
					for offset = 0, 2 do
						local slot = (nextSlot - 1 + offset) % 3 + 1
						local name = config.GunSwapSlots[slot]
						if name and name ~= "" then
							for _, tool in ipairs(inventory) do
								local ammo = ammoOf(tool)
								if tool.Name == name and ammo and ammo > 0 and tool.Enabled then
									chosen = tool
									nextSlot = slot % 3 + 1
									break
								end
							end
						end
						if chosen then break end
					end
					if chosen then
						if chosen.Parent ~= character then
							pcall(function() humanoid:EquipTool(chosen) end)
							task.wait(0.04)
						end
						if generation == token and config.GunSwap and chosen.Parent == character then
							local before = ammoOf(chosen)
							pcall(function() chosen:Activate() end)

							local elapsed = 0

							repeat
								elapsed += task.wait(0.01)
							until generation ~= token
								or not config.GunSwap
								or elapsed >= 0.05
								or (before ~= nil and ammoOf(chosen) ~= before)

-- Configurable delay before switching to the next weapon.
local swapDelay = math.clamp(
	tonumber(config.GunSwapDelay) or 100,
	1,
	350
)

task.wait(swapDelay / 1000)
						end
					else
						if os.clock() - warningAt > 8 then
							warningAt = os.clock()
							print("[Moon Ware] Gun Swap: no loaded gun in configured slots; open Gun Swap Slots.")
						end
						task.wait(0.2)
					end
				end
			end
		end)
	end
end

local function stopGunSwap()
	gunSwapController.stop()
end

local function startGunSwap()
	gunSwapController.start()
end

local hitboxController = {}

do
	local modifiedParts = {}
	local hitboxConnection = nil
	local hitboxElapsed = 0

	local function restorePart(part, original)
		if not part then
			return
		end

		pcall(function()
			part.Size = original.Size
			part.Transparency = original.Transparency
			part.CanCollide = original.CanCollide
			part.CanQuery = original.CanQuery
			part.Massless = original.Massless
		end)
	end

	local function restoreAll()
		for part, original in pairs(modifiedParts) do
			restorePart(part, original)
			modifiedParts[part] = nil
		end
	end

	local function updateHitboxes()
		local wanted = {}
		local size = math.clamp(config.HitboxSize, 2, 20)

		for _, target in ipairs(Players:GetPlayers()) do
			local character, humanoid, root = getTargetParts(target)

			if character and humanoid and root
				and (not config.HitboxEnemyOnly or player.Team == nil
					or target.Team == nil or player.Team ~= target.Team) then
				wanted[root] = true

				if not modifiedParts[root] then
					modifiedParts[root] = {
						Size = root.Size,
						Transparency = root.Transparency,
						CanCollide = root.CanCollide,
						CanQuery = root.CanQuery,
						Massless = root.Massless
					}
				end

				pcall(function()
					root.Size = Vector3.new(size, size, size)
					root.Transparency = 0.7
					root.CanCollide = false
					root.CanQuery = true
					root.Massless = true
				end)
			end
		end

		for part, original in pairs(modifiedParts) do
			if not wanted[part] then
				restorePart(part, original)
				modifiedParts[part] = nil
			end
		end
	end

	hitboxController.stop = function()
		if hitboxConnection then
			hitboxConnection:Disconnect()
			hitboxConnection = nil
		end

		hitboxElapsed = 0
		restoreAll()
	end

	hitboxController.refresh = function()
		if not running or not featureActive("HitboxExpander") then
			hitboxController.stop()
			return
		end

		updateHitboxes()

		if hitboxConnection then
			return
		end

		hitboxElapsed = 0
		hitboxConnection = RunService.Heartbeat:Connect(function(dt)
			if not running or not config.HitboxExpander then
				hitboxController.stop()
				return
			end

			hitboxElapsed += dt

			if hitboxElapsed >= 0.3 then
				hitboxElapsed = 0
				updateHitboxes()
			end
		end)
	end
end

local function applyFeature(key)
	local active = featureActive(key)

	if key == "ESP" then
		if active then
			refreshESP()
		else
			clearESP()
		end

	elseif key == "Fly" then
		if active then
			startFly()
		else
			stopFly()
		end

	elseif key == "RunSpeed" then
		applyRunSpeed()

	elseif key == "ColorBot" then
		if active then
			startColorBot()
		else
			stopColorBot()
		end

	elseif key == "TriggerBot" then
		if active then
			startTriggerBot()
		else
			stopTriggerBot()
		end

	elseif key == "GunSwap" then
		if active then
			startGunSwap()
		else
			stopGunSwap()
		end

	elseif key == "CamLock" or key == "AimAssist" then
		if key == "CamLock" then
			camLockSelection.target = nil
		end

		refreshCameraSystem()

	elseif key == "HitboxExpander" then
		hitboxController.refresh()

	elseif key == "SilentAim" then
		silentAimTarget = nil
		silentAimPoint = nil

	elseif pendingFeatures[key] then
		print("[Moon Ware] " .. featureLabels[key] .. " is not implemented yet")
	end
end

local function setFeature(key, enabled)
	config[key] = enabled

	if not enabled then
		activeHoldKeys[key] = nil
	end

	if key == "CamLock" then
		camLockSelection.cursorNoResponseBlocked = false
		camLockSelection.cursorLastMouse = nil
		camLockSelection.cursorNoResponse = 0
	end

	applyFeature(key)
	saveConfig()

	if featureControls[key] then
		featureControls[key]()
	end
end

local function updatePlayerFilters()
	activeCamTarget = nil
	activeAssistTarget = nil
	refreshESP()
	hitboxController.refresh()
	saveConfig()
end

local function watchPlayer(target)
	if target == player then
		return
	end

	track(target:GetPropertyChangedSignal("Team"):Connect(function()
		if running and featureActive("ESP") and config.ESPEnemyOnly then
			addESP(target)
		end
	end))

	track(target.CharacterAdded:Connect(function()
		task.wait(0.4)

		if running then
			addESP(target)
		end
	end))
end

track(player:GetPropertyChangedSignal("Team"):Connect(function()
	if running and featureActive("ESP") and config.ESPEnemyOnly then
		refreshESP()
	end
end))

track(Players.PlayerAdded:Connect(watchPlayer))

for _, target in ipairs(Players:GetPlayers()) do
	watchPlayer(target)
end

track(Players.PlayerRemoving:Connect(function(target)
	clearPlayerESP(target)

	if activeCamTarget == target then
		activeCamTarget = nil
	end

	if activeAssistTarget == target then
		activeAssistTarget = nil
	end
end))

track(player.CharacterAdded:Connect(function(character)
	stopFly()

	local humanoid = character:WaitForChild("Humanoid")
	character:WaitForChild("HumanoidRootPart")

	originalSpeed = humanoid.WalkSpeed
	activeCamTarget = nil
	activeAssistTarget = nil

if featureActive("RunSpeed") then
		applyRunSpeed()
	end

	if featureActive("Fly") then
		task.wait(0.25)

		if running and featureActive("Fly") then
			startFly()
		end
	end
end))

gui = create("ScreenGui", {
	Name = "MoonWare",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 100,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, playerGui)

hoverSound = create("Sound", {
	Name = "MoonWareHover",
	SoundId = "rbxassetid://6895079853",
	Volume = 0.4
}, gui)

clickSound = create("Sound", {
	Name = "MoonWareClick",
	SoundId = "rbxassetid://8816939097",
	Volume = 0.12
}, gui)

window = create("Frame", {
Size = UDim2.fromOffset(900, 560),
Position = UDim2.new(0.5, -450, 0.5, -280),
	BackgroundColor3 = COLORS.Background,
	BorderSizePixel = 0,
	Visible = false,
	Active = true,
	Draggable = true
}, gui)

round(window, 14)

local windowStroke = create("UIStroke", {
	Color = COLORS.Pink,
	Transparency = 0.45,
	Thickness = 1.5,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border
}, window)

local windowStrokeGradient = create("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 190, 220)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(110, 62, 88)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 190, 220))
	}),
	Rotation = 0
}, windowStroke)

TweenService:Create(windowStrokeGradient, TweenInfo.new(7, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1), {
	Rotation = 360
}):Play()

create("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 26, 39)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(24, 20, 29)),
		ColorSequenceKeypoint.new(1, COLORS.Background)
	}),
	Rotation = 115
}, window)

local windowScale = create("UIScale", {
	Scale = 1
}, window)

local menuAnimating = false
local menuTween

window.AnchorPoint = Vector2.new(0.5, 0.5)
window.Position = UDim2.fromScale(0.5, 0.5)
window.Size = UDim2.fromOffset(900, 560)
window.Visible = false

local windowShadow = create("Frame", {
	Name = "WindowShadow",
	AnchorPoint = Vector2.new(0.5, 0.5),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ZIndex = 0,
	Visible = false
}, gui)

for layerIndex = 1, 7 do
	local spread = layerIndex * 2

	local shadowLayer = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(1, spread * 2, 1, spread * 2),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.94,
		BorderSizePixel = 0
	}, windowShadow)

	round(shadowLayer, 14 + spread)
end

local function syncWindowShadow()
	local size = window.AbsoluteSize
	windowShadow.Visible = window.Visible
	windowShadow.Size = UDim2.fromOffset(size.X, size.Y)
	windowShadow.Position = UDim2.new(window.Position.X.Scale, window.Position.X.Offset, window.Position.Y.Scale, window.Position.Y.Offset + 3)
end

window:GetPropertyChangedSignal("AbsolutePosition"):Connect(syncWindowShadow)
window:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncWindowShadow)
window:GetPropertyChangedSignal("Visible"):Connect(syncWindowShadow)
syncWindowShadow()

track(RunService.RenderStepped:Connect(function()
	if window.Visible then
		syncWindowShadow()
	end
end))

local windowSheen = create("Frame", {
	Name = "WindowSheen",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	BorderSizePixel = 0
}, window)

round(windowSheen, 14)

create("UIGradient", {
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.9),
		NumberSequenceKeypoint.new(0.3, 1),
		NumberSequenceKeypoint.new(1, 1)
	}),
	Rotation = 90
}, windowSheen)

local sidebar = create("Frame", {
	Size = UDim2.new(0, 175, 1, 0),
	BackgroundColor3 = COLORS.Sidebar,
	BorderSizePixel = 0,
	ClipsDescendants = true
}, window)

round(sidebar, 14)

create("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(43, 30, 44)),
		ColorSequenceKeypoint.new(0.45, Color3.fromRGB(30, 24, 34)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 20, 28))
	}),
	Rotation = 90
}, sidebar)

create("UIStroke", {
	Color = COLORS.Pink,
	Transparency = 0.86,
	Thickness = 1
}, sidebar)

local sidebarDivider = create("Frame", {
	Size = UDim2.new(0, 1, 1, -28),
	Position = UDim2.new(1, -1, 0, 14),
	BackgroundColor3 = COLORS.Pink,
	BackgroundTransparency = 0.82,
	BorderSizePixel = 0
}, sidebar)

local sidebarGlow = create("Frame", {
	Name = "SakuraGlow",
	Size = UDim2.fromOffset(210, 150),
	Position = UDim2.fromOffset(-45, -65),
	BackgroundColor3 = COLORS.Pink,
	BackgroundTransparency = 0.94,
	BorderSizePixel = 0
}, sidebar)

round(sidebarGlow, 100)

TweenService:Create(sidebarGlow, TweenInfo.new(3.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
	BackgroundTransparency = 0.86
}):Play()

local sidebarShade = create("Frame", {
	Name = "SidebarShade",
	Size = UDim2.new(0, 24, 1, -28),
	Position = UDim2.new(1, -24, 0, 14),
	BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	BorderSizePixel = 0
}, sidebar)

create("UIGradient", {
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(1, 0.5)
	})
}, sidebarShade)

local brandIcon = create("ImageLabel", {
	Name = "BrandIcon",
	Size = UDim2.fromOffset(34, 34),
	Position = UDim2.fromOffset(13, 17),
	BackgroundTransparency = 1,
	Image = "rbxassetid://84292051763908",
	ImageColor3 = COLORS.Pink,
	ScaleType = Enum.ScaleType.Fit
}, sidebar)

local brandTitle = create("TextLabel", {
	Name = "BrandTitle",
	Size = UDim2.fromOffset(115, 29),
	Position = UDim2.fromOffset(49, 16),
	BackgroundTransparency = 1,
	Text = "moonware",
	Font = Enum.Font.Garamond,
	TextSize = 26,
	TextColor3 = COLORS.Pink,
	TextXAlignment = Enum.TextXAlignment.Left
}, sidebar)

create("TextLabel", {
	Size = UDim2.fromOffset(125, 16),
	Position = UDim2.fromOffset(49, 43),
	BackgroundTransparency = 1,
	Text = "",
	Font = Enum.Font.Gotham,
	TextSize = 10,
	TextColor3 = COLORS.Muted,
	TextXAlignment = Enum.TextXAlignment.Left
}, sidebar)

local brandDivider = create("Frame", {
	Size = UDim2.fromOffset(145, 1),
	Position = UDim2.fromOffset(15, 76),
	BackgroundColor3 = COLORS.Pink,
	BackgroundTransparency = 0.72,
	BorderSizePixel = 0
}, sidebar)

create("UIGradient", {
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(1, 1)
	})
}, brandDivider)

local profileRow = create("Frame", {
	Name = "PlayerProfile",
	Size = UDim2.fromOffset(155, 42),
	Position = UDim2.new(1, -170, 0, 13),
	BackgroundColor3 = COLORS.Card,
	BorderSizePixel = 0,
	ZIndex = 10
}, window)

round(profileRow, 9)

create("UIStroke", {
	Color = COLORS.Pink,
	Transparency = 0.83,
	Thickness = 1
}, profileRow)

local profileAvatar = create("ImageLabel", {
	Name = "ProfileHeadshot",
	Size = UDim2.fromOffset(32, 32),
	Position = UDim2.fromOffset(6, 5),
	BackgroundColor3 = COLORS.CardHover,
	BorderSizePixel = 0,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 11
}, profileRow)

round(profileAvatar, 16)

create("UIStroke", {
	Color = COLORS.Pink,
	Transparency = 0.25,
	Thickness = 1.2
}, profileAvatar)

local profileUsername = create("TextLabel", {
	Name = "ProfileUsername",
	Size = UDim2.new(1, -48, 0, 32),
	Position = UDim2.fromOffset(44, 5),
	BackgroundTransparency = 1,
	Text = player.Name,
	TextColor3 = COLORS.White,
	Font = Enum.Font.GothamMedium,
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Center,
	TextTruncate = Enum.TextTruncate.AtEnd,
	ZIndex = 11
}, profileRow)

task.spawn(function()
	local success, image = pcall(function()
		return Players:GetUserThumbnailAsync(
			player.UserId,
			Enum.ThumbnailType.HeadShot,
			Enum.ThumbnailSize.Size150x150
		)
	end)

	if success and profileAvatar.Parent then
		profileAvatar.Image = image
	end
end)

local content = create("Frame", {
	Size = UDim2.new(1, -205, 1, -75),
	Position = UDim2.fromOffset(190, 65),
	BackgroundTransparency = 1
}, window)

local pageTitle = create("TextLabel", {
Size = UDim2.new(1, -380, 0, 40),
Position = UDim2.fromOffset(195, 15),
	BackgroundTransparency = 1,
	Text = "Home",
	TextXAlignment = Enum.TextXAlignment.Left,
	Font = Enum.Font.GothamBold,
	TextSize = 21,
	TextColor3 = COLORS.White
}, window)

local petalLayer = create("Frame", {
	Name = "SakuraPetals",
	Size = UDim2.new(1, -190, 1, 0),
	Position = UDim2.fromOffset(190, 0),
	BackgroundTransparency = 1,
	ClipsDescendants = true,
	ZIndex = 2
}, window)

local petalRandom = Random.new()

local function spawnPetal()
	local size = petalRandom:NextInteger(8, 15)
	local width = petalLayer.AbsoluteSize.X
	local height = petalLayer.AbsoluteSize.Y

	if width < 10 or height < 10 then
		return
	end

	local startX = petalRandom:NextInteger(0, math.floor(width))
	local drift = petalRandom:NextInteger(-70, 70)
	local duration = petalRandom:NextNumber(6, 10)
	local sway = petalRandom:NextInteger(10, 24)
	local targetTransparency = petalRandom:NextNumber(0.2, 0.5)

	local holder = create("Frame", {
		Size = UDim2.fromOffset(size, size),
		Position = UDim2.fromOffset(startX, -16),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 3
	}, petalLayer)

	local petalHeight = size
	local petalWidth = math.floor(size * 1.55)

	local petal = create("CanvasGroup", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(petalWidth, petalHeight),
		Position = UDim2.fromOffset(-sway, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		GroupTransparency = 1,
		Rotation = petalRandom:NextInteger(-50, 50),
		ZIndex = 3
	}, holder)

	local petalColor = petalRandom:NextNumber() > 0.5
		and Color3.fromRGB(255, 176, 208)
		or Color3.fromRGB(255, 208, 226)

	local petalBody = create("Frame", {
		Size = UDim2.fromOffset(petalHeight, petalHeight),
		BackgroundColor3 = petalColor,
		BorderSizePixel = 0
	}, petal)

	round(petalBody, petalHeight)

	local tipSide = math.floor(petalHeight * 0.62)

	local petalTip = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(tipSide, tipSide),
		Position = UDim2.fromOffset(petalWidth - tipSide * 0.7071, petalHeight / 2),
		Rotation = 45,
		BackgroundColor3 = petalColor,
		BorderSizePixel = 0
	}, petal)

	round(petalTip, 2)

	local petalVein = create("Frame", {
		Size = UDim2.fromOffset(math.floor(petalWidth * 0.6), 1),
		Position = UDim2.fromOffset(math.floor(petalHeight * 0.25), math.floor(petalHeight / 2)),
		BackgroundColor3 = Color3.fromRGB(255, 244, 249),
		BackgroundTransparency = 0.45,
		BorderSizePixel = 0
	}, petal)

	round(petalVein, 1)

	local petalScale = create("UIScale", {
		Scale = 1
	}, petal)

	animate(petalScale, TweenInfo.new(
		petalRandom:NextNumber(1.1, 1.9),
		Enum.EasingStyle.Sine,
		Enum.EasingDirection.InOut,
		-1,
		true
		), {
			Scale = 0.72
		})

	local fall = animate(holder, TweenInfo.new(
		duration,
		Enum.EasingStyle.Sine,
		Enum.EasingDirection.InOut
		), {
			Position = UDim2.fromOffset(startX + drift, height * 0.5)
		})

	animate(petal, TweenInfo.new(
		petalRandom:NextNumber(1.6, 2.6),
		Enum.EasingStyle.Sine,
		Enum.EasingDirection.InOut,
		-1,
		true
		), {
			Position = UDim2.fromOffset(sway, 0),
			Rotation = petal.Rotation + petalRandom:NextInteger(70, 140)
		})

	animate(petal, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		GroupTransparency = targetTransparency
	})

	task.delay(duration - 2.6, function()
		if petal.Parent then
			animate(petal, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
				GroupTransparency = 1
			})
		end
	end)

	fall.Completed:Once(function()
		if holder.Parent then
			holder:Destroy()
		end
	end)
end

task.spawn(function()
	while running and gui.Parent do
		if window.Visible then
			spawnPetal()
		end

		task.wait(0.45)
	end
end)

local function makePage(name)
	local page = create("ScrollingFrame", {
		Name = name,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = COLORS.Pink,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Visible = false
	}, content)

	create("UIPadding", {
		PaddingTop = UDim.new(0, 3),
		PaddingBottom = UDim.new(0, 12),
		PaddingRight = UDim.new(0, 9)
	}, page)

	create("UIListLayout", {
		Padding = UDim.new(0, 12),
		SortOrder = Enum.SortOrder.LayoutOrder
	}, page)

	pages[name] = page
	return page
end

local sidebarAccents = {}
local navBase = {}

local function switchPage(name)
	activePage = name
	pageTitle.Text = name
	pageTitle.TextTransparency = 1
	pageTitle.Position = UDim2.fromOffset(207, 15)

	animate(pageTitle, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		TextTransparency = 0,
		Position = UDim2.fromOffset(195, 15)
	})

	for pageName, page in pairs(pages) do
		local show = pageName == name
		local wasVisible = page.Visible

		page.Visible = show

		if show and not wasVisible then
			page.Position = UDim2.fromOffset(0, 18)

			animate(page, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
				Position = UDim2.fromOffset(0, 0)
			})
		end
	end

	for pageName, button in pairs(pageButtons) do
		local selected = pageName == name

		animate(button, ANIMATION.Hover, {
			BackgroundColor3 = selected and COLORS.PinkDark or COLORS.Card,
			BackgroundTransparency = selected and 0 or 0.15,
			TextColor3 = selected and COLORS.Pink or COLORS.White
		})

		local effects = sidebarAccents[pageName]

		if effects then
			animate(effects.Accent, ANIMATION.Switch, {
				Size = UDim2.fromOffset(7, selected and 7 or 0)
			})

			animate(effects.Glow, ANIMATION.Switch, {
				Size = UDim2.fromOffset(20, selected and 20 or 0)
			})

			animate(effects.Stroke, ANIMATION.Hover, {
				Transparency = selected and 0.65 or 1
			})

			if effects.Fill then
				animate(effects.Fill, ANIMATION.Hover, {
					BackgroundTransparency = selected and 0.8 or 1
				})
			end
		end
	end
end

local sidebarNav = create("ScrollingFrame", {
	Name = "MoonWareSidebarNavigation",
Size = UDim2.new(1, 0, 1, -94),
Position = UDim2.fromOffset(0, 82),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = COLORS.Pink,
	ScrollBarImageTransparency = 0.2,
	ScrollingDirection = Enum.ScrollingDirection.Y,
	ScrollingEnabled = true,
	CanvasSize = UDim2.new(),
	ClipsDescendants = true
}, sidebar)

local function sidebarButton(name, order)
	local button = create("TextButton", {
		Name = "Nav_" .. name,
		Size = UDim2.fromOffset(155, 43),
		Position = UDim2.fromOffset(10, 5 + order * 49),
		BackgroundColor3 = COLORS.Card,
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		Text = "   " .. name,
		TextColor3 = COLORS.White,
		TextSize = #name > 14 and 12 or 14,
		Font = Enum.Font.GothamMedium,
		TextXAlignment = Enum.TextXAlignment.Left,
		AutoButtonColor = false
	}, sidebarNav)

	round(button, 10)

	local buttonScale = create("UIScale", {
		Scale = 1
	}, button)

	local stroke = create("UIStroke", {
		Color = COLORS.Pink,
		Transparency = 1,
		Thickness = 1
	}, button)

	local accent = create("Frame", {
		Name = "SelectionAccent",
		Size = UDim2.fromOffset(7, 0),
		Position = UDim2.new(1, -18, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = COLORS.Pink,
		BorderSizePixel = 0
	}, button)

	round(accent, 4)
	accent.BackgroundTransparency = 1

	local function accentPart(scale, color, transparency)
		local part = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromScale(scale, scale),
			BackgroundColor3 = color,
			BackgroundTransparency = transparency,
			BorderSizePixel = 0
		}, accent)

		create("UICorner", {
			CornerRadius = UDim.new(0.5, 0)
		}, part)

		return part
	end

	local accentRipple = accentPart(1, COLORS.Pink, 0.5)
	accentPart(2, COLORS.Pink, 0.4)
	accentPart(1.5, Color3.fromRGB(46, 25, 40), 0)
	local accentCore = accentPart(1, Color3.fromRGB(255, 255, 255), 0)

	create("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 245, 250)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 140, 190))
		}),
		Rotation = 90
	}, accentCore)

	local accentShine = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.34, 0.3),
		Size = UDim2.fromScale(0.32, 0.32),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0
	}, accentCore)

	create("UICorner", {
		CornerRadius = UDim.new(0.5, 0)
	}, accentShine)

	TweenService:Create(accentRipple, TweenInfo.new(1.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1), {
		Size = UDim2.fromScale(3.4, 3.4),
		BackgroundTransparency = 1
	}):Play()

	local accentGlow = create("Frame", {
		Name = "AccentGlow",
		Size = UDim2.fromOffset(20, 0),
		Position = UDim2.new(1, -18, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = COLORS.Pink,
		BackgroundTransparency = 0.78,
		BorderSizePixel = 0
	}, button)

	round(accentGlow, 10)

	create("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 200))
		}),
		Rotation = 90
	}, button)

	local hoverFill = create("Frame", {
		Name = "HoverFill",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = COLORS.Pink,
		BackgroundTransparency = 1,
		BorderSizePixel = 0
	}, button)

	round(hoverFill, 10)

	create("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 0.85)
		})
	}, hoverFill)

	pageButtons[name] = button
	navBase[name] = button.Position
	sidebarAccents[name] = {
		Accent = accent,
		Glow = accentGlow,
		Stroke = stroke,
		Scale = buttonScale,
		Fill = hoverFill
	}

	button.MouseEnter:Connect(function()
		animate(button, ANIMATION.Hover, {
			BackgroundColor3 = COLORS.CardHover,
			BackgroundTransparency = 0,
			TextColor3 = COLORS.Pink
		})

		animate(buttonScale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			Scale = 1.03
		})

		animate(button, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Position = UDim2.new(navBase[name].X.Scale, navBase[name].X.Offset + 5, navBase[name].Y.Scale, navBase[name].Y.Offset)
		})

		animate(hoverFill, ANIMATION.Hover, {
			BackgroundTransparency = 0.7
		})

		animate(stroke, ANIMATION.Hover, {
			Transparency = 0.55
		})

		animate(accent, ANIMATION.Hover, {
			Size = UDim2.fromOffset(7, 7)
		})

		animate(accentGlow, ANIMATION.Hover, {
			Size = UDim2.fromOffset(20, 20)
		})

		playUISound(hoverSound)
	end)

	button.MouseLeave:Connect(function()
		local selected = activePage == name

		animate(button, ANIMATION.Hover, {
			BackgroundColor3 = selected and COLORS.PinkDark or COLORS.Card,
			BackgroundTransparency = selected and 0 or 0.15,
			TextColor3 = selected and COLORS.Pink or COLORS.White
		})

		animate(buttonScale, ANIMATION.Switch, {
			Scale = 1
		})

		animate(button, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Position = navBase[name]
		})

		animate(hoverFill, ANIMATION.Hover, {
			BackgroundTransparency = selected and 0.8 or 1
		})

		animate(stroke, ANIMATION.Hover, {
			Transparency = selected and 0.65 or 1
		})

		animate(accent, ANIMATION.Hover, {
			Size = UDim2.fromOffset(7, selected and 7 or 0)
		})

		animate(accentGlow, ANIMATION.Hover, {
			Size = UDim2.fromOffset(20, selected and 20 or 0)
		})
	end)

	button.MouseButton1Click:Connect(function()
		playUISound(clickSound)

		animate(buttonScale, ANIMATION.Click, {
			Scale = 0.97
		})

		task.delay(0.1, function()
			if button.Parent then
				animate(buttonScale, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
					Scale = 1.03
				})
			end
		end)

		switchPage(name)

		for pageName, effects in pairs(sidebarAccents) do
			local selected = pageName == name

			animate(effects.Accent, ANIMATION.Switch, {
				Size = UDim2.fromOffset(7, selected and 7 or 0)
			})

			animate(effects.Glow, ANIMATION.Switch, {
				Size = UDim2.fromOffset(20, selected and 20 or 0)
			})
		end
	end)
end

local function makeLabel(parent, text, height)
	return create("TextLabel", {
		Size = UDim2.new(1, 0, 0, height or 35),
		BackgroundTransparency = 1,
		Text = text,
		TextColor3 = COLORS.Muted,
		TextSize = 12,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		Font = Enum.Font.Gotham,
		LayoutOrder = #parent:GetChildren()
	}, parent)
end

local function makeButton(parent, text, callback, height)
	local button = create("TextButton", {
		Size = UDim2.new(1, 0, 0, height or 42),
		BackgroundColor3 = COLORS.CardHover,
		BorderSizePixel = 0,
		Text = text,
		TextColor3 = COLORS.White,
		TextSize = 13,
		Font = Enum.Font.Gotham,
		LayoutOrder = #parent:GetChildren()
	}, parent)

	round(button, 8)

	animateButton(button, COLORS.CardHover, COLORS.PinkDark)

	button.MouseButton1Click:Connect(function()
		callback(button)
	end)

	return button
end

local function makeSection(parent, title)
	local label = makeLabel(parent, title, 29)
	label.TextColor3 = COLORS.Pink
	label.TextSize = 15
	label.Font = Enum.Font.GothamBold
	return label
end

local function makeCard(parent, title, description)
	local card = create("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = COLORS.Card,
		BorderSizePixel = 0,
		LayoutOrder = #parent:GetChildren()
	}, parent)

	round(card, 11)

	local cardStroke = create("UIStroke", {
		Color = COLORS.Pink,
		Transparency = 0.8,
		Thickness = 1
	}, card)

	create("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 0.85)
		}),
		Rotation = 90
	}, cardStroke)

	create("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(58, 44, 62)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(37, 31, 41)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 22, 30))
		}),
		Rotation = 100
	}, card)

	card.MouseEnter:Connect(function()
		animate(cardStroke, ANIMATION.Hover, {
			Transparency = 0.55
		})
	end)

	card.MouseLeave:Connect(function()
		animate(cardStroke, ANIMATION.Hover, {
			Transparency = 0.8
		})
	end)

	create("UIPadding", {
		PaddingTop = UDim.new(0, 15),
		PaddingBottom = UDim.new(0, 15),
		PaddingLeft = UDim.new(0, 15),
		PaddingRight = UDim.new(0, 15)
	}, card)

	create("UIListLayout", {
		Padding = UDim.new(0, 12),
		SortOrder = Enum.SortOrder.LayoutOrder
	}, card)

	if title then
		create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 23),
			BackgroundTransparency = 1,
			Text = title,
			TextColor3 = COLORS.Pink,
			TextSize = 15,
			Font = Enum.Font.GothamBold,
			TextXAlignment = Enum.TextXAlignment.Left,
			LayoutOrder = #card:GetChildren()
		}, card)
	end

	if description then
		makeLabel(card, description, 34)
	end

	return card
end

local function makeDivider(parent)
	create("Frame", {
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = COLORS.Divider,
		BorderSizePixel = 0,
		LayoutOrder = #parent:GetChildren()
	}, parent)
end

local function makeSwitch(parent, key, title, description)
	local isFeature = table.find(featureNames, key) ~= nil

	local row = create("Frame", {
		Size = UDim2.new(
			1,
			0,
			0,
			isFeature and (description and 68 or 60)
				or (description and 53 or 38)
		),
		BackgroundTransparency = 1,
		LayoutOrder = #parent:GetChildren()
	}, parent)

	local label = create("TextLabel", {
		Size = UDim2.new(1, isFeature and -190 or -95, 0, 25),
		BackgroundTransparency = 1,
		Text = title or featureLabels[key] or key,
		TextColor3 = COLORS.White,
		Font = Enum.Font.GothamMedium,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left
	}, row)

	if description then
		create("TextLabel", {
			Size = UDim2.new(1, isFeature and -190 or -95, 0, 26),
			Position = UDim2.fromOffset(0, 25),
			BackgroundTransparency = 1,
			Text = description,
			TextColor3 = COLORS.Muted,
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left
		}, row)
	end

	local switch = create("TextButton", {
		Size = UDim2.fromOffset(72, 30),
		Position = UDim2.new(1, -72, 0, 2),
		BackgroundColor3 = COLORS.Off,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false
	}, row)

	round(switch, 15)

	local knob = create("Frame", {
		Size = UDim2.fromOffset(22, 22),
		Position = UDim2.fromOffset(4, 4),
		BackgroundColor3 = COLORS.White,
		BorderSizePixel = 0
	}, switch)

	round(knob, 11)

	create("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(215, 215, 215))
		}),
		Rotation = 90
	}, knob)

	create("UIStroke", {
		Color = Color3.fromRGB(0, 0, 0),
		Transparency = 0.75,
		Thickness = 1.5
	}, knob)

	local switchStroke = create("UIStroke", {
		Color = COLORS.Pink,
		Transparency = 0.92,
		Thickness = 1.2
	}, switch)

	local holdButton

	if isFeature then
		holdButton = create("TextButton", {
			Size = UDim2.fromOffset(92, 24),
			Position = UDim2.new(1, -92, 0, 36),
			BackgroundColor3 = COLORS.CardHover,
			BorderSizePixel = 0,
			Text = "",
			TextColor3 = COLORS.Green,
			TextSize = 10,
			Font = Enum.Font.GothamBold,
			AutoButtonColor = false
		}, row)

		round(holdButton, 7)
		animateButton(holdButton, COLORS.CardHover, COLORS.PinkDark)
	end

	local function refresh()
		local enabled = config[key]

		animate(switch, ANIMATION.Switch, {
			BackgroundColor3 = enabled and COLORS.PinkDark or COLORS.Off
		})

		animate(switchStroke, ANIMATION.Switch, {
			Transparency = enabled and 0.4 or 0.92
		})

		animate(knob, TweenInfo.new(
			0.35,
			Enum.EasingStyle.Back,
			Enum.EasingDirection.Out
		), {
			BackgroundColor3 = enabled and COLORS.Pink or COLORS.White,
			Position = enabled
				and UDim2.fromOffset(46, 4)
				or UDim2.fromOffset(4, 4)
		})

		if pendingFeatures[key] then
			label.Text = (title or featureLabels[key]) .. "  [WIP]"
		end

		if holdButton then
			holdButton.Text = "HOLD  •  " .. (config.HoldKeybinds[key] or "—")
		end
	end

	if holdButton then
		holdButton.MouseButton1Click:Connect(function()
			waitingForKey = "Hold|" .. key
			holdButton.Text = "PRESS A KEY..."
		end)

		holdBindControls[key] = refresh
	end

	switch.MouseEnter:Connect(function()
		playUISound(hoverSound)
	end)

	switch.MouseButton1Click:Connect(function()
		playUISound(clickSound)

		if defaults[key] ~= nil and table.find(featureNames, key) then
			setFeature(key, not config[key])
		else
			config[key] = not config[key]

			if key == "ESPNames" or key == "ESPHealth"
				or key == "ESPDistance" or key == "ESPEnemyOnly" then
				refreshESP()
			elseif key == "HitboxEnemyOnly" then
				hitboxController.refresh()
			end

			saveConfig()
			refresh()
		end
	end)

	if isFeature then
		featureControls[key] = refresh
	else
		optionControls[key] = refresh
	end

	refresh()

	return row
end

local function formatValue(value, decimals)
	if decimals and decimals > 0 then
		return string.format("%." .. decimals .. "f", value)
	end

	return tostring(math.floor(value + 0.5))
end

local function makeSlider(parent, title, key, minimum, maximum, step, suffix, decimals)
	local holder = create("Frame", {
		Size = UDim2.new(1, 0, 0, 63),
		BackgroundTransparency = 1,
		LayoutOrder = #parent:GetChildren()
	}, parent)

	create("TextLabel", {
		Size = UDim2.new(0.72, 0, 0, 24),
		BackgroundTransparency = 1,
		Text = title,
		TextColor3 = COLORS.White,
		TextSize = 13,
		Font = Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Left
	}, holder)

	local valueLabel = create("TextLabel", {
		Size = UDim2.new(0.28, 0, 0, 24),
		Position = UDim2.new(0.72, 0, 0, 0),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = COLORS.Pink,
		TextSize = 13,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Right
	}, holder)

	local hitArea = create("TextButton", {
		Size = UDim2.new(1, 0, 0, 34),
		Position = UDim2.fromOffset(0, 27),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false
	}, holder)

	local trackBar = create("Frame", {
		Size = UDim2.new(1, -14, 0, 6),
		Position = UDim2.new(0, 7, 0.5, -3),
		BackgroundColor3 = COLORS.Track,
		BorderSizePixel = 0
	}, hitArea)

	round(trackBar, 3)

	create("UIStroke", {
		Color = Color3.fromRGB(0, 0, 0),
		Transparency = 0.6,
		Thickness = 1
	}, trackBar)

	local fill = create("Frame", {
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = COLORS.Pink,
		BorderSizePixel = 0
	}, trackBar)

	round(fill, 3)

	create("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 130, 180)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 190, 220))
		})
	}, fill)

	local knob = create("Frame", {
		Size = UDim2.fromOffset(16, 16),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		BackgroundColor3 = COLORS.Pink,
		BorderSizePixel = 0
	}, trackBar)

	round(knob, 8)

	create("UIStroke", {
		Color = COLORS.Pink,
		Transparency = 0.6,
		Thickness = 3
	}, knob)

	local function refresh()
		local value = math.clamp(config[key], minimum, maximum)
		local fraction = (value - minimum) / (maximum - minimum)

		fill.Size = UDim2.fromScale(fraction, 1)
		knob.Position = UDim2.fromScale(fraction, 0.5)
		valueLabel.Text = formatValue(value, decimals) .. (suffix or "")
	end

	local function setFromPosition(x)
		local width = trackBar.AbsoluteSize.X

		if width <= 0 then
			return
		end

		local fraction = math.clamp(
			(x - trackBar.AbsolutePosition.X) / width,
			0,
			1
		)

		local steps = math.floor(
			((minimum + fraction * (maximum - minimum)) - minimum) / step + 0.5
		)

		local value = math.clamp(minimum + steps * step, minimum, maximum)
		value = math.floor(value * 10000 + 0.5) / 10000

		if config[key] ~= value then
			config[key] = value
			refresh()

			if key == "WalkSpeed" and config.RunSpeed then
				applyRunSpeed()
			elseif key == "HitboxSize" and config.HitboxExpander then
				hitboxController.refresh()
			end
		end
	end

	hitArea.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
			activeSlider = {
				update = setFromPosition,
				input = input
			}

			setFromPosition(input.Position.X)
		end
	end)

	sliderControls[key] = refresh
	refresh()

	return holder
end

track(UIS.InputChanged:Connect(function(input)
	if not running or not activeSlider then
		return
	end

	if input.UserInputType == Enum.UserInputType.MouseMovement
		or input == activeSlider.input then
		activeSlider.update(input.Position.X)
	end
end))

track(UIS.InputEnded:Connect(function(input)
	if not activeSlider then
		return
	end

	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input == activeSlider.input then
		activeSlider = nil
		saveConfig()
	end
end))

local home = makePage("Home")
local combat = makePage("Aimbot")
local visuals = makePage("Players")
local playersPage = makePage("Whitelist")
local colorPage = makePage("Color Bot")
local yourself = makePage("Yourself")
local weaponsPage = makePage("Weapon Automation")
local settings = makePage("Settings")
local consolePage = makePage("Developer Console")

local tabNames = {
	"Home",
	"Aimbot",
	"Players",
	"Whitelist",
	"Color Bot",
	"Yourself",
	"Weapon Automation",
	"Settings",
	"Developer Console"
}

sidebarNav.CanvasSize = UDim2.fromOffset(0, #tabNames * 49 + 12)

for index, name in ipairs(tabNames) do
	sidebarButton(name, index - 1)
end

do
	makeSection(home, "Welcome to Moon Ware")

	local homeCard = makeCard(home, "Moon Ware v1.0")

	local developersCard = makeCard(
		home,
		"Developers",
		"Tristen and Tina"
	)

	makeLabel(
		homeCard,
		"Choose a category on the left to configure targeting, players, movement, and weapon tools.",
		65
	)

	makeDivider(homeCard)

	menuKeyLabel = makeLabel(
		homeCard,
		"Press " .. config.MenuKey .. " to open or close the menu.",
		32
	)

end

do
	makeSection(combat, "Camera Targeting")

	local aimbotCard = makeCard(combat, "Cam Lock")
	makeSwitch(
		aimbotCard,
		"CamLock",
		"Enable Cam Lock",
		"First Person locks the camera; Third Person tracks the cursor."
	)

	makeSwitch(
		aimbotCard,
		"CamLockEnemyOnly",
		"Enemy Only",
		"Ignore players on your Roblox team."
	)

	local function makeCamLockModeDropdown(parent)
		local holder = create("Frame", {
			Size = UDim2.new(1, 0, 0, 67),
			BackgroundTransparency = 1,
			LayoutOrder = #parent:GetChildren()
		}, parent)

		create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 23),
			BackgroundTransparency = 1,
			Text = "Camera Mode",
			TextColor3 = COLORS.White,
			TextSize = 13,
			Font = Enum.Font.GothamMedium,
			TextXAlignment = Enum.TextXAlignment.Left
		}, holder)

		local open = false
		local choices = {"First Person", "Third Person"}
		local optionButtons = {}
		local dropdownPanel
		local mainButton

		local function refresh()
			mainButton.Text = config.CamLockMode .. (open and "  ▲" or "  ▼")

			for mode, button in pairs(optionButtons) do
				button.TextColor3 = config.CamLockMode == mode and COLORS.Pink or COLORS.White
			end
		end

		local function setOpen(value)
			open = value
			dropdownPanel.Visible = value
			holder.Size = UDim2.new(1, 0, 0, value and 148 or 67)
			refresh()
		end

		mainButton = makeButton(holder, "", function()
			setOpen(not open)
		end, 36)
		mainButton.Position = UDim2.fromOffset(0, 27)

		dropdownPanel = create("Frame", {
			Size = UDim2.new(1, 0, 0, 76),
			Position = UDim2.fromOffset(0, 69),
			BackgroundColor3 = COLORS.CardHover,
			BorderSizePixel = 0,
			Visible = false
		}, holder)
		round(dropdownPanel, 8)

		for index, mode in ipairs(choices) do
			local choice = makeButton(dropdownPanel, mode, function()
				config.CamLockMode = mode
				camLockSelection.cursorNoResponseBlocked = false
				camLockSelection.cursorLastMouse = nil
				setOpen(false)
				refreshCameraSystem()
				saveConfig()
			end, 30)
			choice.Size = UDim2.new(1, -12, 0, 30)
			choice.Position = UDim2.fromOffset(6, 5 + (index - 1) * 36)
			optionButtons[mode] = choice
		end

		optionControls.CamLockMode = function()
			setOpen(false)
		end
		refresh()
	end

	makeCamLockModeDropdown(aimbotCard)
	makeDivider(aimbotCard)

	makeSlider(
		aimbotCard,
		"Smoothness",
		"CamLockSmoothness",
		0,
		10,
		0.5,
		"",
		1
	)

	makeLabel(
		aimbotCard,
		"0 = instant lock     10 = very smooth",
		22
	)

	makeSlider(
		aimbotCard,
		"Maximum Range",
		"CamLockDistance",
		5,
		100,
		5,
		" studs"
	)

	local aimPartsToggle = makeButton(aimbotCard, "Aim Points  •  Edit  ▾", function() end)
	local aimPartsPanel = create("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = COLORS.CardHover,
		BorderSizePixel = 0,
		Visible = false,
		LayoutOrder = #aimbotCard:GetChildren()
	}, aimbotCard)
	round(aimPartsPanel, 9)
	create("UIPadding", {
		PaddingTop = UDim.new(0, 12),
		PaddingBottom = UDim.new(0, 12),
		PaddingLeft = UDim.new(0, 12),
		PaddingRight = UDim.new(0, 12)
	}, aimPartsPanel)
	create("UIListLayout", {
		Padding = UDim.new(0, 9),
		SortOrder = Enum.SortOrder.LayoutOrder
	}, aimPartsPanel)

	local aimPartsSummary = makeLabel(aimPartsPanel, "Choose one or more aim points", 23)
	aimPartsSummary.TextColor3 = COLORS.White
	local aimChips = create("Frame", {
		Size = UDim2.new(1, 0, 0, 159),
		BackgroundTransparency = 1,
		LayoutOrder = #aimPartsPanel:GetChildren()
	}, aimPartsPanel)
	create("UIGridLayout", {
		CellSize = UDim2.new(0.5, -5, 0, 34),
		CellPadding = UDim2.fromOffset(8, 7),
		SortOrder = Enum.SortOrder.LayoutOrder
	}, aimChips)

	local partChoices = {"Head", "UpperTorso", "LowerTorso", "HumanoidRootPart", "LeftUpperArm", "RightUpperArm", "LeftUpperLeg", "RightUpperLeg"}
	local partLabels = {
		Head = "Head", UpperTorso = "Upper Torso", LowerTorso = "Lower Torso",
		HumanoidRootPart = "Body Center", LeftUpperArm = "Left Arm",
		RightUpperArm = "Right Arm", LeftUpperLeg = "Left Leg", RightUpperLeg = "Right Leg"
	}
	local chosenParts = {}
	local partButtons = {}
	local function refreshAimParts()
		table.clear(chosenParts)
		for _, partName in ipairs(config.CamLockParts) do chosenParts[partName] = true end
		local count = #config.CamLockParts
		aimPartsToggle.Text = "Aim Points  •  " .. count .. " selected  " .. (aimPartsPanel.Visible and "▴" or "▾")
		for name, button in pairs(partButtons) do
			local selected = chosenParts[name] == true
			button.Text = (selected and "●  " or "○  ") .. partLabels[name]
			button.BackgroundColor3 = selected and COLORS.PinkDark or COLORS.Card
			button.TextColor3 = selected and COLORS.Pink or COLORS.Muted
		end
		aimPartsSummary.Text = "Selected: " .. count .. "  •  Choose one or more points"
	end
	local function updateAimDraft()
		local count = 0
		for name, button in pairs(partButtons) do
			local selected = chosenParts[name] == true
			if selected then count += 1 end
			button.Text = (selected and "●  " or "○  ") .. partLabels[name]
			button.BackgroundColor3 = selected and COLORS.PinkDark or COLORS.Card
			button.TextColor3 = selected and COLORS.Pink or COLORS.Muted
		end
		aimPartsSummary.Text = "Selected: " .. count .. "  •  " .. (count > 0 and "Ready to apply" or "Pick at least one")
	end
	for _, partName in ipairs(partChoices) do
		local name = partName
		local button = create("TextButton", {
			Size = UDim2.new(0.5, -5, 0, 34),
			BackgroundColor3 = COLORS.Card,
			BorderSizePixel = 0,
			Text = "",
			TextSize = 12,
			Font = Enum.Font.GothamMedium,
			TextColor3 = COLORS.White,
			AutoButtonColor = false,
			LayoutOrder = #aimChips:GetChildren()
		}, aimChips)
		round(button, 7)
		button.MouseButton1Click:Connect(function()
			playUISound(clickSound)
			chosenParts[name] = not chosenParts[name]
			updateAimDraft()
		end)
		partButtons[name] = button
	end
	makeSwitch(aimPartsPanel, "CamLockRandomParts", "Randomize Selected Points")
	local aimActions = create("Frame", {
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundTransparency = 1,
		LayoutOrder = #aimPartsPanel:GetChildren()
	}, aimPartsPanel)
	local cancelAim = makeButton(aimActions, "Cancel", function()
		aimPartsPanel.Visible = false
		refreshAimParts()
	end, 38)
	cancelAim.Size = UDim2.new(0.38, -4, 0, 38)
	cancelAim.Position = UDim2.fromScale(0, 0)
	local applyAim = makeButton(aimActions, "Apply", function()
		local selections = {}
		for _, name in ipairs(partChoices) do
			if chosenParts[name] then table.insert(selections, name) end
		end
		if #selections == 0 then
			aimPartsSummary.Text = "Select at least one point"
			return
		end
		config.CamLockParts = selections
		camLockSelection.switchAt = 0
		saveConfig()
		aimPartsPanel.Visible = false
		refreshAimParts()
	end, 38)
	applyAim.Size = UDim2.new(0.62, -4, 0, 38)
	applyAim.Position = UDim2.new(0.38, 4, 0, 0)
	aimPartsToggle.MouseButton1Click:Connect(function()
		aimPartsPanel.Visible = not aimPartsPanel.Visible
		refreshAimParts()
	end)
	optionControls.CamLockParts = refreshAimParts
	refreshAimParts()

	local assistCard = makeCard(combat, "Aim Assist")
	makeSwitch(
		assistCard,
		"AimAssist",
		"Enable Aim Assist",
		"Gently adjusts your camera near visible targets."
	)

	makeSwitch(
		assistCard,
		"AimAssistEnemyOnly",
		"Enemy Only",
		"Ignore players on your Roblox team."
	)

	makeDivider(assistCard)

	makeSlider(
		assistCard,
		"Strength",
		"AimStrength",
		5,
		100,
		5,
		"%"
	)

	makeSlider(
		assistCard,
		"Field of View",
		"AimFOV",
		30,
		400,
		10,
		" px"
	)

	makeSlider(
		assistCard,
		"Maximum Range",
		"AimDistance",
		50,
		500,
		25,
		" studs"
	)

	makeLabel(
		assistCard,
		"Aim Assist stays active while enabled. Cam Lock takes priority if both are on.",
		45
	)

end

makeSection(colorPage, "Color Bot")

local colorCard = makeCard(colorPage, "Color Bot")
makeSwitch(
	colorCard,
	"ColorBot",
	"Enable Color Bot",
	"Attempts to retaliate only when the selected host fires near you."
)
makeDivider(colorCard)

local colorHostButton = makeButton(colorCard, "Host Player: None", function()
end)

local colorHostList = create("Frame", {
	Size = UDim2.new(1, 0, 0, 0),
	AutomaticSize = Enum.AutomaticSize.Y,
	BackgroundColor3 = COLORS.CardHover,
	BorderSizePixel = 0,
	Visible = false,
	LayoutOrder = #colorCard:GetChildren()
}, colorCard)

round(colorHostList, 8)

create("UIPadding", {
	PaddingTop = UDim.new(0, 6),
	PaddingBottom = UDim.new(0, 6),
	PaddingLeft = UDim.new(0, 6),
	PaddingRight = UDim.new(0, 6)
}, colorHostList)

create("UIListLayout", {
	Padding = UDim.new(0, 5),
	SortOrder = Enum.SortOrder.LayoutOrder
}, colorHostList)

local function refreshColorHost()
	local selected = Players:GetPlayerByUserId(config.ColorBotHost)

	if selected and selected ~= player then
		colorHostButton.Text = "Host Player: " .. selected.Name .. "  ▼"
	else
		colorHostButton.Text = "Host Player: None  ▼"
	end

	for _, child in ipairs(colorHostList:GetChildren()) do
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end

	local function addHostOption(text, userId)
		local button = create("TextButton", {
			Size = UDim2.new(1, 0, 0, 34),
			BackgroundColor3 = config.ColorBotHost == userId
				and COLORS.PinkDark or COLORS.Card,
			BorderSizePixel = 0,
			Text = text,
			TextColor3 = config.ColorBotHost == userId
				and COLORS.Pink or COLORS.White,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Center,
			LayoutOrder = #colorHostList:GetChildren()
		}, colorHostList)

		round(button, 6)

		button.MouseButton1Click:Connect(function()
			config.ColorBotHost = userId
			colorGeneration += 1
			colorLastDetection = 0
			colorHostList.Visible = false
			saveConfig()
			refreshColorHost()

			print("[Moon Ware] Color Bot host selected:", text)
		end)
	end

	addHostOption("None", 0)

	local serverPlayers = {}

	for _, target in ipairs(Players:GetPlayers()) do
		if target ~= player then
			table.insert(serverPlayers, target)
		end
	end

	table.sort(serverPlayers, function(a, b)
		return a.Name:lower() < b.Name:lower()
	end)

	for _, target in ipairs(serverPlayers) do
		addHostOption(
			target.DisplayName .. "  (@" .. target.Name .. ")",
			target.UserId
		)
	end
end

track(colorHostButton.MouseButton1Click:Connect(function()
	colorHostList.Visible = not colorHostList.Visible

	if colorHostList.Visible then
		refreshColorHost()
	end
end))

track(Players.PlayerAdded:Connect(function()
	if running then
		refreshColorHost()
	end
end))

track(Players.PlayerRemoving:Connect(function(target)
	if config.ColorBotHost == target.UserId then
		config.ColorBotHost = 0
		colorGeneration += 1
		colorLastDetection = 0
		saveConfig()
	end

	task.defer(function()
		if running then
			refreshColorHost()
		end
	end)
end))

refreshColorHost()

makeSlider(
	colorCard,
	"Minimum Delay",
	"ColorBotMinDelay",
	0,
	250,
	1,
	" ms"
)
makeSlider(
	colorCard,
	"Maximum Delay",
	"ColorBotMaxDelay",
	0,
	250,
	1,
	" ms"
)
makeSlider(
	colorCard,
	"Detection Radius",
	"ColorBotRadius",
	2,
	30,
	1,
	" studs"
)
makeLabel(
	colorCard,
	"Experimental tracer detection. Check the executor console for detected objects, shooters, and activation attempts.",
	54
)

makeSection(weaponsPage, "Weapon Automation")

local triggerCard = makeCard(weaponsPage, "Trigger Bot")
makeSwitch(triggerCard, "TriggerBot", "Enable Trigger Bot", "Automatically fires when the crosshair is over an eligible player.")
makeDivider(triggerCard)
makeSlider(triggerCard, "Reaction Delay", "TriggerBotDelay", 0, 300, 1, " ms")
makeLabel(triggerCard, "Uses equipped Tool:Activate(). Actual firing depends on the game weapon system.", 43)

local devLogs = {}
local devLogOutput = nil
local devLogLimit = 300

local function refreshDevLogs()
	if devLogOutput then
		devLogOutput.Text = table.concat(devLogs, "\n")
	end
end

local function devLog(...)
	print(...)

	local values = table.pack(...)
	local parts = {}

	for index = 1, values.n do
		parts[index] = tostring(values[index])
	end

	local timestamp = os.date("%H:%M:%S")
	local message = "[" .. timestamp .. "] " .. table.concat(parts, " ")

	table.insert(devLogs, message)

	while #devLogs > devLogLimit do
		table.remove(devLogs, 1)
	end

	refreshDevLogs()
end

local gunCard = makeCard(weaponsPage, "Gun Swap")
makeSwitch(
	gunCard,
	"GunSwap",
	"Enable Gun Swap",
	"Fire one round from each selected slot in order."
)
makeDivider(gunCard)

makeSlider(
	gunCard,
	"Swap Delay",
	"GunSwapDelay",
	0,
	100,
	1,
	" ms"
)

makeLabel(
	gunCard,
	"Lower delay means faster swaps. Higher delay spaces out each shot.",
	34
)

do
	local openSlots = makeButton(gunCard, "Weapon Order  •  Configure  ▾", function() end)
	local slotsPanel = create("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = COLORS.CardHover,
		BorderSizePixel = 0,
		Visible = false,
		LayoutOrder = #gunCard:GetChildren()
	}, gunCard)
	round(slotsPanel, 9)
	create("UIPadding", {
		PaddingTop = UDim.new(0, 11), PaddingBottom = UDim.new(0, 11),
		PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)
	}, slotsPanel)
	create("UIListLayout", {
		Padding = UDim.new(0, 9),
		SortOrder = Enum.SortOrder.LayoutOrder
	}, slotsPanel)
	local slotRows = {}
	local openSlot = nil
	local refreshSlots

	local function closeSlotMenus()
		openSlot = nil
		for _, item in ipairs(slotRows) do
			item.menu.Visible = false
			item.row.Size = UDim2.new(1, 0, 0, 38)
		end
	end

	for slot = 1, 3 do
		local index = slot
		local row = create("Frame", {
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundTransparency = 1,
			LayoutOrder = #slotsPanel:GetChildren()
		}, slotsPanel)
		create("TextLabel", {
			Size = UDim2.new(0, 85, 0, 38),
			BackgroundTransparency = 1,
			Text = string.format("SLOT %02d", index),
			TextSize = 12,
			Font = Enum.Font.GothamBold,
			TextColor3 = COLORS.Pink,
			TextXAlignment = Enum.TextXAlignment.Left
		}, row)
		local selectButton = makeButton(row, "None  ▾", function() end, 36)
		selectButton.Size = UDim2.new(1, -86, 0, 36)
		selectButton.Position = UDim2.fromOffset(86, 0)
		selectButton.TextXAlignment = Enum.TextXAlignment.Center

		local menu = create("ScrollingFrame", {
			Size = UDim2.new(1, -86, 0, 0),
			Position = UDim2.fromOffset(86, 41),
			BackgroundColor3 = COLORS.Card,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = COLORS.Pink,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollingEnabled = true,
			CanvasSize = UDim2.fromOffset(0, 0),
			Visible = false,
			ClipsDescendants = true
		}, row)
		round(menu, 7)
		create("UIListLayout", {
			Padding = UDim.new(0, 4),
			SortOrder = Enum.SortOrder.LayoutOrder
		}, menu)
		slotRows[index] = {row = row, button = selectButton, menu = menu}

		selectButton.MouseButton1Click:Connect(function()
			if openSlot == index then
				closeSlotMenus()
				return
			end
			closeSlotMenus()
			local names = {""}
			for _, name in ipairs(gunSwapController.names()) do
				local assignedElsewhere = false
				for other = 1, 3 do
					if other ~= index and config.GunSwapSlots[other] == name then
						assignedElsewhere = true
						break
					end
				end
				if not assignedElsewhere then table.insert(names, name) end
			end
			local currentName = config.GunSwapSlots[index] or ""
			if currentName ~= "" and not table.find(names, currentName) then
				table.insert(names, 2, currentName)
			end
			for _, child in ipairs(menu:GetChildren()) do
				if child:IsA("TextButton") then child:Destroy() end
			end
			for _, weaponName in ipairs(names) do
				local chosen = weaponName
				local label = chosen == "" and "None  •  Skip slot" or chosen
				local option = makeButton(menu, label, function()
					config.GunSwapSlots[index] = chosen
					saveConfig()
					closeSlotMenus()
					refreshSlots()
				end, 29)
				option.Size = UDim2.new(1, -5, 0, 29)
				option.TextSize = 12
			end
			local listHeight = math.min(#names, 5) * 33 + 4
			menu.Size = UDim2.new(1, -86, 0, listHeight)
			menu.CanvasSize = UDim2.fromOffset(0, #names * 33 + 4)
			row.Size = UDim2.new(1, 0, 0, listHeight + 44)
			menu.Visible = true
			openSlot = index
		end)
	end

	refreshSlots = function()
		local filled = 0
		for index, item in ipairs(slotRows) do
			local name = config.GunSwapSlots[index] or ""
			item.button.Text = (name == "" and "None" or name) .. "  ▾"
			if name ~= "" then filled += 1 end
		end
		openSlots.Text = "Weapon Order  •  " .. filled .. "/3 slots  " .. (slotsPanel.Visible and "▴" or "▾")
	end

	openSlots.MouseButton1Click:Connect(function()
		slotsPanel.Visible = not slotsPanel.Visible
		closeSlotMenus()
		refreshSlots()
	end)
	optionControls.GunSwapSlots = function()
		closeSlotMenus()
		refreshSlots()
	end
	refreshSlots()
end

do
	local silentCard = makeCard(combat, "Silent Aim")
	makeSwitch(silentCard, "SilentAim", "Enable Silent Aim", "Target selection is available; weapon firing integration is still needed.")
	makeDivider(silentCard)
	makeSlider(silentCard, "Target FOV", "FOV", 30, 360, 10, " px")

	-- Players page two-column layout
	local visualsLayout = create("Frame", {
		Name = "PlayersVisualLayout",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1
	}, visuals)

	create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
		VerticalAlignment = Enum.VerticalAlignment.Top,
		Padding = UDim.new(0, 12),
		SortOrder = Enum.SortOrder.LayoutOrder
	}, visualsLayout)

	local visualsLeft = create("Frame", {
		Name = "PlayersControlsColumn",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = 1
	}, visualsLayout)

	create("UIListLayout", {
		Padding = UDim.new(0, 12),
		SortOrder = Enum.SortOrder.LayoutOrder
	}, visualsLeft)

	local visualsRight = create("Frame", {
		Name = "PlayersPreviewColumn",
		Size = UDim2.new(0.41, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = 2,
		Visible = config.ESP == true
	}, visualsLayout)

	create("UIListLayout", {
		Padding = UDim.new(0, 12),
		SortOrder = Enum.SortOrder.LayoutOrder
	}, visualsRight)

	makeSection(visualsLeft, "Player Visuals")

	local espCard = makeCard(visualsLeft, "Player ESP")

	makeSwitch(
		espCard,
		"ESP",
		"Enable ESP",
		"Highlights eligible players and displays information."
	)

	makeDivider(espCard)

	makeSwitch(espCard, "ESPNames", "Show Names")
	makeSwitch(espCard, "ESPHealth", "Show Health")
	makeSwitch(espCard, "ESPDistance", "Show Distance")

	makeDivider(espCard)

	makeSwitch(
		espCard,
		"ESPEnemyOnly",
		"Enemy Only",
		"Hide players on your Roblox team."
	)

	makeSwitch(
		espCard,
		"ESPTracers",
		"ESP Tracers",
		"Draw lines from your screen to highlighted players."
	)

	-- Independent 3D ESP preview island
	local espPreviewCard = makeCard(
		visualsRight,
		"ESP Preview",
		"Live 3D view of how your character appears in-game."
	)

	espPreviewCard.Visible = config.ESP == true

	local avatarViewport = create("ViewportFrame", {
		Name = "AvatarViewport",
		Size = UDim2.new(1, 0, 0, 350),
		BackgroundColor3 = COLORS.Background,
		BorderSizePixel = 0,
		Ambient = Color3.fromRGB(145, 125, 145),
		LightColor = Color3.fromRGB(255, 225, 240),
		LightDirection = Vector3.new(-1, -1, -1),
		LayoutOrder = 2
	}, espPreviewCard)

	round(avatarViewport, 9)

	create("UIStroke", {
		Color = COLORS.Pink,
		Transparency = 0.78,
		Thickness = 1
	}, avatarViewport)

	local viewportWorld = create("WorldModel", {}, avatarViewport)

	local viewportCamera = create("Camera", {
		FieldOfView = 35
	}, avatarViewport)

	avatarViewport.CurrentCamera = viewportCamera
	avatarViewport.Active = true

	local previewYaw = 0
	local previewDragging = false
	local previewLastMouseX = 0

	local previewTargetPosition = Vector3.zero
	local previewForward = Vector3.new(0, 0, -1)
	local previewDistance = 5
	local previewHeight = 0.5

	local function updatePreviewCamera()
		local rotatedForward = CFrame.Angles(0, previewYaw, 0)
			:VectorToWorldSpace(previewForward)

		local cameraPosition = previewTargetPosition
			+ rotatedForward * previewDistance
			+ Vector3.new(0, previewHeight, 0)

		viewportCamera.CFrame = CFrame.lookAt(
			cameraPosition,
			previewTargetPosition
		)
	end

	track(avatarViewport.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			previewDragging = true
			previewLastMouseX = input.Position.X
		end
	end))

	track(UIS.InputChanged:Connect(function(input)
		if not previewDragging then
			return
		end

		if input.UserInputType == Enum.UserInputType.MouseMovement then
			local delta = input.Position.X - previewLastMouseX
			previewLastMouseX = input.Position.X

			previewYaw = previewYaw + delta * 0.01
			updatePreviewCamera()
		end
	end))

	track(UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			previewDragging = false
		end
	end))

	local function refreshESPViewport()
		local character = player.Character

		if not character or not character.Parent then
			return
		end

		local success, characterClone = pcall(function()
			local previousArchivable = character.Archivable
			character.Archivable = true

			local clone = character:Clone()

			character.Archivable = previousArchivable

			return clone
		end)

		if not success or not characterClone then
			warn("[Moon Ware] Could not create the 3D avatar preview.")
			return
		end

		for _, object in ipairs(characterClone:GetDescendants()) do
			if object:IsA("Script") or object:IsA("LocalScript") then
				object:Destroy()
			elseif object:IsA("BasePart") then
				object.Anchored = true
				object.CanCollide = false
			elseif object:IsA("Humanoid") then
				object.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
			end
		end

		viewportWorld:ClearAllChildren()
		characterClone.Parent = viewportWorld

		local boxCFrame, boxSize = characterClone:GetBoundingBox()
		local largestDimension = math.max(
			boxSize.X,
			boxSize.Y,
			boxSize.Z
		)

		local root = characterClone:FindFirstChild("HumanoidRootPart")
		local forward = root and root.CFrame.LookVector
			or Vector3.new(0, 0, -1)

		local targetPosition = boxCFrame.Position
			+ Vector3.new(0, boxSize.Y * 0.05, 0)

		previewYaw = 0
		previewTargetPosition = targetPosition
		previewForward = forward.Unit
		previewDistance = math.max(largestDimension * 1.8, 5)
		previewHeight = largestDimension * 0.12

		updatePreviewCamera()
	end

	task.spawn(function()
		task.wait(1)
		refreshESPViewport()
	end)

	track(player.CharacterAdded:Connect(function()
		task.wait(0.75)
		refreshESPViewport()
	end))

	track(player.CharacterAppearanceLoaded:Connect(function()
		task.wait(0.25)
		refreshESPViewport()
	end))

	-- Keep the preview island synchronized with the ESP toggle.
	local originalESPRefresh = featureControls.ESP

	featureControls.ESP = function()
		if originalESPRefresh then
			originalESPRefresh()
		end

		local enabled = config.ESP == true

		visualsLeft.Size = UDim2.new(
			enabled and 0.57 or 1,
			0,
			0,
			0
		)

		visualsRight.Visible = enabled
		espPreviewCard.Visible = enabled

		if enabled then
			task.defer(refreshESPViewport)
		end
	end

	featureControls.ESP()

	local hitboxCard = makeCard(visualsLeft, "Hitbox Expander")

	makeSwitch(
		hitboxCard,
		"HitboxExpander",
		"Enable Hitbox Expander",
		"Locally enlarges other players' root hitboxes. Server validation may still reject hits."
	)

	makeSwitch(
		hitboxCard,
		"HitboxEnemyOnly",
		"Enemy Only",
		"Do not expand hitboxes of players on your Roblox team."
	)

	makeDivider(hitboxCard)

	makeSlider(
		hitboxCard,
		"Hitbox Size",
		"HitboxSize",
		2,
		20,
		1,
		" studs"
	)

end

makeSection(playersPage, "Target Management")

local filterCard = makeCard(
	playersPage,
	"Target Filters",
	"Control which players Moon Ware can target."
)

local modeButton

local function refreshMode()
	modeButton.Text = "Target Mode: " .. config.TargetMode
end

modeButton = makeButton(filterCard, "", function()
	if config.TargetMode == "Everyone" then
		config.TargetMode = "Blacklist Only"
	else
		config.TargetMode = "Everyone"
	end

	refreshMode()
	updatePlayerFilters()
end)

refreshMode()

makeLabel(
	filterCard,
	"Whitelist always excludes a player. Blacklist Only targets exclusively blacklisted players.",
	54
)

makeSection(playersPage, "Players in Server")

local playerList = create("Frame", {
	Size = UDim2.new(1, 0, 0, 0),
	BackgroundTransparency = 1,
	AutomaticSize = Enum.AutomaticSize.Y,
	LayoutOrder = #playersPage:GetChildren()
}, playersPage)

create("UIListLayout", {
	Padding = UDim.new(0, 9),
	SortOrder = Enum.SortOrder.LayoutOrder
}, playerList)

local function refreshPlayerList()
	for _, child in ipairs(playerList:GetChildren()) do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end

	for _, target in ipairs(Players:GetPlayers()) do
		if target ~= player then
			local id = getPlayerId(target)

			local row = create("Frame", {
				Size = UDim2.new(1, 0, 0, 82),
				BackgroundColor3 = COLORS.Card,
				BorderSizePixel = 0
			}, playerList)

			round(row, 10)

			create("TextLabel", {
				Size = UDim2.new(1, -20, 0, 30),
				Position = UDim2.fromOffset(10, 5),
				BackgroundTransparency = 1,
				Text = target.DisplayName .. "  (@" .. target.Name .. ")",
				TextColor3 = COLORS.White,
				Font = Enum.Font.GothamMedium,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd
			}, row)

			local whitelistButton = create("TextButton", {
				Size = UDim2.new(0.48, -10, 0, 32),
				Position = UDim2.new(0, 10, 0, 40),
				BackgroundColor3 = COLORS.CardHover,
				BorderSizePixel = 0,
				Text = "",
				TextColor3 = COLORS.White,
				Font = Enum.Font.Gotham,
				TextSize = 12
			}, row)

			local blacklistButton = create("TextButton", {
				Size = UDim2.new(0.48, -10, 0, 32),
				Position = UDim2.new(0.52, 0, 0, 40),
				BackgroundColor3 = COLORS.CardHover,
				BorderSizePixel = 0,
				Text = "",
				TextColor3 = COLORS.White,
				Font = Enum.Font.Gotham,
				TextSize = 12
			}, row)

			round(whitelistButton, 7)
			round(blacklistButton, 7)

			local function refreshButtons()
				local whitelisted = isWhitelisted(target)
				local blacklisted = isBlacklisted(target)

				whitelistButton.Text = whitelisted and "Whitelisted" or "Whitelist"
				blacklistButton.Text = blacklisted and "Blacklisted" or "Blacklist"

				whitelistButton.TextColor3 =
					whitelisted and COLORS.Green or COLORS.White

				blacklistButton.TextColor3 =
					blacklisted and COLORS.Red or COLORS.White
			end

			refreshButtons()

			whitelistButton.MouseButton1Click:Connect(function()
				if config.Whitelist[id] then
					config.Whitelist[id] = nil
				else
					config.Whitelist[id] = true
					config.Blacklist[id] = nil
				end

				refreshButtons()
				updatePlayerFilters()
			end)

			blacklistButton.MouseButton1Click:Connect(function()
				if config.Blacklist[id] then
					config.Blacklist[id] = nil
				else
					config.Blacklist[id] = true
					config.Whitelist[id] = nil
				end

				refreshButtons()
				updatePlayerFilters()
			end)
		end
	end
end

refreshPlayerList()

track(Players.PlayerAdded:Connect(function()
	if running then
		refreshPlayerList()
	end
end))

track(Players.PlayerRemoving:Connect(function()
	task.defer(function()
		if running then
			refreshPlayerList()
		end
	end)
end))

makeSection(yourself, "Movement")

local flyCard = makeCard(yourself, "Fly")
makeSwitch(
	flyCard,
	"Fly",
	"Enable Fly",
	"Move freely using WASD, Space and Left Control."
)

makeDivider(flyCard)
makeSlider(flyCard, "Fly Speed", "FlySpeed", 20, 200, 10, " studs/s")

local speedCard = makeCard(yourself, "Walk Speed")
makeSwitch(
	speedCard,
	"RunSpeed",
	"Enable Walk Speed",
	"Currently under investigation in Hood Modded."
)

makeDivider(speedCard)
makeSlider(speedCard, "Speed", "WalkSpeed", 20, 150, 5)
makeLabel(
	speedCard,
	"The game may override local WalkSpeed changes. Diagnostics are printed to the executor console.",
	52
)

makeSection(consolePage, "Developer Tools")

local devCard = makeCard(
	consolePage,
	"Developer Console",
	"Read-only weapon, damage, hitbox, and movement diagnostics. No server-side scripts are accessible."
)

local devScroll = create("ScrollingFrame", {
	Size = UDim2.new(1, 0, 0, 230),
	BackgroundColor3 = COLORS.Background,
	BorderSizePixel = 0,
	ScrollBarThickness = 5,
	ScrollBarImageColor3 = COLORS.Pink,
	CanvasSize = UDim2.new(),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ScrollingDirection = Enum.ScrollingDirection.Y,
	LayoutOrder = #devCard:GetChildren()
}, devCard)

round(devScroll, 8)

create("UIPadding", {
	PaddingTop = UDim.new(0, 10),
	PaddingBottom = UDim.new(0, 10),
	PaddingLeft = UDim.new(0, 10),
	PaddingRight = UDim.new(0, 15)
}, devScroll)

devLogOutput = create("TextLabel", {
	Size = UDim2.new(1, 0, 0, 0),
	AutomaticSize = Enum.AutomaticSize.Y,
	BackgroundTransparency = 1,
	Text = "",
	TextColor3 = COLORS.White,
	TextSize = 11,
	Font = Enum.Font.Code,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top
}, devScroll)

do
	local latestDiagnosticReport = ""
	local observingShot = false

	local function showLatestLogs()
		task.defer(function()
			if devScroll.Parent then
				local scrollHeight = devScroll.AbsoluteCanvasSize.Y - devScroll.AbsoluteSize.Y
				devScroll.CanvasPosition = Vector2.new(0, math.max(0, scrollHeight))
			end
		end)
	end

	local function statusButton(button, message, restore)
		button.Text = message
		task.delay(2, function()
			if running and button.Parent and (not observingShot or restore ~= "Observe Shot (8 Seconds)") then
				button.Text = restore
			end
		end)
	end

	local function generateSnapshot()
		local lines = {}
		local function record(...)
			local parts = {}
			for i = 1, select("#", ...) do
				parts[i] = tostring(select(i, ...))
			end
			table.insert(lines, table.concat(parts, " "))
		end

		local function vectorSize(v)
			return string.format("%.1f x %.1f x %.1f", v.X, v.Y, v.Z)
		end

		record("========== MOON WARE READ-ONLY DIAGNOSTICS ==========")
		record("Captured:", os.date("%Y-%m-%d %H:%M:%S"))
		record("Client-side observation only; server code and remote arguments NOT inspected.")
		record("[FEATURE SETTINGS]")
		record("CamLock:", config.CamLock, "Mode:", config.CamLockMode, "AimAssist:", config.AimAssist)
		record("SilentAim:", config.SilentAim, "FOV(px):", config.FOV, "Range:", config.AimDistance)
		record("HitboxExpander:", config.HitboxExpander, "Size:", config.HitboxSize, "EnemyOnly:", config.HitboxEnemyOnly)
		record("WalkSpeed enabled:", config.RunSpeed, "Requested:", config.WalkSpeed, "Fly:", config.Fly)
		record("Target mode:", config.TargetMode, "ESP:", config.ESP, "TriggerBot:", config.TriggerBot, "GunSwap:", config.GunSwap)

		local character, humanoid, root = getCharacter()
		local camera = workspace.CurrentCamera
		record("[MOVEMENT]")
		if humanoid then
			record("Humanoid WalkSpeed:", humanoid.WalkSpeed, "Health:", math.floor(humanoid.Health))
			record("State:", humanoid:GetState().Name, "MoveDirection magnitude:", string.format("%.2f", humanoid.MoveDirection.Magnitude))
		else
			record("Humanoid: unavailable")
		end
		if root then
			local velocity = root.AssemblyLinearVelocity
			local horizontal = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
			record("Root horizontal velocity:", string.format("%.2f studs/s", horizontal), "Root Size:", vectorSize(root.Size))
		else
			record("Local root: unavailable")
		end
		if camera then
			record("CameraType:", camera.CameraType.Name, "Viewport:", vectorSize(Vector3.new(camera.ViewportSize.X, camera.ViewportSize.Y, 0)))
		end

		record("[EQUIPPED WEAPON]")
		local tool = character and character:FindFirstChildOfClass("Tool")
		if not tool then
			record("No equipped Tool. Equip a weapon and run again.")
		else
			record("Tool:", tool.Name, "Enabled:", tool.Enabled, "RequiresHandle:", tool.RequiresHandle)
			for _, name in ipairs({"Ammo", "MaxAmmo", "Clip", "Reloading", "Damage", "FireRate"}) do
				local value = tool:FindFirstChild(name, true)
				if value and value:IsA("ValueBase") then
					local ok, data = pcall(function() return value.Value end)
					if ok then record(name .. ":", data) end
				end
			end
			local listed = 0
			local relevant = 0
			for _, object in ipairs(tool:GetDescendants()) do
				if object:IsA("RemoteEvent") or object:IsA("RemoteFunction")
					or object:IsA("LocalScript") or object:IsA("ModuleScript")
					or object:IsA("BindableEvent") or object:IsA("BindableFunction")
					or object:IsA("Attachment") then
					relevant += 1
					if listed < 35 then
						listed += 1
						record("  [" .. object.ClassName .. "]", object.Name, "(parent:", object.Parent and object.Parent.Name or "none", ")")
					end
				end
			end
			record("Weapon components listed:", listed, "of", relevant)
		end

		record("[PLAYER HITBOX OBSERVATION]")
		local nearestRoot, nearestHumanoid, nearestPlayer
		local nearestDistance = math.huge
		local eligible = 0
		for _, target in ipairs(Players:GetPlayers()) do
			local _, otherHumanoid, otherRoot = getTargetParts(target)
			if otherRoot and otherHumanoid then
				eligible += 1
				local distance = root and (root.Position - otherRoot.Position).Magnitude or math.huge
				if distance < nearestDistance then
					nearestDistance = distance
					nearestRoot, nearestHumanoid, nearestPlayer = otherRoot, otherHumanoid, target
				end
			end
		end
		record("Eligible alive players:", eligible)
		if nearestRoot and nearestHumanoid then
			record("Nearest eligible distance:", string.format("%.1f studs", nearestDistance))
			record("Nearest root Size (CLIENT):", vectorSize(nearestRoot.Size))
			record("Root CanQuery:", nearestRoot.CanQuery, "CanCollide:", nearestRoot.CanCollide, "Transparency:", nearestRoot.Transparency)
			record("Nearest replicated health:", nearestHumanoid.Health)
			record("Same Roblox team:", player.Team ~= nil and nearestPlayer.Team ~= nil and player.Team == nearestPlayer.Team)
		else
			record("No eligible player with character/root in range of inspection.")
		end
		record("A local blood effect does not prove that the server applied damage.")

		record("[VISIBLE REMOTE NAMES — REPLICATED STORAGE]")
		local store = game:GetService("ReplicatedStorage")
		local remoteCount, remoteListed = 0, 0
		for _, object in ipairs(store:GetDescendants()) do
			if object:IsA("RemoteEvent") or object:IsA("RemoteFunction") then
				remoteCount += 1
				if remoteListed < 35 then
					remoteListed += 1
					record("  [" .. object.ClassName .. "]", object.Name)
				end
			end
		end
		record("Visible remote names listed:", remoteListed, "of", remoteCount)
		record("Remote names do not prove which remote submits a shot.")
		record("========== END DIAGNOSTICS ==========")
		return table.concat(lines, "\n")
	end

	-- TEMPORARY ARMOR / PLAYER VALUE SCANNER
	local function scanArmorValues()
		local lines = {}
		local seen = {}
		local armorKeywords = {
			"armor",
			"armour",
			"shield",
			"vest",
			"kevlar",
			"protection",
			"plate",
			"durability"
		}

		local function record(...)
			local parts = {}

			for i = 1, select("#", ...) do
				parts[i] = tostring(select(i, ...))
			end

			table.insert(lines, table.concat(parts, " "))
		end

		local function getPath(object)
			local success, path = pcall(function()
				return object:GetFullName()
			end)

			return success and path or object.Name
		end

		local function containsArmorKeyword(value)
			local lowered = string.lower(tostring(value))

			for _, keyword in ipairs(armorKeywords) do
				if string.find(lowered, keyword, 1, true) then
					return true
				end
			end

			return false
		end

		local function addValue(object, reason)
			if seen[object] then
				return
			end

			seen[object] = true

			local success, value = pcall(function()
				return object.Value
			end)

			if success then
				record(
					"[VALUE]",
					getPath(object),
					"|",
					object.ClassName,
					"|",
					tostring(value),
					"|",
					reason or ""
				)
			end
		end

		local function scanPlayerContainer(container, label)
			if not container then
				return
			end

			record("")
			record("========== " .. label .. " ==========")
			record("Path:", getPath(container))

			local success, attributes = pcall(function()
				return container:GetAttributes()
			end)

			if success then
				for name, value in pairs(attributes) do
					record(
						"[ATTRIBUTE]",
						getPath(container),
						"|",
						name,
						"=",
						tostring(value)
					)
				end
			end

			local descendants = container:GetDescendants()
			local valueCount = 0

			for _, object in ipairs(descendants) do
				local attributeSuccess, objectAttributes = pcall(function()
					return object:GetAttributes()
				end)

				if attributeSuccess then
					for name, value in pairs(objectAttributes) do
						if containsArmorKeyword(name) then
							record(
								"[ARMOR ATTRIBUTE]",
								getPath(object),
								"|",
								name,
								"=",
								tostring(value)
							)
						end
					end
				end

				if object:IsA("ValueBase") then
					valueCount += 1

					if valueCount <= 150 then
						addValue(object, "Player hierarchy")
					end
				end
			end

			record("Value objects found:", valueCount)

			if valueCount > 150 then
				record("Additional values omitted:", valueCount - 150)
			end
		end

		record("========== MOON WARE ARMOR SCAN ==========")
		record("Captured:", os.date("%Y-%m-%d %H:%M:%S"))
		record("Read-only client inspection. No values were modified.")

		-- First priority: LocalPlayer and its character.
		scanPlayerContainer(player, "LOCAL PLAYER")

		local character = player.Character

		if character then
			scanPlayerContainer(character, "LOCAL CHARACTER")
		else
			record("[WARNING] Local character unavailable.")
		end

		-- Other useful local player containers.
		local backpack = player:FindFirstChildOfClass("Backpack")
		local playerScripts = player:FindFirstChild("PlayerScripts")

		scanPlayerContainer(backpack, "LOCAL BACKPACK")
		scanPlayerContainer(playerGui, "PLAYER GUI")
		scanPlayerContainer(playerScripts, "PLAYER SCRIPTS")

		-- Broader search: look for armor-related names and attributes
		-- anywhere else that is visible to this client.
		record("")
		record("========== GAME-WIDE ARMOR SEARCH ==========")

		local success, descendants = pcall(function()
			return game:GetDescendants()
		end)

		if not success then
			record("[WARNING] Could not retrieve game descendants.")
		else
			local scanned = 0
			local matches = 0
			local matchLimit = 200

			for _, object in ipairs(descendants) do
				scanned += 1

				local path = getPath(object)
				local pathMatches = containsArmorKeyword(path)
				local objectMatches = false

				local attributeSuccess, attributes = pcall(function()
					return object:GetAttributes()
				end)

				if attributeSuccess then
					for name, value in pairs(attributes) do
						if containsArmorKeyword(name) then
							objectMatches = true

							if matches < matchLimit then
								record(
									"[GAME ATTRIBUTE]",
									path,
									"|",
									name,
									"=",
									tostring(value)
								)
								matches += 1
							end
						end
					end
				end

				if object:IsA("ValueBase")
					and (pathMatches or containsArmorKeyword(object.Name)) then

					objectMatches = true

					if matches < matchLimit then
						addValue(object, "Game-wide armor name match")
						matches += 1
					end
				end

				if objectMatches and matches >= matchLimit then
					break
				end

				if scanned % 1500 == 0 then
					task.wait()
				end
			end

			record("Game instances scanned:", scanned)
			record("Armor-related matches:", matches)

			if matches == 0 then
				record("No obvious armor-related names or attributes found.")
			elseif matches >= matchLimit then
				record("Match limit reached. Some results may be omitted.")
			end
		end

		record("")
		record("========== END ARMOR SCAN ==========")

		return table.concat(lines, "\n")
	end

	makeButton(devCard, "Scan Player & Game Values (Armor)", function(button)
		button.Text = "Scanning..."

		local success, report = pcall(scanArmorValues)

		if not success then
			devLog("[ARMOR SCAN ERROR]", report)
			statusButton(
				button,
				"Scan Failed",
				"Scan Player & Game Values (Armor)"
			)
			return
		end

		latestDiagnosticReport = latestDiagnosticReport == ""
			and report
			or latestDiagnosticReport .. "\n\n" .. report

		devLog("\n" .. report)
		showLatestLogs()

		statusButton(
			button,
			"Scan Complete!",
			"Scan Player & Game Values (Armor)"
		)
	end)

	makeButton(devCard, "Run Full Diagnostics", function(button)
		local success, report = pcall(generateSnapshot)
		if not success then
			devLog("[DIAGNOSTICS ERROR]", report)
			statusButton(button, "Diagnostics Failed", "Run Full Diagnostics")
			return
		end
		latestDiagnosticReport = report
		devLog("\n" .. report)
		showLatestLogs()
		statusButton(button, "Diagnostics Captured!", "Run Full Diagnostics")
	end)

	makeButton(devCard, "Observe Shot (8 Seconds)", function(button)
		if observingShot then
			return
		end
		observingShot = true
		button.Text = "Recording — fire a few shots now"
		local character, humanoid, root = getCharacter()
		local tool = character and character:FindFirstChildOfClass("Tool")
		local ammo = tool and tool:FindFirstChild("Ammo", true)
		local events = {"[8-SECOND CLIENT SHOT OBSERVATION]", "Tool: " .. (tool and tool.Name or "none")}
		local eventConnections = {}
		local startTime = os.clock()
		local previousPosition = root and root.Position
		local distanceTraveled = 0

		local function observed(message)
			if #events < 65 then
				table.insert(events, string.format("+%.2fs %s", os.clock() - startTime, message))
			end
		end

		if tool then
			table.insert(eventConnections, tool.Activated:Connect(function()
				observed("Tool.Activated fired")
			end))
		end
		if ammo and (ammo:IsA("IntValue") or ammo:IsA("NumberValue")) then
			observed("Initial ammo: " .. tostring(ammo.Value))
			table.insert(eventConnections, ammo:GetPropertyChangedSignal("Value"):Connect(function()
				observed("Ammo changed to " .. tostring(ammo.Value))
			end))
		else
			observed("No observable numeric Ammo child")
		end

		local nearestHumanoid, nearestDistance
		local bestDistance = math.huge
		for _, target in ipairs(Players:GetPlayers()) do
			local _, otherHumanoid, otherRoot = getTargetParts(target)
			if otherHumanoid and otherRoot and root then
				local distance = (root.Position - otherRoot.Position).Magnitude
				if distance < bestDistance then
					bestDistance = distance
					nearestHumanoid, nearestDistance = otherHumanoid, distance
				end
			end
		end
		if nearestHumanoid then
			observed("Watching nearest eligible target health at " .. string.format("%.1f studs", nearestDistance))
			observed("Initial target health: " .. tostring(nearestHumanoid.Health))
			table.insert(eventConnections, nearestHumanoid.HealthChanged:Connect(function(value)
				observed("Observed target health changed to " .. tostring(value))
			end))
		else
			observed("No eligible target humanoid to observe")
		end

		if root then
			table.insert(eventConnections, RunService.Heartbeat:Connect(function()
				if root.Parent and previousPosition then
					local now = root.Position
					local delta = now - previousPosition
					distanceTraveled += Vector3.new(delta.X, 0, delta.Z).Magnitude
					previousPosition = now
				end
			end))
		end

		task.delay(8, function()
			for _, connection in ipairs(eventConnections) do
				connection:Disconnect()
			end
			if not running then
				return
			end
			observingShot = false
			local elapsed = math.max(0.01, os.clock() - startTime)
			observed("Sample duration: " .. string.format("%.1fs", elapsed))
			observed("Average horizontal traveled speed: " .. string.format("%.2f studs/s", distanceTraveled / elapsed))
			if humanoid then observed("Final local WalkSpeed: " .. tostring(humanoid.WalkSpeed)) end
			if nearestHumanoid then observed("Final observed target health: " .. tostring(nearestHumanoid.Health)) end
			table.insert(events, "Only observable CLIENT events are included; no server rejection reason is available.")
			table.insert(events, "[END SHOT OBSERVATION]")
			local observation = table.concat(events, "\n")
			latestDiagnosticReport = latestDiagnosticReport == "" and observation or (latestDiagnosticReport .. "\n\n" .. observation)
			devLog("\n" .. observation)
			showLatestLogs()
			if button.Parent then button.Text = "Observe Shot (8 Seconds)" end
		end)
	end)

	makeButton(devCard, "Copy Diagnostic Report", function(button)
		if latestDiagnosticReport == "" then
			statusButton(button, "Run Diagnostics First", "Copy Diagnostic Report")
			return
		end
		if type(setclipboard) ~= "function" then
			statusButton(button, "Clipboard Unavailable", "Copy Diagnostic Report")
			return
		end
		local success = pcall(function()
			setclipboard(latestDiagnosticReport)
		end)
		statusButton(button, success and "Report Copied!" or "Copy Failed", "Copy Diagnostic Report")
	end)
end

makeButton(devCard, "Copy All Logs", function(button)
	if #devLogs == 0 then
		button.Text = "No Logs to Copy"
		return
	end

	if type(setclipboard) ~= "function" then
		button.Text = "Clipboard Unavailable"
		return
	end

	local content = table.concat(devLogs, "\n")

	local success = pcall(function()
		setclipboard(content)
	end)

	if success then
		button.Text = "Logs Copied!"
	else
		button.Text = "Copy Failed"
	end

	task.delay(2, function()
		if running and button.Parent then
			button.Text = "Copy All Logs"
		end
	end)
end)

makeButton(devCard, "Clear Logs", function(button)
	table.clear(devLogs)
	refreshDevLogs()
	button.Text = "Logs Cleared"

	task.delay(2, function()
		if running and button.Parent then
			button.Text = "Clear Logs"
		end
	end)
end)

refreshDevLogs()

makeSection(settings, "Interface")

local interfaceCard = makeCard(settings, "Menu Settings")
local keybindButton

local function refreshMenuKey()
	keybindButton.Text = "Menu Key: " .. config.MenuKey

	if menuKeyLabel then
		menuKeyLabel.Text = "Press " .. config.MenuKey .. " to open or close the menu."
	end
end

keybindButton = makeButton(interfaceCard, "", function()
	waitingForKey = "Menu"
	keybindButton.Text = "Press a key... Esc to cancel"
end)

refreshMenuKey()

makeSection(settings, "Keybinds")

do
	local bindsCard = makeCard(settings, "Feature Keybinds")
	makeLabel(bindsCard, "TOGGLE  = on/off     •     HOLD  = active while pressed", 27)
	makeLabel(bindsCard, "Click a bind to change it. Backspace clears it. Side mouse buttons: remap to keys in mouse software.", 37)
	for _, key in ipairs(featureNames) do
		local featureKey = key
		local row = create("Frame", {
			Size = UDim2.new(1, 0, 0, 81),
			BackgroundColor3 = COLORS.CardHover,
			BorderSizePixel = 0,
			LayoutOrder = #bindsCard:GetChildren()
		}, bindsCard)
		round(row, 9)
		create("UIPadding", {
			PaddingTop = UDim.new(0, 9),
			PaddingBottom = UDim.new(0, 9),
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10)
		}, row)
		create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 20),
			BackgroundTransparency = 1,
			Text = featureLabels[featureKey],
			Font = Enum.Font.GothamMedium,
			TextSize = 13,
			TextColor3 = COLORS.White,
			TextXAlignment = Enum.TextXAlignment.Left
		}, row)

		local toggleButton = create("TextButton", {
			Size = UDim2.new(0.5, -5, 0, 34),
			Position = UDim2.new(0, 0, 0, 26),
			BackgroundColor3 = COLORS.Card,
			BorderSizePixel = 0,
			Text = "",
			TextColor3 = COLORS.Pink,
			TextSize = 12,
			Font = Enum.Font.GothamMedium,
			AutoButtonColor = false
		}, row)
		round(toggleButton, 7)
		animateButton(toggleButton, COLORS.Card, COLORS.PinkDark)

		local holdButton = create("TextButton", {
			Size = UDim2.new(0.5, -5, 0, 34),
			Position = UDim2.new(0.5, 5, 0, 26),
			BackgroundColor3 = COLORS.Card,
			BorderSizePixel = 0,
			Text = "",
			TextColor3 = COLORS.Green,
			TextSize = 12,
			Font = Enum.Font.GothamMedium,
			AutoButtonColor = false
		}, row)
		round(holdButton, 7)
		animateButton(holdButton, COLORS.Card, COLORS.PinkDark)

		local function refresh()
			toggleButton.Text = "TOGGLE  •  " .. (config.Keybinds[featureKey] or "—")
			holdButton.Text = "HOLD  •  " .. (config.HoldKeybinds[featureKey] or "—")
		end
		toggleButton.MouseButton1Click:Connect(function()
			waitingForKey = "Toggle|" .. featureKey
			toggleButton.Text = "Press a key…"
		end)
		holdButton.MouseButton1Click:Connect(function()
			waitingForKey = "Hold|" .. featureKey
			holdButton.Text = "Press a key…"
		end)
keybindControls[featureKey] = refresh
refresh()
	end
end

makeSection(settings, "Configuration")

local configCard = makeCard(settings, "Local Configuration")

makeButton(configCard, "Save Configuration", function(button)
	local success = saveConfig()
	button.Text = success and "Configuration Saved" or "File Saving Unavailable"
end)

makeButton(configCard, "Reset Configuration", function()
	stopCameraSystem()
	stopFly()
	stopTriggerBot()
	stopColorBot()
	stopGunSwap()
	hitboxController.stop()

	local _, humanoid = getCharacter()

	if humanoid and config.RunSpeed then
		humanoid.WalkSpeed = originalSpeed
	end

	if releaseHeldKeys then releaseHeldKeys() end
	config = copyTable(defaults)
	waitingForKey = nil
	activeSlider = nil

	for _, refresh in pairs(featureControls) do
		refresh()
	end

	for _, refresh in pairs(keybindControls) do
		refresh()
	end

	for _, refresh in pairs(sliderControls) do
		refresh()
	end

	for _, refresh in pairs(optionControls) do
		refresh()
	end

	refreshMenuKey()
	refreshMode()
	refreshColorHost()
	colorHostList.Visible = false
	refreshESP()
	refreshCameraSystem()
	refreshPlayerList()
	saveConfig()
end)

makeLabel(
	configCard,
	"Settings are saved locally when the executor supports readfile and writefile.",
	44
)

local function toggleMenu()
	if menuAnimating then
		return
	end

	local opening = not window.Visible
	menuAnimating = true

	if menuTween then
		menuTween:Cancel()
		menuTween = nil
	end

	if not window.Visible then
		window.Visible = true
		window.Position = UDim2.new(0.5, 0, 0.5, 34)
		windowScale.Scale = 0.9

		for navName, navButton in pairs(pageButtons) do
			local base = navBase[navName]

			if base then
				navButton.Position = UDim2.new(base.X.Scale, base.X.Offset - 28, base.Y.Scale, base.Y.Offset)
				navButton.TextTransparency = 1

				task.delay(0.08 + (base.Y.Offset - 5) / 49 * 0.05, function()
					if navButton.Parent then
						animate(navButton, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
							Position = base,
							TextTransparency = 0
						})
					end
				end)
			end
		end

		animate(window, TweenInfo.new(
			0.45,
			Enum.EasingStyle.Quint,
			Enum.EasingDirection.Out
			), {
				Position = UDim2.fromScale(0.5, 0.5)
			})

		menuTween = animate(windowScale, TweenInfo.new(
			0.45,
			Enum.EasingStyle.Back,
			Enum.EasingDirection.Out
			), {
				Scale = 1
			})
	else
		animate(window, ANIMATION.Close, {
			Position = UDim2.new(0.5, 0, 0.5, 12)
		})

		menuTween = animate(windowScale, ANIMATION.Close, {
			Scale = 0.93
		})
	end

	menuTween.Completed:Once(function(state)
		if state == Enum.PlaybackState.Completed then
			if not opening then
				window.Visible = false
			end

			window.Position = UDim2.fromScale(0.5, 0.5)
			windowScale.Scale = 1
		end

		menuAnimating = false
		menuTween = nil
	end)
end

do
	local function inputName(input)
		if input.UserInputType == Enum.UserInputType.Keyboard then
			return input.KeyCode.Name
		elseif input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.MouseButton2
			or input.UserInputType == Enum.UserInputType.MouseButton3 then
			return input.UserInputType.Name
		end

		return nil
	end

	local function releaseHeld()
		for feature in pairs(activeHoldKeys) do
			activeHoldKeys[feature] = nil
			applyFeature(feature)
		end
	end

	track(UIS.InputBegan:Connect(function(input, processed)
		if not running then
			return
		end

		if waitingForKey then
			local key = inputName(input)

			if not key then
				return
			end

			local selected = waitingForKey
			waitingForKey = nil

			if selected == "Menu" then
				if input.UserInputType == Enum.UserInputType.Keyboard
					and key ~= "Escape"
					and key ~= "Unknown"
					and key ~= "Backspace" then

					config.MenuKey = key
					saveConfig()
				end

				refreshMenuKey()
			else
				local mode, feature = selected:match("^(%a+)|(.+)$")

				if feature then
					local map = mode == "Hold"
						and config.HoldKeybinds
						or config.Keybinds

					if key == "Backspace" then
						map[feature] = nil
					elseif key ~= "Escape" and key ~= "Unknown" then
						map[feature] = key
					end

					if keybindControls[feature] then
						keybindControls[feature]()
					end

					if holdBindControls[feature] then
						holdBindControls[feature]()
					end

					saveConfig()
				end
			end

			return
		end

		if processed or UIS:GetFocusedTextBox() then
			return
		end

		local key = inputName(input)

		if not key then
			return
		end

		if key == config.MenuKey then
			toggleMenu()
			return
		end

		if window.Visible then
			return
		end

		-- Normal toggle keybinds remain independent.
		for _, feature in ipairs(featureNames) do
			if config.Keybinds[feature] == key then
				setFeature(feature, not config[feature])
				return
			end
		end

		-- HOLD keybinds never change config[feature].
		for _, feature in ipairs(featureNames) do
			if config.HoldKeybinds[feature] == key
				and config[feature]
				and activeHoldKeys[feature] ~= true then

				activeHoldKeys[feature] = true
				applyFeature(feature)
			end
		end
	end))

	track(UIS.InputEnded:Connect(function(input)
		local key = inputName(input)

		if not key then
			return
		end

		for feature in pairs(activeHoldKeys) do
			if config.HoldKeybinds[feature] == key then
				activeHoldKeys[feature] = nil
				applyFeature(feature)
			end
		end
	end))

	track(UIS.WindowFocusReleased:Connect(releaseHeld))

	releaseHeldKeys = releaseHeld
end

track(RunService.RenderStepped:Connect(function()
	if not running then
		return
	end

	local camera = workspace.CurrentCamera

	for target, objects in pairs(espObjects) do
		local tracer = objects.tracer

		if tracer then
			tracer.Visible = false

			if featureActive("ESP") and config.ESPTracers and camera then
				local character = target.Character
				local root = character and character:FindFirstChild("HumanoidRootPart")

				if root and objects.humanoid and objects.humanoid.Health > 0 then
					local point, onScreen = camera:WorldToViewportPoint(root.Position)

					if onScreen and point.Z > 0 then
						local viewport = camera.ViewportSize
						local startPoint = Vector2.new(viewport.X * 0.5, viewport.Y)
						local endPoint = Vector2.new(point.X, point.Y)
						local difference = endPoint - startPoint
						local midpoint = (startPoint + endPoint) * 0.5

						tracer.Size = UDim2.fromOffset(difference.Magnitude, 2)
						tracer.Position = UDim2.fromOffset(midpoint.X, midpoint.Y)
						tracer.Rotation = math.deg(math.atan2(difference.Y, difference.X))
						tracer.Visible = true
					end
				end
			end
		end
	end
end))

local distanceAccumulator = 0

track(RunService.Heartbeat:Connect(function(dt)
	if not running or not featureActive("ESP") or not config.ESPDistance then
		return
	end

	distanceAccumulator += dt

	if distanceAccumulator < 0.25 then
		return
	end

	distanceAccumulator = 0

	for target, objects in pairs(espObjects) do
		updateESPLabel(target, objects)
	end
end))

_G.MoonWareCleanup = function()
	if releaseHeldKeys then releaseHeldKeys() end
	releaseHeldKeys = nil
	running = false
	activeSlider = nil

	stopCameraSystem()
	stopFly()
	stopTriggerBot()
	stopColorBot()
	stopGunSwap()
	hitboxController.stop()
	local wasCamLockEnabled = config.CamLock
	config.CamLock = false
	updateThirdPersonCamera()
	config.CamLock = wasCamLockEnabled
	clearESP()

	local _, humanoid = getCharacter()

	if humanoid and config.RunSpeed then
		humanoid.WalkSpeed = originalSpeed
	end

	for _, connection in ipairs(connections) do
		connection:Disconnect()
	end

	for _, connection in ipairs(transientConnections) do
		connection:Disconnect()
	end

	if gui then
		gui:Destroy()
	end
end

switchPage("Home")

do
	local loadingOverlay = create("Frame", {
		Name = "MoonWareLoading",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = COLORS.Background,
		BorderSizePixel = 0,
		BackgroundTransparency = 0,
		ZIndex = 100
	}, gui)

	local loadingContent = create("Frame", {
		Size = UDim2.fromOffset(320, 230),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		BackgroundTransparency = 1,
		ZIndex = 101
	}, loadingOverlay)

	local loadingScale = create("UIScale", {
		Scale = 0.9
	}, loadingContent)

	local loadingIcon = create("ImageLabel", {
		Size = UDim2.fromOffset(88, 88),
		Position = UDim2.new(0.5, -44, 0, 0),
		BackgroundTransparency = 1,
		Image = "rbxassetid://84292051763908",
		ImageTransparency = 1,
		ScaleType = Enum.ScaleType.Fit,
		ZIndex = 102
	}, loadingContent)

	local loadingTitle = create("TextLabel", {
		Size = UDim2.new(1, 0, 0, 40),
		Position = UDim2.fromOffset(0, 102),
		BackgroundTransparency = 1,
		Text = "moonware",
		TextColor3 = COLORS.Pink,
		TextTransparency = 1,
		Font = Enum.Font.Garamond,
		TextSize = 38,
		ZIndex = 102
	}, loadingContent)

	local loadingSubtitle = create("TextLabel", {
		Size = UDim2.new(1, 0, 0, 25),
		Position = UDim2.fromOffset(0, 146),
		BackgroundTransparency = 1,
		Text = "INITIALIZING INTERFACE",
		TextColor3 = COLORS.Muted,
		TextTransparency = 1,
		Font = Enum.Font.GothamMedium,
		TextSize = 11,
		ZIndex = 102
	}, loadingContent)

	local loadingTrack = create("Frame", {
		Size = UDim2.fromOffset(220, 4),
		Position = UDim2.new(0.5, -110, 0, 190),
		BackgroundColor3 = COLORS.Track,
		BorderSizePixel = 0,
		ZIndex = 102
	}, loadingContent)

	round(loadingTrack, 3)

	local loadingFill = create("Frame", {
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = COLORS.Pink,
		BorderSizePixel = 0,
		ZIndex = 103
	}, loadingTrack)

	round(loadingFill, 3)

	animate(loadingScale, ANIMATION.Open, {
		Scale = 1
	})

	animate(loadingIcon, ANIMATION.Open, {
		ImageTransparency = 0
	})

	animate(loadingTitle, ANIMATION.Open, {
		TextTransparency = 0
	})

	animate(loadingSubtitle, ANIMATION.Open, {
		TextTransparency = 0
	})

	animate(loadingFill, TweenInfo.new(
		1.2,
		Enum.EasingStyle.Quint,
		Enum.EasingDirection.Out
		), {
			Size = UDim2.fromScale(1, 1)
		})

	task.delay(1.35, function()
		if not running or not loadingOverlay.Parent then
			return
		end

		animate(loadingIcon, ANIMATION.Close, {
			ImageTransparency = 1
		})

		animate(loadingTitle, ANIMATION.Close, {
			TextTransparency = 1
		})

		animate(loadingSubtitle, ANIMATION.Close, {
			TextTransparency = 1
		})

		animate(loadingScale, ANIMATION.Close, {
			Scale = 1.05
		})

		task.delay(0.22, function()
			if loadingOverlay.Parent then
				loadingOverlay:Destroy()
			end
		end)
	end)

end

if config.ESP then
	refreshESP()
end

if config.Fly then
	startFly()
end

if config.RunSpeed then
	local _, humanoid = getCharacter()

	if humanoid then
		originalSpeed = humanoid.WalkSpeed
		applyRunSpeed()
	end
end

refreshCameraSystem()

if config.TriggerBot then
	startTriggerBot()
end

if config.ColorBot then
	startColorBot()
end

if config.GunSwap then
	startGunSwap()
end

if config.HitboxExpander then
	hitboxController.refresh()
end

print("[Moon Ware] v1.0 initialized")
print("[Moon Ware] Menu key:", config.MenuKey)
print("[Moon Ware] Camera targeting:", config.CamLock, config.AimAssist)
print("[Moon Ware] File support:",
	type(readfile) == "function" and type(writefile) == "function")