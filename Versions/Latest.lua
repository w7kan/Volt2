local cg = game:GetService("CoreGui")
local ts = game:GetService("TweenService")
local uis = game:GetService("UserInputService")
local texts = game:GetService("TextService")
local gs = game:GetService("GuiService")
local players = game:GetService("Players")
local lp = players.LocalPlayer
while not lp do
	lp = players.LocalPlayer
	task.wait(.1)
end

local Volt2 = {}

local function corner(parent, radius)
	local c = Instance.new("UICorner", parent)
	c.CornerRadius = UDim.new(0, radius)
	return c
end

local colors = {
	white = Color3.fromRGB(255, 255, 255),
	gray = Color3.fromRGB(140, 140, 140),
	black = Color3.fromRGB(12, 12, 12),
	darkgray = Color3.fromRGB(70, 70, 70),
	unselected = Color3.fromRGB(190, 190, 190),
	selected = Color3.fromRGB(255, 255, 255)
}

local fonts = {
	sarpanch = Enum.Font.Sarpanch,
	sarpanchbold = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
	sourcesans = Enum.Font.SourceSans,
	sourcesansbold = Font.new("rbxasset://fonts/families/SourceSans.json", Enum.FontWeight.SemiBold),
	sourcesanslight = Font.new("rbxasset://fonts/families/SourceSans.json", Enum.FontWeight.ExtraLight),
	code = Enum.Font.Code
}

local enumkeys = {}
for _, v in Enum.KeyCode:GetEnumItems() do
	enumkeys[string.lower(v.Name)] = v
end

local skeybinds = {
	["rightcontrol"] = "RCtrl",
	["leftcontrol"] = "LCtrl",
	["rightshift"] = "RShift",
	["leftshift"] = "LShift",
	["rightalt"] = "RAlt",
	["leftalt"] = "LAlt",
	["tab"] = "Tab",
	["capslock"] = "Caps",
	["return"] = "Enter",
	["space"] = "Space",
	["one"] = "1",
	["two"] = "2",
	["three"] = "3",
	["four"] = "4",
	["five"] = "5",
	["six"] = "6",
	["seven"] = "7",
	["eight"] = "8",
	["nine"] = "9",
	["zero"] = "0"
}

local function findKeybind(key)
	local keystr = string.lower(key) 
	local out = nil
	if skeybinds[keystr] then 
		out = skeybinds[keystr]
	elseif string.upper(keystr):match("^[A-Z]$") then
		out = string.upper(keystr)
	end
	return out
end

local function stroke(parent, thickness, color, transparency, border, offset)
	local s = Instance.new("UIStroke", parent)
	s.Thickness = thickness
	s.Color = color
	s.Transparency = transparency
	if border then s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border end
	if offset then s.BorderOffset = UDim.new(0, offset) end
	return s
end

local function shadow(parent, radius, transparency, color)
	local s = Instance.new("UIShadow", parent)
	s.BlurRadius = UDim.new(0, radius)
	s.Transparency = transparency
	s.Color = color or Color3.fromRGB(0, 0, 0)
	return s
end

