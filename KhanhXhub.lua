if not game:IsLoaded() then game.Loaded:Wait() end

local CoreGui = game:GetService("CoreGui")
local UIS = game:GetService("UserInputService")
local playerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local hui = (gethui and gethui()) or CoreGui

local roots = {hui, playerGui}
if hui ~= CoreGui then table.insert(roots, CoreGui) end

local old = {}
for _, r in ipairs(roots) do
	pcall(function()
		for _, g in ipairs(r:GetChildren()) do old[g] = true end
	end)
end

-- Nút Copy Discord: báo chưa có link
local env = (getgenv and getgenv()) or _G
local NO_LINK = "Hiện tại chưa có link Discord"
for _, name in ipairs({"setclipboard", "toclipboard"}) do
	local original = env[name] or (name == "setclipboard" and setclipboard) or toclipboard
	if original then
		env[name] = function(text)
			if tostring(text):lower():find("discord", 1, true) then
				pcall(function()
					game:GetService("StarterGui"):SetCore("SendNotification", {
						Title = "khanhX",
						Text = NO_LINK,
						Duration = 5,
					})
				end)
				return original(NO_LINK)
			end
			return original(text)
		end
	end
end

-- Tải hub ngay, không chờ phần giao diện
local function loadHub()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/kazzzmo/Bloxfruitsnokey/refs/heads/main/teddyhubNew.lua"))()
end

-- Thông báo màu xanh
local BLUE = Color3.fromRGB(0, 122, 255)

local function paintNotice(label)
	local box = label.Parent
	while box and box:IsA("GuiObject") and box.AbsoluteSize.Y < 70 do
		box = box.Parent
	end
	if not box or not box:IsA("GuiObject") or box.AbsoluteSize.Y > 200 then
		box = label.Parent
	end
	if not box:IsA("GuiObject") then return end
	box:SetAttribute("Notice", true)
	box.BackgroundColor3 = BLUE
	box.BackgroundTransparency = 0.15
	local g = box:FindFirstChildOfClass("UIGradient")
	if g then g:Destroy() end
	for _, d in ipairs(box:GetDescendants()) do
		if d:IsA("Frame") then d.BackgroundColor3 = BLUE end
		if d:IsA("TextLabel") then d.TextColor3 = Color3.new(1, 1, 1) end
	end
end

local function glass(d)
	if not d:IsA("GuiObject") or d.Name == "KCover" or d.Name == "KText" then return end
	local a = d
	while a and a:IsA("GuiObject") do
		if a:GetAttribute("Notice") then return end
		a = a.Parent
	end
	if not (d:IsA("Frame") or d:IsA("ScrollingFrame") or d:IsA("CanvasGroup") or d:IsA("ImageLabel")) then return end
	local size = d.AbsoluteSize
	if size.X < 100 or size.Y < 30 or d.BackgroundTransparency >= 0.98 then return end

	local main = size.X > 300 and size.Y > 180
	d.BackgroundColor3 = main and Color3.fromRGB(18, 18, 24) or Color3.fromRGB(34, 34, 44)
	d.BackgroundTransparency = main and 0.08 or 0.15

	if not d:FindFirstChildOfClass("UICorner") then
		Instance.new("UICorner", d).CornerRadius = UDim.new(0, main and 12 or 8)
	end

	local stroke = d:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", d)
	stroke.Color = main and Color3.fromRGB(0, 200, 170) or Color3.fromRGB(70, 70, 85)
	stroke.Thickness = main and 1.5 or 1
	stroke.Transparency = 0.2
end

