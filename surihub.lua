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

-- Đổi nội dung thông báo
task.spawn(function()
	for _ = 1, 600 do
		for _, r in ipairs(roots) do
			pcall(function()
				for _, d in ipairs(r:GetDescendants()) do
					if d:IsA("TextLabel") and (d.Text:find("starts hidden") or d.Text:find("tap the logo")) then
						d.Text = "Cảm ơn bạn đã sử dụng script"
					end
				end
			end)
		end
		task.wait(0.1)
	end
end)

-- Đổi tên Teddy Hub thành KhanhX
task.spawn(function()
	while true do
		for _, r in ipairs(roots) do
			pcall(function()
				for _, g in ipairs(r:GetChildren()) do
					if g:IsA("ScreenGui") and not old[g] then
						for _, d in ipairs(g:GetDescendants()) do
							if (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Text:lower():find("teddy") then
								d.Text = d.Text:gsub("Teddy ?Hub", "KhanhX"):gsub("TEDDY ?HUB", "KHANHX"):gsub("Teddy", "KhanhX"):gsub("teddy", "khanhx")
							end
						end
					end
				end
			end)
		end
		task.wait(0.5)
	end
end)

-- Hiệu ứng kính kiểu iPhone cho menu chính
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
	d.BackgroundColor3 = Color3.fromRGB(170, 220, 255)
	d.BackgroundTransparency = main and 0.6 or 0.82

	if not d:FindFirstChildOfClass("UICorner") then
		Instance.new("UICorner", d).CornerRadius = UDim.new(0, main and 22 or 14)
	end

	local stroke = d:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", d)
	stroke.Color = Color3.new(1, 1, 1)
	stroke.Thickness = main and 1.5 or 1
	stroke.Transparency = 0.35

	local g = d:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient", d)
	g.Rotation = 60
	g.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 205, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(215, 240, 255)),
	})
end

task.spawn(function()
	while true do
		for _, r in ipairs(roots) do
			pcall(function()
				for _, gui in ipairs(r:GetChildren()) do
					if gui:IsA("ScreenGui") and not old[gui] and gui.Name ~= "TouchGui" then
						for _, d in ipairs(gui:GetDescendants()) do glass(d) end
					end
				end
			end)
		end
		task.wait(1)
	end
end)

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

task.spawn(function()
	while true do
		for _, r in ipairs(roots) do
			pcall(function()
				for _, d in ipairs(r:GetDescendants()) do
					if d:IsA("TextLabel") and d.Text:find("Cảm ơn bạn đã sử dụng script", 1, true) then
						paintNotice(d)
					end
				end
			end)
		end
		task.wait(0.5)
	end
end)

task.spawn(function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/kazzzmo/Bloxfruitsnokey/refs/heads/main/teddyhubNew.lua"))()
end)

-- Tìm logo vuông/tròn ở góc dưới bên trái
local function findLogo()
	local screen = workspace.CurrentCamera.ViewportSize
	for _, r in ipairs(roots) do
		local found
		pcall(function()
			for _, g in ipairs(r:GetChildren()) do
				if g:IsA("ScreenGui") and not old[g] and g.Name ~= "TouchGui" then
					for _, d in ipairs(g:GetDescendants()) do
						if (d:IsA("ImageButton") or d:IsA("TextButton")) and d.Visible then
							local p, s = d.AbsolutePosition, d.AbsoluteSize
							if s.X >= 25 and s.X <= 90 and math.abs(s.X - s.Y) <= 8
								and p.X < screen.X * 0.25 and p.Y > screen.Y * 0.5 then
								found = d
								return
							end
						end
					end
				end
			end
		end)
		if found then return found end
	end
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

	local label = Instance.new("TextLabel")
	label.Name = "KText"
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = "K"
	label.TextColor3 = Color3.new(1, 1, 1)
	label.TextStrokeTransparency = 0
	label.TextScaled = true
	label.Font = Enum.Font.GothamBlack
	label.ZIndex = cover.ZIndex + 1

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

local current
while true do
	if not current or not current:FindFirstChild("KCover") then
		current = findLogo()
		if current then makeK(current) end
	end
	task.wait(1)
end
