
local cloneref = cloneref or function(o) return o end
local function svc(n)
	local ok, s = pcall(function() return cloneref(game:GetService(n)) end)
	if ok and s then return s end
	return game:GetService(n)
end
local UIS, TweenService, RS = svc("UserInputService"), svc("TweenService"), svc("RunService")
local Players, HttpService, GuiService, StatsService = svc("Players"), svc("HttpService"), svc("GuiService"), svc("Stats")
local LP = Players.LocalPlayer

local T = {
	bg = Color3.fromRGB(13, 14, 17), bar = Color3.fromRGB(16, 17, 21), side = Color3.fromRGB(15, 16, 19),
	panel = Color3.fromRGB(18, 19, 23), element = Color3.fromRGB(24, 26, 31), hover = Color3.fromRGB(31, 34, 41),
	stroke = Color3.fromRGB(36, 38, 45), stroke2 = Color3.fromRGB(48, 51, 60),
	text = Color3.fromRGB(230, 231, 234), sub = Color3.fromRGB(156, 160, 171), dim = Color3.fromRGB(125, 130, 142),
	off = Color3.fromRGB(42, 45, 53), good = Color3.fromRGB(61, 220, 132), warn = Color3.fromRGB(242, 184, 75),
	bad = Color3.fromRGB(255, 90, 54),
	ui = Enum.Font.GothamMedium, bold = Enum.Font.GothamBold, mono = Enum.Font.RobotoMono,
}
local LEFT, CENTER, RIGHT = Enum.TextXAlignment.Left, Enum.TextXAlignment.Center, Enum.TextXAlignment.Right
local AY = Enum.AutomaticSize.Y

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	if parent then o.Parent = parent end
	return o
end
local function tween(o, goal, t, style, dir)
	local tw = TweenService:Create(o, TweenInfo.new(t or 0.12, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), goal)
	tw:Play()
	return tw