local function makeK(btn)
	local cover = Instance.new("Frame")
	cover.Name = "KCover"
	cover.Size = UDim2.fromScale(1, 1)
	cover.BackgroundColor3 = Color3.fromRGB(210, 235, 255) -- kính trong
	cover.BackgroundTransparency = 0.6

	local stroke = Instance.new("UIStroke", cover)
	stroke.Color = Color3.new(1, 1, 1)
	stroke.Thickness = 1.5
	stroke.Transparency = 0.2

	local shine = Instance.new("UIGradient", cover)
	shine.Rotation = 60
	shine.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(160, 200, 240)),
		ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)),
	})

	-- Ẩn hình logo cũ để nhìn xuyên qua được
	btn.BackgroundTransparency = 1
	if btn:IsA("ImageButton") then
		btn.ImageTransparency = 1
	else
		btn.TextTransparency = 1
		btn.TextStrokeTransparency = 1
	end
	for _, d in ipairs(btn:GetDescendants()) do
		if d:IsA("GuiObject") then d.Visible = false
		elseif d:IsA("UIStroke") then d.Enabled = false end
	end
	cover.BorderSizePixel = 0
	cover.ZIndex = btn.ZIndex + 10
	Instance.new("UICorner", cover).CornerRadius = UDim.new(1, 0)

	local label = Instance.new("ImageLabel")
	label.Name = "KText"
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Image = "rbxthumb://type=Asset&id=5009915812&w=150&h=150"
	label.ZIndex = cover.ZIndex + 1
	Instance.new("UICorner", label).CornerRadius = UDim.new(1, 0)

	cover.Parent = btn
	label.Parent = btn

	-- Giữ và kéo để di chuyển
	local active, startInput, startPos
	btn.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
			active, startInput, startPos = i, i.Position, btn.Position
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if active and (i == active or i.UserInputType == Enum.UserInputType.MouseMovement) then
			local d = i.Position - startInput
			if d.Magnitude > 8 then
				btn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			end
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i == active then active = nil end
	end)
end

local NOTICE = "Khánh dz chào các bạn"
local current

local function fixText(d)
	local t = d.Text
	if t:find("starts hidden", 1, true) or t:find("tap the logo", 1, true) then
		d.Text = NOTICE
	elseif t:lower():find("teddy", 1, true) then
		d.Text = t:gsub("Teddy ?Hub", "khanhX"):gsub("TEDDY ?HUB", "KHANHX"):gsub("Teddy", "khanhX"):gsub("teddy", "khanhx")
	end
	if d.Text == NOTICE and d:IsA("TextLabel") then
		task.delay(0.1, paintNotice, d)
	end
end

local function tryLogo(d)
	if current and current:FindFirstChild("KCover") then return end
	if not (d:IsA("ImageButton") or d:IsA("TextButton")) or not d.Visible then return end
	local screen = workspace.CurrentCamera.ViewportSize
	local p, s = d.AbsolutePosition, d.AbsoluteSize
	if s.X >= 25 and s.X <= 90 and math.abs(s.X - s.Y) <= 8
		and p.X < screen.X * 0.25 and p.Y > screen.Y * 0.5 then
		current = d
		makeK(d)
	end
end

local function style(d)
	pcall(glass, d)
	pcall(tryLogo, d)
end

local function handle(d)
	if not d:IsA("GuiObject") then return end
	if d:IsA("TextLabel") or d:IsA("TextButton") then
		fixText(d)
		d:GetPropertyChangedSignal("Text"):Connect(function() fixText(d) end)
	end
	task.delay(0.1, style, d)
	if d:IsA("ImageButton") or d:IsA("TextButton") then
		task.delay(2, style, d) -- thử lại khi logo đã vào đúng vị trí
	end
	-- Chỉ chỉnh lại khi khung đổi kích thước
	if d:IsA("Frame") or d:IsA("ScrollingFrame") or d:IsA("CanvasGroup") or d:IsA("ImageButton") or d:IsA("TextButton") then
		d:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() style(d) end)
	end
end

-- Chỉ xử lý giao diện mới của hub, ngay khi nó xuất hiện
local hooked = {}
local function hook(g)
	if hooked[g] or old[g] or not g:IsA("ScreenGui") or g.Name == "TouchGui" then return end
	hooked[g] = true
	g.DescendantAdded:Connect(handle)
	for _, d in ipairs(g:GetDescendants()) do handle(d) end
end

for _, r in ipairs(roots) do
	pcall(function() r.DescendantAdded:Connect(hook) end)
end

task.spawn(loadHub)