local function tween(instance, mode, target, dur, linear)
	local i
	if linear then
		i = TweenInfo.new(dur, Enum.EasingStyle.Linear)
	else
		i = TweenInfo.new(dur, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
	end
	local t = nil
	if mode == "trp" then
		t = {BackgroundTransparency = target}
	elseif mode == "col" then
		t = {BackgroundColor3 = target}
	elseif mode == "tcol" then
		t = {TextColor3 = target}
	elseif mode == "pos" then
		t = {Position = target}
	elseif mode == "size" then
		t = {Size = target}
	elseif mode == "csize" then
		t = {CanvasSize = target}
	elseif mode == "cor" then
		t = {CornerRadius = target}
	elseif mode == "strp" then
		t = {Transparency = target}
	elseif mode == "ttrp" then
		t = {TextTransparency = target}
	elseif mode == "gtrp" then
		t = {GroupTransparency = target}
	elseif mode == "scol" then
		t = {Color = target}
	elseif mode == "rot" then
		t = {Rotation = target}
	elseif mode == "offset" then
		t = {Offset = target}
	end
	local tw = ts:Create(instance, i, t)
	tw:Play()
	return tw
end

local function clickeffect(instance, mode, target)
	local t = nil
	if mode == "scol" then	
		t = {Color = target}
	elseif mode == "col" then
		t = {BackgroundColor3 = target}
	end
	local i = TweenInfo.new(0.15, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out, 0, true)
	local tw = ts:Create(instance, i, t)
	tw:Play()
end

local enabled
function Volt2:CreateWindow(config)
	if cg:FindFirstChild(string.gsub(config.Name, " ", "") .. "_Volt2") then
		warn("Volt II: There is an already existing window, please destroy previous one or rejoin to create a new one.")
		error("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^")
	end
	local connections = {}
	local keybind = config.Keybind or Enum.KeyCode.RightControl
	local stat = nil
	local xsize = 850
	local ysize = 550
	enabled = true
	local sg = Instance.new("ScreenGui")
	sg.Parent = cg
	sg.Name = string.gsub(config.Name, " ", "") .. "_Volt2"
	local nsg = Instance.new("ScreenGui")
	nsg.Parent = cg
	nsg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	nsg.Name = string.gsub(config.Name, " ", "") .. "_Notifies"
	local menu = Instance.new("Frame")
	menu.AnchorPoint = Vector2.new(0.5, 0.5)
	menu.BackgroundColor3 = Color3.fromRGB(6, 6, 6)
	menu.BackgroundTransparency = 0.3
	menu.Position = UDim2.new(0.5, 0, 0.5, 0)
	menu.Size = UDim2.new(0, xsize, 0, 0)
	menu.ClipsDescendants = true
	menu.Active = true
	menu.Parent = sg
	corner(menu, 12)
	shadow(menu, 30, 0.5)
	shadow(menu, 30, 0.65)
	local menuf = Instance.new("Frame")
	menuf.BackgroundTransparency = 1
	menuf.Size = UDim2.new(0, xsize, 0, ysize)
	menuf.Parent = menu
	local s11
	if config.Effects.Gradient then
		s11 = stroke(menu, 3, colors.white, 0.1)
		local msg = Instance.new("UIGradient")
		msg.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, colors.white),
			ColorSequenceKeypoint.new(0.189, Color3.fromRGB(42, 42, 42)),
			ColorSequenceKeypoint.new(0.327, colors.black),
			ColorSequenceKeypoint.new(0.472, Color3.fromRGB(42, 42, 42)),
			ColorSequenceKeypoint.new(0.685, colors.white),
			ColorSequenceKeypoint.new(0.908, Color3.fromRGB(42, 42, 42)),
			ColorSequenceKeypoint.new(1, colors.black)
		})
		msg.Parent = s11
		task.spawn(function()
			while enabled do
				msg.Rotation = -180
				local t = tween(msg, "rot", 180, 10, true)
				t.Completed:Wait()
			end
		end)
	else
		s11 = stroke(menu, 1.5, colors. white, 0.1)
	end
	local lf = Instance.new("Frame")
	lf.BackgroundTransparency = 1
	lf.Size = UDim2.new(0, 200, 1, 0)
	lf.Parent = menuf
	local lfd = Instance.new("Frame")
	lfd.BackgroundColor3 = colors.gray
	lfd.Position = UDim2.new(1, 0, 0, 0)
	lfd.Size = UDim2.new(0, 1, 1, 0)
	lfd.BorderSizePixel = 0
	lfd.Parent = lf
	local nf = Instance.new("Frame")
	nf.BackgroundColor3 = colors.black
	nf.BackgroundTransparency = 0.5
	nf.Size = UDim2.new(1, 0, 0.13, 0)
	nf.Parent = lf
	local nfc = corner(nf, 0)
	nfc.TopLeftRadius = UDim.new(0, 12)
	local nfd = Instance.new("Frame")
	nfd.BackgroundColor3 = colors.gray
	nfd.Position = UDim2.new(0, 0, 1, 0)
	nfd.Size = UDim2.new(1, 0, 0, 1)
	nfd.BorderSizePixel = 0
	nfd.Parent = nf
	local nfnl = Instance.new("TextLabel")
	nfnl.BackgroundTransparency = 1
	nfnl.Size = UDim2.new(1, 0, 0.85, 0)
	nfnl.FontFace = fonts.sarpanchbold
	nfnl.TextColor3 = colors.white
	nfnl.TextSize = 40
	nfnl.Text = config.Name
	nfnl.Parent = nf
	local nfal = Instance.new("TextLabel")
	nfal.BackgroundTransparency = 1
	nfal.Position = UDim2.new(0, 0, 0.6, 0)
	nfal.Size = UDim2.new(1, 0, 0.4, 0)
	nfal.Font = fonts.sourcesans
	nfal.TextColor3 = colors.white
	nfal.TextSize = 14
    nfal.TextTransparency = 0.25
	nfal.Text = "by " .. config.Author
	nfal.Parent = nf
	local pf = Instance.new("Frame")
	pf.AnchorPoint = Vector2.new(0, 1)
	pf.BackgroundTransparency = 1
	pf.Position = UDim2.new(0, 0, 1, 0)
	pf.Size = UDim2.new(1, 0, 0.12, 0)
	pf.Parent = lf
	local pfc = corner(pf, 0)
	pfc.BottomLeftRadius = UDim.new(0, 12)
	local pfd = Instance.new("Frame")
	pfd.BackgroundColor3 = colors.gray
	pfd.BorderSizePixel = 0
	pfd.Size = UDim2.new(1, 0, 0, 1)
	pfd.Parent = pf
	local dnl = Instance.new("TextLabel")
	dnl.AnchorPoint = Vector2.new(0, 0.5)
	dnl.BackgroundTransparency = 1
	dnl.Position = UDim2.new(0, 65, 0.3, 2)
	dnl.Size = UDim2.new(0.5, 0, 0, 30)
	dnl.FontFace = fonts.sourcesansbold
	dnl.TextColor3 = colors.white
	dnl.TextXAlignment = Enum.TextXAlignment.Left
	dnl.TextSize = 19
	dnl.TextTransparency = 0.1
	dnl.Text = lp.DisplayName
	dnl.Parent = pf
	local unl = Instance.new("TextLabel")
	unl.AnchorPoint = Vector2.new(0, 0.5)
	unl.BackgroundTransparency = 1
	unl.Position = UDim2.new(0, 65, 0.3, 19)
	unl.Size = UDim2.new(0.5, 0, 0, 30)
	unl.Font = fonts.sourcesans
	unl.TextColor3 = colors.white
	unl.TextXAlignment = Enum.TextXAlignment.Left
	unl.TextSize = 15
	unl.TextTransparency = 0.1
	unl.Text = "@" .. lp.Name
	unl.Parent = pf
	local pfp = Instance.new("ImageLabel")
	pfp.BackgroundTransparency = 1
	pfp.Position = UDim2.new(0, 15, 0, 8)
	pfp.Size = UDim2.new(0, 40, 0, 40)
    pfp.Image = "rbxthumb://type=AvatarHeadShot&id=" .. lp.UserId .. "&w=100&h=100"
	pfp.Parent = pf
	local pfpc = corner(pfp, 0)
	pfpc.CornerRadius = UDim.new(1, 0)
	shadow(pfp, 10, 0.92, colors.white)
	local lfgl = Instance.new("ScrollingFrame")
	lfgl.BackgroundTransparency = 1
	lfgl.BorderSizePixel = 0
	lfgl.Position = UDim2.new(0, 0, 0.13, 0)
	lfgl.Size = UDim2.new(1, 0, 0.75, 0)
	lfgl.ScrollBarImageTransparency = 1
	lfgl.CanvasSize = UDim2.new(0, 0, 1, 0)
	lfgl.Parent = lf
	local rf = Instance.new("Frame")
	rf.BackgroundTransparency = 1
	rf.Position = UDim2.new(0, 200, 0, 0)
	rf.Size = UDim2.new(0, 650, 1, 0)
	rf.Parent = menuf
	local rftf = Instance.new("Frame")
	rftf.BackgroundColor3 = colors.black
	rftf.BackgroundTransparency = 0.5
	rftf.Position = UDim2.new(0, 1, 0, 0)
	rftf.Size = UDim2.new(1, -1, 0.07, 0)
	rftf.Parent = rf
	local rftfc = corner(rftf, 0)
	rftfc.TopRightRadius = UDim.new(0, 12)
	if config.Draggable then
		local ds, spos, dragging, inp
		rftf.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				ds = input.Position
				spos = menu.Position
				dragging = true
				input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
			end
		end)
		rftf.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				inp = input
			end
		end)
		uis.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				if input == inp and dragging then
					menu.Position = UDim2.new(spos.X.Scale, spos.X.Offset + (input.Position - ds).X, spos.Y.Scale, spos.Y.Offset + (input.Position - ds).Y)
				end
			end
		end)
	end
	local eb = Instance.new("TextButton")
	eb.BackgroundTransparency = 1
	eb.Position = UDim2.new(0.93, 0, 0, 0)
	eb.Size = UDim2.new(0.07, 0, 1, 0)
	eb.Font = fonts.sourcesans
	eb.TextColor3 = colors.white
	eb.TextSize = 30
	eb.TextTransparency = 0.4
	eb.Text = "x"
	eb.Parent = rftf
	local cb = Instance.new("TextButton")
	cb.BackgroundTransparency = 1
	cb.Position = UDim2.new(0.86, 0, 0, 1)
	cb.Size = UDim2.new(0.08, 0, 1, -1)
	cb.Font = fonts.sourcesans
	cb.TextColor3 = colors.white
	cb.TextSize = 30
	cb.TextTransparency = 0.4
	cb.Text = "—"
	cb.Parent = rftf
	local mb = Instance.new("Frame")
	mb.AnchorPoint = Vector2.new(0.5, 0)
	mb.BackgroundColor3 = colors.black
	mb.BackgroundTransparency = 0.1
	mb.Position = UDim2.new(0.5, 0, -0.03, 0)
	mb.Size = UDim2.new(0, 300, 0, 25)
	mb.Parent = sg
	corner(mb, 12)
	stroke(mb, 0.8, colors.white, 0.1)
	shadow(mb, 10, 0.5)
	local mbb = Instance.new("TextButton")
	mbb.BackgroundTransparency = 1
	mbb.Size = UDim2.new(1, 0, 1, 0)
	mbb.Text = ""
	mbb.Parent = mb
	local mbnl = Instance.new("TextLabel")
	mbnl.BackgroundTransparency = 1
	mbnl.Position = UDim2.new(0, 15, 0, 0)
	mbnl.Size = UDim2.new(0.5, 0, 1, 0)
	mbnl.FontFace = fonts.sarpanchbold
	mbnl.TextColor3 = colors.white
	mbnl.TextSize = 17
	mbnl.Text = config.Name
	mbnl.TextXAlignment = Enum.TextXAlignment.Left
	mbnl.Parent = mb
	local mbpl = Instance.new("TextLabel")
	mbpl.AnchorPoint = Vector2.new(1, 0)
	mbpl.BackgroundTransparency = 1
	mbpl.Position = UDim2.new(1, -15, 0, 0)
	mbpl.Size = UDim2.new(0.3, 0, 1, 0)
	mbpl.Font = fonts.code
	mbpl.TextColor3 = colors.white
	mbpl.TextSize = 15
	mbpl.Text = " ms"
	mbpl.TextXAlignment = Enum.TextXAlignment.Right
	mbpl.Parent = mb
	local closef = Instance.new("Frame")
	closef.BackgroundColor3 = colors.black
	closef.BackgroundTransparency = 1
	closef.Position = UDim2.new(0, 0, 0, 0)
	closef.Size = UDim2.new(1, 0, 1, 0)
	closef.Visible = false
	closef.ZIndex = 3
	closef.Parent = menu
	corner(closef, 12)
	local closef1 = Instance.new("Frame")
	closef1.AnchorPoint = Vector2.new(0.5, 0.5)
	closef1.BackgroundColor3 = colors.black
	closef1.BackgroundTransparency = 0.15
	closef1.Position = UDim2.new(0.5, 0, 0.5, 0)
	closef1.ClipsDescendants = true
	closef1.Size = UDim2.new(0, 300, 0, 0)
	closef1.Parent = closef
	closef1.ZIndex = 3
	corner(closef1, 12)
	stroke(closef1, 1, colors.gray, 0.5)
	shadow(closef1, 10, 0.75, colors.gray)
	local closef2 = Instance.new("Frame")
	closef2.BackgroundTransparency = 1
	closef2.Position = UDim2.new(0, 0, 0, 0)
	closef2.Size = UDim2.new(0, 300, 0, 130)
	closef2.ClipsDescendants = true
	closef2.Parent = closef1
	closef2.ZIndex = 3
	corner(closef2, 12)
	local closel1 = Instance.new("TextLabel")
	closel1.AnchorPoint = Vector2.new(0.5, 0)
	closel1.BackgroundTransparency = 1
	closel1.Position = UDim2.new(0.5, 0, 0.05, 0)
	closel1.Size = UDim2.new(0.9, 0, 0, 30)
	closel1.TextSize = 26
	closel1.TextColor3 = colors.white
	closel1.Text = "Close window"
	closel1.FontFace = fonts.sarpanchbold
	closel1.TextTransparency = 0.15
	closel1.ZIndex = 3
	closel1.Parent = closef2
	local closel2 = Instance.new("TextLabel")
	closel2.AnchorPoint = Vector2.new(0.5, 0)
	closel2.BackgroundTransparency = 1
	closel2.Position = UDim2.new(0.5, 1, 0.27, 0)
	closel2.Size = UDim2.new(0.9, 0, 0, 20)
	closel2.TextSize = 19
	closel2.TextColor3 = colors.gray
	closel2.Text = "Are you sure?"
	closel2.Font = fonts.sourcesans
	closel2.TextTransparency = 0.15
	closel2.ZIndex = 3
	closel2.Parent = closef2
	local closel3 = Instance.new("TextLabel")
	closel3.AnchorPoint = Vector2.new(0.5, 0)
	closel3.BackgroundTransparency = 1
	closel3.Position = UDim2.new(0.5, 1, 0.4, 0)
	closel3.Size = UDim2.new(0.9, 0, 0, 20)
	closel3.TextSize = 19
	closel3.TextColor3 = colors.gray
	closel3.Text = "You won't be able to open it again."
	closel3.Font = fonts.sourcesans
	closel3.TextTransparency = 0.15
	closel3.ZIndex = 3
	closel3.Parent = closef2
	local cancelb = Instance.new("TextButton")
	cancelb.AnchorPoint = Vector2.new(0.5, 0.5)
	cancelb.BackgroundColor3 = colors.gray
	cancelb.BackgroundTransparency = 0.9
	cancelb.Position = UDim2.new(0.26, 0, 0.8, 0)
	cancelb.Size = UDim2.new(0, 125, 0, 32)
	cancelb.Text = ""
	cancelb.AutoButtonColor = false
	cancelb.ZIndex = 3
	cancelb.Parent = closef2
	corner(cancelb, 12)
	stroke(cancelb, 1, colors.gray, 0.5)
	local cancelbl = Instance.new("TextLabel")
	cancelbl.AnchorPoint = Vector2.new(0, 0.5)
	cancelbl.BackgroundTransparency = 1
	cancelbl.Position = UDim2.new(0.1, 0, 0.5, 0)
	cancelbl.Size = UDim2.new(0.8, 0, 0.9, 0)
	cancelbl.TextSize = 22
	cancelbl.TextColor3 = colors.white
	cancelbl.Text = "Cancel"
	cancelbl.FontFace = fonts.sarpanchbold
	cancelbl.TextTransparency = 0.5
	cancelbl.ZIndex = 3
	cancelbl.Parent = cancelb
	local confirmb = Instance.new("TextButton")
	confirmb.AnchorPoint = Vector2.new(0.5, 0.5)
	confirmb.BackgroundColor3 = colors.white
	confirmb.BackgroundTransparency = 0.35
	confirmb.Position = UDim2.new(0.74, 0, 0.8, 0)
	confirmb.Size = UDim2.new(0, 125, 0, 32)
	confirmb.Text = ""
	confirmb.AutoButtonColor = false
	confirmb.ZIndex = 3
	confirmb.Parent = closef2
	corner(confirmb, 12)
	shadow(confirmb, 5, 0.6, colors.white)
	local confirmbl = Instance.new("TextLabel")
	confirmbl.AnchorPoint = Vector2.new(0, 0.5)
	confirmbl.BackgroundTransparency = 1
	confirmbl.Position = UDim2.new(0.1, 0, 0.5, 0)
	confirmbl.Size = UDim2.new(0.8, 0, 0.9, 0)
	confirmbl.TextSize = 22
	confirmbl.TextColor3 = colors.black
	confirmbl.Text = "Confirm"
	confirmbl.FontFace = fonts.sarpanchbold
	confirmbl.TextTransparency = 0
	confirmbl.ZIndex = 3
	confirmbl.Parent = confirmb
	local function ef()
		local mbf1 = Instance.new("Frame")
		mbf1.AnchorPoint = Vector2.new(0, 0.5)
		mbf1.BackgroundTransparency = 1
		mbf1.Position = UDim2.new(0, -5, 0.525, 0)
		mbf1.Size = UDim2.new(0, 20, 0.95, 0)
		mbf1.ClipsDescendants = true
		mbf1.Parent = mb
		local mbf1l = Instance.new("Frame")
		mbf1l.BackgroundTransparency = 1
		mbf1l.Position = UDim2.new(0, 8, 0, 0)
		mbf1l.Size = UDim2.new(0, 40, 1, 0)
		mbf1l.Parent = mbf1
		local f1lc = corner(mbf1l, 6)
		local f1ls = stroke(mbf1l, 3.5, colors.white, 1)
		local mbf2 = Instance.new("Frame")
		mbf2.AnchorPoint = Vector2.new(1, 0.5)
		mbf2.BackgroundTransparency = 1
		mbf2.Position = UDim2.new(1, 10, 0.525, 0)
		mbf2.Size = UDim2.new(0, 20, 0.95, 0)
		mbf2.ClipsDescendants = true
		mbf2.Parent = mb
		local mbf2l = Instance.new("Frame")
		mbf2l.AnchorPoint = Vector2.new(1, 0)
		mbf2l.BackgroundTransparency = 1
		mbf2l.Position = UDim2.new(0, 8, 0, 0)
		mbf2l.Size = UDim2.new(0, 40, 1, 0)
		mbf2l.Parent = mbf2
		local f2lc = corner(mbf2l, 6)
		local f2ls = stroke(mbf2l, 3.5, colors.white, 1)
		tween(f1ls, "strp", 0, 0.7)
		tween(f2ls, "strp", 0, 0.7)
		tween(mbf1, "pos", UDim2.new(0, -170, 0.525, 0), 1.5)
		tween(f1lc, "cor", UDim.new(0, 12), 1.2)
		tween(mbf2, "pos", UDim2.new(1, 175, 0.525, 0), 1.5)
		tween(f2lc, "cor", UDim.new(0, 12), 1.2)
		task.wait(1.2)
		tween(f1ls, "strp", 1, 0.7)
		tween(f2ls, "strp", 1, 0.7)		
		task.wait(0.7)
		mbf1:Destroy()
		mbf2:Destroy()
	end
	local ping
	local function netping()
		while enabled do
			if not game:GetService("Stats").Network.ServerStatsItem["Data Ping"] then return end
			ping = math.round(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
			mbpl.Text = ping .. " ms"
			task.wait(.5)
		end
	end
	task.spawn(netping)
	local opened = false
	local ocr = false
	local cks = nil
	local chs = {
		[1] = nil,
		[2] = nil,
		[3] = nil,
		[4] = nil,
		[5] = nil
	}
	local function open()
		if ocr or gs.MenuIsOpen then return end
		ocr = true
		if cks then cks:Close() end
		if chs[1] then chs[1]:Close() end; if chs[2] then chs[2]:Close() end; if chs[3] then chs[3]:Close() end; if chs[4] then chs[4]:Close() end; if chs[5] then chs[5]:Close() end;
		tween(menu, "size", UDim2.new(0, xsize, 0, ysize), 0.8)
		menu.Visible = true
		opened = true
		task.wait(.8)	
		ocr = false
	end
	local function close(fast)
		if ocr and not fast then return end
		ocr = true
		local t1 = 0.6; local t2 = 0.45; if fast then t1 = 0.3; t2 = 0.25 end
		tween(menu, "size", UDim2.new(0, xsize, 0, 0), t1)
		task.wait(t2)
		opened = false
		menu.Visible = false
		ocr = false
	end
	local destroying = false
	local function toggle()
		if destroying then return end
		if opened == true then
			task.spawn(close)
		else 
			task.spawn(open)
		end
	end
	task.spawn(open)
	local function exit()
		closef.Visible = true
		menuf.Interactable = false
		tween(closef, "trp", 0.4, 0.7)
		tween(closef1, "size", UDim2.new(0, 300, 0, 130), 0.6)
		tween(s11, "scol", Color3.fromRGB(190, 190, 190), 0.6)
	end
	local function cancel()
		tween(closef, "trp", 1, 0.9)
		tween(closef1, "size", UDim2.new(0, 300, 0, 0), 0.6)
		tween(s11, "scol", colors.white, 0.6)
		task.delay(0.5, function() closef.Visible = false; menuf.Interactable = true end)
	end
	local notifies = {
		[1] = nil,
		[2] = nil,
		[3] = nil
	}
	local function destroy()
		opened = false
		destroying = true
		closef1.Visible = false
		tween(closef, "trp", 1, 1)
		if notifies[1] then notifies[1]:Close() end; if notifies[2] then notifies[2]:Close() end; if notifies[3] then notifies[3]:Close() end;
		if chs[1] then chs[1]:Close() end; if chs[2] then chs[2]:Close() end; if chs[3] then chs[3]:Close() end; if chs[4] then chs[4]:Close() end; if chs[5] then chs[5]:Close() end;
		task.spawn(function() close() end)
		task.wait(.55)
		for _, v in connections do
			v:Disconnect()
		end
		task.spawn(config.CloseCallback)
		sg:Destroy()
		nsg:Destroy()
		enabled = false
	end
	local efc = false
	uis.InputBegan:Connect(function(input)
		if uis:GetFocusedTextBox() then return end
		if input.KeyCode == keybind then toggle() end
	end)
	gs.MenuOpened:Connect(function() if opened then close(true) end end)
	eb.MouseButton1Click:Connect(exit)
	cb.MouseButton1Click:Connect(toggle)
	confirmb.MouseButton1Click:Connect(destroy)
	cancelb.MouseButton1Click:Connect(cancel)
	mbb.MouseButton1Click:Connect(function()
		toggle()
		if not efc then
			efc = true
			if config.Effects.TopBarClick then
				task.spawn(ef)
			end
			clickeffect(mb, "col", Color3.fromRGB(50, 50, 50))
			task.delay(0.3, function() efc = false end)
		end
	end)
	local windowObj = {
		frame = menuf,
		topframe = mb,
		categoriesFrame = lfgl,
		categories = {}
	}
	function windowObj:IsEnabled()
		return opened
	end
	function windowObj:CreateStat(settings)
		if stat then return end
		local default = tostring(settings.Default)
		local suffix = settings.Suffix or ""
		mb.Size = UDim2.new(0, 350, 0, 25)
		mbpl.Size = UDim2.new(0, 60, 1, 0)
		local sl = Instance.new("TextLabel")
		sl.AnchorPoint = Vector2.new(1, 0)
		sl.BackgroundTransparency = 1
		sl.Position = UDim2.new(1, -90, 0, 0)
		sl.Size = UDim2.new(0, 80, 1, 0)
		sl.Font = fonts.code
		sl.TextSize = 15
		sl.TextColor3 = colors.white
		sl.TextXAlignment = Enum.TextXAlignment.Right
		sl.Text = suffix
		sl.Parent = mb
		local d = Instance.new("Frame")
		d.AnchorPoint = Vector2.new(0, 0.5)
		d.BackgroundColor3 = colors.gray
		d.Position = UDim2.new(1, -75, 0.5, 0)
		d.Size = UDim2.new(0, 1, 0.5, 0)
		d.Parent = mb
		local statObj = {}
		stat = statObj
		function statObj:Set(input)
			if sl.Text ~= tostring(input) .. suffix then sl.Text = tostring(input) .. suffix end
		end
		statObj:Set(default)
		return statObj
	end
	function windowObj:Notify(settings)
		local dur = settings.Duration or 5; dur = math.clamp(dur, 3, 10)
		local st = 1.8
		local c = colors.white; if settings.Warning then c = Color3.fromRGB(255, 204, 0); st = 2.5 elseif settings.Error then c = Color3.fromRGB(255, 42, 42); st = 2.5 elseif settings.Success then c = Color3.fromRGB(0, 195, 0); st = 2.5 end
		local ng = Instance.new("CanvasGroup")
		ng.AnchorPoint = Vector2.new(0.5, 0)
		ng.BackgroundColor3 = colors.black
		ng.BackgroundTransparency = 0.1
		ng.GroupTransparency = 1
		ng.Position = UDim2.new(0.5, 0, 0, 0)
		ng.Size = UDim2.new(0, 270, 0, 55)
		ng.AutomaticSize = Enum.AutomaticSize.Y
		ng.Parent = nsg
		corner(ng, 10)
		local s = stroke(ng, st, colors.white, 1)
		tween(ng, "pos", UDim2.new(0.5, 0, 0.1, 25), 0.8); tween(ng, "gtrp", 0, 0.5); tween(s, "strp", 0, 0.5)
		local uig = Instance.new("UIGradient")
		uig.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, c),
			ColorSequenceKeypoint.new(0.499, c),
			ColorSequenceKeypoint.new(0.501, colors.black),
			ColorSequenceKeypoint.new(1, colors.black)
		})
		uig.Offset = Vector2.new(-0.55, 0)
		uig.Parent = s
		local nf = Instance.new("Frame")
		nf.AnchorPoint = Vector2.new(0.5, 0)
		nf.BackgroundTransparency = 1
		nf.Position = UDim2.new(0.5, 0, 0, 0)
		nf.Size = UDim2.new(0, 270, 0, 55)
		nf.AutomaticSize = Enum.AutomaticSize.Y
		nf.Parent = ng
		corner(nf, 10)
		local nfp = Instance.new("UIPadding")
		nfp.PaddingBottom = UDim.new(0, 10)
		nfp.Parent = nf
		local nl = Instance.new("TextLabel")
		nl.BackgroundTransparency = 1
		nl.Position = UDim2.new(0, 12, 0, 5)
		nl.Size = UDim2.new(0.6, 0, 0, 25)
		nl.FontFace = fonts.sarpanchbold
		nl.Text = settings.Title
		nl.TextSize = 23
		nl.TextTransparency = 0.2
		nl.TextColor3 = colors.white
		nl.TextXAlignment = Enum.TextXAlignment.Left
		nl.Parent = nf
		local dl = Instance.new("TextLabel")
		dl.BackgroundTransparency = 1
		dl.Position = UDim2.new(0, 12, 0, 29)
		dl.Size = UDim2.new(0.9, 0, 0, 10)
		dl.AutomaticSize = Enum.AutomaticSize.Y
		dl.FontFace = fonts.sarpanchbold
		dl.Text = settings.Description
		dl.TextSize = 16
		dl.TextTransparency = 0.2
		dl.TextColor3 = colors.white
		dl.TextXAlignment = Enum.TextXAlignment.Left
		dl.TextWrapped = true
		dl.Parent = nf
		local notifyObj = {
			ng = ng,
			index = 1
		}
		local ac = false
		function notifyObj:Move()
			if not notifies[notifyObj.index - 1] and notifyObj.index ~= 1 then return end
			tween(ng, "pos", UDim2.new(0.5, -300 * notifyObj.index, 0.1, 25), 0.4)
			notifies[notifyObj.index] = nil
			notifyObj.index += 1
			if notifyObj.index == 4 then notifyObj:Close(); return end
			notifies[notifyObj.index] = notifyObj
		end
		function notifyObj:Close()
			if ac then return end
			ac = true
			notifies[notifyObj.index] = nil
			ng.Size = UDim2.new(0, 270, 0, ng.AbsoluteSize.Y)
			ng.AutomaticSize = Enum.AutomaticSize.None
			nf.Size = UDim2.new(0, 270, 0, ng.AbsoluteSize.Y)
			nf.AutomaticSize = Enum.AutomaticSize.None
			tween(ng, "gtrp", 1, 0.2); tween(s, "strp", 1, 0.2); tween(ng, "size", UDim2.new(0, 270, 0, 0), 1.2); tween(nf, "size", UDim2.new(0, 270, 0, 0), 1.2)
			task.delay(0.5, function() ng:Destroy() end)
		end
		if notifies[3] then notifies[3]:Move() end
		if notifies[2] then notifies[2]:Move() end
		if notifies[1] then notifies[1]:Move() end; notifies[1] = notifyObj
		task.spawn(function()
			task.wait(0.5)
			local t = tween(uig, "offset", Vector2.new(0.5, 0), dur, true)
			t.Completed:Wait()
			task.wait(0.5)
			notifyObj:Close()
		end)
	end
	local selectedTab = nil
	function windowObj:CreateCategory(settings)
		local gf = Instance.new("Frame")
		gf.BackgroundTransparency = 1
		gf.Size = UDim2.new(1, 0, 0, 43)
		gf.Position = UDim2.new(0, 0, 0, 0)
		gf.Parent = self.categoriesFrame
		local nf = Instance.new("Frame")
		nf.BackgroundTransparency = 1
		nf.Position = UDim2.new(0, 15, 0, 5)
		nf.Size = UDim2.new(0.85, 0, 0, 30)
		nf.Parent = gf
		local nl = Instance.new("TextLabel")
		nl.BackgroundTransparency = 1
		nl.Size = UDim2.new(0.5, 0, 0, 30)
		nl.TextColor3 = colors.white
		nl.TextSize = 17
		nl.TextTransparency = 0.25
		nl.FontFace = fonts.sourcesansbold
		nl.TextXAlignment = Enum.TextXAlignment.Left
		nl.Text = settings.Title
		nl.Parent = nf
		local d = Instance.new("Frame")
		d.AnchorPoint = Vector2.new(0.5, 1)
		d.BackgroundTransparency = 0.5
		d.BackgroundColor3 = colors.gray
		d.Position = UDim2.new(0.8, 0, 0.55, 0)
		d.Size = UDim2.new(0.5, 0, 0, 1)
		d.Parent = nf
		local categoryObj = {
			name = settings.Title,
			frame = gf,
			tabs = {}
		}
		function categoryObj:CreateTab(settings)
			local tb = Instance.new("TextButton")
			tb.AnchorPoint = Vector2.new(0.5, 0)
			tb.BackgroundTransparency = 1
			tb.BackgroundColor3 = colors.gray
			tb.Position = UDim2.new(0.5, 0, 0, 35)
			tb.Size = UDim2.new(0.9, 0, 0, 40)
			tb.Text = ""
			tb.AutoButtonColor = false
			tb.Parent = self.frame
			corner(tb, 6)
			local nl = Instance.new("TextLabel")
			nl.BackgroundTransparency = 1
			nl.Position = UDim2.new(0, 25, 0, 5)
			nl.Size = UDim2.new(0.6, 0, 0, 30)
			nl.FontFace = fonts.sourcesansbold
			nl.TextSize = 17
			nl.TextColor3 = colors.unselected
			nl.Text = settings.Title
			nl.TextXAlignment = Enum.TextXAlignment.Left
			nl.Parent = tb
			local af = Instance.new("Frame")
			af.AnchorPoint = Vector2.new(0, 0.5)
			af.BackgroundColor3 = colors.white
			af.BackgroundTransparency = 1
			af.Position = UDim2.new(0, 1, 0.5, 0)
			af.Size = UDim2.new(0, 5, 0, 0)
			af.Parent = tb
			corner(af, 6)
			local sf = Instance.new("ScrollingFrame")
			sf.BackgroundTransparency = 1
			sf.BorderSizePixel = 0
			sf.Position = UDim2.new(0, 0, 0.07, 0)
			sf.Size = UDim2.new(1, 0, 0.93, 0)
			sf.CanvasSize = UDim2.new(0, 0, 1, 0)
			sf.ScrollBarImageTransparency = 1
			sf.Visible = false
			sf.Parent = rf
			local tabObj = {
				name = settings.Title,
				button = tb,
				tabframe = sf,
				af = af,
				nl = nl,
				sections1 = {},
				sections2 = {}
			}
			function tabObj:Select()
				if selectedTab and selectedTab == self then return end
				self.tabframe.Visible = true
				tween(self.af, "size", UDim2.new(0, 5, 0.92, 0), 0.3)
				tween(self.nl, "tcol", colors.selected, 0.4)	
				tween(self.button, "trp", 0.8, 0.4)					
				tween(self.af, "trp", 0.1, 0.05)											
				if selectedTab then selectedTab:unselect() end
				selectedTab = self
			end
			function tabObj:unselect()
				self.tabframe.Visible = false
				tween(self.button, "trp", 1, 0.1)
				tween(self.af, "size", UDim2.new(0, 5, 0, 0), 0.15)	
				tween(self.af, "trp", 1, 0.2)
				tween(self.nl, "tcol", colors.unselected, 0.1)					
				selectedTab = nil
			end
			tb.MouseButton1Click:Connect(function() tabObj:Select() end)
			function tabObj:CreateSection(settings)
				local sf = Instance.new("Frame")
				sf.BackgroundColor3 = colors.black
				sf.BackgroundTransparency = 0.45
				sf.Size = UDim2.new(0.5, -22, 0, 90)			
				if settings.Row == 1 then
					sf.Position = UDim2.new(0, 15, 0, 15)
				elseif settings.Row == 2 then
					sf.Position = UDim2.new(1, -15, 0, 15)
					sf.AnchorPoint = Vector2.new(1, 0)
				else
					error(`Volt II: Incorrectly selected row in section "` .. settings.Title .. `". Expected: 1 or 2.`)
				end
				sf.Size = UDim2.new(0.5, -22, 0, 90)
				sf.Parent = self.tabframe
				corner(sf, 6)
				stroke(sf, 1, Color3.fromRGB(80, 80, 80), 0.1)
				local nl = Instance.new("TextLabel")
				nl.BackgroundTransparency = 1
				nl.Position = UDim2.new(0, 15, 0, 5)
				nl.Size = UDim2.new(0.6, 0, 0, 30)
				nl.FontFace = fonts.sarpanchbold
				nl.TextSize = 18
				nl.TextColor3 = colors.white
				nl.TextTransparency = 0.2
				nl.TextXAlignment = Enum.TextXAlignment.Left
				nl.Text = settings.Title
				nl.Parent = sf
				local sd = Instance.new("Frame")
				sd.AnchorPoint = Vector2.new(0.5, 0)
				sd.BackgroundColor3 = colors.gray
				sd.BackgroundTransparency = 0.5
				sd.Position = UDim2.new(0.5, 0, 0, 35)
				sd.Size = UDim2.new(0.9, 0, 0, 1)
				sd.Parent = sf
				local sectionObj = {
					name = settings.Title,
					sf = sf,
					elements = {}
				}
				local openedDropdown = nil
				local dropdownButtons = {}
				function sectionObj:CreateButton(settings)
					local k = settings.Keybind
					local keybind = nil
					local cd = settings.Cooldown or 0
					local desc = settings.Description
					local f = Instance.new("Frame")
					f.AnchorPoint = Vector2.new(0.5, 0)
					f.BackgroundTransparency = 1
					f.Position = UDim2.new(0.5, 0, 0, 45)
					f.Size = UDim2.new(0.9, 0, 0, 37)
					f.Parent = self.sf
					local nl = Instance.new("TextLabel")
					nl.AnchorPoint = Vector2.new(0, 0.5)
					nl.BackgroundTransparency = 1
					nl.Position = UDim2.new(0, 5, 0.5, 0)
					nl.Size = UDim2.new(0.6, 0, 0, 30)
					nl.FontFace = fonts.sourcesansbold
					nl.TextSize = 17
					nl.TextTransparency = 0.25
					nl.TextXAlignment = Enum.TextXAlignment.Left
					if #settings.Title >= 21 then
						nl.Text = string.sub(settings.Title, 0, 20) .. ".."
					else
						nl.Text = settings.Title
					end
					nl.TextColor3 = colors.white					
					nl.Parent = f
					if desc then
						f.Size = UDim2.new(0.9, 0, 0, f.Size.Y.Offset + 7)
						nl.Position = UDim2.new(0, 5, 0.35, 0)
						local dl = Instance.new("TextLabel")
						dl.AnchorPoint = Vector2.new(0, 0.5)
						dl.BackgroundTransparency = 1
						dl.Position = UDim2.new(0, 5, 0.75, 0)
						dl.Size = UDim2.new(0.6, 0, 0, 30)
						dl.Font = fonts.sourcesans
						dl.TextSize = 14
						dl.TextTransparency = 0.5
						dl.TextXAlignment = Enum.TextXAlignment.Left
						dl.Text = desc
						dl.TextColor3 = colors.white					
						dl.Parent = f
					end
					local tb = Instance.new("TextButton")
					tb.AnchorPoint = Vector2.new(0.5, 0.5)
					tb.BackgroundColor3 = colors.white
					tb.BackgroundTransparency = 0.95
					tb.AutoButtonColor = false
					tb.Position = UDim2.new(0.875, 0, 0.5, 0)
					tb.Size = UDim2.new(0, 65, 0, 28)
					tb.Text = ""
					tb.Parent = f
					corner(tb, 12)
					local s1 = stroke(tb, 1.2, Color3.fromRGB(100, 100, 100), 0.2, true)
					local tbl = Instance.new("TextLabel")
					tbl.AnchorPoint = Vector2.new(0.5, 0.5)
					tbl.BackgroundTransparency = 1
					tbl.Position = UDim2.new(0.5, 0, 0.5, 0)
					tbl.Size = UDim2.new(0.8, 0, 0.9, 0)
					tbl.Font = fonts.sourcesans
					tbl.TextSize = 16
					tbl.TextColor3 = colors.white
					tbl.Text = settings.ButtonText or "Click"
					tbl.TextTransparency = 0.6
					tbl.Parent = tb
					local buttonObj = {
						name = settings.Title,
						f = f,
						elementtype = "button"
					}
					local r = false
					function buttonObj:Activate(ignorecd)
						if r and not ignorecd then return end
						r = true; task.delay(cd, function() r = false end)
						tween(s1, "scol", Color3.fromRGB(180, 180, 180), 0.25)
						task.delay(0.25, function() tween(s1, "scol", Color3.fromRGB(100, 100, 100), 0.15) end)
						task.spawn(settings.Callback)
					end
					local kfl
					if k and findKeybind(k.Key) or k and k.Bindable then	
						local kf = Instance.new("Frame")
						kf.AnchorPoint = Vector2.new(1, 0.5)
						kf.BackgroundTransparency = 0.95
						kf.BackgroundColor3 = colors.white
						kf.Position = UDim2.new(1, -75, 0.495, 0)
						kf.Size = UDim2.new(0, 18, 0, 22)
						kf.Parent = f
						corner(kf, 6)
						local s = stroke(kf, 1, colors.gray, 0.5)
						kfl = Instance.new("TextLabel")
						kfl.AnchorPoint = Vector2.new(0.5, 0.5)
						kfl.BackgroundTransparency = 1
						kfl.Position = UDim2.new(0.5, 0, 0.49, 0)
						kfl.Size = UDim2.new(0.8, 0, 0.9, 0)
						kfl.Font = fonts.sourcesans
						kfl.TextColor3 = colors.white
						kfl.TextSize = 16
						kfl.TextTransparency = 0.5
						kfl.Text = "None"
						kfl.Parent = kf
						local function setKeybind(keystr)
							if findKeybind(keystr) == nil then kfl.Text = "None"; keybind = nil; tween(kf, "size", UDim2.new(0, math.clamp(#kfl.Text * 10, 22, math.huge), 0, 22), 0.3); return end
							keybind = enumkeys[string.lower(keystr)]
							kfl.Text = findKeybind(keystr)
							tween(kf, "size", UDim2.new(0, math.max(#kfl.Text * 8.8, 22), 0, 22), 0.3)
						end
						setKeybind(k.Key)
						local listening = false
						if k.Bindable then
							local kfb = Instance.new("TextButton")
							kfb.AnchorPoint = Vector2.new(0.5, 0.5)
							kfb.BackgroundTransparency = 1
							kfb.Position = UDim2.new(0.5, 0, 0.5, 0)
							kfb.Size = UDim2.new(1, 5, 1, 5)
							kfb.Text = ""
							kfb.Parent = kf
							kfb.MouseButton1Click:Connect(function()
								listening = true
								tween(s, "scol", colors.white, 0.15)
							end)
						end
						local con = uis.InputBegan:Connect(function(input)
							if listening then
								setKeybind(input.KeyCode.Name)
								listening = false
								tween(s, "scol", colors.gray, 0.15)
								return
							end
							if uis:GetFocusedTextBox() then return end
							if input.KeyCode == keybind then
								buttonObj:Activate()
							end
						end)
						table.insert(connections, con)
					end
					tb.MouseButton1Click:Connect(function() buttonObj:Activate() end)
					table.insert(self.elements, buttonObj)
					return buttonObj
				end
				function sectionObj:CreateToggle(settings)
					local k = settings.Keybind
					local keybind = nil
					local cd = settings.Cooldown or 0
					local desc = settings.Description
					local f = Instance.new("Frame")
					f.AnchorPoint = Vector2.new(0.5, 0)
					f.BackgroundTransparency = 1
					f.Position = UDim2.new(0.5, 0, 0, 45)
					f.Size = UDim2.new(0.9, 0, 0, 37)
					f.Parent = self.sf
					local nl = Instance.new("TextLabel")
					nl.AnchorPoint = Vector2.new(0, 0.5)
					nl.BackgroundTransparency = 1
					nl.Position = UDim2.new(0, 5, 0.5, 0)
					nl.Size = UDim2.new(0.6, 0, 0, 30)
					nl.FontFace = fonts.sourcesansbold
					nl.TextSize = 17
					nl.TextTransparency = 0.25
					nl.TextXAlignment = Enum.TextXAlignment.Left
					if #settings.Title >= 22 then
						nl.Text = string.sub(settings.Title, 0, 21) .. ".."
					else
						nl.Text = settings.Title
					end
					nl.TextColor3 = colors.white					
					nl.Parent = f
					if desc then
						f.Size = UDim2.new(0.9, 0, 0, f.Size.Y.Offset + 7)
						nl.Position = UDim2.new(0, 5, 0.35, 0)
						local dl = Instance.new("TextLabel")
						dl.AnchorPoint = Vector2.new(0, 0.5)
						dl.BackgroundTransparency = 1
						dl.Position = UDim2.new(0, 5, 0.75, 0)
						dl.Size = UDim2.new(0.6, 0, 0, 30)
						dl.Font = fonts.sourcesans
						dl.TextSize = 14
						dl.TextTransparency = 0.5
						dl.TextXAlignment = Enum.TextXAlignment.Left
						dl.Text = desc
						dl.TextColor3 = colors.white					
						dl.Parent = f
					end
					local tb = Instance.new("TextButton")
					tb.AnchorPoint = Vector2.new(0.5, 0.5)
					tb.BackgroundColor3 = colors.white
					tb.BackgroundTransparency = 0.9
					tb.AutoButtonColor = false
					tb.Position = UDim2.new(0.91, 0, 0.5, 0)
					tb.Size = UDim2.new(0, 40, 0, 25)
					tb.Text = ""
					tb.Parent = f
					corner(tb, 18)
					local s1 = stroke(tb, 1.2, colors.gray, 0, true)
					local s2 = stroke(tb, 1.1, colors.white, 1, true, 1)
					local tbf = Instance.new("Frame")
					tbf.AnchorPoint = Vector2.new(0.5, 0.5)
					tbf.BackgroundTransparency = 0.2
					tbf.Position = UDim2.new(0, 12, 0.5, 0)
					tbf.Size = UDim2.new(0, 21, 0, 21)
					tbf.Parent = tb
					corner(tbf, 18)
					local toggleObj = {
						name = settings.Title,
						f = f,
						elementtype = "toggle"
					}
					local en = settings.Enabled or false
					local r = false
					function toggleObj:Set(state, ignorecd)
						if r and not ignorecd then return end
						r = true
						if state then
							tween(tb, "trp", 0.1, 0.4)
							tween(tbf, "col", colors.black, 0.4)
							tween(tbf, "pos", UDim2.new(0, 27, 0.5, 0), 0.4)
							tween(s1, "scol", colors.black, 0.4)
							tween(s1, "strp", 1, 0.4)
							tween(s2, "strp", 0.3, 0.4)
							en = true
							task.spawn(function() settings.Callback(true) end)
							task.delay(cd, function() r = false end)
						else
							tween(tb, "trp", 0.9, 0.4)
							tween(tbf, "col", colors.white, 0.4)
							tween(tbf, "pos", UDim2.new(0, 12, 0.5, 0), 0.4)
							tween(s1, "scol", colors.gray, 0.4)
							tween(s1, "strp", 0, 0.4)
							tween(s2, "strp", 1, 0.4)
							en = false
							task.spawn(function() settings.Callback(false) end)
							task.delay(cd, function() r = false end)
						end
					end
					toggleObj:Set(en)
					local function toggle()
						if en then
							toggleObj:Set(false)				
						else
							toggleObj:Set(true)					
						end
					end
					local kfl
					if k and findKeybind(k.Key) or k and k.Bindable then
						local hs = settings.HideStatus
						local hold = k.Hold
						local kf = Instance.new("Frame")
						kf.AnchorPoint = Vector2.new(1, 0.5)
						kf.BackgroundTransparency = 0.95
						kf.BackgroundColor3 = colors.white
						kf.Position = UDim2.new(1, -55, 0.5, 0)
						kf.Size = UDim2.new(0, 22, 0, 22)
						kf.Parent = f
						corner(kf, 6)
						local s = stroke(kf, 1, colors.gray, 0.5)
						kfl = Instance.new("TextLabel")
						kfl.AnchorPoint = Vector2.new(0.5, 0.5)
						kfl.BackgroundTransparency = 1
						kfl.Position = UDim2.new(0.5, 0, 0.49, 0)
						kfl.Size = UDim2.new(0.8, 0, 0.9, 0)
						kfl.Font = fonts.sourcesans
						kfl.TextColor3 = colors.white
						kfl.TextSize = 16
						kfl.TextTransparency = 0.5
						kfl.Text = "None"
						kfl.Parent = kf
						local function setKeybind(keystr)
							if findKeybind(keystr) == nil then kfl.Text = "None"; keybind = nil; tween(kf, "size", UDim2.new(0, math.clamp(#kfl.Text * 10, 22, math.huge), 0, 22), 0.3); return end
							keybind = enumkeys[string.lower(keystr)]
							kfl.Text = findKeybind(keystr)
							tween(kf, "size", UDim2.new(0, math.max(#kfl.Text * 8.8, 22), 0, 22), 0.3)
						end
						setKeybind(k.Key)
						local listening = false
						local keybindObj = {
							i = 1
						}
						if not hs then
							local sg = Instance.new("CanvasGroup")
							sg.GroupTransparency = 1
							sg.AnchorPoint = Vector2.new(0.5, 0)
							sg.AutomaticSize = Enum.AutomaticSize.X
							sg.BackgroundColor3 = colors.black
							sg.BackgroundTransparency = 0.25
							if not hold then
								sg.Position = UDim2.new(0.4, 0, 0.3, 0)
							else
								sg.Position = UDim2.new(0.65, 0, 0.3, 0)
							end
							sg.Size = UDim2.new(0, 100, 0, 35)
							sg.ClipsDescendants = true
							sg.Parent = nsg
							keybindObj.f = sg
							corner(sg, 12)
							local gs1 = stroke(sg, 1.6, colors.white, 1)
							local uig1 = Instance.new("UIGradient")
							uig1.Color = ColorSequence.new({
								ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 0)),
								ColorSequenceKeypoint.new(0.499, Color3.fromRGB(0, 255, 0)),
								ColorSequenceKeypoint.new(0.501, colors.white),
								ColorSequenceKeypoint.new(1, colors.white)
							})
							uig1.Enabled = false
							uig1.Rotation = -180
							uig1.Parent = gs1
							local uig2 = Instance.new("UIGradient")
							uig2.Color = ColorSequence.new({
								ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
								ColorSequenceKeypoint.new(0.499, Color3.fromRGB(255, 0, 0)),
								ColorSequenceKeypoint.new(0.501, colors.white),
								ColorSequenceKeypoint.new(1, colors.white)
							})
							uig2.Enabled = false
							uig2.Rotation = 0
							uig2.Parent = gs1
							local snl = Instance.new("TextLabel")
							snl.AutomaticSize = Enum.AutomaticSize.X
							snl.BackgroundTransparency = 1
							snl.Position = UDim2.new(0, 12, 0, 4)
							snl.Size = UDim2.new(0, 20, 0, 25)
							snl.FontFace = fonts.sarpanchbold
							snl.TextColor3 = colors.white
							snl.TextSize = 21
							if #settings.Title >= 18 then
								snl.Text = string.sub(settings.Title, 0, 17) .. ".."
							else
								snl.Text = settings.Title
							end
							snl.TextTransparency = 0.15
							snl.TextXAlignment = Enum.TextXAlignment.Left
							snl.Parent = sg
							local spad = Instance.new("UIPadding")
							spad.PaddingRight = UDim.new(0, 65)
							spad.Parent = snl
							local ssl = Instance.new("TextLabel")
							ssl.AnchorPoint = Vector2.new(1, 0)
							ssl.BackgroundTransparency = 1
							ssl.Position = UDim2.new(1, -13, 0, 4)
							ssl.Size = UDim2.new(0, 30, 0, 25)
							ssl.FontFace = fonts.sarpanchbold
							ssl.TextColor3 = colors.white
							ssl.TextSize = 23
							ssl.Text = "OFF"
							ssl.TextTransparency = 0.15
							ssl.Parent = sg
							local enabled = false
							local cct = nil
							local cot = nil
							function keybindObj:Close(fast)
								if enabled then
									local t = nil
									cks = nil
									if not fast then
										cot = task.spawn(function()
											if not hold then
												t = tween(sg, "gtrp", 1, 0.4)
												tween(gs1, "strp", 1, 0.4)
												t.Completed:Wait()
												sg.Visible = false
												enabled = false
												cot = nil
											else
												chs[keybindObj.i] = nil
												keybindObj.i = 1
												tween(sg, "size", UDim2.new(0, 100, 0, 35), 0.3)
												task.wait(0.1)
												t = tween(sg, "gtrp", 1, 0.3)
												tween(gs1, "strp", 1, 0.3)
												t.Completed:Wait()
												sg.Visible = false
												enabled = false
												cot = nil
											end
										end)
									else
										sg.GroupTransparency = 1
										gs1.Transparency = 1
										sg.Visible = false
										enabled = false
									end											
								end
							end
							function keybindObj:Move()
								if hold then
									if keybindObj.i >= 2 and not chs[keybindObj.i - 1] then return end
									tween(sg, "pos", UDim2.new(0.65, 0, 0.3, 50 * keybindObj.i), 0.15)
									if chs[keybindObj.i + 1] then chs[keybindObj.i + 1]:Move() end
									chs[keybindObj.i] = nil
									keybindObj.i += 1
									if keybindObj.i >= 6 then keybindObj:Close(); return end
									chs[keybindObj.i] = keybindObj
								end
							end
							function keybindObj:Activate()
								if hold then
									if not opened then
										if cot then task.cancel(cot) end
										if cct then task.cancel(cct) end
										if chs[1] then chs[1]:Move() end
										chs[1] = keybindObj
										ssl.Text = "ON"
										sg.Position = UDim2.new(0.65, 0, 0.3, 0)
										sg.Visible = true
										sg.GroupTransparency = 1
										gs1.Transparency = 1
										tween(sg, "gtrp", 0, 0.2)
										tween(gs1, "strp", 0.2, 0.2)
										sg.Size = UDim2.new(0, 100, 0, 0)
										tween(sg, "size", UDim2.new(0, 100, 0, 35), 0.25)
										enabled = true
									end
								else
									if not opened then
										if cot then task.cancel(cot) end
										if cct then task.cancel(cct) end
										if cks then task.spawn(function() cks:Close(true) end) end
										cks = keybindObj
										if en then
											ssl.Text = "ON"
											uig2.Enabled = false
											uig1.Enabled = true
										else 
											ssl.Text = "OFF"
											uig1.Enabled = false
											uig2.Enabled = true
										end
										sg.Visible = true
										sg.GroupTransparency = 1
										gs1.Transparency = 1
										tween(sg, "gtrp", 0, 0.2)
										tween(gs1, "strp", 0.2, 0.2)
										sg.Size = UDim2.new(0, 100, 0, 0)
										tween(sg, "size", UDim2.new(0, 100, 0, 35), 0.25)
										enabled = true
										cct = task.spawn(function()
											task.wait(2)
											task.spawn(function() keybindObj:Close() end)
											cct = nil
										end)
									end
								end
							end
						end
						if k.Bindable then
							local kfb = Instance.new("TextButton")
							kfb.AnchorPoint = Vector2.new(0.5, 0.5)
							kfb.BackgroundTransparency = 1
							kfb.Position = UDim2.new(0.5, 0, 0.5, 0)
							kfb.Size = UDim2.new(1, 5, 1, 5)
							kfb.Text = ""
							kfb.Parent = kf
							kfb.MouseButton1Click:Connect(function()
								listening = true
								tween(s, "scol", colors.white, 0.3)
							end)
						end
						local con1 = uis.InputBegan:Connect(function(input)
							if listening then
								setKeybind(input.KeyCode.Name)
								listening = false
								tween(s, "scol", colors.gray, 0.3)
								return
							end
							if uis:GetFocusedTextBox() then return end
							if input.KeyCode == keybind then
								if hold then
									if not en then
										toggleObj:Set(true, true)
										keybindObj:Activate()
									end
								else
									local r1 = r
									toggle()
									if not r1 then
										keybindObj:Activate()
									end
								end
							end
						end)
						table.insert(connections, con1)
						local con2 = uis.InputEnded:Connect(function(input)
							if listening or input.KeyCode ~= keybind or not hold or not en then return end
							toggleObj:Set(false, true)
							keybindObj:Close()
							task.spawn(function() settings.Callback(false) end)
						end)
						table.insert(connections, con2)
					end
					tb.MouseButton1Click:Connect(toggle)
					table.insert(self.elements, toggleObj)
					return toggleObj
				end
				function sectionObj:CreateSlider(settings)
					local desc = settings.Description
					local min = settings.Min or 0
					local max = settings.Max or 100
					local step = settings.Step or 1; if step == 0 then step = 1 end
					local default = settings.Default or min
					local suffix = settings.Suffix or ""
					local f = Instance.new("Frame")
					f.AnchorPoint = Vector2.new(0.5, 0)
					f.BackgroundTransparency = 1
					f.Position = UDim2.new(0.5, 0, 0, 45)
					f.Size = UDim2.new(0.9, 0, 0, 38)
					f.Parent = self.sf
					local nl = Instance.new("TextLabel")
					nl.AnchorPoint = Vector2.new(0, 0.5)
					nl.BackgroundTransparency = 1
					nl.Position = UDim2.new(0, 5, 0.5, 0)
					nl.Size = UDim2.new(0.6, 0, 0, 30)
					nl.FontFace = fonts.sourcesansbold
					nl.TextSize = 17
					nl.TextTransparency = 0.25
					nl.TextXAlignment = Enum.TextXAlignment.Left
					if #settings.Title >= 19 then
						nl.Text = string.sub(settings.Title, 0, 18) .. ".."
					else
						nl.Text = settings.Title
					end
					nl.TextColor3 = colors.white					
					nl.Parent = f
					if desc then
						f.Size = UDim2.new(0.9, 0, 0, f.Size.Y.Offset + 7)
						nl.Position = UDim2.new(0, 5, 0.35, 0)
						local dl = Instance.new("TextLabel")
						dl.AnchorPoint = Vector2.new(0, 0.5)
						dl.BackgroundTransparency = 1
						dl.Position = UDim2.new(0, 5, 0.75, 0)
						dl.Size = UDim2.new(0.6, 0, 0, 30)
						dl.Font = fonts.sourcesans
						dl.TextSize = 14
						dl.TextTransparency = 0.5
						dl.TextXAlignment = Enum.TextXAlignment.Left
						dl.Text = desc
						dl.TextColor3 = colors.white
						dl.Parent = f
					end
					local vl = Instance.new("TextLabel")
					vl.AnchorPoint = Vector2.new(0, 0.5)
					vl.BackgroundTransparency = 1
					vl.Position = UDim2.new(0.34, 0, 0.5, 0)
					vl.Size = UDim2.new(0.25, 0, 0, 30)
					vl.FontFace = fonts.sourcesansbold
					vl.TextSize = 16
					vl.TextTransparency = 0.25
					vl.TextXAlignment = Enum.TextXAlignment.Right
					vl.Text = "?"
					vl.TextColor3 = colors.white					
					vl.Parent = f
					local slf = Instance.new("Frame")
					slf.BackgroundColor3 = colors.darkgray
					slf.AnchorPoint = Vector2.new(0, 0.5)
					slf.BackgroundTransparency = 0.5
					slf.Position = UDim2.new(0.62, 0, 0.52, 0)
					slf.Size = UDim2.new(0, 100, 0, 6)
					slf.Parent = f
					corner(slf, 10)
					local ff = Instance.new("Frame")
					ff.BackgroundColor3 = colors.white
					ff.BackgroundTransparency = 0.2
					ff.Position = UDim2.new(0, 0, 0, 0)
					ff.Size = UDim2.new(0, 0, 1, 0)
					ff.Parent = slf
					corner(ff, 10)
					local tb = Instance.new("TextButton")
					tb.AnchorPoint = Vector2.new(0.5, 0.5)
					tb.BackgroundTransparency = 1
					tb.Position = UDim2.new(0.5, 0, 0.5, 0)
					tb.Size = UDim2.new(1, 10, 1, 12)
					tb.ZIndex = 2
					tb.Text = ""
					tb.Parent = slf
					local sliderObj = {
						name = settings.Title,
						f = f,
						elementtype = "slider"
					}
					local dragging = false
					local lastValue = nil
					local function calc(input)
						local perc = math.clamp(((input - slf.AbsolutePosition.X) / slf.AbsoluteSize.X), 0, 1.8)
						local val = min + (max - min) * perc
						return val
					end
					function sliderObj:Set(value)
						value = math.floor(math.clamp(math.floor(value / step + 0.5) * step, min, max) * 10 + 0.5) / 10
						if value == lastValue then return end
						lastValue = value
						local perc = (value - min) / (max - min)
						vl.Text = tostring(value) .. suffix
						tween(ff, "size", UDim2.new(perc, 0, 1, 0), 0.1)
						task.spawn(function() settings.Callback(value) end)
					end
					tb.InputBegan:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							dragging = true
							local v = calc(input.Position.X)
							sliderObj:Set(v)
						end 
					end)
					uis.InputEnded:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							dragging = false
						end			
					end)
					uis.InputChanged:Connect(function(input)
						if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch)	then
							local v = calc(input.Position.X)
							sliderObj:Set(v)		
						end	
					end)
					sliderObj:Set(default)
					table.insert(self.elements, sliderObj)
					return sliderObj
				end
				function sectionObj:CreateNumberInput(settings)
					local as = settings.AdvancedSteps
					local da = settings.DecimalsAllowed
					local min = settings.Min or 0
					local max = settings.Max or 100
					local default = settings.Default or min
					local desc = settings.Description
					local f = Instance.new("Frame")
					f.AnchorPoint = Vector2.new(0.5, 0)
					f.BackgroundTransparency = 1
					f.Position = UDim2.new(0.5, 0, 0, 45)
					f.Size = UDim2.new(0.9, 0, 0, 40)
					f.Parent = self.sf
					local nl = Instance.new("TextLabel")
					nl.AnchorPoint = Vector2.new(0, 0.5)
					nl.BackgroundTransparency = 1
					nl.Position = UDim2.new(0, 5, 0.5, 0)
					nl.Size = UDim2.new(0.6, 0, 0, 30)
					nl.FontFace = fonts.sourcesansbold
					nl.TextSize = 17
					nl.TextTransparency = 0.25
					nl.TextXAlignment = Enum.TextXAlignment.Left
					if #settings.Title >= 20 then
						nl.Text = string.sub(settings.Title, 0, 19) .. ".."
					else
						nl.Text = settings.Title
					end
					nl.TextColor3 = colors.white					
					nl.Parent = f
					if desc then
						f.Size = UDim2.new(0.9, 0, 0, f.Size.Y.Offset + 7)
						nl.Position = UDim2.new(0, 5, 0.35, 0)
						local dl = Instance.new("TextLabel")
						dl.AnchorPoint = Vector2.new(0, 0.5)
						dl.BackgroundTransparency = 1
						dl.Position = UDim2.new(0, 5, 0.75, 0)
						dl.Size = UDim2.new(0.6, 0, 0, 30)
						dl.Font = fonts.sourcesans
						dl.TextSize = 14
						dl.TextTransparency = 0.5
						dl.TextXAlignment = Enum.TextXAlignment.Left
						dl.Text = desc
						dl.TextColor3 = colors.white					
						dl.Parent = f
					end
					local nf = Instance.new("Frame")
					nf.AnchorPoint = Vector2.new(1, 0.5)
					nf.BackgroundColor3 = colors.white
					nf.BackgroundTransparency = 0.95
					nf.Position = UDim2.new(1, 0, 0.52, 0)
					if as then nf.Size = UDim2.new(0, 85, 0, 24) else nf.Size = UDim2.new(0, 60, 0, 24) end
					nf.Parent = f
					corner(nf, 6)
					stroke(nf, 1, colors.gray, 0.5)
					local vl = Instance.new("TextBox")
					vl.AnchorPoint = Vector2.new(0.5, 0.5)
					vl.BackgroundTransparency = 1
					vl.Position = UDim2.new(0.5, 0, 0.5, 0)
					vl.Size = UDim2.new(0, 60, 0, 30)
					vl.ClipsDescendants = true
					vl.TextColor3 = colors.white
					vl.TextSize = 16
					vl.TextTransparency = 0.35
					vl.PlaceholderText = ""
					vl.MultiLine = false
					vl.ShowNativeInput = true
					vl.ClearTextOnFocus = false
					vl.Font = fonts.sourcesans
					vl.Text = tostring(default)
					vl.Parent = nf
					local function clear(instance)
						if da then
							instance.Text = string.gsub(instance.Text, "[^%d.]", "")
						else
							instance.Text = string.gsub(instance.Text, "[^%d]", "")
						end
					end
					local numberinputObj = {
						name = settings.Title,
						f = f,
						elementtype = "numberinput"
					}
					local val = nil
					function numberinputObj:Set(value)
						if da then 
							value = math.floor(math.clamp(value, min, max) * 10 + 0.5) / 10
							vl.Text = tostring(value)
							val = value
							task.spawn(function() settings.Callback(value) end)	
						else
							value = math.floor(math.clamp(value, min, max))
							vl.Text = tostring(value)
							val = value
							task.spawn(function() settings.Callback(value) end)
						end
					end
					vl:GetPropertyChangedSignal("Text"):Connect(function() clear(vl) end)
					vl.FocusLost:Connect(function()
						local v = tonumber(vl.Text)
						if v then numberinputObj:Set(v) elseif vl.Text ~= tostring(val) then vl.Text = tostring(val) end
					end)
					if as then
						local step = as.Step or 1
						local sf = Instance.new("Frame")
						sf.AnchorPoint = Vector2.new(0, 0.5)
						sf.BackgroundColor3 = colors.white
						sf.BackgroundTransparency = 0.95
						sf.Position = UDim2.new(0.52, 0, 0.52, 0)
						sf.Size = UDim2.new(0, 40, 0, 24)
						sf.ClipsDescendants = true
						sf.Parent = f
						corner(sf, 6)
						stroke(sf, 1, colors.gray, 0.5)
						local sb = Instance.new("TextBox")
						sb.AnchorPoint = Vector2.new(0.5, 0.5)
						sb.BackgroundTransparency = 1
						sb.Position = UDim2.new(0.5, 0, 0.5, 0)
						sb.Size = UDim2.new(1, 0, 1, 0)
						sb.MultiLine = false
						sb.ShowNativeInput = true
						sb.ClearTextOnFocus = false
						sb.Text = tostring(step)
						sb.PlaceholderText = ""
						sb.TextColor3 = colors.white
						sb.TextSize = 16
						sb.TextTransparency = 0.35
						sb.Font = fonts.sourcesans
						sb.Parent = sf
						sb:GetPropertyChangedSignal("Text"):Connect(function() clear(sb) end)
						sb.FocusLost:Connect(function()
							if #sb.Text >= 7 then sb.Text = tostring(step); return end
							local v = tonumber(sb.Text)
							if v then v = math.floor(math.clamp(v, min, max) * 10) / 10; sb.Text = tostring(v) elseif sb.Text ~= tostring(step) then sb.Text = tostring(step); return end
							if v ~= step then step = v end
						end)
						local ab = Instance.new("TextButton")
						ab.AnchorPoint = Vector2.new(0.5, 0.5)
						ab.BackgroundTransparency = 1
						ab.Position = UDim2.new(0.86, 0, 0.5, 0)
						ab.Size = UDim2.new(0, 20, 0, 20)
						ab.Text = ""
						ab.Parent = nf
						local abl = Instance.new("TextLabel")
						abl.BackgroundTransparency = 1
						abl.Size = UDim2.new(1, 0, 1, 0)
						abl.Position = UDim2.new(0, 0, 0, -1)
						abl.TextColor3 = colors.white
						abl.TextTransparency = 0.4
						abl.FontFace = fonts.sourcesanslight
						abl.Text = "+"
						abl.TextSize = 24
						abl.Parent = ab
						local db = Instance.new("TextButton")
						db.AnchorPoint = Vector2.new(0.5, 0.5)
						db.BackgroundTransparency = 1
						db.Position = UDim2.new(0.12, 0, 0.5, 0)
						db.Size = UDim2.new(0, 20, 0, 20)
						db.Text = ""
						db.Parent = nf
						local dbl = Instance.new("TextLabel")
						dbl.BackgroundTransparency = 1
						dbl.Size = UDim2.new(1, 0, 1, 0)
						dbl.Position = UDim2.new(0, 0, 0, -1)
						dbl.TextColor3 = colors.white
						dbl.TextTransparency = 0.4
						dbl.FontFace = fonts.sourcesanslight
						dbl.Text = "–"
						dbl.TextSize = 24
						dbl.Parent = db
						local function add()
							numberinputObj:Set(val + step)
						end
						local function decrease()
							numberinputObj:Set(val - step)
						end
						ab.MouseButton1Click:Connect(add)
						db.MouseButton1Click:Connect(decrease)
					end
					numberinputObj:Set(default)
					table.insert(self.elements, numberinputObj)
					return numberinputObj
				end
				function sectionObj:CreateStringInput(settings)
					local default = settings.Default or ""
					local desc = settings.Description
					local sa = settings.SpacesAllowed
					local f = Instance.new("Frame")
					f.AnchorPoint = Vector2.new(0.5, 0)
					f.BackgroundTransparency = 1
					f.Position = UDim2.new(0.5, 0, 0, 45)
					f.Size = UDim2.new(0.9, 0, 0, 40)
					f.Parent = self.sf
					local nl = Instance.new("TextLabel")
					nl.AnchorPoint = Vector2.new(0, 0.5)
					nl.BackgroundTransparency = 1
					nl.Position = UDim2.new(0, 5, 0.5, 0)
					nl.Size = UDim2.new(0.6, 0, 0, 30)
					nl.FontFace = fonts.sourcesansbold
					nl.TextSize = 17
					nl.TextTransparency = 0.25
					nl.TextXAlignment = Enum.TextXAlignment.Left
					if #settings.Title >= 21 then
						nl.Text = string.sub(settings.Title, 0, 20) .. ".."
					else
						nl.Text = settings.Title
					end
					nl.TextColor3 = colors.white					
					nl.Parent = f
					if desc then
						f.Size = UDim2.new(0.9, 0, 0, f.Size.Y.Offset + 7)
						nl.Position = UDim2.new(0, 5, 0.35, 0)
						local dl = Instance.new("TextLabel")
						dl.AnchorPoint = Vector2.new(0, 0.5)
						dl.BackgroundTransparency = 1
						dl.Position = UDim2.new(0, 5, 0.75, 0)
						dl.Size = UDim2.new(0.6, 0, 0, 30)
						dl.Font = fonts.sourcesans
						dl.TextSize = 14
						dl.TextTransparency = 0.5
						dl.TextXAlignment = Enum.TextXAlignment.Left
						dl.Text = desc
						dl.TextColor3 = colors.white
						dl.Parent = f
					end
					local nf = Instance.new("Frame")
					nf.AnchorPoint = Vector2.new(1, 0.5)
					nf.BackgroundColor3 = colors.white
					nf.BackgroundTransparency = 0.95
					nf.Position = UDim2.new(1, 0, 0.52, 0)
					nf.Size = UDim2.new(0, 105, 0, 26)
					nf.Parent = f
					corner(nf, 6)
					stroke(nf, 1, colors.gray, 0.5)
					local s = stroke(nf, 1.1, colors.white, 1)
					s.BorderOffset = UDim.new(0, 1)			
					local vl = Instance.new("TextBox")
					vl.AnchorPoint = Vector2.new(0.5, 0.5)
					vl.BackgroundTransparency = 1
					vl.Position = UDim2.new(0.5, 0, 0.5, 0)
					vl.Size = UDim2.new(1, 0, 0, 30)
					vl.ClipsDescendants = true
					vl.TextColor3 = colors.white
					vl.TextSize = 16
					vl.TextTransparency = 0.35
					vl.PlaceholderText = "None"
					vl.MultiLine = false
					vl.ShowNativeInput = true
					vl.ClearTextOnFocus = false
					vl.Font = fonts.sourcesans
					vl.Text = ""
					vl.Parent = nf
					local stringinputObj = {
						name = settings.Title,
						f = f,
						elementtype = "stringinput"
					}
					function stringinputObj:Set(value)
						value = tostring(value)
						vl.Text = value
						local t = tween(s, "strp", 0.75, 0.2)
						tween(nf, "size", UDim2.new(0, math.clamp(texts:GetTextSize(vl.Text, 16, fonts.sourcesans, Vector2.new(1000, 100)).X, 30, 130) + 20, 0, 26), 0.3)
						task.spawn(function() t.Completed:Wait(); tween(s, "strp", 1, 0.6) end)
						task.spawn(function() settings.Callback(value) end)
					end
					local r = false
					local function clear(instance)
						if not sa then instance.Text = string.gsub(instance.Text, " ", ""); instance.Text = string.gsub(instance.Text, "	", "") end
						if nf.Size.X.Offset >= 120 and not r then r = true; vl.Text = string.sub(instance.Text, 1, #instance.Text - 1); task.delay(0.01, function() r = false end) end
					end
					local focused
					vl.Focused:Connect(function() focused = true end)
					vl:GetPropertyChangedSignal("Text"):Connect(function()
						clear(vl)
						tween(nf, "size", UDim2.new(0, math.clamp(texts:GetTextSize(vl.Text, 16, fonts.sourcesans, Vector2.new(1000, 100)).X, 30, 130) + 20, 0, 26), 0.2)
					end)
					vl.FocusLost:Connect(function()
						task.wait(.05)
						focused = false
						stringinputObj:Set(vl.Text)
					end)
					uis.InputBegan:Connect(function(input)
						if focused and input.KeyCode == Enum.KeyCode.Escape then
							vl.Text = ""
						end
					end)
					stringinputObj:Set(default)
					table.insert(self.elements, stringinputObj)
					return stringinputObj
				end
				function sectionObj:CreateDropdown(settings)
					local desc = settings.Description
					local na = settings.AllowNone
					local dfs = nil
					local sel = nil
					local selItem = nil
					local f = Instance.new("Frame")
					f.AnchorPoint = Vector2.new(0.5, 0)
					f.BackgroundTransparency = 1
					f.Position = UDim2.new(0.5, 0, 0, 45)
					f.Size = UDim2.new(0.9, 0, 0, 40)
					f.Parent = self.sf
					local nl = Instance.new("TextLabel")
					nl.AnchorPoint = Vector2.new(0, 0.5)
					nl.BackgroundTransparency = 1
					nl.Position = UDim2.new(0, 5, 0.5, 0)
					nl.Size = UDim2.new(0.6, 0, 0, 30)
					nl.FontFace = fonts.sourcesansbold
					nl.TextSize = 17
					nl.TextTransparency = 0.25
					nl.TextXAlignment = Enum.TextXAlignment.Left
					if #settings.Title >= 21 then
						nl.Text = string.sub(settings.Title, 0, 20) .. ".."
					else
						nl.Text = settings.Title
					end
					nl.TextColor3 = colors.white					
					nl.Parent = f
					if desc then
						f.Size = UDim2.new(0.9, 0, 0, f.Size.Y.Offset + 7)
						nl.Position = UDim2.new(0, 5, 0.35, 0)
						local dl = Instance.new("TextLabel")
						dl.AnchorPoint = Vector2.new(0, 0.5)
						dl.BackgroundTransparency = 1
						dl.Position = UDim2.new(0, 5, 0.75, 0)
						dl.Size = UDim2.new(0.6, 0, 0, 30)
						dl.Font = fonts.sourcesans
						dl.TextSize = 14
						dl.TextTransparency = 0.5
						dl.TextXAlignment = Enum.TextXAlignment.Left
						dl.Text = desc
						dl.TextColor3 = colors.white					
						dl.Parent = f
					end
					local db = Instance.new("TextButton")
					db.AnchorPoint = Vector2.new(0.5, 0.5)
					db.BackgroundColor3 = colors.white
					db.BackgroundTransparency = 0.95
					db.Position = UDim2.new(0.838, 0, 0.5, 0)
					db.Size = UDim2.new(0, 85, 0, 28)
					db.AutoButtonColor = false
					db.ClipsDescendants = true
					db.Text = ""
					db.Parent = f
					corner(db, 8)
					table.insert(dropdownButtons, db)
					local s = stroke(db, 0.8, colors.gray, 0.5)
					s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					local sl = Instance.new("TextLabel")
					sl.AnchorPoint = Vector2.new(0, 0.5)
					sl.BackgroundTransparency = 1
					sl.Position = UDim2.new(0.1, 0, 0.5, 0)
					sl.Size = UDim2.new(0.8, 0, 0.9, 0)
					sl.Text = "None"
					sl.Font = fonts.sourcesans
					sl.TextColor3 = colors.white
					sl.TextSize = 17
					sl.TextTransparency = 0.5
					sl.Parent = db
					local df = Instance.new("ScrollingFrame")
					df.AnchorPoint = Vector2.new(1, 0)
					df.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
					df.BackgroundTransparency = 0.05
					df.Size = UDim2.new(0, 130, 0, 0)
					df.ClipsDescendants = true
					df.Position = UDim2.new(1, 3, 0.95, 0)
					df.CanvasSize = UDim2.new(0, 0, 0, 43)
					df.Visible = false
					df.ScrollBarImageTransparency = 0.3
					df.ScrollingDirection = Enum.ScrollingDirection.Y
					df.BorderSizePixel = 0
					df.ScrollBarThickness = 3
					df.ZIndex = 3
					df.Parent = f
					corner(df, 8)
					stroke(df, 1, colors.gray, 0.5)
					shadow(df, 5, 0.7, colors.gray)
					local dropdownObj = {
						name = settings.Title,
						f = f,
						elementtype = "dropdown"
					}					
					local opened = nil
					local r = false
					local function open()
						if r then return end
						r = true
						if openedDropdown then openedDropdown:_toggle(true) end
						openedDropdown = dropdownObj						
						opened = true
						df.Visible = true
						tween(s, "strp", 0.4, 0.3)
						tween(s, "scol", colors.white, 0.3)
						df.Size = UDim2.new(0, 130, 0, 0)
						local t = tween(df, "size", UDim2.new(0, 130, 0, dfs), 0.3)
						task.spawn(function() t.Completed:Wait(); df.Visible = true; r = false end)										
						df.Parent.Parent.Parent.ScrollingEnabled = false
						for _, v in dropdownButtons do
							v.Interactable = false
						end
						db.Interactable = true
					end
					local function close(st)
						if r and not st then return end
						r = true
						if st then df.ZIndex = 2; for _, v in pairs(df:GetDescendants()) do if v.ClassName == "UICorner" then continue end; v.ZIndex = 2 end end
						openedDropdown = nil
						opened = false
						tween(s, "strp", 0.5, 0.3)
						tween(s, "scol", colors.gray, 0.3)
						tween(df, "size", UDim2.new(0, 130, 0, 0), 0.3)
						df.Parent.Parent.Parent.ScrollingEnabled = true
						for _, v in dropdownButtons do
							v.Interactable = true
						end
						task.delay(0.19, function() df.Visible = false; r = false; if st then df.ZIndex = 3; for _, v in pairs(df:GetDescendants()) do if v.ClassName == "UICorner" then continue end; v.ZIndex = 3 end end end)
					end
					function dropdownObj:_toggle(st)
						if st then
							if opened then close(true) else open() end
						else
							if opened then close() else open() end
						end
					end
					db.MouseButton1Click:Connect(function() dropdownObj:_toggle() end)	
					local ft = true
					function dropdownObj:Refresh(list)
						local itemsLength = 4
						for _, v in df:GetChildren() do
							if v.ClassName == "TextButton" then v:Destroy() end
						end
						selItem = nil
						local oldSel = sel
						sel = nil
						for i, item in list do
							local itemObj = {
								name = item
							}
							local ib = Instance.new("TextButton")
							ib.BackgroundColor3 = colors.gray
							ib.BackgroundTransparency = 1
							ib.Position = UDim2.new(0, 4, 0, itemsLength)
							ib.Size = UDim2.new(0, 122, 0, 35)
							ib.AutoButtonColor = false
							ib.Text = ""
							ib.ZIndex = 3
							ib.Parent = df
							corner(ib, 8)
							local inl = Instance.new("TextLabel")
							inl.AnchorPoint = Vector2.new(0, 0.5)
							inl.BackgroundTransparency = 1
							inl.Position = UDim2.new(0.1, 0, 0.5, 0)
							inl.Size = UDim2.new(0.8, 0, 0.9, 0)
							inl.FontFace = fonts.sourcesansbold
							inl.TextColor3 = colors.white
							local st = item
							if string.len(st) >= 15 then st = string.sub(st, 0, 13) .. ".." end
							inl.Text = st
							inl.TextSize = 17
							inl.TextTransparency = 0.6
							inl.ZIndex = 3
							inl.Parent = ib
							itemsLength = itemsLength + ib.Size.Y.Offset + 2
							local isselected = false
							local str = nil
							local function updatestring()
								if sel then str = sel else str = "None" end
								if string.len(str) >= 10 then str = string.sub(str, 0, 8) .. ".." end
								sl.Text = str
							end
							function itemObj:selectItem(ref)
								if selItem and selItem ~= itemObj then selItem:unselectItem(true) end
								isselected = true
								if not ref then
									tween(ib, "trp", 0.7, 0.2)
									tween(inl, "ttrp", 0.1, 0.2)
								else
									ib.BackgroundTransparency = 0.7
									inl.TextTransparency = 0.1
								end
								selItem = itemObj
								sel = itemObj.name
								updatestring()
								if not ref then task.spawn(function() settings.Callback(sel) end) end
							end
							function itemObj:unselectItem(noCall)
								isselected = false
								selItem = nil
								sel = nil
								updatestring()
								if ib then tween(ib, "trp", 1, 0.1) end
								if inl then tween(inl, "ttrp", 0.6, 0.1) end
								if not noCall then task.spawn(function() settings.Callback(sel) end) end
							end
							local function toggle()
								if na and isselected then itemObj:unselectItem() elseif na and not isselected then itemObj:selectItem() elseif not na and not isselected then itemObj:selectItem() end
							end
							if ft then if item == settings.Default then itemObj:selectItem() elseif not na and i == 1 then itemObj:selectItem() end end
							ib.MouseButton1Click:Connect(toggle)
							if item == oldSel then itemObj:selectItem(true) end
							updatestring()
						end
						if sel ~= oldSel then task.spawn(function() settings.Callback(sel) end) end
						local l = 117; if #list >= 6 then l = 154 end
						dfs = math.clamp(itemsLength + 2, 0, l)
						if not ft and opened then tween(df, "size", UDim2.new(0, 130, 0, dfs), 0.5) elseif not ft and not opened then df.Size = UDim2.new(0, 130, 0, dfs) end
						tween(df, "csize", UDim2.new(0, 130, 0, itemsLength + 2), 0.5)
					end
					dropdownObj:Refresh(settings.Items)
					ft = false
					table.insert(self.elements, dropdownObj)
					return dropdownObj
				end
				function sectionObj:CreateMultiDrop(settings)
					local desc = settings.Description
					local na = settings.AllowNone
					local default = settings.Default or {}
					local dfs = nil
					local sel = {}
					local selItems = {}
					local f = Instance.new("Frame")
					f.AnchorPoint = Vector2.new(0.5, 0)
					f.BackgroundTransparency = 1
					f.Position = UDim2.new(0.5, 0, 0, 45)
					f.Size = UDim2.new(0.9, 0, 0, 40)
					f.Parent = self.sf
					local nl = Instance.new("TextLabel")
					nl.AnchorPoint = Vector2.new(0, 0.5)
					nl.BackgroundTransparency = 1
					nl.Position = UDim2.new(0, 5, 0.5, 0)
					nl.Size = UDim2.new(0.6, 0, 0, 30)
					nl.FontFace = fonts.sourcesansbold
					nl.TextSize = 17
					nl.TextTransparency = 0.25
					nl.TextXAlignment = Enum.TextXAlignment.Left
					if #settings.Title >= 21 then
						nl.Text = string.sub(settings.Title, 0, 20) .. ".."
					else
						nl.Text = settings.Title
					end
					nl.TextColor3 = colors.white					
					nl.Parent = f
					if desc then
						f.Size = UDim2.new(0.9, 0, 0, f.Size.Y.Offset + 7)
						nl.Position = UDim2.new(0, 5, 0.35, 0)
						local dl = Instance.new("TextLabel")
						dl.AnchorPoint = Vector2.new(0, 0.5)
						dl.BackgroundTransparency = 1
						dl.Position = UDim2.new(0, 5, 0.75, 0)
						dl.Size = UDim2.new(0.6, 0, 0, 30)
						dl.Font = fonts.sourcesans
						dl.TextSize = 14
						dl.TextTransparency = 0.5
						dl.TextXAlignment = Enum.TextXAlignment.Left
						dl.Text = desc
						dl.TextColor3 = colors.white					
						dl.Parent = f
					end				
					local db = Instance.new("TextButton")
					db.AnchorPoint = Vector2.new(0.5, 0.5)
					db.BackgroundColor3 = colors.white
					db.BackgroundTransparency = 0.95
					db.Position = UDim2.new(0.838, 0, 0.5, 0)
					db.Size = UDim2.new(0, 85, 0, 28)
					db.AutoButtonColor = false
					db.ClipsDescendants = true
					db.Text = ""
					db.Parent = f
					corner(db, 8)
					table.insert(dropdownButtons, db)
					local s = stroke(db, 0.8, colors.gray, 0.5)
					s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					local sl = Instance.new("TextLabel")
					sl.AnchorPoint = Vector2.new(0, 0.5)
					sl.BackgroundTransparency = 1
					sl.Position = UDim2.new(0.1, 0, 0.5, 0)
					sl.Size = UDim2.new(0.8, 0, 0.9, 0)
					sl.Text = "None"
					sl.Font = fonts.sourcesans
					sl.TextColor3 = colors.white
					sl.TextSize = 17
					sl.TextTransparency = 0.5
					sl.Parent = db
					local df = Instance.new("ScrollingFrame")
					df.AnchorPoint = Vector2.new(1, 0)
					df.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
					df.BackgroundTransparency = 0.05
					df.Size = UDim2.new(0, 130, 0, 0)
					df.ClipsDescendants = true
					df.Position = UDim2.new(1, 3, 0.95, 0)
					df.CanvasSize = UDim2.new(0, 0, 0, 43)
					df.Visible = false
					df.ScrollBarImageTransparency = 0.3
					df.ScrollingDirection = Enum.ScrollingDirection.Y
					df.BorderSizePixel = 0
					df.ScrollBarThickness = 3
					df.ZIndex = 3
					df.Parent = f
					corner(df, 8)
					stroke(df, 1, colors.gray, 0.5)
					shadow(df, 5, 0.7, colors.gray)
					local multidropObj = {
						name = settings.Title,
						f = f,
						elementtype = "multidrop"
					}
					local opened = nil
					local r = false			
					local function open()
						if r then return end 
						r = true
						opened = true
						df.Visible = true
						tween(s, "strp", 0.4, 0.3)
						tween(s, "scol", colors.white, 0.3)
						df.Size = UDim2.new(0, 130, 0, 0)
						local t = tween(df, "size", UDim2.new(0, 130, 0, dfs), 0.3)
						task.spawn(function() t.Completed:Wait(); df.Visible = true; r = false end)										
						df.Parent.Parent.Parent.ScrollingEnabled = false
						for _, v in dropdownButtons do
							v.Interactable = false
						end
						db.Interactable = true
						if openedDropdown then openedDropdown:_toggle(true) end
						openedDropdown = multidropObj						
					end
					local function close(st)
						if r and not st then return end
						if st then df.ZIndex = 2; for _, v in pairs(df:GetDescendants()) do if v.ClassName == "UICorner" then continue end; v.ZIndex = 2 end end
						r = true
						opened = false
						tween(s, "strp", 0.5, 0.3)
						tween(s, "scol", colors.gray, 0.3)
						tween(df, "size", UDim2.new(0, 130, 0, 0), 0.3)
						df.Parent.Parent.Parent.ScrollingEnabled = true
						for _, v in dropdownButtons do
							v.Interactable = true
						end
						task.delay(0.19, function() df.Visible = false; r = false; if st then df.ZIndex = 3; for _, v in pairs(df:GetDescendants()) do if v.ClassName == "UICorner" then continue end; v.ZIndex = 3 end end end)
						openedDropdown = nil
					end
					function multidropObj:_toggle(st)
						if st then
							if opened then close(true) else open() end
						else
							if opened then close() else open() end
						end
					end
					db.MouseButton1Click:Connect(function() multidropObj:_toggle() end)
					local ft = true
					local function isEqual(tbl1, tbl2)
						if tbl1 == tbl2 then return true end
						if #tbl1 ~= #tbl2 then return false end
						for i = 1, #tbl1 do
							if tbl1[i] ~= tbl2[i] then return false end
						end
						return true
					end
					function multidropObj:Refresh(list)
						for _, v in df:GetChildren() do
							if v.ClassName == "TextButton" then v:Destroy() end
						end
						local itemsLength = 4
						selItems = {}
						local oldSel = sel
						sel = {}
						local items = {}
						for i, item in list do
							local itemObj = {
								name = item,					
								strIndex = i
							}
							local ib = Instance.new("TextButton")
							ib.BackgroundColor3 = colors.gray
							ib.BackgroundTransparency = 1
							ib.Position = UDim2.new(0, 4, 0, itemsLength)
							ib.Size = UDim2.new(0, 122, 0, 35)
							ib.AutoButtonColor = false
							ib.Text = ""
							ib.ZIndex = 3
							ib.Parent = df
							corner(ib, 8)
							local inl = Instance.new("TextLabel")
							inl.AnchorPoint = Vector2.new(0, 0.5)
							inl.BackgroundTransparency = 1
							inl.Position = UDim2.new(0.1, 0, 0.5, 0)
							inl.Size = UDim2.new(0.8, 0, 0.9, 0)
							inl.FontFace = fonts.sourcesansbold
							inl.TextColor3 = colors.white
							local st = item
							if string.len(st) >= 15 then st = string.sub(st, 0, 13) .. ".." end
							inl.Text = st
							inl.TextSize = 17
							inl.TextTransparency = 0.6
							inl.ZIndex = 3
							inl.Parent = ib
							itemsLength = itemsLength + ib.Size.Y.Offset + 2
							local function rai(array, str)
								for i, v in pairs(array) do
									if v == str then table.remove(array, i); break end
								end
							end
							local function rti(tab, str)
								for i, v in pairs(tab) do
									if v.name == str then table.remove(tab, i); break end
								end
							end
							local selected = false
							local function updatestring()
								local str = nil
								local sv = math.huge
								local bv = ""
								for _, v in selItems do
									if v.strIndex < sv then sv = v.strIndex; if bv ~= "" then bv = v.name .. ", " .. bv else bv = v.name .. bv end elseif bv ~= "" then bv = bv .. ", " .. v.name end
								end
								if sv ~= math.huge then str = bv else str = "None" end
								if string.len(str) >= 12 then str = string.sub(str, 0, 11) .. ".." end
								sl.Text = str
							end
							function itemObj:selectItem(ref)
								table.insert(selItems, itemObj)
								table.insert(sel, itemObj.name)
								if not ref then
									tween(ib, "trp", 0.7, 0.2)
									tween(inl, "ttrp", 0.1, 0.2)
								else
									ib.BackgroundTransparency = 0.7
									inl.TextTransparency = 0.1
								end
								updatestring()
								selected = true						
								if not ref then task.spawn(function() settings.Callback(sel) end) end
							end
							function itemObj:unselectItem()
								if not na and #sel == 1 then return end
								rti(selItems, itemObj.name)
								rai(sel, itemObj.name)
								tween(ib, "trp", 1, 0.1)
								tween(inl, "ttrp", 0.6, 0.1)
								updatestring()
								selected = false
								task.spawn(function() settings.Callback(sel) end)
							end
							local function toggle()
								if selected then itemObj:unselectItem() else itemObj:selectItem() end
							end
							if ft then if table.find(default, item) then itemObj:selectItem() end end
							if table.find(oldSel, item) then itemObj:selectItem(true) end
							table.insert(itemObj, items)
							ib.MouseButton1Click:Connect(toggle)
							updatestring()
						end
						if not na and not default[1] and not sel[1] then if items[1] then items[1]:selectItem() end end
						if not isEqual(sel, oldSel) then task.spawn(function() settings.Callback(sel) end) end
						local l = 117; if #list >= 6 then l = 154 end
						dfs = math.clamp(itemsLength + 2, 0, l)
						if not ft and opened then tween(df, "size", UDim2.new(0, 130, 0, dfs), 0.5) elseif not ft and not opened then df.Size = UDim2.new(0, 130, 0, dfs) end
						tween(df, "csize", UDim2.new(0, 130, 0, itemsLength + 2), 0.5)
					end
					multidropObj:Refresh(settings.Items)
					ft = false
					table.insert(self.elements, multidropObj)
					return multidropObj
				end
				function sectionObj:CreateStatus(settings)
					local mode = string.lower(settings.Type)
					local suffix = settings.Suffix or ""
					local default = settings.Default
					local desc = settings.Description
					local f = Instance.new("Frame")
					f.AnchorPoint = Vector2.new(0.5, 0)
					f.BackgroundTransparency = 1
					f.Position = UDim2.new(0.5, 0, 0, 45)
					f.Size = UDim2.new(0.9, 0, 0, 37)
					f.Parent = self.sf
					local nl = Instance.new("TextLabel")
					nl.AnchorPoint = Vector2.new(0, 0.5)
					nl.BackgroundTransparency = 1
					nl.Position = UDim2.new(0, 5, 0.5, 0)
					nl.Size = UDim2.new(0.6, 0, 0, 30)
					nl.FontFace = fonts.sourcesansbold
					nl.TextSize = 17
					nl.TextTransparency = 0.25
					nl.TextXAlignment = Enum.TextXAlignment.Left
					if #settings.Title >= 22 then
						nl.Text = string.sub(settings.Title, 0, 21) .. ".."
					else
						nl.Text = settings.Title
					end
					nl.TextColor3 = colors.white					
					nl.Parent = f
					if desc then
						f.Size = UDim2.new(0.9, 0, 0, f.Size.Y.Offset + 7)
						nl.Position = UDim2.new(0, 5, 0.35, 0)
						local dl = Instance.new("TextLabel")
						dl.AnchorPoint = Vector2.new(0, 0.5)
						dl.BackgroundTransparency = 1
						dl.Position = UDim2.new(0, 5, 0.75, 0)
						dl.Size = UDim2.new(0.6, 0, 0, 30)
						dl.Font = fonts.sourcesans
						dl.TextSize = 14
						dl.TextTransparency = 0.5
						dl.TextXAlignment = Enum.TextXAlignment.Left
						dl.Text = desc
						dl.TextColor3 = colors.white					
						dl.Parent = f
					end
					local sl = Instance.new("TextLabel")
					sl.AnchorPoint = Vector2.new(0, 0.5)
					sl.BackgroundTransparency = 1
					sl.Position = UDim2.new(0.55, 0, 0.48, 0)
					sl.Size = UDim2.new(0.4, 0, 0, 30)
					sl.Font = fonts.sarpanch
					sl.TextSize = 23
					sl.TextTransparency = 0.4
					sl.TextXAlignment = Enum.TextXAlignment.Right
					sl.Text = settings.Default
					sl.TextColor3 = colors.white					
					sl.Parent = f
					local statusObj = {
						name = settings.Title,
						f = f,
						elementtype = "button"
					}
					function statusObj:Set(input)
						if mode == "int" then
							if sl.Text ~= tostring(input) .. suffix then sl.Text = tostring(input) .. suffix end						
						elseif mode == "string" then
							if sl.Text ~= input then sl.Text = input end
						end
					end
					if type(default) == "string" or type(default) == "number" then statusObj:Set(default) end
					table.insert(self.elements, statusObj)
					return statusObj
				end
				function sectionObj:CreateDivider()
					local f = Instance.new("Frame")
					f.AnchorPoint = Vector2.new(0.5, 0)
					f.BackgroundTransparency = 1
					f.Position = UDim2.new(0.5, 0, 0, 45)
					f.Size = UDim2.new(0.89, 0, 0, 20)
					f.Parent = self.sf
					local df = Instance.new("Frame")
					df.AnchorPoint = Vector2.new(0.5, 0)
					df.BackgroundColor3 = colors.gray
					df.BackgroundTransparency = 0.5
					df.Position = UDim2.new(0.5, 0, 0.5, 0)					
					df.Size = UDim2.new(1, 0, 0, 1)
					df.Parent = f
					local dividerObj = {
						f = f
					}
					table.insert(self.elements, dividerObj)
					return dividerObj
				end
				if settings.Row == 1 then
					table.insert(self.sections1, sectionObj)
				else
					table.insert(self.sections2, sectionObj)
				end
				return sectionObj
			end
			table.insert(self.tabs, tabObj)
			return tabObj
		end
		table.insert(self.categories, categoryObj)
		return categoryObj
	end
	table.insert(self, windowObj)
	return windowObj
end

function Volt2:init()
	local categoriesLength = 0
	for _, category in self[1]["categories"] do
		local tabsLength = 30
		for _, tab in category.tabs do
			local sectionsLength1 = 15
			for _, section in tab.sections1 do
				local elementsLength = 45		
				for _, element in section.elements do
					element.f.Position = UDim2.new(0.5, 0, 0, elementsLength)
					elementsLength = elementsLength + element.f.Size.Y.Offset + 5
				end
				section.sf.Size = UDim2.new(0.5, -22, 0, elementsLength + 5)
				section.sf.Position = UDim2.new(0, 15, 0, sectionsLength1)
				sectionsLength1 = sectionsLength1 + section.sf.Size.Y.Offset + 12
			end
			local sectionsLength2 = 15
			for _, section in tab.sections2 do
				local elementsLength = 45
				for _, element in section.elements do
					element.f.Position = UDim2.new(0.5, 0, 0, elementsLength)
					elementsLength = elementsLength + element.f.Size.Y.Offset + 5
				end
				section.sf.Size = UDim2.new(0.5, -22, 0, elementsLength + 5)			
				section.sf.Position = UDim2.new(1, -15, 0, sectionsLength2)
				sectionsLength2 = sectionsLength2 + section.sf.Size.Y.Offset + 12
			end
			if sectionsLength1 > sectionsLength2 then
				tab.tabframe.CanvasSize = UDim2.new(0, 0, 0, sectionsLength1 + 15)
			else
				tab.tabframe.CanvasSize = UDim2.new(0, 0, 0, sectionsLength2 + 15)
			end
			tab.button.Position = UDim2.new(0.5, 0, 0, tabsLength + 5)
			tabsLength = tabsLength + 45
		end
		category.frame.Size = UDim2.new(1, 0, 0, tabsLength)
		category.frame.Position = UDim2.new(0, 0, 0, categoriesLength)
		categoriesLength = categoriesLength + category.frame.Size.Y.Offset
	end
	self[1]["categories"][1]["tabs"][1]:Select()
	Volt2[1].categoriesFrame.CanvasSize = UDim2.new(0, 0, 0, categoriesLength + 15)
end

return Volt2