end
local function stroke(o, color, th, tr)
	return new("UIStroke", {Color = color or T.stroke, Thickness = th or 1, Transparency = tr or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, o)
end
local function pad(o, l, t, r, b)
	return new("UIPadding", {PaddingLeft = UDim.new(0, l or 0), PaddingTop = UDim.new(0, t or 0),
		PaddingRight = UDim.new(0, r or 0), PaddingBottom = UDim.new(0, b or 0)}, o)
end
local function label(parent, props)
	local l = new("TextLabel", {BackgroundTransparency = 1, BorderSizePixel = 0, Font = T.ui, TextSize = 13,
		TextColor3 = T.text, TextXAlignment = LEFT})
	for k, v in pairs(props or {}) do l[k] = v end
	l.Parent = parent
	return l
end
local function lighten(c, a) return c:Lerp(Color3.new(1, 1, 1), a) end
local function darken(c, a) return c:Lerp(Color3.new(0, 0, 0), a) end
local function hexOf(c)
	return string.format("#%02X%02X%02X", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
end
local function parseHex(s)
	s = tostring(s or ""):gsub("#", "")
	if #s == 6 and tonumber(s, 16) then
		local n = tonumber(s, 16)
		return Color3.fromRGB(math.floor(n / 65536) % 256, math.floor(n / 256) % 256, n % 256)
	end
end
local function isFn(f) return type(f) == "function" end
local function opt(o) return type(o) == "table" and o or {} end

local KEYSHORT = {RightControl = "RCtrl", LeftControl = "LCtrl", LeftShift = "LShift", RightShift = "RShift",
	LeftAlt = "LAlt", RightAlt = "RAlt", MouseButton1 = "Mouse1", MouseButton2 = "Mouse2", MouseButton3 = "Mouse3",
	Return = "Enter", Backspace = "Bksp"}
local function keyName(k)
	if not k then return "NONE" end
	return string.upper(KEYSHORT[k.Name] or k.Name)
end
local function matches(input, key)
	if not key then return false end
	if key.EnumType == Enum.KeyCode then return input.KeyCode == key end
	return input.UserInputType == key
end

local function toAsset(id)
	if typeof(id) == "number" then return "rbxassetid://" .. id end
	id = tostring(id)
	if tonumber(id) then return "rbxassetid://" .. id end
	return id
end
local function isAsset(v)
	if typeof(v) == "number" then return true end
	if type(v) ~= "string" then return false end
	return tonumber(v) ~= nil or v:find("^rbxasset") ~= nil or v:find("^http") ~= nil or v:find("^rbxthumb") ~= nil
end

-- filesystem (executor) helpers
local function fsReady() return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function" end
local function ensureFolder(path)
	if type(makefolder) ~= "function" or type(isfolder) ~= "function" then return end
	local built = ""
	for part in string.gmatch(path, "[^/]+") do
		built = built == "" and part or (built .. "/" .. part)
		if not isfolder(built) then pcall(makefolder, built) end
	end
end
local function cleanName(n)
	local s = tostring(n or ""):gsub("[^%w _%-%.]", "")
	return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end
local function deepEncode(v)
	if typeof(v) == "Color3" then return {t = "c3", r = v.R, g = v.G, b = v.B} end
	if typeof(v) == "EnumItem" then return {t = "enum", e = tostring(v.EnumType), n = v.Name} end
	if type(v) == "table" then
		local r = {}
		for k, x in pairs(v) do r[k] = deepEncode(x) end
		return r
	end
	return v
end
local function deepDecode(v)
	if type(v) == "table" then
		if v.t == "c3" then return Color3.new(v.r, v.g, v.b) end
		if v.t == "enum" then
			local ok, r = pcall(function() return Enum[v.e][v.n] end)
			return ok and r or nil
		end
		local r = {}
		for k, x in pairs(v) do r[k] = deepDecode(x) end
		return r
	end
	return v
end

local function guiParent()
	local ok, r = pcall(function() return gethui and gethui() end)
	if ok and r then return r end
	ok, r = pcall(function() return cloneref(game:GetService("CoreGui")) end)
	if ok and r then return r end
	return LP:WaitForChild("PlayerGui")
end

local library = {Icons = {}, Windows = {}, Version = "2.0"}

do
	local parents = {}
	pcall(function() table.insert(parents, game:GetService("CoreGui")) end)
	pcall(function() if gethui then table.insert(parents, gethui()) end end)
	for _, p in ipairs(parents) do
		for _, n in ipairs({"imgui", "imgui_mobile", "imgui_v2", "imgui_v2_mobile", "imgui_v2_hud"}) do
			local o = p:FindFirstChild(n)
			if o then o:Destroy() end
		end
	end
end

local defaults = {
	main_color = Color3.fromRGB(255, 90, 54), size = Vector2.new(780, 520), min_size = Vector2.new(520, 380),
	toggle_key = Enum.KeyCode.RightShift, can_resize = true, logo = nil, sidebar_width = 160,
	mobile_button = true, profile = true, stats = true, columns = 2, config_folder = nil, gradient = nil,
	background = nil, background_opacity = 0.14, background_fit = "Anchor", version = library.Version,
	animation = true, footer = true,
}

function library:AddWindow(title, options)
	title = tostring(title or "Window")
	options = opt(options)
	for k, v in pairs(defaults) do if options[k] == nil then options[k] = v end end
	options.columns = math.clamp(math.floor(tonumber(options.columns) or 2), 1, 2)

	local W = {Flags = {}, Options = {}, Tabs = {}, ToggleKey = options.toggle_key, Locked = false}
	local conns = {}
	local function connect(sig, fn)
		local c = sig:Connect(fn)
		conns[#conns + 1] = c
		return c
	end

	-- accent system -------------------------------------------------------
	local acc = {a = options.main_color, b = options.main_color, two = false}
	if typeof(options.gradient) == "table" and typeof(options.gradient[1]) == "Color3" and typeof(options.gradient[2]) == "Color3" then
		acc.a, acc.b, acc.two = options.gradient[1], options.gradient[2], true
	end
	local accentFns = {}
	local function onAccent(fn) accentFns[#accentFns + 1] = fn; fn(acc) end
	local function refreshAccent() for _, fn in ipairs(accentFns) do pcall(fn, acc) end end
	local function accentGrad(obj, rot)
		local g = new("UIGradient", {Rotation = rot or 0}, obj)
		onAccent(function() g.Color = ColorSequence.new(acc.a, acc.two and acc.b or acc.a) end)
		return g
	end
	local function accentBg(obj) onAccent(function() obj.BackgroundColor3 = acc.a end) end
	local function accentText(obj, amt) onAccent(function() obj.TextColor3 = lighten(acc.a, amt or 0.35) end) end

	-- root ----------------------------------------------------------------
	local gui = new("ScreenGui", {Name = "imgui_v2", ResetOnSpawn = false, DisplayOrder = 100,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, guiParent())
	-- second gui that stays enabled while the window is hidden: toasts, tooltip, mobile open button
	local hud = new("ScreenGui", {Name = "imgui_v2_hud", ResetOnSpawn = false, DisplayOrder = 101,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, gui.Parent)
	local function vp()
		local s = gui.AbsoluteSize
		if s.X < 10 then
			local c = workspace.CurrentCamera
			s = c and c.ViewportSize or Vector2.new(1280, 720)
		end
		return s
	end
	local v = vp()
	local sw = math.min(options.size.X, v.X - 20)
	local sh = math.min(options.size.Y, v.Y - 40)
	local win = new("Frame", {Name = "Window", BackgroundColor3 = T.bg, BorderSizePixel = 0, ClipsDescendants = true,
		Size = UDim2.fromOffset(sw, sh), Position = UDim2.fromOffset(math.floor((v.X - sw) / 2), math.floor((v.Y - sh) / 2))}, gui)
	stroke(win, T.stroke2, 1)
	local scale = new("UIScale", {Scale = 1}, win)
	local topLine = new("Frame", {Name = "Accent", BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 2), ZIndex = 5}, win)
	accentGrad(topLine, 0)

	-- global dispatchers (drag / keybinds) --------------------------------
	local active
	local function beginDrag(input, fn, onEnd)
		active = {fn = fn, id = input, onEnd = onEnd}
		fn(input.Position)
	end
	connect(UIS.InputChanged, function(input)
		if active and (input.UserInputType == Enum.UserInputType.MouseMovement or input == active.id) then
			active.fn(input.Position)
		end
	end)
	connect(UIS.InputEnded, function(input)
		if active and (input == active.id or input.UserInputType == Enum.UserInputType.MouseButton1) then
			local a = active
			active = nil
			if a.onEnd then a.onEnd() end
		end
	end)
	local function isPress(input)
		return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
	end

	-- titlebar ------------------------------------------------------------
	local bar = new("Frame", {Name = "Titlebar", BackgroundColor3 = T.bar, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 36)}, win)
	new("Frame", {BackgroundColor3 = T.stroke, BorderSizePixel = 0, Position = UDim2.new(0, 0, 1, -1), Size = UDim2.new(1, 0, 0, 1)}, bar)
	local dragBtn = new("TextButton", {Name = "Drag", Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1)}, bar)
	dragBtn.InputBegan:Connect(function(input)
		if not isPress(input) or W.Locked then return end
		local sp, si = win.Position, input.Position
		beginDrag(input, function(p)
			local d = (p - si) / scale.Scale
			local s = vp()
			local x = math.clamp(sp.X.Offset + d.X, 60 - win.AbsoluteSize.X / scale.Scale, s.X - 60)
			local y = math.clamp(sp.Y.Offset + d.Y, 0, s.Y - 40)
			win.Position = UDim2.fromOffset(x, y)
		end)
	end)

	local brand = new("Frame", {Name = "Brand", BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0)}, bar)
	new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8),
		VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, brand)
	pad(brand, 12, 0, 0, 0)
	local logoImg = new("ImageLabel", {Name = "Logo", BackgroundTransparency = 1, Size = UDim2.fromOffset(18, 18),
		ScaleType = Enum.ScaleType.Fit, Visible = false, LayoutOrder = 1}, brand)
	local mark = new("Frame", {Name = "Mark", BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
		Size = UDim2.fromOffset(12, 12), LayoutOrder = 2}, brand)
	accentGrad(mark, 45)
	local titleLbl = label(brand, {Name = "Title", Text = title, Font = T.bold, TextSize = 14, AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0), LayoutOrder = 3})
	local verTag = label(brand, {Name = "Version", Text = tostring(options.version), Font = T.mono, TextSize = 10,
		TextColor3 = T.dim, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 16), TextXAlignment = CENTER,
		LayoutOrder = 4, Visible = options.version ~= false and options.version ~= ""})
	stroke(verTag, T.stroke2)
	pad(verTag, 4, 0, 4, 0)

	local function setLogo(id)
		local has = id ~= nil and id ~= "" and id ~= 0
		if has then logoImg.Image = toAsset(id) end
		logoImg.Visible = has
		mark.Visible = not has
	end
	setLogo(options.logo)

	local search = new("TextBox", {Name = "Search", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(220, 22), BackgroundColor3 = T.bg, BorderSizePixel = 0, ClearTextOnFocus = false,
		Font = T.ui, TextSize = 12, TextColor3 = T.text, PlaceholderText = "Search features", PlaceholderColor3 = T.dim,
		Text = "", TextXAlignment = LEFT}, bar)
	local searchEdge = stroke(search, T.stroke2)
	pad(search, 8, 0, 8, 0)
	search.Focused:Connect(function() tween(searchEdge, {Color = acc.a}) end)
	search.FocusLost:Connect(function() tween(searchEdge, {Color = T.stroke2}) end)

	local function barButton(name, xoff, drawFn)
		local b = new("TextButton", {Name = name, Text = "", AutoButtonColor = false, BackgroundColor3 = T.bar, BorderSizePixel = 0,
			AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, xoff, 0, 0), Size = UDim2.fromOffset(36, 35)}, bar)
		drawFn(b)
		b.MouseEnter:Connect(function() tween(b, {BackgroundColor3 = T.hover}) end)
		b.MouseLeave:Connect(function() tween(b, {BackgroundColor3 = T.bar}) end)
		return b
	end
	local minBtn = barButton("Minimize", -36, function(b)
		new("Frame", {BackgroundColor3 = T.sub, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(10, 1)}, b)
	end)
	local closeBtn = barButton("Close", 0, function(b)
		for _, r in ipairs({45, -45}) do
			new("Frame", {BackgroundColor3 = T.sub, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 1), Rotation = r}, b)
		end
	end)

	local statsFrame = new("Frame", {Name = "Stats", BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X,
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -84, 0.5, 0), Size = UDim2.fromOffset(0, 20),
		Visible = options.stats ~= false}, bar)
	new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6),
		VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, statsFrame)

	-- wifi glyph: dot + three arcs (half circles), lit by ping quality
	local wifi = new("Frame", {Name = "Wifi", BackgroundTransparency = 1, ClipsDescendants = true,
		Size = UDim2.fromOffset(20, 13), LayoutOrder = 1}, statsFrame)
	local arcs = {}
	for i, d in ipairs({6, 11, 16}) do
		local c = new("Frame", {BackgroundTransparency = 1, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(10, 11), Size = UDim2.fromOffset(d, d)}, wifi)
		new("UICorner", {CornerRadius = UDim.new(1, 0)}, c)
		arcs[i] = stroke(c, T.off, 1.5)
	end
	local wifiDot = new("Frame", {BackgroundColor3 = T.off, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(10, 11), Size = UDim2.fromOffset(3, 3)}, wifi)
	new("UICorner", {CornerRadius = UDim.new(1, 0)}, wifiDot)
	local pingTxt = label(statsFrame, {Text = "--", Font = T.mono, TextSize = 11, TextColor3 = T.sub,
		AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), LayoutOrder = 2})
	new("Frame", {BackgroundColor3 = T.stroke2, BorderSizePixel = 0, Size = UDim2.fromOffset(1, 10), LayoutOrder = 3}, statsFrame)
	local fpsTxt = label(statsFrame, {Text = "--", Font = T.mono, TextSize = 11, TextColor3 = T.sub,
		AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), LayoutOrder = 4})
	label(statsFrame, {Text = "FPS", Font = T.bold, TextSize = 9, TextColor3 = T.dim,
		AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), LayoutOrder = 5})
	local function setWifi(level, color)
		for i = 1, 3 do arcs[i].Color = i <= level and color or T.off end
		wifiDot.BackgroundColor3 = color
	end
	do
		local accT, frames = 0, 0
		connect(RS.Heartbeat, function(dt)
			if not gui.Enabled or options.stats == false then return end
			accT = accT + dt
			frames = frames + 1
			if accT >= 0.5 then
				local fps = math.floor(frames / accT + 0.5)
				accT, frames = 0, 0
				fpsTxt.Text = tostring(fps)
				fpsTxt.TextColor3 = fps >= 55 and T.text or (fps >= 30 and T.warn or T.bad)
				local ok, ping = pcall(function() return StatsService.Network.ServerStatsItem["Data Ping"]:GetValue() end)
				ping = ok and math.floor(ping + 0.5) or 0
				pingTxt.Text = ping .. "ms"
				if ping < 90 then setWifi(3, T.good) elseif ping < 170 then setWifi(2, T.warn) else setWifi(1, T.bad) end
			end
		end)
	end

	-- layout shells ---------------------------------------------------------
	local FOOT = options.footer and 24 or 0
	local SIDE = math.clamp(tonumber(options.sidebar_width) or 160, 110, 260)
	local sidebar = new("Frame", {Name = "Sidebar", BackgroundColor3 = T.side, BorderSizePixel = 0,
		Position = UDim2.fromOffset(0, 36), Size = UDim2.new(0, SIDE, 1, -(36 + FOOT))}, win)
	new("Frame", {BackgroundColor3 = T.stroke, BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0), Size = UDim2.new(0, 1, 1, 0)}, sidebar)
	local PROF = options.profile ~= false and 48 or 0
	local tabList = new("ScrollingFrame", {Name = "Tabs", BackgroundTransparency = 1, BorderSizePixel = 0,
		Size = UDim2.new(1, -1, 1, -PROF), CanvasSize = UDim2.new(), AutomaticCanvasSize = AY, ScrollBarThickness = 0,
		ScrollingDirection = Enum.ScrollingDirection.Y}, sidebar)
	new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 0)}, tabList)
	pad(tabList, 0, 6, 0, 6)

	local content = new("Frame", {Name = "Content", BackgroundColor3 = T.bg, BorderSizePixel = 0, ClipsDescendants = true,
		Position = UDim2.fromOffset(SIDE, 36), Size = UDim2.new(1, -SIDE, 1, -(36 + FOOT))}, win)
	local bgImage = new("ImageLabel", {Name = "Background", BackgroundTransparency = 1, Visible = false,
		ScaleType = Enum.ScaleType.Fit, ImageTransparency = 0.86}, content)

	local footer, statusLbl, hintLbl
	if options.footer then
		footer = new("Frame", {Name = "Footer", BackgroundColor3 = T.bar, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, FOOT)}, win)
		new("Frame", {BackgroundColor3 = T.stroke, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 1)}, footer)
		local dot = new("Frame", {BackgroundColor3 = T.good, BorderSizePixel = 0, Position = UDim2.new(0, 12, 0.5, -2),
			Size = UDim2.fromOffset(5, 5)}, footer)
		statusLbl = label(footer, {Text = "Ready", Font = T.mono, TextSize = 11, TextColor3 = T.dim,
			Position = UDim2.fromOffset(24, 0), Size = UDim2.new(0.6, 0, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd})
		hintLbl = label(footer, {Text = "", Font = T.mono, TextSize = 11, TextColor3 = T.dim, TextXAlignment = RIGHT,
			AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -26, 0, 0), Size = UDim2.new(0.4, 0, 1, 0)})
	end
	local function updateHint()
		if hintLbl then hintLbl.Text = keyName(W.ToggleKey) .. " hides" end
	end
	updateHint()
	function W:SetStatus(text) if statusLbl then statusLbl.Text = tostring(text) end end

	-- resizer / minimize / toggle -------------------------------------------
	local resizer = new("TextButton", {Name = "Resizer", Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1, 1), Size = UDim2.fromOffset(18, 18), ZIndex = 10,
		Visible = options.can_resize ~= false}, win)
	for _, p in ipairs({{11, 11}, {11, 6}, {6, 11}}) do
		new("Frame", {BackgroundColor3 = T.dim, BorderSizePixel = 0, Position = UDim2.fromOffset(p[1], p[2]),
			Size = UDim2.fromOffset(2, 2), ZIndex = 10}, resizer)
	end
	resizer.InputBegan:Connect(function(input)
		if not isPress(input) then return end
		local start, si = Vector2.new(win.Size.X.Offset, win.Size.Y.Offset), input.Position
		beginDrag(input, function(p)
			local d = (p - si) / scale.Scale
			local s = vp()
			local w = math.clamp(start.X + d.X, options.min_size.X, math.max(options.min_size.X, s.X - win.Position.X.Offset))
			local h = math.clamp(start.Y + d.Y, options.min_size.Y, math.max(options.min_size.Y, s.Y - win.Position.Y.Offset))
			win.Size = UDim2.fromOffset(w, h)
		end)
	end)

	local closePopup
	local tipFrame
	local minimized, fullH, minTween = false, 0, nil
	local function setBody(v)
		sidebar.Visible = v
		content.Visible = v
		if footer then footer.Visible = v end
	end
	function W:Minimize(state)
		if state == nil then state = not minimized end
		if state == minimized then return end
		minimized = state
		if closePopup then closePopup() end
		if minTween then minTween:Cancel() end
		local w = win.Size.X.Offset
		if state then
			fullH = win.Size.Y.Offset
			resizer.Visible = false
			local tw = tween(win, {Size = UDim2.fromOffset(w, 36)}, 0.16, Enum.EasingStyle.Quint)
			minTween = tw
			tw.Completed:Connect(function(s)
				if minimized and s == Enum.PlaybackState.Completed then setBody(false) end
			end)
		else
			setBody(true)
			resizer.Visible = options.can_resize ~= false
			minTween = tween(win, {Size = UDim2.fromOffset(w, math.max(fullH, options.min_size.Y))}, 0.18, Enum.EasingStyle.Quint)
		end
	end
	minBtn.Activated:Connect(function() W:Minimize() end)

	function W:Toggle(state)
		if state == nil then state = not gui.Enabled end
		if state and options.animation and not gui.Enabled then
			scale.Scale = 0.95
			gui.Enabled = true
			tween(scale, {Scale = 1}, 0.16, Enum.EasingStyle.Quint)
		else
			gui.Enabled = state
		end
		if not state then
			if closePopup then closePopup() end
			tipFrame.Visible = false
		end
	end
	closeBtn.Activated:Connect(function()
		W:Toggle(false)
		if not (UIS.TouchEnabled and options.mobile_button) then
			W:Notify("Hidden", keyName(W.ToggleKey) .. " brings it back", 3)
		end
	end)

	local function respond()
		local w = win.AbsoluteSize.X / scale.Scale
		search.Visible = w >= 620
		statsFrame.Visible = options.stats ~= false and w >= 520
	end
	connect(win:GetPropertyChangedSignal("AbsoluteSize"), respond)
	respond()

	-- popups (dropdowns, color pickers) ----------------------------------------
	local overlay = new("TextButton", {Name = "Overlay", Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
		BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 50}, win)
	local popup, popConns, popClose = nil, {}, nil
	local function pconn(sig, fn) popConns[#popConns + 1] = sig:Connect(fn) end
	closePopup = function()
		for _, c in ipairs(popConns) do c:Disconnect() end
		popConns = {}
		if popup then popup:Destroy() popup = nil end
		overlay.Visible = false
		local f = popClose
		popClose = nil
		if f then pcall(f) end
	end
	overlay.Activated:Connect(function() closePopup() end)
	local function openPopup(anchor, width, height, build, onClose)
		closePopup()
		local s = scale.Scale
		local ap, wp = anchor.AbsolutePosition, win.AbsolutePosition
		local x = (ap.X - wp.X) / s
		local y = (ap.Y - wp.Y + anchor.AbsoluteSize.Y + 2) / s
		local winW, winH = win.AbsoluteSize.X / s, win.AbsoluteSize.Y / s
		if y + height > winH - 4 then y = (ap.Y - wp.Y) / s - height - 2 end
		x = math.clamp(x, 4, math.max(4, winW - width - 4))
		y = math.max(4, y)
		popup = new("Frame", {BackgroundColor3 = T.panel, BorderSizePixel = 0, Active = true, ClipsDescendants = true,
			Size = UDim2.fromOffset(width, height), Position = UDim2.fromOffset(x, y)}, overlay)
		stroke(popup, T.stroke2)
		popClose = onClose
		overlay.Visible = true
		build(popup, pconn)
		return popup
	end

	-- tooltip ----------------------------------------------------------------------
	tipFrame = new("Frame", {Name = "Tooltip", BackgroundColor3 = Color3.fromRGB(7, 8, 10), BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.XY, Visible = false, ZIndex = 200}, hud)
	stroke(tipFrame, T.stroke2)
	pad(tipFrame, 8, 5, 8, 5)
	local tipLbl = label(tipFrame, {Font = T.ui, TextSize = 12, TextColor3 = T.sub, AutomaticSize = Enum.AutomaticSize.XY,
		Size = UDim2.new(), ZIndex = 201})
	local function tip(obj, text)
		if not text or text == "" then return end
		local function move()
			local m = UIS:GetMouseLocation() - GuiService:GetGuiInset()
			tipFrame.Position = UDim2.fromOffset(m.X + 14, m.Y + 16)
		end
		obj.MouseEnter:Connect(function() tipLbl.Text = tostring(text); move(); tipFrame.Visible = true end)
		obj.MouseMoved:Connect(move)
		obj.MouseLeave:Connect(function() tipFrame.Visible = false end)
	end

	-- notifications ------------------------------------------------------------------
	local toasts = new("Frame", {Name = "Toasts", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -20, 1, -20), Size = UDim2.fromOffset(240, 500), ZIndex = 100}, hud)
	new("UIListLayout", {VerticalAlignment = Enum.VerticalAlignment.Bottom, HorizontalAlignment = Enum.HorizontalAlignment.Right,
		Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, toasts)
	local toastN = 0
	function W:Notify(a, b, c, d)
		local n = type(a) == "table" and a or {Title = a, Content = b, Duration = c, Type = d}
		local kind = tostring(n.Type or n.Kind or "info")
		local col = (kind == "ok" or kind == "success") and T.good or (kind == "warn" and T.warn)
			or (kind == "error" and T.bad) or acc.a
		local dur = tonumber(n.Duration) or 4
		toastN = toastN + 1
		local g = new("CanvasGroup", {BackgroundColor3 = T.panel, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.fromOffset(236, 0), GroupTransparency = 1, LayoutOrder = toastN}, toasts)
		stroke(g, T.stroke2)
		local inner = new("Frame", {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0)}, g)
		new("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, inner)
		pad(inner, 14, 9, 10, 11)
		label(inner, {Text = tostring(n.Title or "Notice"), Font = T.bold, TextSize = 13, Size = UDim2.new(1, 0, 0, 16), LayoutOrder = 1})
		if n.Content and n.Content ~= "" then
			label(inner, {Text = tostring(n.Content), TextSize = 12, TextColor3 = T.sub, TextWrapped = true,
				AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 14), LayoutOrder = 2})
		end
		new("Frame", {BackgroundColor3 = col, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 0), Size = UDim2.new(0, 2, 1, 0),
			ZIndex = 2}, g)
		local prog = new("Frame", {BackgroundColor3 = T.stroke, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 2)}, g)
		local fill = new("Frame", {BackgroundColor3 = col, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1)}, prog)
		tween(g, {GroupTransparency = 0}, 0.18)
		tween(fill, {Size = UDim2.new(0, 0, 1, 0)}, dur, Enum.EasingStyle.Linear)
		task.delay(dur, function()
			if g.Parent then
				tween(g, {GroupTransparency = 1}, 0.2)
				task.wait(0.22)
				g:Destroy()
			end
		end)
	end

	-- keybind dispatcher ---------------------------------------------------------------
	local keybinds, binder = {}, nil
	connect(UIS.InputBegan, function(input, gp)
		if binder then
			local f = binder
			binder = nil
			f(input)
			return
		end
		if gp or UIS:GetFocusedTextBox() then return end
		if matches(input, W.ToggleKey) then W:Toggle() return end
		for _, k in ipairs(keybinds) do
			if k.key and matches(input, k.key) then pcall(k.fire, true) end
		end
	end)
	connect(UIS.InputEnded, function(input)
		for _, k in ipairs(keybinds) do
			if k.key and matches(input, k.key) then pcall(k.fire, false) end
		end
	end)
	function W:SetToggleKey(k) W.ToggleKey = k; updateHint() end

	-- config registry ----------------------------------------------------------------------
	local items, order = {}, {}
	local function register(flag, get, set, obj)
		if flag == false or flag == nil then return nil end
		local k, n = flag, 1
		while items[k] do n = n + 1; k = flag .. "#" .. n end
		items[k] = {get = get, set = set}
		order[#order + 1] = k
		W.Options[k] = obj
		return k
	end

	-- tabs -----------------------------------------------------------------------------------
	local bind
	local tabOrder = 0
	local function applyFilter(tab)
		if not tab then return end
		local q = string.lower(search.Text)
		for _, e in ipairs(tab.rows) do e.f.Visible = q == "" or e.n:find(q, 1, true) ~= nil end
		for _, s in ipairs(tab.sections) do
			local any = false
			for _, e in ipairs(s.rows) do
				if e.f.Visible then any = true break end
			end
			s.frame.Visible = q == "" or any
		end
	end
	connect(search:GetPropertyChangedSignal("Text"), function() applyFilter(W.Current) end)

	local function selectTab(tab)
		closePopup()
		if W.Current == tab then return end
		W.Current = tab
		for _, t in ipairs(W.Tabs) do
			local on = t == tab
			t.page.Visible = on
			t.bar.Visible = on
			tween(t.btn, {BackgroundTransparency = on and 0.88 or 1}, 0.12)
			tween(t.lbl, {TextColor3 = on and T.text or T.sub}, 0.12)
			t.setIcon(on)
		end
		tab.page.Position = UDim2.fromOffset(12, 0)
		tween(tab.page, {Position = UDim2.fromOffset(0, 0)}, 0.2, Enum.EasingStyle.Quint)
		applyFilter(tab)
	end

	function W:AddSeparator(text)
		tabOrder = tabOrder + 1
		local l = label(tabList, {Text = string.upper(tostring(text or "")), Font = T.bold, TextSize = 10, TextColor3 = T.dim,
			Size = UDim2.new(1, 0, 0, 26), LayoutOrder = tabOrder})
		pad(l, 12, 6, 0, 0)
		return l
	end

	function W:AddTab(name, icon)
		name = tostring(name or "Tab")
		tabOrder = tabOrder + 1
		local tab = {name = name, rows = {}, sections = {}, flip = false}
		local btn = new("TextButton", {Name = name, Text = "", AutoButtonColor = false, BackgroundColor3 = acc.a,
			BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 30), LayoutOrder = tabOrder}, tabList)
		onAccent(function() btn.BackgroundColor3 = acc.a end)
		local barL = new("Frame", {BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Size = UDim2.new(0, 2, 1, 0),
			Visible = false}, btn)
		accentGrad(barL, 90)
		local iconObj
		local resolved = library.Icons[icon] or icon
		if resolved ~= nil and resolved ~= "" and isAsset(resolved) then
			iconObj = new("ImageLabel", {BackgroundTransparency = 1, Image = toAsset(resolved), ScaleType = Enum.ScaleType.Fit,
				ImageColor3 = T.sub, Position = UDim2.new(0, 12, 0.5, -8), Size = UDim2.fromOffset(16, 16)}, btn)
		elseif resolved ~= nil and resolved ~= "" then
			iconObj = label(btn, {Text = tostring(resolved), Font = T.bold, TextSize = 13, TextColor3 = T.sub,
				TextXAlignment = CENTER, Position = UDim2.new(0, 12, 0.5, -8), Size = UDim2.fromOffset(16, 16)})
		else
			iconObj = new("Frame", {BackgroundColor3 = T.dim, BorderSizePixel = 0, Position = UDim2.new(0, 17, 0.5, -3),
				Size = UDim2.fromOffset(6, 6)}, btn)
		end
		tab.setIcon = function(on)
			local c = on and lighten(acc.a, 0.1) or T.sub
			if iconObj:IsA("ImageLabel") then iconObj.ImageColor3 = c
			elseif iconObj:IsA("TextLabel") then iconObj.TextColor3 = on and c or T.sub
			else iconObj.BackgroundColor3 = on and acc.a or T.dim end
		end
		tab.lbl = label(btn, {Text = name, TextColor3 = T.sub, Position = UDim2.fromOffset(36, 0), Size = UDim2.new(1, -42, 1, 0),
			TextTruncate = Enum.TextTruncate.AtEnd})
		btn.MouseEnter:Connect(function() if W.Current ~= tab then tween(btn, {BackgroundTransparency = 0.95}, 0.1) end end)
		btn.MouseLeave:Connect(function() if W.Current ~= tab then tween(btn, {BackgroundTransparency = 1}, 0.1) end end)
		tab.btn, tab.bar = btn, barL

		local page = new("Frame", {Name = name, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Visible = false}, content)
		tab.page = page
		local head = new("Frame", {BackgroundTransparency = 1, Position = UDim2.fromOffset(14, 10), Size = UDim2.new(1, -28, 0, 30)}, page)
		new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10),
			VerticalAlignment = Enum.VerticalAlignment.Center}, head)
		label(head, {Text = name, Font = T.bold, TextSize = 16, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0)})
		local subLbl = label(head, {Text = "", TextSize = 12, TextColor3 = T.dim, AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 1, 0)})
		new("Frame", {BackgroundColor3 = T.stroke, BorderSizePixel = 0, Position = UDim2.fromOffset(14, 42),
			Size = UDim2.new(1, -28, 0, 1)}, page)
		local scroll = new("ScrollingFrame", {BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 50),
			Size = UDim2.new(1, 0, 1, -50), CanvasSize = UDim2.new(), AutomaticCanvasSize = AY, ScrollBarThickness = 3,
			ScrollBarImageColor3 = T.stroke2, ScrollingDirection = Enum.ScrollingDirection.Y}, page)
		scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function() closePopup() end)
		local holder = new("Frame", {BackgroundTransparency = 1, AutomaticSize = AY, Size = UDim2.new(1, 0, 0, 0)}, scroll)
		new("UIListLayout", {Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder}, holder)
		pad(holder, 14, 4, 14, 14)
		tab.scroll = scroll
		tab.top = new("Frame", {BackgroundTransparency = 1, AutomaticSize = AY, Size = UDim2.new(1, 0, 0, 0), Visible = false,
			LayoutOrder = 1}, holder)
		new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, tab.top)
		tab.cols = new("Frame", {BackgroundTransparency = 1, AutomaticSize = AY, Size = UDim2.new(1, 0, 0, 0), LayoutOrder = 2}, holder)
		local colLayout = new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 12),
			SortOrder = Enum.SortOrder.LayoutOrder}, tab.cols)
		local function col(order)
			local f = new("Frame", {BackgroundTransparency = 1, AutomaticSize = AY, Size = UDim2.new(0.5, -6, 0, 0), LayoutOrder = order}, tab.cols)
			new("UIListLayout", {Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder}, f)
			return f
		end
		tab.left, tab.right = col(1), col(2)
		local function relayout()
			local single = options.columns == 1 or content.AbsoluteSize.X / scale.Scale < 520
			colLayout.FillDirection = single and Enum.FillDirection.Vertical or Enum.FillDirection.Horizontal
			local sz = single and UDim2.new(1, 0, 0, 0) or UDim2.new(0.5, -6, 0, 0)
			tab.left.Size, tab.right.Size = sz, sz
			tab.right.Visible = options.columns ~= 1
		end
		connect(content:GetPropertyChangedSignal("AbsoluteSize"), relayout)
		relayout()

		local data = {}
		function data:Show() selectTab(tab) end
		function data:SetSubtitle(t) subLbl.Text = tostring(t or "") end
		bind(data, {tab = tab, target = tab.top, top = tab.top, boxed = true, scroll = scroll})
		table.insert(W.Tabs, tab)
		btn.Activated:Connect(function() selectTab(tab) end)
		if #W.Tabs == 1 then selectTab(tab) end
		return data, page
	end
	function W:Home() if W.Tabs[1] then selectTab(W.Tabs[1]) end end

	-- background asset ---------------------------------------------------------------------------
	local bg = {id = options.background, opacity = options.background_opacity, fit = options.background_fit, scale = 1}
	local function applyBg()
		local has = bg.id ~= nil and bg.id ~= "" and bg.id ~= false
		bgImage.Visible = has
		if not has then return end
		bgImage.Image = toAsset(bg.id)
		bgImage.ImageTransparency = 1 - math.clamp(bg.opacity, 0, 1)
		bgImage.ScaleType = Enum.ScaleType.Fit
		local f = string.lower(tostring(bg.fit))
		if f == "cover" then
			bgImage.AnchorPoint, bgImage.Position, bgImage.Size = Vector2.new(), UDim2.new(), UDim2.fromScale(1, 1)
			bgImage.ScaleType = Enum.ScaleType.Crop
		elseif f == "center" then
			bgImage.AnchorPoint, bgImage.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
			bgImage.Size = UDim2.fromScale(0.8 * bg.scale, 0.8 * bg.scale)
		elseif f == "tile" then
			bgImage.AnchorPoint, bgImage.Position, bgImage.Size = Vector2.new(), UDim2.new(), UDim2.fromScale(1, 1)
			bgImage.ScaleType = Enum.ScaleType.Tile
			bgImage.TileSize = UDim2.fromOffset(128 * bg.scale, 128 * bg.scale)
		else
			bgImage.AnchorPoint, bgImage.Position = Vector2.new(1, 1), UDim2.fromScale(1, 1)
			bgImage.Size = UDim2.fromScale(0.75 * bg.scale, 0.95 * bg.scale)
		end
	end
	applyBg()
	function W:SetBackground(id, o)
		bg.id = id
		for k, val in pairs(opt(o)) do bg[k] = val end
		applyBg()
	end
	function W:SetBackgroundOptions(o)
		for k, val in pairs(opt(o)) do bg[k] = val end
		applyBg()
	end
	function W:GetBackground() return {id = bg.id, opacity = bg.opacity, fit = bg.fit, scale = bg.scale} end

	-- theme api --------------------------------------------------------------------------------------
	function W:SetAccent(color) acc.a = color; acc.two = false; acc.b = color; refreshAccent() end
	function W:SetGradient(c1, c2) acc.a, acc.b, acc.two = c1, c2, true; refreshAccent() end
	function W:GetTheme() return {gradient = acc.two, c1 = acc.a, c2 = acc.b} end
	function W:SetLogo(id) setLogo(id) end
	function W:SetTitle(t) titleLbl.Text = tostring(t or "") end
	function W:Lock(state) W.Locked = state and true or false end

	-- component helpers --------------------------------------------------------------------------------
	local function flagger(ctx, name, o, get, set, obj)
		local flag = o.flag
		if flag == nil then flag = ctx.tab.name .. "/" .. name end
		local key = register(flag, get, set, obj)
		return function(v) if key then W.Flags[key] = v end end, flag
	end
	local function place(ctx, inst)
		inst.Parent = ctx.target
		if ctx.top then ctx.top.Visible = true end
	end
	local function reg(ctx, f, name)
		local e = {f = f, n = string.lower(tostring(name or ""))}
		table.insert(ctx.tab.rows, e)
		local s = ctx.section
		while s do table.insert(s.rows, e); s = s.parent end
	end
	local function addRow(ctx, name, h, o)
		local r = new("TextButton", {Name = tostring(name), Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
			BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, h)})
		if ctx.boxed then
			r.BackgroundTransparency = 0
			r.BackgroundColor3 = T.element
			stroke(r, T.stroke)
		end
		place(ctx, r)
		reg(ctx, r, name)
		tip(r, opt(o).tooltip)
		return r
	end
	local function title(r, text, w)
		return label(r, {Text = tostring(text), Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -(w or 20), 1, 0),
			TextTruncate = Enum.TextTruncate.AtEnd})
	end
	local function holderRow(ctx, name, h)
		local hr = new("Frame", {Name = tostring(name), BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, h)})
		pad(hr, 10, 4, 10, 4)
		place(ctx, hr)
		reg(ctx, hr, name)
		return hr
	end

	local function makeButton(parent, text, cb, o)
		o = opt(o)
		local b = new("TextButton", {AutoButtonColor = false, Text = tostring(text), Font = T.bold, TextSize = 13,
			TextColor3 = T.text, BackgroundColor3 = T.element, BorderSizePixel = 0, ClipsDescendants = true,
			Size = UDim2.fromScale(1, 1)}, parent)
		local st = stroke(b, T.stroke2)
		if o.primary then
			b.BackgroundColor3 = Color3.new(1, 1, 1)
			b.TextColor3 = T.bg
			accentGrad(b, 90)
			onAccent(function() st.Color = acc.a end)
		elseif o.danger then
			b.TextColor3 = T.bad
		end
		b.MouseEnter:Connect(function()
			if not o.primary then tween(b, {BackgroundColor3 = T.hover}) end
			tween(st, {Color = acc.a})
		end)
		b.MouseLeave:Connect(function()
			if not o.primary then tween(b, {BackgroundColor3 = T.element}) end
			tween(st, {Color = o.primary and acc.a or T.stroke2})
		end)
		b.Activated:Connect(function()
			local f = new("Frame", {BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.8, BorderSizePixel = 0,
				Size = UDim2.fromScale(1, 1)}, b)
			tween(f, {BackgroundTransparency = 1}, 0.3)
			task.delay(0.32, function() f:Destroy() end)
			if isFn(cb) then pcall(cb) end
		end)
		tip(b, o.tooltip)
		return b
	end

	-- keybind widget (used by AddKeybind and switch keybinds)
	local function newKeybind(parent, init, flagName, onFire, hold, onChange)
		local kb = {key = init}
		local chip = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = T.element, BorderSizePixel = 0,
			Size = UDim2.fromOffset(78, 20)}, parent)
		local st = stroke(chip, T.stroke2)
		local txt = label(chip, {Font = T.mono, TextSize = 11, TextXAlignment = CENTER, Size = UDim2.fromScale(1, 1)})
		local entry = {key = init}
		entry.fire = function(down)
			if hold then onFire(down) elseif down then onFire(kb.key) end
		end
		table.insert(keybinds, entry)
		local function show() txt.Text = keyName(kb.key); txt.TextColor3 = kb.key and T.text or T.dim end
		function kb:Set(k)
			kb.key, entry.key = k, k
			show()
			tween(st, {Color = T.stroke2})
			if onChange then onChange(k) end
		end
		function kb:Get() return kb.key end
		local listen
		listen = function(input)
			local k
			if input.UserInputType == Enum.UserInputType.Keyboard then
				if input.KeyCode == Enum.KeyCode.Escape then show(); tween(st, {Color = T.stroke2}) return end
				if input.KeyCode == Enum.KeyCode.Backspace then kb:Set(nil) return end
				k = input.KeyCode
			elseif input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2
				or input.UserInputType == Enum.UserInputType.MouseButton3 then
				k = input.UserInputType
			else
				binder = listen
				return
			end
			kb:Set(k)
		end
		chip.Activated:Connect(function()
			txt.Text = "..."
			tween(st, {Color = acc.a})
			binder = listen
		end)
		chip.MouseEnter:Connect(function() tween(st, {Color = acc.a}) end)
		chip.MouseLeave:Connect(function() if binder ~= listen then tween(st, {Color = T.stroke2}) end end)
		if flagName then
			register(flagName, function() return kb.key end, function(k) if k then kb:Set(k) end end, kb)
		end
		show()
		return kb, chip
	end

	-- the component set -------------------------------------------------------------------------------------
	bind = function(api, ctx)
		function api:AddLabel(text)
			local l = new("TextLabel", {BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticSize = AY, Size = UDim2.new(1, 0, 0, 22),
				Font = T.ui, TextSize = 13, TextColor3 = T.sub, TextWrapped = true, TextXAlignment = LEFT, Text = tostring(text or "Label")})
			pad(l, 10, 3, 10, 3)
			place(ctx, l)
			reg(ctx, l, text)
			local d = {}
			function d:Set(t) l.Text = tostring(t) end
			return l, d
		end

		function api:AddButton(text, cb, o)
			o = opt(o)
			local hr = holderRow(ctx, text, 32)
			local b = makeButton(hr, text or "Button", cb, o)
			local d = {}
			function d:SetText(t) b.Text = tostring(t) end
			return b, d
		end

		function api:AddHorizontalAlignment()
			local ha = holderRow(ctx, "row", 32)
			new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6),
				SortOrder = Enum.SortOrder.LayoutOrder}, ha)
			local data, count = {}, 0
			function data:AddButton(text, cb, o)
				count = count + 1
				local slot = new("Frame", {BackgroundTransparency = 1, Size = UDim2.new(0, 60, 1, 0), LayoutOrder = count}, ha)
				local b = makeButton(slot, text, cb, o)
				for _, c in ipairs(ha:GetChildren()) do
					if c:IsA("Frame") then c.Size = UDim2.new(1 / count, -(6 * (count - 1)) / count, 1, 0) end
				end
				return b
			end
			return data, ha
		end

		function api:AddSwitch(text, cb, o)
			text, cb, o = tostring(text or "Switch"), isFn(cb) and cb or function() end, opt(o)
			local r = addRow(ctx, text, 28, o)
			title(r, text, o.keybind ~= nil and 150 or 60)
			local track = new("Frame", {BackgroundColor3 = T.off, BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(28, 14)}, r)
			local tg = accentGrad(track, 0)
			tg.Enabled = false
			local knob = new("Frame", {BackgroundColor3 = T.dim, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 2, 0.5, 0), Size = UDim2.fromOffset(10, 10)}, track)
			local on, push = false, function() end
			local function render(anim)
				local t = anim and 0.12 or 0
				tg.Enabled = on
				tween(track, {BackgroundColor3 = on and Color3.new(1, 1, 1) or T.off}, t)
				tween(knob, {Position = on and UDim2.new(0, 16, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
					BackgroundColor3 = on and T.bg or T.dim}, t)
			end
			local d = {}
			function d:Set(b, silent)
				on = b and true or false
				render(true)
				push(on)
				if not silent then pcall(cb, on) end
			end
			function d:Get() return on end
			function d:Toggle() d:Set(not on) end
			r.Activated:Connect(function() d:Set(not on) end)
			local p, flag
			push, flag = flagger(ctx, text, o, function() return on end, function(v) d:Set(v) end, d)
			if o.keybind ~= nil then
				local kb, chip = newKeybind(r, o.keybind, flag and (flag .. "/key") or nil, function() d:Set(not on) end, false)
				chip.AnchorPoint, chip.Position, chip.Size = Vector2.new(1, 0.5), UDim2.new(1, -48, 0.5, 0), UDim2.fromOffset(70, 18)
				d.Keybind = kb
			end
			render(false)
			if o.default ~= nil then d:Set(o.default) end
			return d, r
		end

		function api:AddTextBox(text, cb, o)
			text, cb, o = tostring(text or "Text"), isFn(cb) and cb or function() end, opt(o)
			local hr = holderRow(ctx, text, 32)
			local tb = new("TextBox", {BackgroundColor3 = T.element, BorderSizePixel = 0, ClearTextOnFocus = false, Font = T.ui,
				TextSize = 13, TextColor3 = T.text, PlaceholderText = text, PlaceholderColor3 = T.dim, Text = "",
				TextXAlignment = LEFT, Size = UDim2.fromScale(1, 1)}, hr)
			local st = stroke(tb, T.stroke2)
			pad(tb, 8, 0, 8, 0)
			tb.Focused:Connect(function() tween(st, {Color = acc.a}) end)
			local d = {}
			function d:Set(t) tb.Text = tostring(t) end
			function d:Get() return tb.Text end
			tb.FocusLost:Connect(function(enter)
				tween(st, {Color = T.stroke2})
				if enter and #tb.Text > 0 then
					pcall(cb, tb.Text)
					if o.clear then tb.Text = "" end
				end
			end)
			local push = flagger(ctx, text, o, function() return tb.Text end, function(v) tb.Text = tostring(v); pcall(cb, tb.Text) end, d)
			connect(tb:GetPropertyChangedSignal("Text"), function() push(tb.Text) end)
			if o.default ~= nil then tb.Text = tostring(o.default) end
			return tb, d
		end

		function api:AddSlider(text, cb, o)
			text, cb, o = tostring(text or "Slider"), isFn(cb) and cb or function() end, opt(o)
			local minv, maxv, dec = tonumber(o.min) or 0, tonumber(o.max) or 100, tonumber(o.decimals) or 0
			local suffix = o.suffix and (" " .. o.suffix) or ""
			local r = addRow(ctx, text, 38, o)
			label(r, {Text = text, Position = UDim2.fromOffset(10, 5), Size = UDim2.new(1, -100, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd})
			local val = label(r, {Font = T.mono, TextSize = 12, TextXAlignment = RIGHT, AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -10, 0, 5), Size = UDim2.fromOffset(90, 16)})
			accentText(val, 0.35)
			local track = new("Frame", {BackgroundColor3 = T.off, BorderSizePixel = 0, Position = UDim2.new(0, 10, 0, 27),
				Size = UDim2.new(1, -20, 0, 4)}, r)
			local fill = new("Frame", {BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Size = UDim2.new(0, 0, 1, 0)}, track)
			accentGrad(fill, 0)
			local knob = new("Frame", {BackgroundColor3 = T.text, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(6, 12)}, track)
			local function fmt(x)
				if dec > 0 then return string.format("%." .. dec .. "f", x) end
				return tostring(math.floor(x + 0.5))
			end
			local cur, push = minv, function() end
			local function show(x, anim)
				cur = x
				local rel = maxv > minv and (x - minv) / (maxv - minv) or 0
				local t = anim and 0.06 or 0
				tween(fill, {Size = UDim2.new(rel, 0, 1, 0)}, t)
				tween(knob, {Position = UDim2.new(rel, 0, 0.5, 0)}, t)
				val.Text = fmt(x) .. suffix
			end
			local d = {}
			function d:Set(x, silent)
				x = math.clamp(tonumber(x) or minv, minv, maxv)
				local m = 10 ^ dec
				x = math.floor(x * m + 0.5) / m
				show(x, true)
				push(x)
				if not silent then pcall(cb, x) end
			end
			function d:Get() return cur end
			r.InputBegan:Connect(function(input)
				if o.readonly or not isPress(input) then return end
				if ctx.scroll then ctx.scroll.ScrollingEnabled = false end
				tween(knob, {Size = UDim2.fromOffset(8, 16)}, 0.08)
				beginDrag(input, function(p)
					local rel = math.clamp((p.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
					local x = minv + (maxv - minv) * rel
					if x ~= cur then d:Set(x) end
				end, function()
					if ctx.scroll then ctx.scroll.ScrollingEnabled = true end
					tween(knob, {Size = UDim2.fromOffset(6, 12)}, 0.08)
				end)
			end)
			push = flagger(ctx, text, o, function() return cur end, function(v) d:Set(v) end, d)
			show(minv, false)
			d:Set(o.default ~= nil and o.default or minv, o.default == nil)
			return d, r
		end

		function api:AddKeybind(text, cb, o)
			text, cb, o = tostring(text or "Keybind"), isFn(cb) and cb or function() end, opt(o)
			local r = addRow(ctx, text, 28, o)
			title(r, text, 100)
			local hold = o.mode == "hold"
			local kb, chip
			kb, chip = newKeybind(r, o.default, nil, function(a)
				if hold then pcall(cb, a == true, kb and kb.key) else pcall(cb, a) end
			end, hold, function(k) if isFn(o.changed) then pcall(o.changed, k) end end)
			chip.AnchorPoint, chip.Position, chip.Size = Vector2.new(1, 0.5), UDim2.new(1, -10, 0.5, 0), UDim2.fromOffset(78, 20)
			local push = flagger(ctx, text, o, function() return kb.key end, function(k) if k then kb:Set(k) end end, kb)
			return kb, r
		end

		function api:AddDropdown(text, cb, o)
			text, cb, o = tostring(text or "Dropdown"), isFn(cb) and cb or function() end, opt(o)
			local list = type(o.items) == "table" and o.items or {}
			local r = addRow(ctx, text, 28, o)
			title(r, text, 170)
			local box = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = T.bg, BorderSizePixel = 0,
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(140, 20)}, r)
			local st = stroke(box, T.stroke2)
			local sel = label(box, {Font = T.mono, TextSize = 12, Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -24, 1, 0),
				TextTruncate = Enum.TextTruncate.AtEnd, Text = "None", TextColor3 = T.dim})
			local arrow = label(box, {Text = "v", Font = T.bold, TextSize = 10, TextColor3 = T.dim, TextXAlignment = CENTER,
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.fromOffset(18, 20)})
			local cur, push = nil, function() end
			local d = {}
			function d:Set(v, silent)
				cur = v
				sel.Text = v ~= nil and tostring(v) or "None"
				sel.TextColor3 = v ~= nil and T.text or T.dim
				push(v)
				if not silent and v ~= nil then pcall(cb, v) end
			end
			function d:Get() return cur end
			function d:SetItems(t, keep)
				list = type(t) == "table" and t or {}
				if not keep then d:Set(nil, true) end
			end
			function d:AddItem(v) table.insert(list, v) end
			local function open()
				local q = ""
				local h = math.min(#list * 24 + 30, 210)
				openPopup(box, math.max(box.AbsoluteSize.X / scale.Scale, 140), h, function(p, pc)
					local sb = new("TextBox", {BackgroundColor3 = T.bg, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 26),
						ClearTextOnFocus = false, Font = T.mono, TextSize = 12, TextColor3 = T.text, PlaceholderText = "Search",
						PlaceholderColor3 = T.dim, Text = "", TextXAlignment = LEFT}, p)
					pad(sb, 8, 0, 8, 0)
					new("Frame", {BackgroundColor3 = T.stroke, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 26), Size = UDim2.new(1, 0, 0, 1)}, p)
					local sc = new("ScrollingFrame", {BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 28),
						Size = UDim2.new(1, 0, 1, -28), CanvasSize = UDim2.new(), AutomaticCanvasSize = AY, ScrollBarThickness = 3,
						ScrollBarImageColor3 = T.stroke2}, p)
					new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, sc)
					local function fill()
						for _, c in ipairs(sc:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
						for i, item in ipairs(list) do
							local s = tostring(item)
							if q == "" or string.find(string.lower(s), q, 1, true) then
								local on = item == cur
								local it = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = on and acc.a or T.hover,
									BackgroundTransparency = on and 0.88 or 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 24), LayoutOrder = i}, sc)
								local tl = label(it, {Text = s, Font = T.mono, TextSize = 12, Position = UDim2.fromOffset(on and 18 or 10, 0),
									Size = UDim2.new(1, -20, 1, 0), TextColor3 = on and lighten(acc.a, 0.35) or T.sub,
									TextTruncate = Enum.TextTruncate.AtEnd})
								if on then new("Frame", {BackgroundColor3 = acc.a, BorderSizePixel = 0, Position = UDim2.new(0, 8, 0.5, -2),
									Size = UDim2.fromOffset(4, 4)}, it) end
								it.MouseEnter:Connect(function() if not on then it.BackgroundTransparency = 0.5; tl.TextColor3 = T.text end end)
								it.MouseLeave:Connect(function() if not on then it.BackgroundTransparency = 1; tl.TextColor3 = T.sub end end)
								it.Activated:Connect(function() d:Set(item); closePopup() end)
							end
						end
					end
					pc(sb:GetPropertyChangedSignal("Text"), function() q = string.lower(sb.Text); fill() end)
					fill()
				end, function() tween(st, {Color = T.stroke2}); arrow.Text = "v" end)
				tween(st, {Color = acc.a})
				arrow.Text = "^"
			end
			box.Activated:Connect(open)
			push = flagger(ctx, text, o, function() return cur end, function(v) d:Set(v) end, d)
			if o.default ~= nil then d:Set(o.default, true) elseif o.select_first and list[1] ~= nil then d:Set(list[1], true) end
			return d, r
		end

		function api:AddMultiDropdown(text, cb, o)
			text, cb, o = tostring(text or "Multi"), isFn(cb) and cb or function() end, opt(o)
			local list = type(o.items) == "table" and o.items or {}
			local r = addRow(ctx, text, 28, o)
			title(r, text, 170)
			local box = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = T.bg, BorderSizePixel = 0,
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(140, 20)}, r)
			local st = stroke(box, T.stroke2)
			local sel = label(box, {Font = T.mono, TextSize = 12, Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -24, 1, 0),
				TextTruncate = Enum.TextTruncate.AtEnd, Text = "None", TextColor3 = T.dim})
			local arrow = label(box, {Text = "v", Font = T.bold, TextSize = 10, TextColor3 = T.dim, TextXAlignment = CENTER,
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.fromOffset(18, 20)})
			local chosen, push = {}, function() end
			local function summary()
				local out = {}
				for _, item in ipairs(list) do if chosen[item] then out[#out + 1] = tostring(item) end end
				return out
			end
			local function refresh()
				local s = summary()
				sel.Text = #s == 0 and "None" or table.concat(s, ", ")
				sel.TextColor3 = #s == 0 and T.dim or T.text
			end
			local d = {}
			function d:Get() return summary() end
			function d:Set(t, silent)
				chosen = {}
				for _, v in ipairs(type(t) == "table" and t or {}) do chosen[v] = true end
				refresh()
				push(summary())
				if not silent then pcall(cb, summary()) end
			end
			function d:SetItems(t) list = type(t) == "table" and t or {}; chosen = {}; refresh() end
			box.Activated:Connect(function()
				local h = math.min(#list * 24 + 4, 200)
				openPopup(box, math.max(box.AbsoluteSize.X / scale.Scale, 150), h, function(p)
					local sc = new("ScrollingFrame", {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1),
						CanvasSize = UDim2.new(), AutomaticCanvasSize = AY, ScrollBarThickness = 3, ScrollBarImageColor3 = T.stroke2}, p)
					new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, sc)
					pad(sc, 0, 2, 0, 2)
					for i, item in ipairs(list) do
						local it = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = T.hover, BackgroundTransparency = 1,
							BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 24), LayoutOrder = i}, sc)
						local boxm = new("Frame", {BackgroundColor3 = chosen[item] and acc.a or T.off, BorderSizePixel = 0,
							Position = UDim2.new(0, 10, 0.5, -6), Size = UDim2.fromOffset(12, 12)}, it)
						local ck = label(boxm, {Text = "x", Font = T.bold, TextSize = 11, TextColor3 = T.bg, TextXAlignment = CENTER,
							Size = UDim2.fromScale(1, 1), Visible = chosen[item] == true})
						label(it, {Text = tostring(item), Font = T.mono, TextSize = 12, Position = UDim2.fromOffset(30, 0),
							Size = UDim2.new(1, -36, 1, 0), TextColor3 = T.sub, TextTruncate = Enum.TextTruncate.AtEnd})
						it.MouseEnter:Connect(function() it.BackgroundTransparency = 0.5 end)
						it.MouseLeave:Connect(function() it.BackgroundTransparency = 1 end)
						it.Activated:Connect(function()
							chosen[item] = not chosen[item] or nil
							boxm.BackgroundColor3 = chosen[item] and acc.a or T.off
							ck.Visible = chosen[item] == true
							refresh()
							push(summary())
							pcall(cb, summary())
						end)
					end
				end, function() tween(st, {Color = T.stroke2}); arrow.Text = "v" end)
				tween(st, {Color = acc.a})
				arrow.Text = "^"
			end)
			push = flagger(ctx, text, o, summary, function(v) d:Set(v) end, d)
			if type(o.default) == "table" then d:Set(o.default, true) end
			return d, r
		end

		function api:AddColorPicker(text, cb, o)
			text, cb, o = tostring(text or "Color"), isFn(cb) and cb or function() end, opt(o)
			local r = addRow(ctx, text, 28, o)
			title(r, text, 100)
			local sw = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = o.default or acc.a, BorderSizePixel = 0,
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(34, 16)}, r)
			stroke(sw, T.stroke2)
			local h, s, vv = (o.default or acc.a):ToHSV()
			local push = function() end
			local d = {}
			local function current() return Color3.fromHSV(h, s, vv) end
			local function apply(silent)
				sw.BackgroundColor3 = current()
				push(current())
				if not silent then pcall(cb, current()) end
			end
			function d:Get() return current() end
			function d:Set(c, silent)
				if typeof(c) ~= "Color3" then return end
				h, s, vv = c:ToHSV()
				apply(silent)
			end
			sw.Activated:Connect(function()
				openPopup(sw, 190, 196, function(p, pc)
					local sv = new("ImageButton", {AutoButtonColor = false, Image = "", BackgroundColor3 = Color3.fromHSV(h, 1, 1),
						BorderSizePixel = 0, Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(174, 110)}, p)
					local wg = new("Frame", {BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Size = UDim2.fromScale(1, 1)}, sv)
					new("UIGradient", {Transparency = NumberSequence.new(0, 1)}, wg)
					local bgd = new("Frame", {BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Size = UDim2.fromScale(1, 1)}, sv)
					new("UIGradient", {Rotation = 90, Transparency = NumberSequence.new(1, 0)}, bgd)
					local pin = new("Frame", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(8, 8), ZIndex = 3}, sv)
					stroke(pin, Color3.new(1, 1, 1), 1)
					local hb = new("ImageButton", {AutoButtonColor = false, Image = "", BackgroundColor3 = Color3.new(1, 1, 1),
						BorderSizePixel = 0, Position = UDim2.fromOffset(8, 126), Size = UDim2.fromOffset(174, 12)}, p)
					local seq = {}
					for i = 0, 6 do table.insert(seq, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6 == 1 and 0.999 or i / 6, 1, 1))) end
					new("UIGradient", {Color = ColorSequence.new(seq)}, hb)
					local hpin = new("Frame", {BackgroundColor3 = T.text, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0),
						Size = UDim2.fromOffset(3, 12), ZIndex = 3}, hb)
					local hex = new("TextBox", {BackgroundColor3 = T.bg, BorderSizePixel = 0, Position = UDim2.fromOffset(8, 146),
						Size = UDim2.fromOffset(84, 22), ClearTextOnFocus = false, Font = T.mono, TextSize = 12, TextColor3 = T.text,
						Text = "", TextXAlignment = CENTER}, p)
					stroke(hex, T.stroke2)
					local function sync()
						sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
						pin.Position = UDim2.fromScale(s, 1 - vv)
						hpin.Position = UDim2.fromScale(h, 0)
						hex.Text = hexOf(current())
					end
					sv.InputBegan:Connect(function(input)
						if not isPress(input) then return end
						beginDrag(input, function(pos)
							s = math.clamp((pos.X - sv.AbsolutePosition.X) / sv.AbsoluteSize.X, 0, 1)
							vv = 1 - math.clamp((pos.Y - sv.AbsolutePosition.Y) / sv.AbsoluteSize.Y, 0, 1)
							sync(); apply()
						end)
					end)
					hb.InputBegan:Connect(function(input)
						if not isPress(input) then return end
						beginDrag(input, function(pos)
							h = math.clamp((pos.X - hb.AbsolutePosition.X) / hb.AbsoluteSize.X, 0, 1)
							sync(); apply()
						end)
					end)
					hex.FocusLost:Connect(function()
						local c = parseHex(hex.Text)
						if c then h, s, vv = c:ToHSV(); apply() end
						sync()
					end)
					local rb = new("TextButton", {AutoButtonColor = false, Text = "Reset", Font = T.ui, TextSize = 12, TextColor3 = T.sub,
						BackgroundColor3 = T.element, BorderSizePixel = 0, Position = UDim2.fromOffset(98, 146), Size = UDim2.fromOffset(84, 22)}, p)
					stroke(rb, T.stroke2)
					rb.Activated:Connect(function() if o.default then h, s, vv = o.default:ToHSV() else h, s, vv = acc.a:ToHSV() end sync(); apply() end)
					local ptxt = label(p, {Text = "", Font = T.mono, TextSize = 10, TextColor3 = T.dim, Position = UDim2.fromOffset(8, 174),
						Size = UDim2.new(1, -16, 0, 16)})
					ptxt.Text = text
					sync()
				end)
			end)
			push = flagger(ctx, text, o, current, function(c) d:Set(c) end, d)
			if o.default then apply(true) end
			return d, r
		end

		function api:AddConsole(o)
			o = opt(o)
			local h = tonumber(o.height) or 150
			local hr = holderRow(ctx, "console", h)
			local fr = new("Frame", {BackgroundColor3 = T.bg, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ClipsDescendants = true}, hr)
			stroke(fr, T.stroke2)
			local sc = new("ScrollingFrame", {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1),
				CanvasSize = UDim2.new(), AutomaticCanvasSize = AY, ScrollBarThickness = 3, ScrollBarImageColor3 = T.stroke2}, fr)
			new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 1)}, sc)
			pad(sc, 8, 6, 8, 6)
			local n = 0
			local colors = {ok = T.good, info = T.sub, warn = T.warn, error = T.bad}
			local d = {}
			function d:Log(text, kind)
				n = n + 1
				kind = colors[kind] and kind or "info"
				local stamp = os.date("%H:%M:%S")
				local l = label(sc, {Font = T.mono, TextSize = 11, RichText = true, TextWrapped = true, AutomaticSize = AY,
					Size = UDim2.new(1, 0, 0, 14), LayoutOrder = n, TextColor3 = colors[kind],
					Text = string.format('<font color="#7d828e">%s</font>  %s', stamp, tostring(text):gsub("<", "&lt;"))})
				if n > 200 then
					for _, c in ipairs(sc:GetChildren()) do
						if c:IsA("TextLabel") and c.LayoutOrder == n - 200 then c:Destroy() end
					end
				end
				sc.CanvasPosition = Vector2.new(0, 1e6)
			end
			function d:Clear()
				for _, c in ipairs(sc:GetChildren()) do if c:IsA("TextLabel") then c:Destroy() end end
				n = 0
			end
			return d, hr
		end

		function api:AddList(text, cb, o)
			text, cb, o = tostring(text or "List"), isFn(cb) and cb or function() end, opt(o)
			local items = type(o.items) == "table" and o.items or {}
			local h = tonumber(o.height) or 120
			local hr = holderRow(ctx, text, h)
			local fr = new("Frame", {BackgroundColor3 = T.bg, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ClipsDescendants = true}, hr)
			stroke(fr, T.stroke2)
			local sc = new("ScrollingFrame", {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1),
				CanvasSize = UDim2.new(), AutomaticCanvasSize = AY, ScrollBarThickness = 3, ScrollBarImageColor3 = T.stroke2}, fr)
			new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, sc)
			local cur
			local d = {}
			local function build()
				for _, c in ipairs(sc:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
				for i, item in ipairs(items) do
					local on = item == cur
					local b = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = acc.a,
						BackgroundTransparency = on and 0.88 or 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 24), LayoutOrder = i}, sc)
					label(b, {Text = tostring(item), Font = T.mono, TextSize = 12, TextColor3 = on and T.text or T.sub,
						Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -16, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd})
					if on then new("Frame", {BackgroundColor3 = acc.a, BorderSizePixel = 0, Size = UDim2.new(0, 2, 1, 0)}, b) end
					b.MouseEnter:Connect(function() if item ~= cur then b.BackgroundTransparency = 0.94 end end)
					b.MouseLeave:Connect(function() if item ~= cur then b.BackgroundTransparency = 1 end end)
					b.Activated:Connect(function() cur = item; build(); pcall(cb, item) end)
				end
			end
			function d:SetItems(t) items = type(t) == "table" and t or {}; if cur and not table.find(items, cur) then cur = nil end build() end
			function d:Get() return cur end
			function d:Set(v, silent) cur = v; build(); if not silent and v ~= nil then pcall(cb, v) end end
			build()
			return d, hr
		end

		function api:AddFolder(name, o)
			name, o = tostring(name or "Folder"), opt(o)
			local frame = new("Frame", {Name = name, BackgroundTransparency = 1, AutomaticSize = AY, Size = UDim2.new(1, 0, 0, 0)})
			place(ctx, frame)
			new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, frame)
			local head = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = T.element, BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 26), LayoutOrder = 1}, frame)
			stroke(head, T.stroke)
			local arrow = label(head, {Text = ">", Font = T.bold, TextSize = 11, TextColor3 = T.dim, TextXAlignment = CENTER,
				Position = UDim2.fromOffset(4, 0), Size = UDim2.fromOffset(18, 26)})
			label(head, {Text = name, Position = UDim2.fromOffset(24, 0), Size = UDim2.new(1, -30, 1, 0)})
			local body = new("Frame", {BackgroundTransparency = 1, AutomaticSize = AY, Size = UDim2.new(1, 0, 0, 0), Visible = false,
				LayoutOrder = 2}, frame)
			new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, body)
			pad(body, 8, 2, 0, 2)
			head.Activated:Connect(function()
				body.Visible = not body.Visible
				arrow.Text = body.Visible and "v" or ">"
			end)
			if o.open then body.Visible = true; arrow.Text = "v" end
			local sub = {tab = ctx.tab, target = body, section = {rows = {}, frame = frame, parent = ctx.section}, boxed = false, scroll = ctx.scroll}
			local data = {}
			bind(data, sub)
			function data:Open(b) body.Visible = b and true or false; arrow.Text = body.Visible and "v" or ">" end
			return data, frame
		end

		function api:AddSection(name, side)
			if not ctx.tab or ctx.section then return api:AddFolder(name, {open = true}) end
			local tab = ctx.tab
			local parent
			if side == "right" or side == 2 then parent = tab.right
			elseif side == "left" or side == 1 then parent = tab.left
			else parent = tab.flip and tab.right or tab.left; tab.flip = not tab.flip end
			if options.columns == 1 then parent = tab.left end
			local frame = new("Frame", {Name = tostring(name), BackgroundColor3 = T.panel, BackgroundTransparency = 0.12, BorderSizePixel = 0,
				AutomaticSize = AY, Size = UDim2.new(1, 0, 0, 0), LayoutOrder = #tab.sections + 1}, parent)
			stroke(frame, T.stroke)
			new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, frame)
			local head = new("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26), LayoutOrder = 1}, frame)
			new("Frame", {BackgroundColor3 = T.stroke, BorderSizePixel = 0, Position = UDim2.new(0, 0, 1, -1), Size = UDim2.new(1, 0, 0, 1)}, head)
			local sq = new("Frame", {BackgroundColor3 = acc.a, BorderSizePixel = 0, Position = UDim2.new(0, 10, 0.5, -3), Size = UDim2.fromOffset(6, 6)}, head)
			accentBg(sq)
			label(head, {Text = string.upper(tostring(name)), Font = T.bold, TextSize = 11, TextColor3 = T.sub,
				Position = UDim2.fromOffset(24, 0), Size = UDim2.new(1, -30, 1, 0)})
			local body = new("Frame", {BackgroundTransparency = 1, AutomaticSize = AY, Size = UDim2.new(1, 0, 0, 0), LayoutOrder = 2}, frame)
			new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, body)
			pad(body, 0, 4, 0, 4)
			local s = {rows = {}, frame = frame}
			table.insert(tab.sections, s)
			local data = {}
			bind(data, {tab = tab, target = body, section = s, boxed = false, scroll = ctx.scroll})
			return data, frame
		end

		-- ready-made panels -------------------------------------------------------------------------------
		local PRESETS = {
			{"Ember", Color3.fromRGB(255, 90, 54)}, {"Cobalt", Color3.fromRGB(61, 123, 255)}, {"Mint", Color3.fromRGB(47, 211, 154)},
			{"Violet", Color3.fromRGB(139, 108, 255)}, {"Amber", Color3.fromRGB(242, 184, 75)}, {"Rose", Color3.fromRGB(255, 77, 141)},
			{"Cyan", Color3.fromRGB(40, 199, 224)}, {"Ash", Color3.fromRGB(201, 204, 212)},
		}
		function api:AddThemeSettings()
			local hr = holderRow(ctx, "theme presets", 34)
			new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6),
				VerticalAlignment = Enum.VerticalAlignment.Center}, hr)
			for _, p in ipairs(PRESETS) do
				local b = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = p[2], BorderSizePixel = 0,
					Size = UDim2.fromOffset(28, 22)}, hr)
				b.MouseEnter:Connect(function() tween(b, {Size = UDim2.fromOffset(28, 26)}, 0.08) end)
				b.MouseLeave:Connect(function() tween(b, {Size = UDim2.fromOffset(28, 22)}, 0.08) end)
				b.Activated:Connect(function() W:SetAccent(p[2]); W:Notify("Theme", p[1], 1.5) end)
				tip(b, p[1])
			end
			local c1 = api:AddColorPicker("Accent", function(c)
				if acc.two then W:SetGradient(c, acc.b) else W:SetAccent(c) end
			end, {default = acc.a, flag = "Theme/Accent"})
			local c2 = api:AddColorPicker("Second accent", function(c) W:SetGradient(acc.a, c) end,
				{default = acc.b, flag = "Theme/Accent2"})
			api:AddSwitch("Two tone accent", function(on)
				if on then W:SetGradient(acc.a, c2:Get()) else W:SetAccent(acc.a) end
			end, {default = acc.two, flag = "Theme/TwoTone"})
			api:AddSlider("Interface scale", function(v) scale.Scale = v end,
				{min = 0.7, max = 1.3, decimals = 2, default = 1, suffix = "x", flag = "Theme/Scale"})
			return c1
		end

		function api:AddBackgroundSettings()
			api:AddTextBox("Background asset ID", function(t)
				local id = tostring(t):gsub("%s", "")
				W:SetBackground(id ~= "" and id or nil)
			end, {flag = "Background/Id", default = bg.id and tostring(bg.id) or nil, tooltip = "Image ID, rbxassetid:// or a URL"})
			api:AddDropdown("Placement", function(v) W:SetBackgroundOptions({fit = v}) end,
				{items = {"Anchor", "Center", "Cover", "Tile"}, default = bg.fit, flag = "Background/Fit"})
			api:AddSlider("Opacity", function(v) W:SetBackgroundOptions({opacity = v / 100}) end,
				{min = 0, max = 100, default = math.floor(bg.opacity * 100), suffix = "%", flag = "Background/Opacity"})
			api:AddSlider("Scale", function(v) W:SetBackgroundOptions({scale = v}) end,
				{min = 0.4, max = 2, decimals = 1, default = 1, suffix = "x", flag = "Background/Scale"})
		end

		function api:AddWindowSettings()
			local kb = api:AddKeybind("Toggle key", function() end,
				{default = W.ToggleKey, flag = "Window/Key", changed = function(k) if k then W:SetToggleKey(k) end end})
			api:AddSwitch("Open animation", function(v) options.animation = v end, {default = options.animation, flag = "Window/Anim"})
			api:AddSwitch("Show FPS and ping", function(v) options.stats = v; statsFrame.Visible = v end,
				{default = options.stats ~= false, flag = "Window/Stats"})
			api:AddSwitch("Lock position", function(v) W:Lock(v) end, {default = false, flag = "Window/Lock"})
			return kb
		end

		function api:AddConfigs(o)
			o = opt(o)
			local selected
			local nameBox = api:AddTextBox("Config name", function() end, {flag = false})
			local listUi
			listUi = api:AddList("Configs", function(v) selected = v end, {items = W:ListConfigs(), height = 110})
			local function refresh(keep)
				listUi:SetItems(W:ListConfigs())
				if keep then listUi:Set(keep, true) end
			end
			local row = api:AddHorizontalAlignment()
			row:AddButton("Create", function()
				local n = cleanName(nameBox:Get())
				if n == "" then W:Notify("Config", "Enter a name first", 2.5, "warn") return end
				local ok, err = W:SaveConfig(n)
				if ok then selected = n; refresh(n); W:Notify("Config", "Created " .. n, 2.5, "ok")
				else W:Notify("Config", tostring(err), 3, "error") end
			end, {primary = true})
			row:AddButton("Save", function()
				if not selected then W:Notify("Config", "Select a config", 2.5, "warn") return end
				local ok, err = W:SaveConfig(selected)
				if ok then W:Notify("Config", "Saved " .. selected, 2.5, "ok") else W:Notify("Config", tostring(err), 3, "error") end
			end)
			row:AddButton("Load", function()
				if not selected then W:Notify("Config", "Select a config", 2.5, "warn") return end
				local ok, err = W:LoadConfig(selected)
				if ok then W:Notify("Config", "Loaded " .. selected, 2.5, "ok") else W:Notify("Config", tostring(err), 3, "error") end
			end)
			row:AddButton("Delete", function()
				if not selected then return end
				local ok, err = W:DeleteConfig(selected)
				if ok then W:Notify("Config", "Deleted " .. selected, 2.5); selected = nil; refresh()
				else W:Notify("Config", tostring(err), 3, "error") end
			end, {danger = true})
			api:AddSwitch("Autoload selected", function(on)
				if not selected then return end
				W:SetAutoload(on and selected or nil)
			end, {flag = false, tooltip = "Load this config when the script starts"})
			refresh()
			local auto = W:GetAutoload()
			if auto and o.autoload ~= false then
				task.defer(function()
					if table.find(W:ListConfigs(), auto) then
						selected = auto
						listUi:Set(auto, true)
						W:LoadConfig(auto)
						W:Notify("Config", "Autoloaded " .. auto, 2.5, "ok")
					end
				end)
			end
			return {Refresh = refresh}
		end
	end

	-- config io --------------------------------------------------------------------------------------------------------------
	local cfgFolder = options.config_folder or ("Elerium/" .. cleanName(title))
	local function cfgPath(n) return cfgFolder .. "/" .. cleanName(n) .. ".json" end
	function W:ListConfigs()
		local out = {}
		if fsReady() and type(listfiles) == "function" then
			ensureFolder(cfgFolder)
			local ok, files = pcall(listfiles, cfgFolder)
			if ok then
				for _, f in ipairs(files) do
					local n = tostring(f):match("([^/\\]+)%.json$")
					if n then out[#out + 1] = n end
				end
			end
		end
		table.sort(out)
		return out
	end
	function W:SaveConfig(name)
		if not fsReady() then return false, "Executor has no file access" end
		name = cleanName(name)
		if name == "" then return false, "Invalid name" end
		ensureFolder(cfgFolder)
		local data = {}
		for _, k in ipairs(order) do
			local ok, v = pcall(items[k].get)
			if ok and v ~= nil then data[k] = deepEncode(v) end
		end
		local ok, err = pcall(function() writefile(cfgPath(name), HttpService:JSONEncode(data)) end)
		if not ok then return false, tostring(err) end
		return true
	end
	function W:LoadConfig(name)
		if not fsReady() then return false, "Executor has no file access" end
		local path = cfgPath(name)
		if not isfile(path) then return false, "Config not found" end
		local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
		if not ok or type(data) ~= "table" then return false, "Config is corrupted" end
		for _, k in ipairs(order) do
			if data[k] ~= nil then
				local val = deepDecode(data[k])
				if val ~= nil then pcall(items[k].set, val) end
			end
		end
		return true
	end
	function W:DeleteConfig(name)
		if not fsReady() or type(delfile) ~= "function" then return false, "Executor cannot delete files" end
		local path = cfgPath(name)
		if not isfile(path) then return false, "Config not found" end
		local ok, err = pcall(delfile, path)
		if not ok then return false, tostring(err) end
		if W:GetAutoload() == name then W:SetAutoload(nil) end
		return true
	end
	function W:GetAutoload()
		if not fsReady() then return nil end
		local p = cfgFolder .. "/autoload.txt"
		if isfile(p) then
			local ok, s = pcall(readfile, p)
			if ok and s ~= "" then return s end
		end
	end
	function W:SetAutoload(name)
		if not fsReady() then return end
		ensureFolder(cfgFolder)
		local p = cfgFolder .. "/autoload.txt"
		if name then pcall(writefile, p, name)
		elseif isfile(p) and type(delfile) == "function" then pcall(delfile, p) end
	end

	-- mobile open button ---------------------------------------------------------------------------------------------------------
	if options.mobile_button and (UIS.TouchEnabled or options.mobile_button == "always") then
		local ob = new("TextButton", {Name = "Open", Text = "", AutoButtonColor = false, BackgroundColor3 = T.bar, BorderSizePixel = 0,
			Position = UDim2.new(0, 16, 0.5, -22), Size = UDim2.fromOffset(44, 44), ZIndex = 20}, hud)
		stroke(ob, T.stroke2)
		local m = new("Frame", {BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(16, 16), ZIndex = 21}, ob)
		accentGrad(m, 45)
		local moved = false
		ob.InputBegan:Connect(function(input)
			if not isPress(input) then return end
			moved = false
			local sp, si = ob.Position, input.Position
			beginDrag(input, function(p)
				local d = p - si
				if d.Magnitude > 6 then moved = true end
				if moved then
					local s = vp()
					ob.Position = UDim2.new(0, math.clamp(sp.X.Offset + d.X, 0, s.X - 44), 0,
						math.clamp(sp.Y.Offset + d.Y + s.Y / 2, 0, s.Y - 44))
				end
			end)
		end)
		ob.Activated:Connect(function() if not moved then W:Toggle() end end)
	end

	-- lifecycle ------------------------------------------------------------------------------------------------------------------------
	function W:Unload()
		closePopup()
		for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
		table.clear(conns)
		table.clear(keybinds)
		binder = nil
		gui:Destroy()
		hud:Destroy()
		for i, w in ipairs(library.Windows) do if w == W then table.remove(library.Windows, i) break end end
	end
	W.Gui, W.Frame = gui, win
	table.insert(library.Windows, W)

	if options.animation then
		scale.Scale = 0.96
		tween(scale, {Scale = 1}, 0.2, Enum.EasingStyle.Quint)
	end
	return W, win
end

function library:Unload()
	for i = #library.Windows, 1, -1 do library.Windows[i]:Unload() end
end

return library
