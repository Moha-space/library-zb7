local ui_options = {
	main_color = Color3.fromRGB(41, 74, 122),
	min_size = Vector2.new(480, 340),
	toggle_key = Enum.KeyCode.RightShift,
	can_resize = true,
	logo = nil,
	sidebar_width = 130,
	mobile_button = true,
	profile = true,
	effects = true,
}

do
	local parents = {game:GetService("CoreGui")}
	if gethui then
		pcall(function() table.insert(parents, gethui()) end)
	end
	for _, parent in ipairs(parents) do
		for _, name in ipairs({"imgui", "imgui_mobile"}) do
			local old = parent:FindFirstChild(name)
			if old then old:Destroy() end
		end
	end
end

local imgui = Instance.new("ScreenGui")
local prefabs = Instance.new("Frame")
local label = Instance.new("TextLabel")
local window = Instance.new("ImageLabel")
local resizer = Instance.new("Frame")
local bar = Instance.new("Frame")
local toggle = Instance.new("ImageButton")
local base = Instance.new("ImageLabel")
local top = Instance.new("ImageLabel")
local tabs = Instance.new("Frame")
local titleLabel = Instance.new("TextLabel")
local tabSelection = Instance.new("ImageLabel")
local tabButtons = Instance.new("ScrollingFrame")
local uiListLayout = Instance.new("UIListLayout")
local frame = Instance.new("Frame")
local tab = Instance.new("ScrollingFrame")
local uiListLayout2 = Instance.new("UIListLayout")
local textBox = Instance.new("TextBox")
local textBoxRoundify4px = Instance.new("ImageLabel")
local slider = Instance.new("ImageLabel")
local sliderTitle = Instance.new("TextLabel")
local indicator = Instance.new("ImageLabel")
local sliderValue = Instance.new("TextLabel")
local textLabel = Instance.new("TextLabel")
local textLabel2 = Instance.new("TextLabel")
local circle = Instance.new("ImageLabel")
local uiListLayout3 = Instance.new("UIListLayout")
local textButtonRoundify4px = Instance.new("ImageLabel")
local tabButton = Instance.new("TextButton")
local textButtonRoundify4px_2 = Instance.new("ImageLabel")
local folder = Instance.new("ImageLabel")
local button = Instance.new("TextButton")
local textButtonRoundify4px_3 = Instance.new("ImageLabel")
local toggle2 = Instance.new("ImageLabel")
local objects2 = Instance.new("Frame")
local uiListLayout5 = Instance.new("UIListLayout")
local horizontalAlignment = Instance.new("Frame")
local uiListLayout6 = Instance.new("UIListLayout")
local console = Instance.new("ImageLabel")
local scrollingFrame = Instance.new("ScrollingFrame")
local source = Instance.new("TextBox")
local commentsLabel = Instance.new("TextLabel")
local globalsLabel = Instance.new("TextLabel")
local keywordsLabel = Instance.new("TextLabel")
local remoteHighlight = Instance.new("TextLabel")
local stringsLabel = Instance.new("TextLabel")
local tokensLabel = Instance.new("TextLabel")
local numbersLabel = Instance.new("TextLabel")
local infoLabel = Instance.new("TextLabel")
local linesLabel = Instance.new("TextLabel")
local colorPicker = Instance.new("ImageLabel")
local palette = Instance.new("ImageLabel")
local indicator3 = Instance.new("ImageLabel")
local sample = Instance.new("ImageLabel")
local saturation = Instance.new("ImageLabel")
local indicator4 = Instance.new("Frame")
local switchButton = Instance.new("TextButton")
local textButtonRoundify4px_4 = Instance.new("ImageLabel")
local title3Label = Instance.new("TextLabel")
local button2 = Instance.new("TextButton")
local textButtonRoundify4px_5 = Instance.new("ImageLabel")
local dropdownButton = Instance.new("TextButton")
local keybind = Instance.new("ImageLabel")
local title4Label = Instance.new("TextLabel")
local inputButton = Instance.new("TextButton")
local inputRoundify4px = Instance.new("ImageLabel")
local windowsFrame = Instance.new("Frame")
local cloneref = cloneref and cloneref or function(...) return ... end
local CoreGui= cloneref(game:GetService("CoreGui"))

imgui.Name = "imgui"
imgui.ResetOnSpawn = false
imgui.ZIndexBehavior = Enum.ZIndexBehavior.Global
imgui.Parent = gethui and gethui() or (CoreGui or game.Players.LocalPlayer:WaitForChild("PlayerGui"))
prefabs.Name = "Prefabs"
prefabs.Parent = imgui
prefabs.BackgroundColor3 = Color3.new(1, 1, 1)
prefabs.Size = UDim2.new(0, 100, 0, 100)
prefabs.Visible = false

label.Name = "Label"
label.Parent = prefabs
label.BackgroundColor3 = Color3.new(1, 1, 1)
label.BackgroundTransparency = 1
label.Size = UDim2.new(0, 200, 0, 20)
label.Font = Enum.Font.GothamSemibold
label.Text = "Hello, world 123"
label.TextColor3 = Color3.new(1, 1, 1)
label.TextSize = 14
label.TextXAlignment = Enum.TextXAlignment.Left

window.Name = "Window"
window.Parent = prefabs
window.Active = true
window.BackgroundColor3 = Color3.new(1, 1, 1)
window.BackgroundTransparency = 1
window.ClipsDescendants = true
window.Position = UDim2.new(0, 20, 0, 20)
window.Selectable = true
window.Size = UDim2.new(0, 200, 0, 200)
window.Image = "rbxassetid://2851926732"
window.ImageColor3 = Color3.new(0.0823529, 0.0862745, 0.0901961)
window.ScaleType = Enum.ScaleType.Slice
window.SliceCenter = Rect.new(12, 12, 12, 12)

resizer.Name = "Resizer"
resizer.Parent = window
resizer.Active = true
resizer.BackgroundColor3 = Color3.new(1, 1, 1)
resizer.BackgroundTransparency = 1
resizer.BorderSizePixel = 0
resizer.Position = UDim2.new(1, -24, 1, -24)
resizer.Size = UDim2.new(0, 24, 0, 24)
resizer.ZIndex = 6

do
	for _, p in ipairs({{17, 17}, {17, 11}, {11, 17}}) do
		local dot = Instance.new("Frame")
		dot.Name = "Dot"
		dot.BackgroundColor3 = Color3.fromRGB(110, 112, 118)
		dot.BorderSizePixel = 0
		dot.Position = UDim2.new(0, p[1], 0, p[2])
		dot.Size = UDim2.new(0, 3, 0, 3)
		dot.ZIndex = 6
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(1, 0)
		c.Parent = dot
		dot.Parent = resizer
	end
end

bar.Name = "Bar"
bar.Parent = window
bar.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
bar.BorderSizePixel = 0
bar.Position = UDim2.new(0, 0, 0, 5)
bar.Size = UDim2.new(1, 0, 0, 15)

toggle.Name = "Toggle"
toggle.Parent = bar
toggle.BackgroundColor3 = Color3.new(1, 1, 1)
toggle.BackgroundTransparency = 1
toggle.Position = UDim2.new(1, -25, 0, -2)
toggle.Rotation = 90
toggle.Size = UDim2.new(0, 20, 0, 20)
toggle.ZIndex = 5
toggle.Image = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"

base.Name = "Base"
base.Parent = bar
base.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
base.BorderSizePixel = 0
base.Position = UDim2.new(0, 0, 0.800000012, 0)
base.Size = UDim2.new(1, 0, 0, 10)
base.Image = "rbxassetid://2851926732"
base.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
base.ScaleType = Enum.ScaleType.Slice
base.SliceCenter = Rect.new(12, 12, 12, 12)

top.Name = "Top"
top.Parent = bar
top.BackgroundColor3 = Color3.new(1, 1, 1)
top.BackgroundTransparency = 1
top.Position = UDim2.new(0, 0, 0, -5)
top.Size = UDim2.new(1, 0, 0, 10)
top.Image = "rbxassetid://2851926732"
top.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
top.ScaleType = Enum.ScaleType.Slice
top.SliceCenter = Rect.new(12, 12, 12, 12)

tabs.Name = "Tabs"
tabs.Parent = window
tabs.BackgroundColor3 = Color3.new(1, 1, 1)
tabs.BackgroundTransparency = 1
tabs.Position = UDim2.new(0, 152, 0, 34)
tabs.Size = UDim2.new(1, -160, 1, -46)
tabs.ClipsDescendants = true

titleLabel.Name = "Title"
titleLabel.Parent = window
titleLabel.BackgroundColor3 = Color3.new(1, 1, 1)
titleLabel.BackgroundTransparency = 1
titleLabel.Position = UDim2.new(0, 10, 0, 3)
titleLabel.Size = UDim2.new(1, -44, 0, 20)
titleLabel.ZIndex = 3
titleLabel.TextTruncate = Enum.TextTruncate.AtEnd
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Text = "Gamer Time"
titleLabel.TextColor3 = Color3.new(1, 1, 1)
titleLabel.TextSize = 14
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
do
	local logo = Instance.new("ImageLabel")
	logo.Name = "Logo"
	logo.Parent = window
	logo.BackgroundTransparency = 1
	logo.Position = UDim2.new(0, 8, 0, 2)
	logo.Size = UDim2.new(0, 23, 0, 23)
	logo.ScaleType = Enum.ScaleType.Fit
	logo.Visible = false
	logo.ZIndex = 3
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = logo

	local drag = Instance.new("TextButton")
	drag.Name = "DragArea"
	drag.Parent = window
	drag.AutoButtonColor = false
	drag.BackgroundTransparency = 1
	drag.BorderSizePixel = 0
	drag.Position = UDim2.new(0, 0, 0, 0)
	drag.Size = UDim2.new(1, -34, 0, 27)
	drag.Text = ""
	drag.ZIndex = 2
end

tabSelection.Name = "TabSelection"
tabSelection.Parent = window
tabSelection.BackgroundColor3 = Color3.new(1, 1, 1)
tabSelection.BackgroundTransparency = 1
tabSelection.Position = UDim2.new(0, 8, 0, 34)
tabSelection.Size = UDim2.new(0, 130, 1, -46)
tabSelection.Visible = false
tabSelection.Image = "rbxassetid://2851929490"
tabSelection.ImageColor3 = Color3.new(0.145098, 0.14902, 0.156863)
tabSelection.ScaleType = Enum.ScaleType.Slice
tabSelection.SliceCenter = Rect.new(4, 4, 4, 4)

tabButtons.Name = "TabButtons"
tabButtons.Parent = tabSelection
tabButtons.BackgroundColor3 = Color3.new(1, 1, 1)
tabButtons.BackgroundTransparency = 1
tabButtons.BorderSizePixel = 0
tabButtons.Size = UDim2.new(1, 0, 1, 0)
tabButtons.CanvasSize = UDim2.new(0, 0, 0, 0)
tabButtons.AutomaticCanvasSize = Enum.AutomaticSize.Y
tabButtons.ScrollBarThickness = 0
tabButtons.ScrollingDirection = Enum.ScrollingDirection.Y

uiListLayout.Parent = tabButtons
uiListLayout.FillDirection = Enum.FillDirection.Vertical
uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout.Padding = UDim.new(0, 3)

do
	local pad = Instance.new("UIPadding")
	pad.PaddingTop = UDim.new(0, 4)
	pad.PaddingBottom = UDim.new(0, 4)
	pad.PaddingLeft = UDim.new(0, 4)
	pad.PaddingRight = UDim.new(0, 4)
	pad.Parent = tabButtons
end

frame.Parent = tabSelection
frame.BackgroundColor3 = Color3.new(0.12549, 0.227451, 0.372549)
frame.BorderColor3 = Color3.new(0.105882, 0.164706, 0.207843)
frame.BorderSizePixel = 0
frame.Position = UDim2.new(1, 4, 0, 0)
frame.Size = UDim2.new(0, 2, 1, 0)

tab.Name = "Tab"
tab.Parent = prefabs
tab.BackgroundColor3 = Color3.new(1, 1, 1)
tab.BackgroundTransparency = 1
tab.BorderSizePixel = 0
tab.Size = UDim2.new(1, 0, 1, 0)
tab.Visible = false
tab.CanvasSize = UDim2.new(0, 0, 0, 0)
tab.ScrollBarThickness = 4
tab.ScrollBarImageColor3 = Color3.fromRGB(95, 97, 104)
tab.ScrollingDirection = Enum.ScrollingDirection.Y
tab.ScrollingEnabled = true

uiListLayout2.Parent = tab
uiListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout2.Padding = UDim.new(0, 5)

do
	local pad = Instance.new("UIPadding")
	pad.PaddingTop = UDim.new(0, 2)
	pad.PaddingBottom = UDim.new(0, 6)
	pad.PaddingRight = UDim.new(0, 9)
	pad.Parent = tab
end

textBox.Parent = prefabs
textBox.BackgroundColor3 = Color3.new(1, 1, 1)
textBox.BackgroundTransparency = 1
textBox.BorderSizePixel = 0
textBox.Size = UDim2.new(1, 0, 0, 20)
textBox.ZIndex = 2
textBox.Font = Enum.Font.GothamSemibold
textBox.PlaceholderColor3 = Color3.new(0.698039, 0.698039, 0.698039)
textBox.PlaceholderText = "Input Text"
textBox.Text = ""
textBox.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
textBox.TextSize = 14

textBoxRoundify4px.Name = "TextBox_Roundify_4px"
textBoxRoundify4px.Parent = textBox
textBoxRoundify4px.BackgroundColor3 = Color3.new(1, 1, 1)
textBoxRoundify4px.BackgroundTransparency = 1
textBoxRoundify4px.Size = UDim2.new(1, 0, 1, 0)
textBoxRoundify4px.Image = "rbxassetid://2851929490"
textBoxRoundify4px.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
textBoxRoundify4px.ScaleType = Enum.ScaleType.Slice
textBoxRoundify4px.SliceCenter = Rect.new(4, 4, 4, 4)

slider.Name = "Slider"
slider.Parent = prefabs
slider.BackgroundColor3 = Color3.new(1, 1, 1)
slider.BackgroundTransparency = 1
slider.Position = UDim2.new(0, 0, 0.178571433, 0)
slider.Size = UDim2.new(1, 0, 0, 20)
slider.Image = "rbxassetid://2851929490"
slider.ImageColor3 = Color3.new(0.145098, 0.14902, 0.156863)
slider.ScaleType = Enum.ScaleType.Slice
slider.SliceCenter = Rect.new(4, 4, 4, 4)

sliderTitle.Name = "Title"
sliderTitle.Parent = slider
sliderTitle.BackgroundColor3 = Color3.new(1, 1, 1)
sliderTitle.BackgroundTransparency = 1
sliderTitle.Position = UDim2.new(0.5, 0, 0.5, -10)
sliderTitle.Size = UDim2.new(0, 0, 0, 20)
sliderTitle.ZIndex = 2
sliderTitle.Font = Enum.Font.GothamBold
sliderTitle.Text = "Slider"
sliderTitle.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
sliderTitle.TextSize = 14

indicator.Name = "Indicator"
indicator.Parent = slider
indicator.BackgroundColor3 = Color3.new(1, 1, 1)
indicator.BackgroundTransparency = 1
indicator.Size = UDim2.new(0, 0, 0, 20)
indicator.Image = "rbxassetid://2851929490"
indicator.ImageColor3 = Color3.new(0.254902, 0.262745, 0.278431)
indicator.ScaleType = Enum.ScaleType.Slice
indicator.SliceCenter = Rect.new(4, 4, 4, 4)

sliderValue.Name = "Value"
sliderValue.Parent = slider
sliderValue.BackgroundColor3 = Color3.new(1, 1, 1)
sliderValue.BackgroundTransparency = 1
sliderValue.Position = UDim2.new(1, -55, 0.5, -10)
sliderValue.Size = UDim2.new(0, 50, 0, 20)
sliderValue.Font = Enum.Font.GothamBold
sliderValue.Text = "0%"
sliderValue.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
sliderValue.TextSize = 14

textLabel.Parent = slider
textLabel.BackgroundColor3 = Color3.new(1, 1, 1)
textLabel.BackgroundTransparency = 1
textLabel.Position = UDim2.new(1, -20, -0.75, 0)
textLabel.Size = UDim2.new(0, 26, 0, 50)
textLabel.Font = Enum.Font.GothamBold
textLabel.Text = "]"
textLabel.TextColor3 = Color3.new(0.627451, 0.627451, 0.627451)
textLabel.TextSize = 14

textLabel2.Parent = slider
textLabel2.BackgroundColor3 = Color3.new(1, 1, 1)
textLabel2.BackgroundTransparency = 1
textLabel2.Position = UDim2.new(1, -65, -0.75, 0)
textLabel2.Size = UDim2.new(0, 26, 0, 50)
textLabel2.Font = Enum.Font.GothamBold
textLabel2.Text = "["
textLabel2.TextColor3 = Color3.new(0.627451, 0.627451, 0.627451)
textLabel2.TextSize = 14

circle.Name = "Circle"
circle.Parent = prefabs
circle.BackgroundColor3 = Color3.new(1, 1, 1)
circle.BackgroundTransparency = 1
circle.Image = "rbxassetid://266543268"
circle.ImageTransparency = 0.5

uiListLayout3.Parent = prefabs
uiListLayout3.FillDirection = Enum.FillDirection.Horizontal
uiListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout3.Padding = UDim.new(0, 20)

textButtonRoundify4px.Name = "TextButton_Roundify_4px"
textButtonRoundify4px.Parent = dropdown
textButtonRoundify4px.BackgroundColor3 = Color3.new(1, 1, 1)
textButtonRoundify4px.BackgroundTransparency = 1
textButtonRoundify4px.Size = UDim2.new(1, 0, 1, 0)
textButtonRoundify4px.Image = "rbxassetid://2851929490"
textButtonRoundify4px.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
textButtonRoundify4px.ScaleType = Enum.ScaleType.Slice
textButtonRoundify4px.SliceCenter = Rect.new(4, 4, 4, 4)

tabButton.Name = "TabButton"
tabButton.Parent = prefabs
tabButton.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
tabButton.BackgroundTransparency = 1
tabButton.BorderSizePixel = 0
tabButton.Size = UDim2.new(1, 0, 0, 30)
tabButton.ZIndex = 2
tabButton.AutoButtonColor = false
tabButton.Font = Enum.Font.GothamSemibold
tabButton.Text = ""
tabButton.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
tabButton.TextSize = 14

textButtonRoundify4px_2.Name = "TextButton_Roundify_4px"
textButtonRoundify4px_2.Parent = tabButton
textButtonRoundify4px_2.BackgroundColor3 = Color3.new(1, 1, 1)
textButtonRoundify4px_2.BackgroundTransparency = 1
textButtonRoundify4px_2.Size = UDim2.new(1, 0, 1, 0)
textButtonRoundify4px_2.Image = "rbxassetid://2851929490"
textButtonRoundify4px_2.ImageColor3 = Color3.fromRGB(52, 54, 59)
textButtonRoundify4px_2.ImageTransparency = 1
textButtonRoundify4px_2.ScaleType = Enum.ScaleType.Slice
textButtonRoundify4px_2.SliceCenter = Rect.new(4, 4, 4, 4)

do
	local stripe = Instance.new("Frame")
	stripe.Name = "Stripe"
	stripe.Parent = tabButton
	stripe.AnchorPoint = Vector2.new(0, 0.5)
	stripe.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
	stripe.BackgroundTransparency = 1
	stripe.BorderSizePixel = 0
	stripe.Position = UDim2.new(0, 4, 0.5, 0)
	stripe.Size = UDim2.new(0, 3, 0, 0)
	stripe.ZIndex = 3
	local sc = Instance.new("UICorner")
	sc.CornerRadius = UDim.new(1, 0)
	sc.Parent = stripe

	local icon = Instance.new("ImageLabel")
	icon.Name = "Icon"
	icon.Parent = tabButton
	icon.BackgroundTransparency = 1
	icon.ImageColor3 = Color3.fromRGB(160, 162, 168)
	icon.Position = UDim2.new(0, 14, 0.5, -8)
	icon.Size = UDim2.new(0, 16, 0, 16)
	icon.Visible = false
	icon.ZIndex = 3

	local name = Instance.new("TextLabel")
	name.Name = "Label"
	name.Parent = tabButton
	name.BackgroundTransparency = 1
	name.Position = UDim2.new(0, 14, 0, 0)
	name.Size = UDim2.new(1, -18, 1, 0)
	name.ZIndex = 3
	name.Font = Enum.Font.GothamSemibold
	name.Text = "Test tab"
	name.TextColor3 = Color3.fromRGB(160, 162, 168)
	name.TextSize = 14
	name.TextXAlignment = Enum.TextXAlignment.Left
	name.TextTruncate = Enum.TextTruncate.AtEnd
end

folder.Name = "Folder"
folder.Parent = prefabs
folder.BackgroundColor3 = Color3.new(1, 1, 1)
folder.BackgroundTransparency = 1
folder.Position = UDim2.new(0, 0, 0, 50)
folder.Size = UDim2.new(1, 0, 0, 20)
folder.Image = "rbxassetid://2851929490"
folder.ImageColor3 = Color3.new(0.0823529, 0.0862745, 0.0901961)
folder.ScaleType = Enum.ScaleType.Slice
folder.SliceCenter = Rect.new(4, 4, 4, 4)

button.Name = "Button"
button.Parent = folder
button.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
button.BackgroundTransparency = 1
button.BorderSizePixel = 0
button.Size = UDim2.new(1, 0, 0, 20)
button.ZIndex = 2
button.Font = Enum.Font.GothamSemibold
button.Text = "      Folder"
button.TextColor3 = Color3.new(1, 1, 1)
button.TextSize = 14
button.TextXAlignment = Enum.TextXAlignment.Left

textButtonRoundify4px_3.Name = "TextButton_Roundify_4px"
textButtonRoundify4px_3.Parent = button
textButtonRoundify4px_3.BackgroundColor3 = Color3.new(1, 1, 1)
textButtonRoundify4px_3.BackgroundTransparency = 1
textButtonRoundify4px_3.Size = UDim2.new(1, 0, 1, 0)
textButtonRoundify4px_3.Image = "rbxassetid://2851929490"
textButtonRoundify4px_3.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
textButtonRoundify4px_3.ScaleType = Enum.ScaleType.Slice
textButtonRoundify4px_3.SliceCenter = Rect.new(4, 4, 4, 4)

toggle2.Name = "Toggle"
toggle2.Parent = button
toggle2.BackgroundColor3 = Color3.new(1, 1, 1)
toggle2.BackgroundTransparency = 1
toggle2.Position = UDim2.new(0, 5, 0, 0)
toggle2.Size = UDim2.new(0, 20, 0, 20)
toggle2.Image = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"

objects2.Name = "Objects"
objects2.Parent = folder
objects2.BackgroundColor3 = Color3.new(1, 1, 1)
objects2.BackgroundTransparency = 1
objects2.Position = UDim2.new(0, 10, 0, 25)
objects2.Size = UDim2.new(1, -10, 1, -25)
objects2.Visible = false

uiListLayout5.Parent = objects2
uiListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout5.Padding = UDim.new(0, 5)

horizontalAlignment.Name = "HorizontalAlignment"
horizontalAlignment.Parent = prefabs
horizontalAlignment.BackgroundColor3 = Color3.new(1, 1, 1)
horizontalAlignment.BackgroundTransparency = 1
horizontalAlignment.Size = UDim2.new(1, 0, 0, 20)

uiListLayout6.Parent = horizontalAlignment
uiListLayout6.FillDirection = Enum.FillDirection.Horizontal
uiListLayout6.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout6.Padding = UDim.new(0, 5)

console.Name = "Console"
console.Parent = prefabs
console.BackgroundColor3 = Color3.new(1, 1, 1)
console.BackgroundTransparency = 1
console.Size = UDim2.new(1, 0, 0, 200)
console.Image = "rbxassetid://2851928141"
console.ImageColor3 = Color3.new(0.129412, 0.133333, 0.141176)
console.ScaleType = Enum.ScaleType.Slice
console.SliceCenter = Rect.new(8, 8, 8, 8)

scrollingFrame.Parent = console
scrollingFrame.BackgroundColor3 = Color3.new(1, 1, 1)
scrollingFrame.BackgroundTransparency = 1
scrollingFrame.BorderSizePixel = 0
scrollingFrame.Size = UDim2.new(1, 0, 1, 1)
scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
scrollingFrame.ScrollBarThickness = 4

source.Name = "Source"
source.Parent = scrollingFrame
source.BackgroundColor3 = Color3.new(1, 1, 1)
source.BackgroundTransparency = 1
source.Position = UDim2.new(0, 40, 0, 0)
source.Size = UDim2.new(1, -40, 0, 10000)
source.ZIndex = 3
source.ClearTextOnFocus = false
source.Font = Enum.Font.Code
source.MultiLine = true
source.PlaceholderColor3 = Color3.new(0.8, 0.8, 0.8)
source.Text = ""
source.TextColor3 = Color3.new(1, 1, 1)
source.TextSize = 15
source.TextStrokeColor3 = Color3.new(1, 1, 1)
source.TextWrapped = true
source.TextXAlignment = Enum.TextXAlignment.Left
source.TextYAlignment = Enum.TextYAlignment.Top

commentsLabel.Name = "Comments"
commentsLabel.Parent = source
commentsLabel.BackgroundColor3 = Color3.new(1, 1, 1)
commentsLabel.BackgroundTransparency = 1
commentsLabel.Size = UDim2.new(1, 0, 1, 0)
commentsLabel.ZIndex = 5
commentsLabel.Font = Enum.Font.Code
commentsLabel.Text = ""
commentsLabel.TextColor3 = Color3.new(0.231373, 0.784314, 0.231373)
commentsLabel.TextSize = 15
commentsLabel.TextXAlignment = Enum.TextXAlignment.Left
commentsLabel.TextYAlignment = Enum.TextYAlignment.Top

globalsLabel.Name = "Globals"
globalsLabel.Parent = source
globalsLabel.BackgroundColor3 = Color3.new(1, 1, 1)
globalsLabel.BackgroundTransparency = 1
globalsLabel.Size = UDim2.new(1, 0, 1, 0)
globalsLabel.ZIndex = 5
globalsLabel.Font = Enum.Font.Code
globalsLabel.Text = ""
globalsLabel.TextColor3 = Color3.new(0.517647, 0.839216, 0.968628)
globalsLabel.TextSize = 15
globalsLabel.TextXAlignment = Enum.TextXAlignment.Left
globalsLabel.TextYAlignment = Enum.TextYAlignment.Top

keywordsLabel.Name = "Keywords"
keywordsLabel.Parent = source
keywordsLabel.BackgroundColor3 = Color3.new(1, 1, 1)
keywordsLabel.BackgroundTransparency = 1
keywordsLabel.Size = UDim2.new(1, 0, 1, 0)
keywordsLabel.ZIndex = 5
keywordsLabel.Font = Enum.Font.Code
keywordsLabel.Text = ""
keywordsLabel.TextColor3 = Color3.new(0.972549, 0.427451, 0.486275)
keywordsLabel.TextSize = 15
keywordsLabel.TextXAlignment = Enum.TextXAlignment.Left
keywordsLabel.TextYAlignment = Enum.TextYAlignment.Top

remoteHighlight.Name = "RemoteHighlight"
remoteHighlight.Parent = source
remoteHighlight.BackgroundColor3 = Color3.new(1, 1, 1)
remoteHighlight.BackgroundTransparency = 1
remoteHighlight.Size = UDim2.new(1, 0, 1, 0)
remoteHighlight.ZIndex = 5
remoteHighlight.Font = Enum.Font.Code
remoteHighlight.Text = ""
remoteHighlight.TextColor3 = Color3.new(0, 0.568627, 1)
remoteHighlight.TextSize = 15
remoteHighlight.TextXAlignment = Enum.TextXAlignment.Left
remoteHighlight.TextYAlignment = Enum.TextYAlignment.Top

stringsLabel.Name = "Strings"
stringsLabel.Parent = source
stringsLabel.BackgroundColor3 = Color3.new(1, 1, 1)
stringsLabel.BackgroundTransparency = 1
stringsLabel.Size = UDim2.new(1, 0, 1, 0)
stringsLabel.ZIndex = 5
stringsLabel.Font = Enum.Font.Code
stringsLabel.Text = ""
stringsLabel.TextColor3 = Color3.new(0.678431, 0.945098, 0.584314)
stringsLabel.TextSize = 15
stringsLabel.TextXAlignment = Enum.TextXAlignment.Left
stringsLabel.TextYAlignment = Enum.TextYAlignment.Top

tokensLabel.Name = "Tokens"
tokensLabel.Parent = source
tokensLabel.BackgroundColor3 = Color3.new(1, 1, 1)
tokensLabel.BackgroundTransparency = 1
tokensLabel.Size = UDim2.new(1, 0, 1, 0)
tokensLabel.ZIndex = 5
tokensLabel.Font = Enum.Font.Code
tokensLabel.Text = ""
tokensLabel.TextColor3 = Color3.new(1, 1, 1)
tokensLabel.TextSize = 15
tokensLabel.TextXAlignment = Enum.TextXAlignment.Left
tokensLabel.TextYAlignment = Enum.TextYAlignment.Top

numbersLabel.Name = "Numbers"
numbersLabel.Parent = source
numbersLabel.BackgroundColor3 = Color3.new(1, 1, 1)
numbersLabel.BackgroundTransparency = 1
numbersLabel.Size = UDim2.new(1, 0, 1, 0)
numbersLabel.ZIndex = 4
numbersLabel.Font = Enum.Font.Code
numbersLabel.Text = ""
numbersLabel.TextColor3 = Color3.new(1, 0.776471, 0)
numbersLabel.TextSize = 15
numbersLabel.TextXAlignment = Enum.TextXAlignment.Left
numbersLabel.TextYAlignment = Enum.TextYAlignment.Top

infoLabel.Name = "Info"
infoLabel.Parent = source
infoLabel.BackgroundColor3 = Color3.new(1, 1, 1)
infoLabel.BackgroundTransparency = 1
infoLabel.Size = UDim2.new(1, 0, 1, 0)
infoLabel.ZIndex = 5
infoLabel.Font = Enum.Font.Code
infoLabel.Text = ""
infoLabel.TextColor3 = Color3.new(0, 0.635294, 1)
infoLabel.TextSize = 15
infoLabel.TextXAlignment = Enum.TextXAlignment.Left
infoLabel.TextYAlignment = Enum.TextYAlignment.Top

linesLabel.Name = "Lines"
linesLabel.Parent = scrollingFrame
linesLabel.BackgroundColor3 = Color3.new(1, 1, 1)
linesLabel.BackgroundTransparency = 1
linesLabel.BorderSizePixel = 0
linesLabel.Size = UDim2.new(0, 40, 0, 10000)
linesLabel.ZIndex = 4
linesLabel.Font = Enum.Font.Code
linesLabel.Text = "1\n"
linesLabel.TextColor3 = Color3.new(1, 1, 1)
linesLabel.TextSize = 15
linesLabel.TextWrapped = true
linesLabel.TextYAlignment = Enum.TextYAlignment.Top

colorPicker.Name = "ColorPicker"
colorPicker.Parent = prefabs
colorPicker.BackgroundColor3 = Color3.new(1, 1, 1)
colorPicker.BackgroundTransparency = 1
colorPicker.Size = UDim2.new(0, 180, 0, 110)
colorPicker.Image = "rbxassetid://2851929490"
colorPicker.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
colorPicker.ScaleType = Enum.ScaleType.Slice
colorPicker.SliceCenter = Rect.new(4, 4, 4, 4)

palette.Name = "Palette"
palette.Parent = colorPicker
palette.BackgroundColor3 = Color3.new(1, 1, 1)
palette.BackgroundTransparency = 1
palette.Position = UDim2.new(0.0500000007, 0, 0.0500000007, 0)
palette.Size = UDim2.new(0, 100, 0, 100)
palette.Image = "rbxassetid://698052001"
palette.ScaleType = Enum.ScaleType.Slice
palette.SliceCenter = Rect.new(4, 4, 4, 4)

indicator3.Name = "Indicator"
indicator3.Parent = palette
indicator3.BackgroundColor3 = Color3.new(1, 1, 1)
indicator3.BackgroundTransparency = 1
indicator3.Size = UDim2.new(0, 5, 0, 5)
indicator3.ZIndex = 2
indicator3.Image = "rbxassetid://2851926732"
indicator3.ImageColor3 = Color3.new(0, 0, 0)
indicator3.ScaleType = Enum.ScaleType.Slice
indicator3.SliceCenter = Rect.new(12, 12, 12, 12)

sample.Name = "Sample"
sample.Parent = colorPicker
sample.BackgroundColor3 = Color3.new(1, 1, 1)
sample.BackgroundTransparency = 1
sample.Position = UDim2.new(0.800000012, 0, 0.0500000007, 0)
sample.Size = UDim2.new(0, 25, 0, 25)
sample.Image = "rbxassetid://2851929490"
sample.ScaleType = Enum.ScaleType.Slice
sample.SliceCenter = Rect.new(4, 4, 4, 4)

saturation.Name = "Saturation"
saturation.Parent = colorPicker
saturation.BackgroundColor3 = Color3.new(1, 1, 1)
saturation.Position = UDim2.new(0.649999976, 0, 0.0500000007, 0)
saturation.Size = UDim2.new(0, 15, 0, 100)
saturation.Image = "rbxassetid://3641079629"

indicator4.Name = "Indicator"
indicator4.Parent = saturation
indicator4.BackgroundColor3 = Color3.new(1, 1, 1)
indicator4.BorderSizePixel = 0
indicator4.Size = UDim2.new(0, 20, 0, 2)
indicator4.ZIndex = 2

switchButton.Name = "Switch"
switchButton.Parent = prefabs
switchButton.BackgroundColor3 = Color3.new(1, 1, 1)
switchButton.BackgroundTransparency = 1
switchButton.BorderSizePixel = 0
switchButton.Position = UDim2.new(0.229411766, 0, 0.20714286, 0)
switchButton.Size = UDim2.new(0, 20, 0, 20)
switchButton.ZIndex = 2
switchButton.Font = Enum.Font.SourceSans
switchButton.Text = ""
switchButton.TextColor3 = Color3.new(1, 1, 1)
switchButton.TextSize = 18

textButtonRoundify4px_4.Name = "TextButton_Roundify_4px"
textButtonRoundify4px_4.Parent = switchButton
textButtonRoundify4px_4.BackgroundColor3 = Color3.new(1, 1, 1)
textButtonRoundify4px_4.BackgroundTransparency = 1
textButtonRoundify4px_4.Size = UDim2.new(1, 0, 1, 0)
textButtonRoundify4px_4.Image = "rbxassetid://2851929490"
textButtonRoundify4px_4.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
textButtonRoundify4px_4.ImageTransparency = 0.5
textButtonRoundify4px_4.ScaleType = Enum.ScaleType.Slice
textButtonRoundify4px_4.SliceCenter = Rect.new(4, 4, 4, 4)

title3Label.Name = "Title"
title3Label.Parent = switchButton
title3Label.BackgroundColor3 = Color3.new(1, 1, 1)
title3Label.BackgroundTransparency = 1
title3Label.Position = UDim2.new(1.20000005, 0, 0, 0)
title3Label.Size = UDim2.new(0, 20, 0, 20)
title3Label.Font = Enum.Font.GothamSemibold
title3Label.Text = "Switch"
title3Label.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
title3Label.TextSize = 14
title3Label.TextXAlignment = Enum.TextXAlignment.Left

button2.Name = "Button"
button2.Parent = prefabs
button2.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
button2.BackgroundTransparency = 1
button2.BorderSizePixel = 0
button2.Size = UDim2.new(0, 91, 0, 20)
button2.ZIndex = 2
button2.Font = Enum.Font.GothamSemibold
button2.TextColor3 = Color3.new(1, 1, 1)
button2.TextSize = 14

textButtonRoundify4px_5.Name = "TextButton_Roundify_4px"
textButtonRoundify4px_5.Parent = button2
textButtonRoundify4px_5.BackgroundColor3 = Color3.new(1, 1, 1)
textButtonRoundify4px_5.BackgroundTransparency = 1
textButtonRoundify4px_5.Size = UDim2.new(1, 0, 1, 0)
textButtonRoundify4px_5.Image = "rbxassetid://2851929490"
textButtonRoundify4px_5.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
textButtonRoundify4px_5.ScaleType = Enum.ScaleType.Slice
textButtonRoundify4px_5.SliceCenter = Rect.new(4, 4, 4, 4)

dropdownButton.Name = "DropdownButton"
dropdownButton.Parent = prefabs
dropdownButton.BackgroundColor3 = Color3.new(0.129412, 0.133333, 0.141176)
dropdownButton.BorderSizePixel = 0
dropdownButton.Size = UDim2.new(1, 0, 0, 20)
dropdownButton.ZIndex = 3
dropdownButton.Font = Enum.Font.GothamBold
dropdownButton.Text = "      Button"
dropdownButton.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
dropdownButton.TextSize = 14
dropdownButton.TextXAlignment = Enum.TextXAlignment.Left

keybind.Name = "Keybind"
keybind.Parent = prefabs
keybind.BackgroundColor3 = Color3.new(1, 1, 1)
keybind.BackgroundTransparency = 1
keybind.Size = UDim2.new(0, 200, 0, 20)
keybind.Image = "rbxassetid://2851929490"
keybind.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
keybind.ScaleType = Enum.ScaleType.Slice
keybind.SliceCenter = Rect.new(4, 4, 4, 4)

title4Label.Name = "Title"
title4Label.Parent = keybind
title4Label.BackgroundColor3 = Color3.new(1, 1, 1)
title4Label.BackgroundTransparency = 1
title4Label.Size = UDim2.new(0, 0, 1, 0)
title4Label.Font = Enum.Font.GothamBold
title4Label.Text = "Keybind"
title4Label.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
title4Label.TextSize = 14
title4Label.TextXAlignment = Enum.TextXAlignment.Left

inputButton.Name = "Input"
inputButton.Parent = keybind
inputButton.BackgroundColor3 = Color3.new(1, 1, 1)
inputButton.BackgroundTransparency = 1
inputButton.BorderSizePixel = 0
inputButton.Position = UDim2.new(1, -85, 0, 2)
inputButton.Size = UDim2.new(0, 80, 1, -4)
inputButton.ZIndex = 2
inputButton.Font = Enum.Font.GothamSemibold
inputButton.Text = "RShift"
inputButton.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
inputButton.TextSize = 12
inputButton.TextWrapped = true

inputRoundify4px.Name = "Input_Roundify_4px"
inputRoundify4px.Parent = inputButton
inputRoundify4px.BackgroundColor3 = Color3.new(1, 1, 1)
inputRoundify4px.BackgroundTransparency = 1
inputRoundify4px.Size = UDim2.new(1, 0, 1, 0)
inputRoundify4px.Image = "rbxassetid://2851929490"
inputRoundify4px.ImageColor3 = Color3.new(0.290196, 0.294118, 0.313726)
inputRoundify4px.ScaleType = Enum.ScaleType.Slice
inputRoundify4px.SliceCenter = Rect.new(4, 4, 4, 4)

windowsFrame.Name = "Windows"
windowsFrame.Parent = imgui
windowsFrame.BackgroundColor3 = Color3.new(1, 1, 1)
windowsFrame.BackgroundTransparency = 1
windowsFrame.Position = UDim2.new(0, 20, 0, 20)
windowsFrame.Size = UDim2.new(1, 20, 1, -20)

local root = imgui

local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local ps = game:GetService("Players")

local p = ps.LocalPlayer
local mouse = p:GetMouse()
local GuiService = game:GetService("GuiService")

local Prefabs = prefabs
local Windows = windowsFrame

local checks = {
	["binding"] = false,
}

UIS.InputBegan:Connect(function(input, gameProcessed)
	if input.KeyCode == ((typeof(ui_options.toggle_key) == "EnumItem") and ui_options.toggle_key or Enum.KeyCode.RightShift) then
		if root then
			if not checks.binding and root.Enabled ~= nil then
				root.Enabled = not root.Enabled
			end
		end
	end
end)

local function Resize(part, new, _delay)
	_delay = _delay or 0.5
	local tweenInfo = TweenInfo.new(_delay, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local tween = TweenService:Create(part, tweenInfo, new)
	tween:Play()
end

local function rgbtohsv(r, g, b)
	r, g, b = r / 255, g / 255, b / 255
	local max, min = math.max(r, g, b), math.min(r, g, b)
	local h, s, v
	v = max

	local d = max - min
	if max == 0 then
		s = 0
	else
		s = d / max
	end

	if max == min then
		h = 0
	else
		if max == r then
			h = (g - b) / d
			if g < b then
				h = h + 6
			end
		elseif max == g then
			h = (b - r) / d + 2
		elseif max == b then
			h = (r - g) / d + 4
		end
		h = h / 6
	end

	return h, s, v
end

local function hasprop(object, prop)
	local a, b = pcall(function()
		return object[tostring(prop)]
	end)
	if a then
		return b
	end
end

local function gNameLen(obj)
	return obj.TextBounds.X + 15
end

local last_pointer = UIS:GetMouseLocation()
do
	local function track(input)
		local t = input.UserInputType
		if t == Enum.UserInputType.MouseMovement or t == Enum.UserInputType.Touch or t == Enum.UserInputType.MouseButton1 then
			last_pointer = Vector2.new(input.Position.X, input.Position.Y)
		end
	end
	UIS.InputBegan:Connect(track)
	UIS.InputChanged:Connect(track)
end

local function gMouse()
	return last_pointer - GuiService:GetGuiInset()
end

local icons = {}

local function to_asset(id)
	if typeof(id) == "number" then
		return "rbxassetid://" .. id
	end
	id = tostring(id)
	if icons[id] then
		return to_asset(icons[id])
	end
	if tonumber(id) then
		return "rbxassetid://" .. id
	end
	return id
end

local function ripple(button, x, y)
	spawn(function()
		button.ClipsDescendants = true

		local circle = prefabs:FindFirstChild("Circle"):Clone()

		circle.Parent = button
		circle.ZIndex = 1000

		local new_x = x - circle.AbsolutePosition.X
		local new_y = y - circle.AbsolutePosition.Y
		circle.Position = UDim2.new(0, new_x, 0, new_y)

		local size = 0
		if button.AbsoluteSize.X > button.AbsoluteSize.Y then
			size = button.AbsoluteSize.X * 1.5
		elseif button.AbsoluteSize.X < button.AbsoluteSize.Y then
			size = button.AbsoluteSize.Y * 1.5
		elseif button.AbsoluteSize.X == button.AbsoluteSize.Y then
			size = button.AbsoluteSize.X * 1.5
		end

		circle:TweenSizeAndPosition(UDim2.new(0, size, 0, size), UDim2.new(0.5, -size / 2, 0.5, -size / 2), "Out", "Quad", 0.5, false, nil)
		Resize(circle, {ImageTransparency = 1}, 0.5)

		wait(0.5)
		circle:Destroy()
	end)
end

local theme = {
	bg = Color3.fromRGB(12, 13, 18),
	header = Color3.fromRGB(17, 18, 26),
	panel = Color3.fromRGB(16, 17, 24),
	folder = Color3.fromRGB(20, 22, 31),
	element = Color3.fromRGB(24, 26, 37),
	element_hover = Color3.fromRGB(33, 36, 51),
	off = Color3.fromRGB(46, 49, 68),
	stroke = Color3.fromRGB(38, 41, 58),
	text = Color3.fromRGB(235, 237, 245),
	subtext = Color3.fromRGB(150, 155, 175),
}

local function make(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do
		o[k] = v
	end
	if parent then
		o.Parent = parent
	end
	return o
end

local function round(obj, px)
	return make("UICorner", {CornerRadius = UDim.new(0, px or 8)}, obj)
end

local function circle(obj)
	return make("UICorner", {CornerRadius = UDim.new(1, 0)}, obj)
end

local function outline(obj, color, thickness, transparency)
	return make("UIStroke", {
		Color = color or theme.stroke,
		Thickness = thickness or 1,
		Transparency = transparency or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, obj)
end

local function lighten(c, a)
	return c:Lerp(Color3.new(1, 1, 1), a)
end

local function darken(c, a)
	return c:Lerp(Color3.new(0, 0, 0), a)
end

local function chevron(parent, size, color, thickness)
	size = size or 16
	thickness = thickness or 2
	local holder = make("Frame", {Name = "Chevron", BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, size, 0, size), ZIndex = 7}, parent)
	local legW = size * 0.42
	local left = make("Frame", {Name = "Left", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = color,
		BorderSizePixel = 0, Position = UDim2.new(0.5, -legW * 0.38, 0.5, -1), Size = UDim2.new(0, legW, 0, thickness),
		Rotation = 45, ZIndex = 8}, holder)
	local right = make("Frame", {Name = "Right", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = color,
		BorderSizePixel = 0, Position = UDim2.new(0.5, legW * 0.38, 0.5, -1), Size = UDim2.new(0, legW, 0, thickness),
		Rotation = -45, ZIndex = 8}, holder)
	round(left, thickness)
	round(right, thickness)
	return holder, left, right
end

local function checkmark(parent, size, color, thickness)
	size = size or 14
	thickness = thickness or 2
	local holder = make("Frame", {Name = "Check", BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, size, 0, size), ZIndex = 8}, parent)
	local short = make("Frame", {Name = "Short", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = color,
		BorderSizePixel = 0, Position = UDim2.new(0.32, 0, 0.56, 0), Size = UDim2.new(0, size * 0.34, 0, thickness),
		Rotation = 45, ZIndex = 9}, holder)
	local long = make("Frame", {Name = "Long", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = color,
		BorderSizePixel = 0, Position = UDim2.new(0.58, 0, 0.42, 0), Size = UDim2.new(0, size * 0.62, 0, thickness),
		Rotation = -45, ZIndex = 9}, holder)
	round(short, thickness)
	round(long, thickness)
	return holder
end

local tooltip_gui = make("Frame", {Name = "Tooltip", BackgroundColor3 = theme.panel, BorderSizePixel = 0,
	AutomaticSize = Enum.AutomaticSize.XY, Visible = false, ZIndex = 5000}, imgui)
round(tooltip_gui, 6)
outline(tooltip_gui, theme.stroke, 1, 0)
local tooltip_label = make("TextLabel", {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY,
	Font = Enum.Font.GothamMedium, Text = "", TextColor3 = theme.text, TextSize = 12, ZIndex = 5001}, tooltip_gui)
make("UIPadding", {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8),
	PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5)}, tooltip_label)

local function attach_tooltip(object, text)
	if typeof(object) ~= "Instance" then return end
	text = tostring(text or "")
	object.MouseEnter:Connect(function()
		tooltip_label.Text = text
		tooltip_gui.Visible = true
	end)
	object.MouseMoved:Connect(function(x, y)
		tooltip_gui.Position = UDim2.new(0, x + 16, 0, y + 16)
	end)
	object.MouseLeave:Connect(function()
		tooltip_gui.Visible = false
	end)
end

do

	window.Image = ""
	window.BackgroundTransparency = 0
	window.BackgroundColor3 = theme.bg
	round(window, 10)
	local border = outline(window, theme.stroke, 1.5, 0.3)
	border.Name = "Border"

	bar.Position = UDim2.new(0, 0, 0, 0)
	bar.Size = UDim2.new(1, 0, 0, 46)
	bar.BackgroundColor3 = theme.header
	round(bar, 10)
	base.Visible = false
	top.Visible = false
	make("Frame", {Name = "Filler", BackgroundColor3 = theme.header, BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 1, -12), Size = UDim2.new(1, 0, 0, 12)}, bar)
	local line = make("Frame", {Name = "Line", BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 1, -1), Size = UDim2.new(1, 0, 0, 1), ZIndex = 2}, bar)
	make("UIGradient", {Name = "G", Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.2),
		NumberSequenceKeypoint.new(0.85, 0.2), NumberSequenceKeypoint.new(1, 1)})}, line)
	make("Frame", {Name = "FX", BackgroundTransparency = 1, ClipsDescendants = true,
		Size = UDim2.new(1, 0, 1, 0), ZIndex = 2}, bar)

	toggle.Position = UDim2.new(1, -38, 0.5, -13)
	toggle.Size = UDim2.new(0, 26, 0, 26)
	toggle.ZIndex = 8
	toggle.BackgroundTransparency = 0.9
	toggle.ImageColor3 = theme.subtext
	round(toggle, 7)

	titleLabel.Position = UDim2.new(0, 14, 0, 0)
	titleLabel.Size = UDim2.new(0, 120, 0, 46)
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 17
	titleLabel.ZIndex = 5

	local logo = window:FindFirstChild("Logo")
	logo.Position = UDim2.new(0, 12, 0, 9)
	logo.Size = UDim2.new(0, 28, 0, 28)
	logo.ZIndex = 5
	local ring = outline(logo, theme.stroke, 1.5, 0)
	ring.Name = "Ring"
	window:FindFirstChild("DragArea").Size = UDim2.new(1, -48, 0, 46)

	tabSelection.Image = ""
	tabSelection.BackgroundTransparency = 0
	tabSelection.BackgroundColor3 = theme.panel
	tabSelection.ZIndex = 2
	round(tabSelection, 8)
	outline(tabSelection, theme.stroke, 1, 0)
	frame.Visible = false
	tabButtons.ZIndex = 3
	tabButtons.Size = UDim2.new(1, 0, 1, -54)

	local profile = make("Frame", {Name = "Profile", BackgroundColor3 = theme.element, BorderSizePixel = 0,
		Position = UDim2.new(0, 6, 1, -50), Size = UDim2.new(1, -12, 0, 44), ZIndex = 3}, tabSelection)
	round(profile, 8)
	outline(profile, theme.stroke, 1, 0)
	local avatar = make("ImageLabel", {Name = "Avatar", BackgroundColor3 = theme.off, BorderSizePixel = 0,
		Position = UDim2.new(0, 7, 0.5, -15), Size = UDim2.new(0, 30, 0, 30), ZIndex = 4,
		Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(p and p.UserId or 1) .. "&w=150&h=150"}, profile)
	circle(avatar)
	make("TextLabel", {Name = "DisplayName", BackgroundTransparency = 1, Position = UDim2.new(0, 44, 0, 6),
		Size = UDim2.new(1, -50, 0, 16), Font = Enum.Font.GothamBold, Text = tostring(p and p.DisplayName or "Player"),
		TextColor3 = theme.text, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 4}, profile)
	make("TextLabel", {Name = "UserName", BackgroundTransparency = 1, Position = UDim2.new(0, 44, 0, 22),
		Size = UDim2.new(1, -50, 0, 14), Font = Enum.Font.GothamMedium, Text = "@" .. tostring(p and p.Name or "player"),
		TextColor3 = theme.subtext, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 4}, profile)

	local content = make("Frame", {Name = "ContentBG", BackgroundColor3 = theme.panel, BorderSizePixel = 0,
		Position = UDim2.new(0, 152, 0, 54), Size = UDim2.new(1, -160, 1, -64), ZIndex = 2}, window)
	round(content, 8)
	outline(content, theme.stroke, 1, 0)
	make("TextLabel", {Name = "TabTitle", BackgroundTransparency = 1, Position = UDim2.new(0, 16, 0, 8),
		Size = UDim2.new(1, -32, 0, 24), Font = Enum.Font.GothamBold, Text = "", TextColor3 = theme.text,
		TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3}, content)
	make("Frame", {Name = "TitleLine", BackgroundColor3 = theme.stroke, BorderSizePixel = 0,
		Position = UDim2.new(0, 14, 0, 38), Size = UDim2.new(1, -28, 0, 1), ZIndex = 3}, content)
	tabs.ZIndex = 3

	tab.ZIndex = 4
	tab.ScrollBarThickness = 3
	tab.ScrollBarImageColor3 = Color3.fromRGB(80, 86, 112)
	uiListLayout2.Padding = UDim.new(0, 8)
	tab:FindFirstChildOfClass("UIPadding").PaddingTop = UDim.new(0, 0)
	tab:FindFirstChildOfClass("UIPadding").PaddingRight = UDim.new(0, 10)

	tabButton.Size = UDim2.new(1, 0, 0, 36)
	tabButton.ZIndex = 4
	textButtonRoundify4px_2.Image = ""
	textButtonRoundify4px_2.BackgroundTransparency = 1
	textButtonRoundify4px_2.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
	textButtonRoundify4px_2.ZIndex = 4
	round(textButtonRoundify4px_2, 8)
	tabButton:FindFirstChild("Stripe").ZIndex = 5
	tabButton:FindFirstChild("Icon").ZIndex = 5
	tabButton:FindFirstChild("Label").ZIndex = 5

	console.ImageColor3 = Color3.fromRGB(10, 11, 15)
	colorPicker.ImageColor3 = theme.element
end
local mobile_set_logo = function() end

do
	if UIS.TouchEnabled and ui_options.mobile_button ~= false then
		local gui = Instance.new("ScreenGui")
		gui.Name = "imgui_mobile"
		gui.ResetOnSpawn = false
		gui.DisplayOrder = 1000
		gui.Parent = imgui.Parent

		local btn = Instance.new("TextButton")
		btn.Name = "OpenClose"
		btn.Parent = gui
		btn.AutoButtonColor = false
		btn.BackgroundColor3 = ui_options.main_color
		btn.BorderSizePixel = 0
		btn.Position = UDim2.new(0, 12, 0.5, -22)
		btn.Size = UDim2.new(0, 44, 0, 44)
		btn.Font = Enum.Font.GothamBold
		btn.Text = "UI"
		btn.TextColor3 = Color3.new(1, 1, 1)
		btn.TextSize = 15

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(1, 0)
		corner.Parent = btn

		local img = Instance.new("ImageLabel")
		img.Name = "Logo"
		img.Parent = btn
		img.BackgroundTransparency = 1
		img.AnchorPoint = Vector2.new(0.5, 0.5)
		img.Position = UDim2.new(0.5, 0, 0.5, 0)
		img.Size = UDim2.new(0, 28, 0, 28)
		img.Visible = false
		local icorner = Instance.new("UICorner")
		icorner.CornerRadius = UDim.new(1, 0)
		icorner.Parent = img

		mobile_set_logo = function(id)
			if id ~= nil then
				img.Image = to_asset(id)
				img.Visible = true
				btn.Text = ""
			else
				img.Visible = false
				btn.Text = "UI"
			end
		end

		local dragging, moved, touch_obj, start_in, start_pos = false, false, nil, nil, nil
		btn.InputBegan:Connect(function(input)
			local t = input.UserInputType
			if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
				dragging = true
				moved = false
				touch_obj = (t == Enum.UserInputType.Touch) and input or nil
				start_in = input.Position
				start_pos = btn.Position
			end
		end)
		UIS.InputChanged:Connect(function(input)
			if not dragging then return end
			if (touch_obj and input == touch_obj) or (not touch_obj and input.UserInputType == Enum.UserInputType.MouseMovement) then
				local d = input.Position - start_in
				if d.Magnitude > 8 then moved = true end
				if moved then
					btn.Position = UDim2.new(start_pos.X.Scale, start_pos.X.Offset + d.X, start_pos.Y.Scale, start_pos.Y.Offset + d.Y)
				end
			end
		end)
		UIS.InputEnded:Connect(function(input)
			if dragging and (input == touch_obj or input.UserInputType == Enum.UserInputType.MouseButton1) then
				dragging = false
				touch_obj = nil
				if not moved then
					root.Enabled = not root.Enabled
				end
			end
		end)
	end
end

local windows = 0
local library = {}

function library:SetIcons(map)
	if typeof(map) == "table" then
		for k, v in pairs(map) do
			icons[k] = v
		end
	end
end

local notif_layer = make("Frame", {Name = "Notifications", BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -16, 1, -16), Size = UDim2.new(0, 280, 1, -32),
	ZIndex = 1000}, imgui)
make("UIListLayout", {HorizontalAlignment = Enum.HorizontalAlignment.Right, VerticalAlignment = Enum.VerticalAlignment.Bottom,
	Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, notif_layer)

local notif_colors = {
	info = Color3.fromRGB(90, 140, 220),
	success = Color3.fromRGB(90, 200, 130),
	warning = Color3.fromRGB(230, 180, 70),
	error = Color3.fromRGB(230, 90, 90),
}

function library:Notify(info)
	info = typeof(info) == "table" and info or {}
	local title = tostring(info.title or "Notification")
	local text = tostring(info.text or "")
	local kind = notif_colors[info.type] and info.type or "info"
	local duration = tonumber(info.duration) or 4

	local accent = notif_colors[kind]

	local card = make("Frame", {Name = "Toast", BackgroundColor3 = theme.panel, BorderSizePixel = 0,
		ClipsDescendants = true, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, ZIndex = 1000}, notif_layer)
	round(card, 10)
	outline(card, theme.stroke, 1, 0.1)

	local stripe = make("Frame", {Name = "Stripe", BackgroundColor3 = accent, BorderSizePixel = 0,
		Size = UDim2.new(0, 3, 1, 0), ZIndex = 1001}, card)
	round(stripe, 2)

	local pad = make("Frame", {Name = "Pad", BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y,
		Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(1, -24, 0, 0), ZIndex = 1001}, card)
	make("UIListLayout", {Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder}, pad)
	make("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 12)}, pad)

	make("TextLabel", {Name = "Title", BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 16), Font = Enum.Font.GothamBold, Text = title, TextColor3 = theme.text,
		TextSize = 14, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 1001}, pad)

	if text ~= "" then
		make("TextLabel", {Name = "Body", BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 14), Font = Enum.Font.GothamMedium, Text = text, TextColor3 = theme.subtext,
			TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 1001}, pad)
	end

	local bar_track = make("Frame", {Name = "BarTrack", BackgroundColor3 = theme.off, BorderSizePixel = 0,
		Position = UDim2.new(0, 14, 1, -4), Size = UDim2.new(1, -24, 0, 2), ZIndex = 1001}, card)
	round(bar_track, 1)
	local bar_fill = make("Frame", {Name = "BarFill", BackgroundColor3 = accent, BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0), ZIndex = 1002}, bar_track)
	round(bar_fill, 1)

	local base_bg = {card.BackgroundTransparency, stripe.BackgroundTransparency}
	card.BackgroundTransparency = 1
	stripe.BackgroundTransparency = 1
	local text_items = {}
	for _, d in ipairs(card:GetDescendants()) do
		if d:IsA("TextLabel") then
			table.insert(text_items, d)
			d.TextTransparency = 1
		end
	end

	Resize(card, {BackgroundTransparency = base_bg[1]}, 0.2)
	Resize(stripe, {BackgroundTransparency = base_bg[2]}, 0.2)
	for _, d in ipairs(text_items) do
		Resize(d, {TextTransparency = 0}, 0.2)
	end

	TweenService:Create(bar_fill, TweenInfo.new(duration, Enum.EasingStyle.Linear), {Size = UDim2.new(0, 0, 1, 0)}):Play()

	task.delay(duration, function()
		if not card.Parent then return end
		Resize(card, {BackgroundTransparency = 1}, 0.2)
		Resize(stripe, {BackgroundTransparency = 1}, 0.2)
		for _, d in ipairs(text_items) do
			Resize(d, {TextTransparency = 1}, 0.2)
		end
		task.wait(0.22)
		if card.Parent then
			card:Destroy()
		end
	end)
end

local function format_windows()
	local ull = prefabs:FindFirstChild("UIListLayout"):Clone()
	ull.Parent = windowsFrame
	local data = {}

	for i,v in pairs(windowsFrame:GetChildren()) do
		if not (v:IsA("UIListLayout")) then
			data[v] = v.AbsolutePosition
		end
	end

	ull:Destroy()

	for i,v in pairs(data) do
		i.Position = UDim2.new(0, v.X, 0, v.Y)
	end
end

function library:FormatWindows()
	format_windows()
end

function library:AddWindow(title, options)
	windows = windows + 1
	local my_index = windows
	local dropdown_open = false
	title = tostring(title or "New Window")
	options = (typeof(options) == "table") and options or ui_options
	for k, v in pairs(ui_options) do
		if options[k] == nil then
			options[k] = v
		end
	end
	options.tween_time = 0.1

	local Window = prefabs:FindFirstChild("Window"):Clone()
	Window.Parent = windowsFrame
	Window:FindFirstChild("Title").Text = title
	local cam = workspace.CurrentCamera
	local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local start_w = math.min(options.min_size.X, math.max(vp.X - 40, 260))
	local start_h = math.min(options.min_size.Y, math.max(vp.Y - 80, 200))
	Window.Size = UDim2.new(0, start_w, 0, start_h)
	Window.ZIndex = Window.ZIndex + (my_index * 10)

	local accent_fns = {}
	local last_accent = options.main_color

	local function on_accent(fn)
		table.insert(accent_fns, fn)
		fn(options.main_color)
	end

	do
		local Bar = Window:FindFirstChild("Bar")
		local Line = Bar:FindFirstChild("Line")
		local Border = Window:FindFirstChild("Border")
		local Ring = Window:FindFirstChild("Logo"):FindFirstChild("Ring")
		on_accent(function(c)
			Line:FindFirstChild("G").Color = ColorSequence.new(c)
			Border.Color = darken(c, 0.1)
			Ring.Color = c
		end)

		local conn
		conn = RS.Heartbeat:Connect(function()
			if not Window.Parent then
				conn:Disconnect()
				return
			end
			local c = options.main_color
			if c ~= last_accent then
				last_accent = c
				for _, fn in ipairs(accent_fns) do
					fn(c)
				end
			end
		end)
	end
	local Resizer = Window:WaitForChild("Resizer")
	local window_data = {}
	window_data.flags = {}

	local Title = Window:FindFirstChild("Title")
	local Logo = Window:FindFirstChild("Logo")
	local DragArea = Window:FindFirstChild("DragArea")
	local touch_device = UIS.TouchEnabled

	local layout_header = function() end

	do
		local SW = tonumber(options.sidebar_width) or 130
		if touch_device and not UIS.KeyboardEnabled then
			SW = math.min(SW, 112)
		end
		local Sidebar = Window:FindFirstChild("TabSelection")
		Sidebar.Position = UDim2.new(0, 8, 0, 54)
		Sidebar.Size = UDim2.new(0, SW, 1, -64)
		local Content = Window:FindFirstChild("ContentBG")
		Content.Position = UDim2.new(0, SW + 16, 0, 54)
		Content.Size = UDim2.new(1, -(SW + 24), 1, -64)
		local Pages = Window:FindFirstChild("Tabs")
		Pages.Position = UDim2.new(0, SW + 24, 0, 98)
		Pages.Size = UDim2.new(1, -(SW + 40), 1, -114)
		if options.profile == false then
			Sidebar:FindFirstChild("Profile").Visible = false
			Sidebar:FindFirstChild("TabButtons").Size = UDim2.new(1, 0, 1, 0)
		end

		function window_data:SetAccent(color)
			options.main_color = color
		end
	end
	do
		local function apply_logo(id)
			local has = (id ~= nil and id ~= "" and id ~= 0)
			if has then
				Logo.Image = to_asset(id)
			end
			Logo.Visible = has
			layout_header()
			if my_index == 1 then
				mobile_set_logo(has and id or nil)
			end
		end
		apply_logo(options.logo)

		function window_data:SetLogo(id)
			apply_logo(id)
		end

		function window_data:SetTitle(text)
			Title.Text = tostring(text or "")
			layout_header()
		end
	end

	do
		local TextService = game:GetService("TextService")
		local StatsService = game:GetService("Stats")
		local Bar = Window:FindFirstChild("Bar")
		local FX = Bar:FindFirstChild("FX")

		local Sep = make("Frame", {Name = "Sep", BackgroundColor3 = theme.stroke, BorderSizePixel = 0,
			Size = UDim2.new(0, 1, 0, 22), ZIndex = 5}, Window)
		local Stats = make("Frame", {Name = "Stats", BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 5}, Window)
		make("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6),
			VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, Stats)

		local function chip(name, order)
			local c = make("Frame", {Name = name, BackgroundColor3 = theme.element, BorderSizePixel = 0,
				AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 0, 24), LayoutOrder = order, ZIndex = 5}, Stats)
			round(c, 6)
			outline(c, theme.stroke, 1, 0)
			make("UIPadding", {PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9)}, c)
			make("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6),
				VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, c)
			local dot = make("Frame", {Name = "Dot", BackgroundColor3 = Color3.fromRGB(80, 220, 120), BorderSizePixel = 0,
				Size = UDim2.new(0, 6, 0, 6), LayoutOrder = 1, ZIndex = 6}, c)
			circle(dot)
			local label = make("TextLabel", {Name = "Text", BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.new(0, 0, 1, 0), Font = Enum.Font.GothamBold, RichText = true, Text = "",
				TextColor3 = theme.text, TextSize = 12, LayoutOrder = 2, ZIndex = 6}, c)
			return dot, label
		end
		local fps_dot, fps_label = chip("FPS", 1)
		local ping_dot, ping_label = chip("PING", 2)

		layout_header = function()
			local left = Logo.Visible and 52 or 14
			local ok, size = pcall(function()
				return TextService:GetTextSize(Title.Text, Title.TextSize, Title.Font, Vector2.new(400, 46))
			end)
			local tw = math.min((ok and size.X or 100) + 2, 220)
			Title.Position = UDim2.new(0, left, 0, 0)
			Title.Size = UDim2.new(0, tw, 0, 46)
			Sep.Position = UDim2.new(0, left + tw + 12, 0, 12)
			Stats.Position = UDim2.new(0, left + tw + 26, 0, 11)
			Stats.Size = UDim2.new(1, -(left + tw + 26 + 52), 0, 24)
		end
		layout_header()

		local good, warn, bad = Color3.fromRGB(80, 220, 120), Color3.fromRGB(245, 190, 60), Color3.fromRGB(240, 85, 85)
		local function get_ping()
			local ok, v = pcall(function()
				return StatsService.Network.ServerStatsItem["Data Ping"]:GetValue()
			end)
			if ok and type(v) == "number" then
				return v
			end
			local ok2, v2 = pcall(function()
				return p:GetNetworkPing() * 2000
			end)
			return ok2 and v2 or 0
		end

		local acc, frames = 0, 0
		local function update_stats(dt)
			acc = acc + dt
			frames = frames + 1
			if acc >= 0.5 then
				local fps = math.floor(frames / acc + 0.5)
				acc, frames = 0, 0
				fps_label.Text = string.format('<font color="#8E94AD">FPS</font> %d', fps)
				fps_dot.BackgroundColor3 = (fps >= 55 and good) or (fps >= 30 and warn) or bad
				local ping = math.floor(get_ping() + 0.5)
				ping_label.Text = string.format('<font color="#8E94AD">PING</font> %dms', ping)
				ping_dot.BackgroundColor3 = (ping < 90 and good) or (ping < 170 and warn) or bad
			end
		end
		fps_label.Text = '<font color="#8E94AD">FPS</font> --'
		ping_label.Text = '<font color="#8E94AD">PING</font> --'

		local update_fx = function() end
		if options.effects ~= false then
			local particles = {}
			for i = 1, 16 do
				local s = math.random(2, 4)
				local f = make("Frame", {Name = "Particle", BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
					Size = UDim2.new(0, s, 0, s), ZIndex = 3}, FX)
				circle(f)
				particles[i] = {
					f = f, x = math.random(), y = math.random() * 46,
					vx = (math.random() - 0.5) * 0.03, vy = -(4 + math.random() * 10),
					ph = math.random() * 6.28, sp = 0.8 + math.random() * 1.6, base = 0.55 + math.random() * 0.3,
				}
			end

			local N = 9
			local core, glow = {}, {}
			for i = 1, N do
				core[i] = make("Frame", {Name = "Bolt", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1),
					BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(0, 0, 0, 2), Visible = false, ZIndex = 4}, FX)
				glow[i] = make("Frame", {Name = "BoltGlow", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1),
					BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(0, 0, 0, 6), Visible = false, ZIndex = 3}, FX)
			end

			on_accent(function(c)
				for _, pt in ipairs(particles) do
					pt.f.BackgroundColor3 = lighten(c, 0.35)
				end
				for i = 1, N do
					core[i].BackgroundColor3 = lighten(c, 0.8)
					glow[i].BackgroundColor3 = lighten(c, 0.1)
				end
			end)

			local bolt_life, bolt_total = 0, 0.28
			local next_strike = 1 + math.random() * 1.5

			local function strike()
				local w = math.max(FX.AbsoluteSize.X, 240)
				local dir = (math.random() < 0.5) and -1 or 1
				local span = math.random(90, 220)
				local x0 = math.random(math.floor(w * 0.15), math.floor(w * 0.85))
				local y0 = math.random(10, 36)
				local px, py = x0, y0
				for i = 1, N do
					local nx = math.clamp(x0 + dir * span * i / N, 0, w)
					local ny = y0 + math.random(-10, 10)
					local dx, dy = nx - px, ny - py
					local len = math.sqrt(dx * dx + dy * dy)
					local ang = math.deg(math.atan2(dy, dx))
					for _, set in ipairs({{core[i], 2}, {glow[i], 6}}) do
						local f = set[1]
						f.Position = UDim2.new(0, (px + nx) / 2, 0, (py + ny) / 2)
						f.Size = UDim2.new(0, len + 1, 0, set[2])
						f.Rotation = ang
						f.Visible = true
					end
					px, py = nx, ny
				end
				bolt_life = bolt_total
			end

			update_fx = function(dt)
				local t = os.clock()
				for _, pt in ipairs(particles) do
					pt.x = pt.x + pt.vx * dt
					pt.y = pt.y + pt.vy * dt
					if pt.y < -4 then
						pt.y = 50
						pt.x = math.random()
					end
					if pt.x < 0 then pt.x = 1 elseif pt.x > 1 then pt.x = 0 end
					pt.f.Position = UDim2.new(pt.x, 0, 0, pt.y)
					pt.f.BackgroundTransparency = math.clamp(pt.base + math.sin(t * pt.sp + pt.ph) * 0.2, 0, 1)
				end

				if bolt_life > 0 then
					bolt_life = bolt_life - dt
					local a = math.max(bolt_life, 0) / bolt_total
					local flick = 0.6 + math.random() * 0.4
					for i = 1, N do
						core[i].BackgroundTransparency = 1 - a * flick
						glow[i].BackgroundTransparency = 1 - 0.55 * a * flick
						if bolt_life <= 0 then
							core[i].Visible = false
							glow[i].Visible = false
						end
					end
				else
					next_strike = next_strike - dt
					if next_strike <= 0 then
						strike()
						next_strike = (math.random() < 0.25) and 0.12 or (1.4 + math.random() * 2.2)
					end
				end
			end
		end

		local conn
		conn = RS.Heartbeat:Connect(function(dt)
			if not Window.Parent then
				conn:Disconnect()
				return
			end
			if not root.Enabled then return end
			update_stats(dt)
			update_fx(dt)
		end)
	end
	do
		local dragging, drag_touch, start_input, start_pos = false, nil, nil, nil

		local function clamp_window()
			local cam = workspace.CurrentCamera
			local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
			local pa = Window.Parent.AbsolutePosition
			local sz = Window.AbsoluteSize
			local x = math.clamp(Window.Position.X.Offset, -pa.X - sz.X + 60, vp.X - pa.X - 60)
			local y = math.clamp(Window.Position.Y.Offset, -pa.Y, vp.Y - pa.Y - 40)
			Window.Position = UDim2.new(0, x, 0, y)
		end

		DragArea.InputBegan:Connect(function(input)
			local t = input.UserInputType
			if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
				dragging = true
				drag_touch = (t == Enum.UserInputType.Touch) and input or nil
				start_input = input.Position
				start_pos = Window.Position
			end
		end)

		UIS.InputChanged:Connect(function(input)
			if not dragging then return end
			if (drag_touch and input == drag_touch) or (not drag_touch and input.UserInputType == Enum.UserInputType.MouseMovement) then
				local d = input.Position - start_input
				Window.Position = UDim2.new(start_pos.X.Scale, start_pos.X.Offset + d.X, start_pos.Y.Scale, start_pos.Y.Offset + d.Y)
				clamp_window()
			end
		end)

		UIS.InputEnded:Connect(function(input)
			if dragging and (input == drag_touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
				dragging = false
				drag_touch = nil
			end
		end)
	end

	do
		Resizer.Visible = options.can_resize ~= false
		if touch_device then
			Resizer.Size = UDim2.new(0, 30, 0, 30)
			Resizer.Position = UDim2.new(1, -30, 1, -30)
		end

		local resizing, resize_touch, start_input, start_size = false, nil, nil, nil

		Resizer.InputBegan:Connect(function(input)
			if not options.can_resize or not Resizer.Active then return end
			local t = input.UserInputType
			if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
				resizing = true
				resize_touch = (t == Enum.UserInputType.Touch) and input or nil
				start_input = input.Position
				start_size = Window.AbsoluteSize
			end
		end)

		UIS.InputChanged:Connect(function(input)
			if not resizing then return end
			if (resize_touch and input == resize_touch) or (not resize_touch and input.UserInputType == Enum.UserInputType.MouseMovement) then
				local d = input.Position - start_input
				local w = math.max(start_w, start_size.X + d.X)
				local h = math.max(start_h, start_size.Y + d.Y)
				Window.Size = UDim2.new(0, w, 0, h)
			end
		end)

		UIS.InputEnded:Connect(function(input)
			if resizing and (input == resize_touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
				resizing = false
				resize_touch = nil
			end
		end)
	end
	do
		local open_close = Window:FindFirstChild("Bar"):FindFirstChild("Toggle")
		local open = true
		local canopen = true

		local oldwindowdata = {}
		local oldy = Window.AbsoluteSize.Y
		open_close.Activated:Connect(function()
			if canopen then
				canopen = false

				if open then

					oldwindowdata = {}
					for i,v in pairs(Window:FindFirstChild("Tabs"):GetChildren()) do
						oldwindowdata[v] = v.Visible
						v.Visible = false
					end

					for _, name in ipairs({"TabSelection", "ContentBG"}) do
						local part = Window:FindFirstChild(name)
						oldwindowdata[part] = part.Visible
						part.Visible = false
					end

					Resizer.Active = false

					oldy = Window.AbsoluteSize.Y
					Resize(open_close, {Rotation = 0}, options.tween_time)
					Resize(Window, {Size = UDim2.new(0, Window.AbsoluteSize.X, 0, 46)}, options.tween_time)
					open_close.Parent:FindFirstChild("Filler").Visible = false

				else

					for i,v in pairs(oldwindowdata) do
						i.Visible = v
					end

					Resizer.Active = true

					Resize(open_close, {Rotation = 90}, options.tween_time)
					Resize(Window, {Size = UDim2.new(0, Window.AbsoluteSize.X, 0, oldy)}, options.tween_time)
					open_close.Parent:FindFirstChild("Filler").Visible = true

				end

				open = not open
				wait(options.tween_time)
				canopen = true

			end
		end)
	end

	do
		local tabs = Window:FindFirstChild("Tabs")
		local tab_selection = Window:FindFirstChild("TabSelection")
		local tab_buttons = tab_selection:FindFirstChild("TabButtons")

		do
			local tab_entries = {}

			function window_data:AddTab(tab_name, tab_icon)
				local tab_data = {}
				tab_name = tostring(tab_name or "New Tab")
				tab_selection.Visible = true

				local new_button = prefabs:FindFirstChild("TabButton"):Clone()
				local btn_bg = new_button:FindFirstChild("TextButton_Roundify_4px")
				local btn_stripe = new_button:FindFirstChild("Stripe")
				local btn_label = new_button:FindFirstChild("Label")
				local btn_icon = new_button:FindFirstChild("Icon")
				new_button.Parent = tab_buttons
				new_button.LayoutOrder = #tab_entries + 1
				btn_label.Text = tab_name

				if tab_icon ~= nil and tab_icon ~= "" then
					btn_icon.Image = to_asset(tab_icon)
					btn_icon.Visible = true
					btn_label.Position = UDim2.new(0, 36, 0, 0)
					btn_label.Size = UDim2.new(1, -40, 1, 0)
				end

				new_button.ZIndex = new_button.ZIndex + (my_index * 10)
				for _, d in ipairs(new_button:GetDescendants()) do
					if d:IsA("GuiObject") then
						d.ZIndex = d.ZIndex + (my_index * 10)
					end
				end
				on_accent(function(c)
				btn_bg.BackgroundColor3 = c
				btn_stripe.BackgroundColor3 = lighten(c, 0.15)
			end)

				local new_tab = prefabs:FindFirstChild("Tab"):Clone()
				new_tab.Parent = tabs
				new_tab.ZIndex = new_tab.ZIndex + (my_index * 10)

				do
					local layout = new_tab:FindFirstChildOfClass("UIListLayout")
					local function fit()
						new_tab.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 14 + (new_tab:GetAttribute("extra_space") or 0))
					end
					layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(fit)
					new_tab:GetAttributeChangedSignal("extra_space"):Connect(fit)
					fit()
				end

				local selected = false
				local function set_selected(state)
					local fade = options.tween_time * 1.5
					local c = state and Color3.fromRGB(240, 240, 245) or Color3.fromRGB(160, 162, 168)
					Resize(btn_bg, {BackgroundTransparency = state and 0.82 or 1}, fade)
					Resize(btn_label, {TextColor3 = c}, fade)
					Resize(btn_icon, {ImageColor3 = c}, fade)
					Resize(btn_stripe, {Size = UDim2.new(0, 3, state and 0.6 or 0, 0), BackgroundTransparency = state and 0 or 1}, fade)
				end

				new_button.MouseEnter:Connect(function()
					if not selected then
						Resize(btn_bg, {BackgroundTransparency = 0.92}, 0.1)
					end
				end)
				new_button.MouseLeave:Connect(function()
					if not selected then
						Resize(btn_bg, {BackgroundTransparency = 1}, 0.1)
					end
				end)

				local entry = {
					set = function(state)
						selected = state
						set_selected(state)
					end,
				}
				table.insert(tab_entries, entry)

				local function show()
					if dropdown_open then return end
					for _, e in ipairs(tab_entries) do
						e.set(false)
					end
					for _, v in pairs(tabs:GetChildren()) do
						v.Visible = false
					end
					entry.set(true)
					Window:FindFirstChild("ContentBG"):FindFirstChild("TabTitle").Text = tab_name
					new_tab.Visible = true
				end

				new_button.Activated:Connect(function()
					show()
				end)

				function tab_data:Show()
					show()
				end

				if #tab_entries == 1 then
					show()
				end
				do

					local function finish(obj)
						obj.ZIndex = obj.ZIndex + (my_index * 10)
						for _, d in ipairs(obj:GetDescendants()) do
							if d:IsA("GuiObject") then
								d.ZIndex = d.ZIndex + (my_index * 10)
							end
						end
						return obj
					end

					local function accent_ref()
						local r = {c = options.main_color}
						on_accent(function(c)
							r.c = c
						end)
						return r
					end

					local function title_label(parent, text, width_offset)
						return make("TextLabel", {Name = "Title", BackgroundTransparency = 1, Position = UDim2.new(0, 14, 0, 0),
							Size = UDim2.new(1, -(width_offset or 28), 1, 0), Font = Enum.Font.GothamMedium, Text = text,
							TextColor3 = theme.text, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left,
							TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7}, parent)
					end

					local open_dropdown_close = nil

					function tab_data:AddLabel(label_text)
						local label_data = {}
						label_text = tostring(label_text or "New Label")

						local panel = make("Frame", {Name = "LabelPanel", BackgroundColor3 = theme.element, BorderSizePixel = 0,
							AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0), ZIndex = 5})
						round(panel, 8)
						outline(panel, theme.stroke, 1, 0)

						local label = make("TextLabel", {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y,
							Size = UDim2.new(1, 0, 0, 20), Font = Enum.Font.GothamMedium, Text = label_text, TextColor3 = theme.text,
							TextSize = 14, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6}, panel)
						make("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12),
							PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10)}, label)
						panel.Parent = new_tab

						function label_data:SetText(text)
							label.Text = tostring(text or "")
						end

						return label_data, finish(panel)
					end

					function tab_data:Tooltip(object, text)
						attach_tooltip(object, text)
					end

					function tab_data:AddDivider(divider_text)
						local holder = make("Frame", {Name = "Divider", BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, 20), ZIndex = 5})

						if divider_text and tostring(divider_text) ~= "" then
							local left = make("Frame", {Name = "Left", AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = theme.stroke,
								BorderSizePixel = 0, Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(0.5, -60, 0, 1), ZIndex = 5}, holder)
							local label = make("TextLabel", {Name = "Text", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
								Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 110, 1, 0), Font = Enum.Font.GothamMedium,
								Text = tostring(divider_text), TextColor3 = theme.subtext, TextSize = 12, ZIndex = 5}, holder)
							local right = make("Frame", {Name = "Right", AnchorPoint = Vector2.new(1, 0.5), BackgroundColor3 = theme.stroke,
								BorderSizePixel = 0, Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0.5, -60, 0, 1), ZIndex = 5}, holder)
						else
							local line = make("Frame", {Name = "Line", AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = theme.stroke,
								BorderSizePixel = 0, Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(1, 0, 0, 1), ZIndex = 5}, holder)
						end

						holder.Parent = new_tab

						return finish(holder)
					end

					function tab_data:AddSection(section_text)
						local section_data = {}
						section_text = tostring(section_text or "Section")

						local holder = make("Frame", {Name = "Section", BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, 22), ZIndex = 5})
						local bar = make("Frame", {Name = "Bar", AnchorPoint = Vector2.new(0, 0.5), BorderSizePixel = 0,
							Position = UDim2.new(0, 2, 0.5, 0), Size = UDim2.new(0, 3, 0, 14), ZIndex = 5}, holder)
						round(bar, 2)
						local label = make("TextLabel", {Name = "Text", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0, 0.5),
							Position = UDim2.new(0, 14, 0.5, 0), Size = UDim2.new(1, -14, 1, 0), Font = Enum.Font.GothamBold,
							Text = section_text, TextColor3 = theme.text, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left,
							ZIndex = 5}, holder)
						holder.Parent = new_tab

						on_accent(function(c)
							bar.BackgroundColor3 = c
						end)

						function section_data:SetTitle(text)
							label.Text = tostring(text or "")
						end

						return section_data, finish(holder)
					end

					function tab_data:AddButton(button_text, callback)
						button_text = tostring(button_text or "New Button")
						callback = typeof(callback) == "function" and callback or function() end

						local button = make("TextButton", {AutoButtonColor = false, BackgroundColor3 = Color3.new(1, 1, 1),
							BorderSizePixel = 0, ClipsDescendants = true, Size = UDim2.new(1, 0, 0, 34), Font = Enum.Font.GothamBold,
							Text = button_text, TextColor3 = Color3.new(1, 1, 1), TextSize = 14, ZIndex = 5})
						round(button, 8)
						local grad = make("UIGradient", {Rotation = 90}, button)
						local edge = outline(button, Color3.new(1, 1, 1), 1, 0.75)
						on_accent(function(c)
							grad.Color = ColorSequence.new(lighten(c, 0.12), darken(c, 0.3))
							edge.Color = lighten(c, 0.45)
						end)
						button.MouseEnter:Connect(function()
							Resize(edge, {Transparency = 0.15}, 0.12)
						end)
						button.MouseLeave:Connect(function()
							Resize(edge, {Transparency = 0.75}, 0.12)
						end)
						button.Parent = new_tab

						button.Activated:Connect(function()
							local pt = gMouse()
							ripple(button, pt.X, pt.Y)
							pcall(callback)
						end)

						return finish(button)
					end

					function tab_data:AddSwitch(switch_text, callback, flag)
						local switch_data = {}

						switch_text = tostring(switch_text or "New Switch")
						callback = typeof(callback) == "function" and callback or function() end

						local switch = make("TextButton", {AutoButtonColor = false, BackgroundColor3 = theme.element, BorderSizePixel = 0,
							Size = UDim2.new(1, 0, 0, 38), Text = "", ZIndex = 5})
						round(switch, 8)
						outline(switch, theme.stroke, 1, 0)
						title_label(switch, switch_text, 76)
						local track = make("Frame", {Name = "Track", AnchorPoint = Vector2.new(1, 0.5), BackgroundColor3 = theme.off,
							BorderSizePixel = 0, Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.new(0, 42, 0, 22), ZIndex = 6}, switch)
						circle(track)
						local knob = make("Frame", {Name = "Knob", AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = Color3.new(1, 1, 1),
							BorderSizePixel = 0, Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.new(0, 16, 0, 16), ZIndex = 7}, track)
						circle(knob)
						switch.Parent = new_tab

						local acc = accent_ref()
						local toggled = false
						local function render(animate)
							local t = animate and options.tween_time * 1.5 or 0
							Resize(track, {BackgroundColor3 = toggled and acc.c or theme.off}, t)
							Resize(knob, {Position = toggled and UDim2.new(0, 23, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)}, t)
						end
						on_accent(function()
							render(false)
						end)

						switch.MouseEnter:Connect(function()
							Resize(switch, {BackgroundColor3 = theme.element_hover}, 0.1)
						end)
						switch.MouseLeave:Connect(function()
							Resize(switch, {BackgroundColor3 = theme.element}, 0.1)
						end)

						switch.Activated:Connect(function()
							toggled = not toggled
							render(true)
							pcall(callback, toggled)
						end)

						function switch_data:Set(bool)
							toggled = (typeof(bool) == "boolean") and bool or false
							render(true)
							pcall(callback, toggled)
						end

						function switch_data:Get()
							return toggled
						end

						if typeof(flag) == "string" and flag ~= "" then
							window_data.flags[flag] = {
								get = function() return toggled end,
								set = function(v) switch_data:Set(v) end,
							}
						end

						return switch_data, finish(switch)
					end

					function tab_data:AddTextBox(textbox_text, callback, textbox_options)
						textbox_text = tostring(textbox_text or "New TextBox")
						callback = typeof(callback) == "function" and callback or function() end
						textbox_options = typeof(textbox_options) == "table" and textbox_options or {["clear"] = true}
						textbox_options = {
							["clear"] = ((textbox_options.clear) == true)
						}

						local textbox = make("TextBox", {BackgroundColor3 = theme.element, BorderSizePixel = 0, ClearTextOnFocus = false,
							Size = UDim2.new(1, 0, 0, 36), Font = Enum.Font.GothamMedium, PlaceholderText = textbox_text,
							PlaceholderColor3 = Color3.fromRGB(110, 115, 135), Text = "", TextColor3 = theme.text, TextSize = 14,
							TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5})
						round(textbox, 8)
						local edge = outline(textbox, theme.stroke, 1, 0)
						make("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}, textbox)
						textbox.Parent = new_tab

						local acc = accent_ref()
						textbox.Focused:Connect(function()
							Resize(edge, {Color = acc.c}, 0.12)
						end)

						textbox.FocusLost:Connect(function(ep)
							Resize(edge, {Color = theme.stroke}, 0.12)
							if ep then
								if #textbox.Text > 0 then
									pcall(callback, textbox.Text)
									if textbox_options.clear then
										textbox.Text = ""
									end
								end
							end
						end)

						return finish(textbox)
					end

					function tab_data:AddSlider(slider_text, callback, slider_options)
						local slider_data = {}

						slider_text = tostring(slider_text or "New Slider")
						callback = typeof(callback) == "function" and callback or function() end
						slider_options = typeof(slider_options) == "table" and slider_options or {}
						slider_options = {
							["min"] = slider_options.min or 0,
							["max"] = slider_options.max or 100,
							["readonly"] = slider_options.readonly or false,
							["decimals"] = slider_options.decimals or 0,
							["flag"] = slider_options.flag,
						}

						local slider = make("Frame", {BackgroundColor3 = theme.element, BorderSizePixel = 0, Active = true,
							Size = UDim2.new(1, 0, 0, 54), ZIndex = 5})
						round(slider, 8)
						outline(slider, theme.stroke, 1, 0)
						local title = title_label(slider, slider_text, 100)
						title.Position = UDim2.new(0, 14, 0, 8)
						title.Size = UDim2.new(1, -100, 0, 18)
						local value = make("TextLabel", {Name = "Value", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0),
							Position = UDim2.new(1, -14, 0, 8), Size = UDim2.new(0, 70, 0, 18), Font = Enum.Font.GothamBold, Text = "",
							TextColor3 = Color3.new(1, 1, 1), TextSize = 14, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 7}, slider)
						local track = make("Frame", {Name = "Track", BackgroundColor3 = theme.off, BorderSizePixel = 0,
							Position = UDim2.new(0, 14, 0, 37), Size = UDim2.new(1, -28, 0, 6), ZIndex = 6}, slider)
						circle(track)
						local fill = make("Frame", {Name = "Fill", BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
							Size = UDim2.new(0, 0, 1, 0), ZIndex = 7}, track)
						circle(fill)
						local grad = make("UIGradient", {}, fill)
						local knob = make("Frame", {Name = "Knob", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1),
							BorderSizePixel = 0, Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(0, 14, 0, 14), ZIndex = 8}, track)
						circle(knob)
						local ring = outline(knob, Color3.new(1, 1, 1), 2, 0)
						slider.Parent = new_tab

						on_accent(function(c)
							grad.Color = ColorSequence.new(darken(c, 0.15), lighten(c, 0.25))
							value.TextColor3 = lighten(c, 0.4)
							ring.Color = c
						end)

						local function fmt(v)
							if slider_options.decimals > 0 then
								return string.format("%." .. slider_options.decimals .. "f", v)
							end
							return tostring(math.floor(v + 0.5))
						end

						local function show(rel, v)
							Resize(fill, {Size = UDim2.new(rel, 0, 1, 0)}, options.tween_time)
							Resize(knob, {Position = UDim2.new(rel, 0, 0.5, 0)}, options.tween_time)
							value.Text = fmt(v)
						end

						local current = slider_options.min

						local function apply(rel)
							rel = math.clamp(rel, 0, 1)
							local minv, maxv = slider_options.min, slider_options.max
							local m = 10 ^ slider_options.decimals
							local v = math.floor((minv + (maxv - minv) * rel) * m + 0.5) / m
							current = v
							show(rel, v)
							pcall(callback, v)
						end

						do
							local dragging = false
							local drag_touch = nil

							local function from_input(input)
								local w = math.max(track.AbsoluteSize.X, 1)
								apply((input.Position.X - track.AbsolutePosition.X) / w)
							end

							slider.InputBegan:Connect(function(input)
								if slider_options.readonly then return end
								local t = input.UserInputType
								if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
									dragging = true
									drag_touch = (t == Enum.UserInputType.Touch) and input or nil
									new_tab.ScrollingEnabled = false
									Resize(knob, {Size = UDim2.new(0, 18, 0, 18)}, 0.1)
									from_input(input)
								end
							end)

							UIS.InputChanged:Connect(function(input)
								if not dragging then return end
								if (drag_touch and input == drag_touch) or (not drag_touch and input.UserInputType == Enum.UserInputType.MouseMovement) then
									from_input(input)
								end
							end)

							UIS.InputEnded:Connect(function(input)
								if dragging and (input == drag_touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
									dragging = false
									drag_touch = nil
									new_tab.ScrollingEnabled = true
									Resize(knob, {Size = UDim2.new(0, 14, 0, 14)}, 0.1)
								end
							end)
						end

						function slider_data:Set(new_value)
							local minv, maxv = slider_options.min, slider_options.max
							new_value = math.clamp(tonumber(new_value) or minv, minv, maxv)
							current = new_value
							local rel = (maxv > minv) and ((new_value - minv) / (maxv - minv)) or 0
							show(rel, new_value)
							pcall(callback, tonumber(fmt(new_value)))
						end

						function slider_data:Get()
							return current
						end

						if typeof(slider_options.flag) == "string" and slider_options.flag ~= "" then
							window_data.flags[slider_options.flag] = {
								get = function() return current end,
								set = function(v) slider_data:Set(v) end,
							}
						end

						slider_data:Set(slider_options["min"])

						return slider_data, finish(slider)
					end

					function tab_data:AddProgressBar(progress_text)
						local progress_data = {}
						progress_text = tostring(progress_text or "Progress")

						local bar = make("Frame", {BackgroundColor3 = theme.element, BorderSizePixel = 0,
							Size = UDim2.new(1, 0, 0, 54), ZIndex = 5})
						round(bar, 8)
						outline(bar, theme.stroke, 1, 0)
						local title = title_label(bar, progress_text, 100)
						title.Position = UDim2.new(0, 14, 0, 8)
						title.Size = UDim2.new(1, -100, 0, 18)
						local value = make("TextLabel", {Name = "Value", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0),
							Position = UDim2.new(1, -14, 0, 8), Size = UDim2.new(0, 70, 0, 18), Font = Enum.Font.GothamBold,
							Text = "0%", TextColor3 = Color3.new(1, 1, 1), TextSize = 14,
							TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 7}, bar)
						local track = make("Frame", {Name = "Track", BackgroundColor3 = theme.off, BorderSizePixel = 0,
							Position = UDim2.new(0, 14, 0, 37), Size = UDim2.new(1, -28, 0, 6), ZIndex = 6}, bar)
						circle(track)
						local fill = make("Frame", {Name = "Fill", BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
							Size = UDim2.new(0, 0, 1, 0), ZIndex = 7}, track)
						circle(fill)
						local grad = make("UIGradient", {}, fill)
						bar.Parent = new_tab

						on_accent(function(c)
							grad.Color = ColorSequence.new(darken(c, 0.15), lighten(c, 0.25))
							value.TextColor3 = lighten(c, 0.4)
						end)

						function progress_data:Set(percent)
							percent = math.clamp(tonumber(percent) or 0, 0, 100)
							Resize(fill, {Size = UDim2.new(percent / 100, 0, 1, 0)}, options.tween_time)
							value.Text = math.floor(percent + 0.5) .. "%"
						end

						function progress_data:SetText(text)
							title.Text = tostring(text or "")
						end

						progress_data:Set(0)

						return progress_data, finish(bar)
					end

					function tab_data:AddKeybind(keybind_name, callback, keybind_options)
						local keybind_data = {}

						keybind_name = tostring(keybind_name or "New Keybind")
						callback = typeof(callback) == "function" and callback or function() end
						keybind_options = typeof(keybind_options) == "table" and keybind_options or {}
						keybind_options = {
							["standard"] = keybind_options.standard or Enum.KeyCode.RightShift,
						}

						local keybind = make("Frame", {BackgroundColor3 = theme.element, BorderSizePixel = 0,
							Size = UDim2.new(1, 0, 0, 38), ZIndex = 5})
						round(keybind, 8)
						outline(keybind, theme.stroke, 1, 0)
						title_label(keybind, keybind_name, 112)
						local input = make("TextButton", {Name = "Input", AutoButtonColor = false, AnchorPoint = Vector2.new(1, 0.5),
							BackgroundColor3 = theme.off, BorderSizePixel = 0, Position = UDim2.new(1, -10, 0.5, 0),
							Size = UDim2.new(0, 86, 0, 24), Font = Enum.Font.GothamBold, Text = "", TextColor3 = theme.text,
							TextSize = 12, ZIndex = 6}, keybind)
						round(input, 6)
						local edge = outline(input, theme.stroke, 1, 0)
						keybind.Parent = new_tab

						local acc = accent_ref()

						local shortkeys = {
							RightControl = 'RightCtrl',
							LeftControl = 'LeftCtrl',
							LeftShift = 'LShift',
							RightShift = 'RShift',
							MouseButton1 = "Mouse1",
							MouseButton2 = "Mouse2"
						}

						local current_key = keybind_options.standard

						function keybind_data:SetKeybind(Keybind)
							local key = shortkeys[Keybind.Name] or Keybind.Name
							input.Text = key
							current_key = Keybind
							Resize(edge, {Color = theme.stroke}, 0.12)
						end

						UIS.InputBegan:Connect(function(a, b)
							if checks.binding then
								spawn(function()
									wait()
									checks.binding = false
								end)
								return
							end
							if a.KeyCode == current_key and not b then
								pcall(callback, current_key)
							end
						end)

						keybind_data:SetKeybind(keybind_options.standard)

						input.Activated:Connect(function()
							if checks.binding then return end
							input.Text = "..."
							Resize(edge, {Color = acc.c}, 0.12)
							checks.binding = true
							local a, b = UIS.InputBegan:Wait()
							keybind_data:SetKeybind(a.KeyCode)
						end)

						return keybind_data, finish(keybind)
					end

					function tab_data:AddDropdown(dropdown_name, callback, dropdown_options)
						local dropdown_data = {}

						dropdown_name = tostring(dropdown_name or "New Dropdown")
						callback = typeof(callback) == "function" and callback or function() end
						dropdown_options = typeof(dropdown_options) == "table" and dropdown_options or {}
						local multi = dropdown_options.multi == true

						local ROW, ITEM = 38, 30

						local dropdown = make("Frame", {BackgroundColor3 = theme.element, BorderSizePixel = 0, ClipsDescendants = true,
							Size = UDim2.new(1, 0, 0, ROW), ZIndex = 5})
						round(dropdown, 8)
						local edge = outline(dropdown, theme.stroke, 1, 0)

						local header = make("TextButton", {Name = "Header", AutoButtonColor = false, BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, ROW), Text = "", ZIndex = 6}, dropdown)
						title_label(header, dropdown_name, 28).Size = UDim2.new(0.5, -14, 1, 0)
						local selected = make("TextLabel", {Name = "Selected", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0),
							Position = UDim2.new(1, -38, 0, 0), Size = UDim2.new(0.5, -44, 1, 0), Font = Enum.Font.GothamMedium,
							Text = "Select", TextColor3 = theme.subtext, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Right,
							TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7}, header)
						local arrow = chevron(header, 14, theme.subtext, 2)
						arrow.Position = UDim2.new(1, -18, 0.5, 0)
						local list = make("ScrollingFrame", {Name = "List", BackgroundTransparency = 1, BorderSizePixel = 0,
							Position = UDim2.new(0, 6, 0, ROW + 2), Size = UDim2.new(1, -12, 0, 0), CanvasSize = UDim2.new(0, 0, 0, 0),
							AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageColor3 = theme.off,
							ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 6}, dropdown)
						make("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, list)
						dropdown.Parent = new_tab

						local acc = accent_ref()
						local items = {}
						local open = false
						local chosen = nil
						local chosen_set = {}
						local chosen_order = {}

						local function label_text()
							if not multi then
								return "Select"
							end
							local n = #chosen_order
							if n == 0 then
								return "Select"
							elseif n == 1 then
								return chosen_order[1]
							end
							return n .. " selected"
						end

						local function render()
							local n = #items
							local h = open and (math.min(n, 5) * (ITEM + 3)) or 0
							local total = open and (ROW + 8 + h) or ROW
							local t = options.tween_time * 1.5
							Resize(dropdown, {Size = UDim2.new(1, 0, 0, total)}, t)
							Resize(list, {Size = UDim2.new(1, -12, 0, h)}, t)
							Resize(arrow, {Rotation = open and 180 or 0}, options.tween_time)
							Resize(edge, {Color = open and acc.c or theme.stroke}, options.tween_time)
						end

						local function set_open(v)
							open = v
							render()
						end

						header.Activated:Connect(function()
							if not open and open_dropdown_close and open_dropdown_close ~= set_open then
								open_dropdown_close(false)
							end
							open_dropdown_close = set_open
							set_open(not open)
						end)
						header.MouseEnter:Connect(function()
							Resize(dropdown, {BackgroundColor3 = theme.element_hover}, 0.1)
						end)
						header.MouseLeave:Connect(function()
							Resize(dropdown, {BackgroundColor3 = theme.element}, 0.1)
						end)

						local function paint(object)
							if multi then
								local is_chosen = chosen_set[object] == true
								object.Check.BackgroundColor3 = is_chosen and acc.c or theme.off
								object.Check.Mark.Visible = is_chosen
								object.TextColor3 = is_chosen and theme.text or theme.subtext
								object.Font = is_chosen and Enum.Font.GothamBold or Enum.Font.GothamMedium
							else
								local is_chosen = (chosen == object)
								object.TextColor3 = is_chosen and lighten(acc.c, 0.4) or theme.subtext
								object.Font = is_chosen and Enum.Font.GothamBold or Enum.Font.GothamMedium
							end
						end

						function dropdown_data:Add(n)
							local object_data = {}
							n = tostring(n or "New Object")

							local pad_left = multi and 34 or 10
							local object = make("TextButton", {AutoButtonColor = false, BackgroundColor3 = theme.element_hover,
								BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, -4, 0, ITEM), Font = Enum.Font.GothamMedium,
								Text = n, TextColor3 = theme.subtext, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
								ZIndex = 7, LayoutOrder = #items + 1})
							round(object, 6)
							make("UIPadding", {PaddingLeft = UDim.new(0, pad_left)}, object)
							if multi then
								local check = make("Frame", {Name = "Check", AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = theme.off,
									BorderSizePixel = 0, Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.new(0, 16, 0, 16), ZIndex = 8}, object)
								round(check, 4)
								local mark = checkmark(check, 12, Color3.new(1, 1, 1), 2)
								mark.Name = "Mark"
								mark.Position = UDim2.new(0.5, 0, 0.5, 0)
								mark.Visible = false
							end
							object.Parent = list
							finish(object)
							table.insert(items, object)

							object.MouseEnter:Connect(function()
								Resize(object, {BackgroundTransparency = 0}, 0.1)
							end)
							object.MouseLeave:Connect(function()
								Resize(object, {BackgroundTransparency = 1}, 0.1)
							end)

							object.Activated:Connect(function()
								if multi then
									if chosen_set[object] then
										chosen_set[object] = nil
										for i, v in ipairs(chosen_order) do
											if v == n then
												table.remove(chosen_order, i)
												break
											end
										end
									else
										chosen_set[object] = true
										table.insert(chosen_order, n)
									end
									selected.Text = label_text()
									selected.TextColor3 = (#chosen_order > 0) and theme.text or theme.subtext
									paint(object)
									pcall(callback, chosen_order)
								else
									local old = chosen
									chosen = object
									selected.Text = n
									selected.TextColor3 = theme.text
									if old then paint(old) end
									paint(object)
									set_open(false)
									pcall(callback, n)
								end
							end)

							function object_data:Remove()
								for i, v in ipairs(items) do
									if v == object then
										table.remove(items, i)
										break
									end
								end
								if multi then
									if chosen_set[object] then
										chosen_set[object] = nil
										for i, v in ipairs(chosen_order) do
											if v == n then
												table.remove(chosen_order, i)
												break
											end
										end
										selected.Text = label_text()
										selected.TextColor3 = (#chosen_order > 0) and theme.text or theme.subtext
									end
								elseif chosen == object then
									chosen = nil
									selected.Text = "Select"
									selected.TextColor3 = theme.subtext
								end
								object:Destroy()
								if open then render() end
							end

							if open then render() end

							return object, object_data
						end

						function dropdown_data:Clear()
							for _, v in ipairs(items) do
								v:Destroy()
							end
							items = {}
							chosen = nil
							chosen_set = {}
							chosen_order = {}
							selected.Text = "Select"
							selected.TextColor3 = theme.subtext
							if open then render() end
						end

						function dropdown_data:Get()
							if multi then
								return chosen_order
							end
							return chosen and chosen.Text or nil
						end

						function dropdown_data:Set(value)
							if multi then
								local set = {}
								if typeof(value) == "table" then
									for _, n in ipairs(value) do
										set[n] = true
									end
								end
								chosen_set = {}
								chosen_order = {}
								for _, object in ipairs(items) do
									if set[object.Text] then
										chosen_set[object] = true
										table.insert(chosen_order, object.Text)
									end
									paint(object)
								end
								selected.Text = label_text()
								selected.TextColor3 = (#chosen_order > 0) and theme.text or theme.subtext
								pcall(callback, chosen_order)
							else
								local name = tostring(value or "")
								for _, object in ipairs(items) do
									if object.Text == name then
										local old = chosen
										chosen = object
										selected.Text = name
										selected.TextColor3 = theme.text
										if old then paint(old) end
										paint(object)
										pcall(callback, name)
										break
									end
								end
							end
						end

						if typeof(dropdown_options.flag) == "string" and dropdown_options.flag ~= "" then
							window_data.flags[dropdown_options.flag] = {
								get = function() return dropdown_data:Get() end,
								set = function(v) dropdown_data:Set(v) end,
							}
						end

						return dropdown_data, finish(dropdown)
					end
					function tab_data:AddColorPicker(callback)
						local color_picker_data = {}
						callback = typeof(callback) == "function" and callback or function()end

						local color_picker = prefabs:FindFirstChild("ColorPicker"):Clone()

						color_picker.Parent = new_tab
						color_picker.ZIndex = color_picker.ZIndex + (my_index * 10)

						local palette = color_picker:FindFirstChild("Palette")
						local sample = color_picker:FindFirstChild("Sample")
						local saturation = color_picker:FindFirstChild("Saturation")
						palette.ZIndex = palette.ZIndex + (my_index * 10)
						sample.ZIndex = sample.ZIndex + (my_index * 10)
						saturation.ZIndex = saturation.ZIndex + (my_index * 10)

						do
							local h = 0
							local s = 1
							local v = 1

							local function update()
								local color = Color3.fromHSV(h, s, v)
								sample.ImageColor3 = color
								saturation.ImageColor3 = Color3.fromHSV(h, 1, 1)
								pcall(callback, color)
							end

							do
								local color = Color3.fromHSV(h, s, v)
								sample.ImageColor3 = color
								saturation.ImageColor3 = Color3.fromHSV(h, 1, 1)
							end

							local palette_indicator = palette:FindFirstChild("Indicator")
							local saturation_indicator = saturation:FindFirstChild("Indicator")
							palette_indicator.ZIndex = palette_indicator.ZIndex + (my_index * 10)
							saturation_indicator.ZIndex = saturation_indicator.ZIndex + (my_index * 10)

							palette.Active = true
							saturation.Active = true

							local function apply_palette()
								local mouse_location = gMouse()
								local x = math.clamp((palette.AbsoluteSize.X - (mouse_location.X - palette.AbsolutePosition.X)) + 1, 0, 100)
								local y = math.clamp((palette.AbsoluteSize.Y - (mouse_location.Y - palette.AbsolutePosition.Y)) + 1.5, 0, 100)

								h = x / 100
								s = y / 100

								Resize(palette_indicator, {Position = UDim2.new(0, math.abs(x - 100) - (palette_indicator.AbsoluteSize.X / 2), 0, math.abs(y - 100) - (palette_indicator.AbsoluteSize.Y / 2))}, options.tween_time)
								update()
							end

							local function apply_saturation()
								local mouse_location = gMouse()
								local y = math.clamp((palette.AbsoluteSize.Y - (mouse_location.Y - palette.AbsolutePosition.Y)) + 1.5, 0, 100)

								v = y / 100

								Resize(saturation_indicator, {Position = UDim2.new(0, 0, 0, math.abs(y - 100))}, options.tween_time)
								update()
							end

							local active_area, active_input = nil, nil

							local function begin_drag(area, input)
								if dropdown_open then return end
								local t = input.UserInputType
								if t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch then return end

								active_area = area
								active_input = (t == Enum.UserInputType.Touch) and input or nil
								last_pointer = Vector2.new(input.Position.X, input.Position.Y)
								new_tab.ScrollingEnabled = false

								local apply = (area == "palette") and apply_palette or apply_saturation
								apply()
								spawn(function()
									while active_area == area do
										apply()
										RS.Heartbeat:Wait()
									end
								end)
							end

							palette.InputBegan:Connect(function(input)
								begin_drag("palette", input)
							end)
							saturation.InputBegan:Connect(function(input)
								begin_drag("saturation", input)
							end)

							UIS.InputEnded:Connect(function(input)
								if active_area and (input == active_input or input.UserInputType == Enum.UserInputType.MouseButton1) then
									active_area = nil
									active_input = nil
									new_tab.ScrollingEnabled = true
								end
							end)
							function color_picker_data:Set(color)
								color = typeof(color) == "Color3" and color or Color3.new(1, 1, 1)
								local h2, s2, v2 = rgbtohsv(color.r * 255, color.g * 255, color.b * 255)
								sample.ImageColor3 = color
								saturation.ImageColor3 = Color3.fromHSV(h2, 1, 1)
								pcall(callback, color)
							end
						end

						return color_picker_data, color_picker
					end

					function tab_data:AddConsole(console_options)
						local console_data = {}

						console_options = typeof(console_options) == "table" and console_options or {["readonly"] = true,["full"] = false,}
						console_options = {
							["y"] = tonumber(console_options.y) or 200,
							["source"] = console_options.source or "Logs",
							["readonly"] = ((console_options.readonly) == true),
							["full"] = ((console_options.full) == true),
						}

						local console = prefabs:FindFirstChild("Console"):Clone()

						console.Parent = new_tab
						console.ZIndex = console.ZIndex + (my_index * 10)
						console.Size = UDim2.new(1, 0, console_options.full and 1 or 0, console_options.y)

						local sf = console:GetChildren()[1]
						local Source = sf:FindFirstChild("Source")
						local Lines = sf:FindFirstChild("Lines")
						Source.ZIndex = Source.ZIndex + (my_index * 10)
						Lines.ZIndex = Lines.ZIndex + (my_index * 10)

						Source.TextEditable = not console_options.readonly

						do
							for i,v in pairs(Source:GetChildren()) do
								v.ZIndex = v.ZIndex + (my_index * 10) + 1
							end
						end
						Source.Comments.ZIndex = Source.Comments.ZIndex + 1

						do
							local lua_keywords = {"and", "break", "do", "else", "elseif", "end", "false", "for", "function", "goto", "if", "in", "local", "nil", "not", "or", "repeat", "return", "then", "true", "until", "while"}
							local global_env = {"getrawmetatable", "newcclosure", "islclosure", "setclipboard", "game", "workspace", "script", "math", "string", "table", "print", "wait", "BrickColor", "Color3", "next", "pairs", "ipairs", "select", "unpack", "Instance", "Vector2", "Vector3", "CFrame", "Ray", "UDim2", "Enum", "assert", "error", "warn", "tick", "loadstring", "_G", "shared", "getfenv", "setfenv", "newproxy", "setmetatable", "getmetatable", "os", "debug", "pcall", "ypcall", "xpcall", "rawequal", "rawset", "rawget", "tonumber", "tostring", "type", "typeof", "_VERSION", "coroutine", "delay", "require", "spawn", "LoadLibrary", "settings", "stats", "time", "UserSettings", "version", "Axes", "ColorSequence", "Faces", "ColorSequenceKeypoint", "NumberRange", "NumberSequence", "NumberSequenceKeypoint", "gcinfo", "elapsedTime", "collectgarbage", "PhysicalProperties", "Rect", "Region3", "Region3int16", "UDim", "Vector2int16", "Vector3int16", "load", "fire", "Fire"}

							local Highlight = function(string, keywords)
								local K = {}
								local S = string
								local Token =
									{
									["="] = true,
									["."] = true,
									[","] = true,
									["("] = true,
									[")"] = true,
									["["] = true,
									["]"] = true,
									["{"] = true,
									["}"] = true,
									[":"] = true,
									["*"] = true,
									["/"] = true,
									["+"] = true,
									["-"] = true,
									["%"] = true,
									[";"] = true,
									["~"] = true
								}
								for i, v in pairs(keywords) do
									K[v] = true
								end
								S = S:gsub(".", function(c)
									if Token[c] ~= nil then
										return "\32"
									else
										return c
									end
								end)
								S = S:gsub("%S+", function(c)
									if K[c] ~= nil then
										return c
									else
										return (" "):rep(#c)
									end
								end)

								return S
							end

							local hTokens = function(string)
								local Token =
									{
									["="] = true,
									["."] = true,
									[","] = true,
									["("] = true,
									[")"] = true,
									["["] = true,
									["]"] = true,
									["{"] = true,
									["}"] = true,
									[":"] = true,
									["*"] = true,
									["/"] = true,
									["+"] = true,
									["-"] = true,
									["%"] = true,
									[";"] = true,
									["~"] = true
								}
								local A = ""
								string:gsub(".", function(c)
									if Token[c] ~= nil then
										A = A .. c
									elseif c == "\n" then
										A = A .. "\n"
									elseif c == "\t" then
										A = A .. "\t"
									else
										A = A .. "\32"
									end
								end)

								return A
							end

							local strings = function(string)
								local highlight = ""
								local quote = false
								string:gsub(".", function(c)
									if quote == false and c == "\34" then
										quote = true
									elseif quote == true and c == "\34" then
										quote = false
									end
									if quote == false and c == "\34" then
										highlight = highlight .. "\34"
									elseif c == "\n" then
										highlight = highlight .. "\n"
									elseif c == "\t" then
										highlight = highlight .. "\t"
									elseif quote == true then
										highlight = highlight .. c
									elseif quote == false then
										highlight = highlight .. "\32"
									end
								end)

								return highlight
							end

							local info = function(string)
								local highlight = ""
								local quote = false
								string:gsub(".", function(c)
									if quote == false and c == "[" then
										quote = true
									elseif quote == true and c == "]" then
										quote = false
									end
									if quote == false and c == "]" then
										highlight = highlight .. "]"
									elseif c == "\n" then
										highlight = highlight .. "\n"
									elseif c == "\t" then
										highlight = highlight .. "\t"
									elseif quote == true then
										highlight = highlight .. c
									elseif quote == false then
										highlight = highlight .. "\32"
									end
								end)

								return highlight
							end

							local comments = function(string)
								local ret = ""
								string:gsub("[^\r\n]+", function(c)
									local comm = false
									local i = 0
									c:gsub(".", function(n)
										i = i + 1
										if c:sub(i, i + 1) == "--" then
											comm = true
										end
										if comm == true then
											ret = ret .. n
										else
											ret = ret .. "\32"
										end
									end)
									ret = ret
								end)

								return ret
							end

							local numbers = function(string)
								local A = ""
								string:gsub(".", function(c)
									if tonumber(c) ~= nil then
										A = A .. c
									elseif c == "\n" then
										A = A .. "\n"
									elseif c == "\t" then
										A = A .. "\t"
									else
										A = A .. "\32"
									end
								end)

								return A
							end

                            local function highlight_logs(s)
                                local result = s
                                for _, name in ipairs({"print","warn","error","console.log"}) do
                                    local pat = name:gsub("%.", "%%.")
                                    result = result:gsub(pat .. "%s*%b()", '<font color="rgb(130,255,170)">%0</font>')
                                end
                                return result
                            end

							local highlight_lua = function(type)
								if type == "Text" then
									Source.Text = Source.Text:gsub("\13", "")
									Source.Text = Source.Text:gsub("\t", "      ")
									local s = Source.Text

									Source.Keywords.Text = Highlight(s, lua_keywords)
									Source.Globals.Text = Highlight(s, global_env)
									Source.RemoteHighlight.Text = Highlight(s, {"FireServer", "fireServer", "InvokeServer", "invokeServer"})
									Source.Tokens.Text = hTokens(s)
									Source.Numbers.Text = numbers(s)
									Source.Strings.Text = strings(s)
									Source.Comments.Text = comments(s)

									local lin = 1
									s:gsub("\n", function()
										lin = lin + 1
									end)

									Lines.Text = ""
									for i = 1, lin do
										Lines.Text = Lines.Text .. i .. "\n"
									end

									sf.CanvasSize = UDim2.new(0, 0, lin * 0.153846154, 0)
								end

								local highlight_logs = function(type)
                                    if type == "Text" then
                                        Source.Text = Source.Text:gsub("\13", "")
                                        Source.Text = Source.Text:gsub("\t", "      ")
                                        local s = Source.Text
                                        Source.Keywords.Text     = Highlight(s, lua_keywords)
                                        Source.Globals.Text      = Highlight(s, global_env)
                                        Source.RemoteHighlight.Text = Highlight(s, {"FireServer", "fireServer", "InvokeServer", "invokeServer"})
                                        Source.Tokens.Text       = hTokens(s)
                                        Source.Numbers.Text      = numbers(s)
                                        Source.Strings.Text      = strings(s)
                                        Source.Comments.Text     = comments(s)
                                        Source.Logs.Text = highlight_logs(s)
                                        local lin = 1
                                        s:gsub("\n", function() lin = lin + 1 end)
                                        Lines.Text = ""
                                        for i = 1, lin do
                                            Lines.Text = Lines.Text .. i .. "\n"
                                        end

                                        sf.CanvasSize = UDim2.new(0, 0, lin * 0.153846154, 0)
                                    end
								end
								if type == "Text" then
									Source.Text = Source.Text:gsub("\13", "")
									Source.Text = Source.Text:gsub("\t", "      ")
									local s = Source.Text

									Source.Info.Text = info(s)

									local lin = 1
									s:gsub("\n", function()
										lin = lin + 1
									end)

									sf.CanvasSize = UDim2.new(0, 0, lin * 0.153846154, 0)
								end
							end

							if console_options.source == "Lua" then
								highlight_lua("Text")
								Source.Changed:Connect(highlight_lua)
							elseif console_options.source == "Logs" then
								Lines.Visible = false

								highlight_logs("Text")
								Source.Changed:Connect(highlight_logs)
							end

							function console_data:Set(code)
								Source.Text = tostring(code)
							end

							function console_data:Get()
								return Source.Text
							end

							function console_data:Log(msg)
								Source.Text = Source.Text .. "[*] " .. tostring(msg) .. "\n"
							end

						end

						return console_data, console
					end

					function tab_data:AddList(list_title)
						local list_data = {}
						list_title = tostring(list_title or "List")

						local list = make("Frame", {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y,
							Size = UDim2.new(1, 0, 0, 0), ZIndex = 5})
						make("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, list)
						local head = make("TextLabel", {Name = "Head", BackgroundTransparency = 1, LayoutOrder = 0,
							Size = UDim2.new(1, 0, 0, 22), Font = Enum.Font.GothamBold, Text = list_title, TextColor3 = theme.text,
							TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5}, list)
						make("UIPadding", {PaddingLeft = UDim.new(0, 4)}, head)
						local rule = make("Frame", {Name = "Rule", BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
							LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 2), ZIndex = 5}, list)
						circle(rule)
						local rule_gradient = make("UIGradient", {}, rule)
						list.Parent = new_tab
						finish(list)

						local acc = accent_ref()
						on_accent(function(c)
							rule_gradient.Color = ColorSequence.new(c, darken(c, 0.6))
						end)

						local rows = {}
						local order = 1

						function list_data:SetTitle(text)
							head.Text = tostring(text or "")
						end

						function list_data:AddItem(item_options)
							local item_data = {}
							item_options = typeof(item_options) == "table" and item_options or {}
							order = order + 1

							local lines = {}
							local action = nil

							local row = make("Frame", {Name = "Item", BackgroundColor3 = theme.element, BorderSizePixel = 0,
								LayoutOrder = order, Size = UDim2.new(1, 0, 0, 68), ZIndex = 5})
							round(row, 8)
							outline(row, theme.stroke, 1, 0)
							local logo = make("ImageLabel", {Name = "Logo", AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = theme.off,
								BorderSizePixel = 0, Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.new(0, 48, 0, 48),
								ScaleType = Enum.ScaleType.Fit, ZIndex = 6}, row)
							round(logo, 8)
							make("Frame", {Name = "Divider", AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = theme.stroke,
								BorderSizePixel = 0, Position = UDim2.new(0, 68, 0.5, 0), Size = UDim2.new(0, 1, 1, -20), ZIndex = 6}, row)
							local lines_frame = make("Frame", {Name = "Lines", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0, 0.5),
								Position = UDim2.new(0, 80, 0.5, 0), Size = UDim2.new(1, -92, 0, 17), ZIndex = 6}, row)
							make("UIListLayout", {Padding = UDim.new(0, 0), SortOrder = Enum.SortOrder.LayoutOrder,
								VerticalAlignment = Enum.VerticalAlignment.Center}, lines_frame)
							row.Parent = list
							finish(row)
							table.insert(rows, row)

							local function layout()
								local n = math.max(#lines, 1)
								row.Size = UDim2.new(1, 0, 0, math.max(68, 24 + n * 17))
								lines_frame.Size = UDim2.new(1, -(92 + (action and 92 or 0)), 0, n * 17)
							end

							local function set_lines(texts)
								for _, c in ipairs(lines_frame:GetChildren()) do
									if c:IsA("TextLabel") then
										c:Destroy()
									end
								end
								lines = {}
								for i, text in ipairs(texts) do
									local line = make("TextLabel", {BackgroundTransparency = 1, LayoutOrder = i, Size = UDim2.new(1, 0, 0, 17),
										Font = (i == 1) and Enum.Font.GothamBold or Enum.Font.GothamMedium, RichText = true,
										Text = tostring(text), TextColor3 = (i == 1) and theme.text or theme.subtext,
										TextSize = (i == 1) and 14 or 12, TextXAlignment = Enum.TextXAlignment.Left,
										TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7}, lines_frame)
									finish(line)
									table.insert(lines, line)
								end
								layout()
							end

							local function set_button(text, callback)
								if action then
									action:Destroy()
									action = nil
								end
								if text == nil then
									layout()
									return
								end
								callback = typeof(callback) == "function" and callback or function() end

								local b = make("TextButton", {Name = "Action", AutoButtonColor = false, AnchorPoint = Vector2.new(1, 0.5),
									BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ClipsDescendants = true,
									Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.new(0, 76, 0, 30), Font = Enum.Font.GothamBold,
									Text = tostring(text), TextColor3 = Color3.new(1, 1, 1), TextSize = 13, ZIndex = 6}, row)
								round(b, 7)
								local grad = make("UIGradient", {Rotation = 90}, b)
								local edge = outline(b, Color3.new(1, 1, 1), 1, 0.75)
								on_accent(function(c)
									if b.Parent then
										grad.Color = ColorSequence.new(lighten(c, 0.12), darken(c, 0.3))
										edge.Color = lighten(c, 0.45)
									end
								end)
								b.MouseEnter:Connect(function()
									Resize(edge, {Transparency = 0.15}, 0.12)
								end)
								b.MouseLeave:Connect(function()
									Resize(edge, {Transparency = 0.75}, 0.12)
								end)
								b.Activated:Connect(function()
									local pt = gMouse()
									ripple(b, pt.X, pt.Y)
									pcall(callback, item_data)
								end)
								finish(b)
								action = b
								layout()
							end

							function item_data:SetLogo(id)
								if id == nil or id == "" then
									logo.Image = ""
								else
									logo.Image = to_asset(id)
								end
							end

							function item_data:SetLines(texts)
								set_lines(typeof(texts) == "table" and texts or {tostring(texts)})
							end

							function item_data:SetButton(text, callback)
								set_button(text, callback)
							end

							function item_data:Remove()
								for i, v in ipairs(rows) do
									if v == row then
										table.remove(rows, i)
										break
									end
								end
								row:Destroy()
							end

							item_data:SetLogo(item_options.logo)
							set_lines(typeof(item_options.lines) == "table" and item_options.lines or {tostring(item_options.title or "Item")})
							if typeof(item_options.button) == "table" then
								set_button(item_options.button.text or "Use", item_options.button.callback)
							end

							return item_data, row
						end

						function list_data:Clear()
							for _, v in ipairs(rows) do
								v:Destroy()
							end
							rows = {}
						end

						return list_data, list
					end
					function tab_data:AddHorizontalAlignment()
						local ha_data = {}

						local ha = make("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34), ZIndex = 5})
						make("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8),
							SortOrder = Enum.SortOrder.LayoutOrder}, ha)
						ha.Parent = new_tab
						finish(ha)

						local function rebalance()
							local kids = {}
							for _, c in ipairs(ha:GetChildren()) do
								if c:IsA("GuiObject") then
									table.insert(kids, c)
								end
							end
							local n = #kids
							for _, c in ipairs(kids) do
								c.Size = UDim2.new(1 / n, -(8 * (n - 1)) / n, 0, 34)
							end
						end

						function ha_data:AddButton(...)
							local data, object
							local ret = {tab_data:AddButton(...)}
							if typeof(ret[1]) == "table" then
								data = ret[1]
								object = ret[2]
								object.Parent = ha
								rebalance()
								return data, object
							else
								object = ret[1]
								object.Parent = ha
								rebalance()
								return object
							end
						end

						return ha_data, ha
					end

					function tab_data:AddFolder(folder_name)
						local folder_data = {}

						folder_name = tostring(folder_name or "New Folder")

						local HEAD = 38

						local folder = make("Frame", {BackgroundColor3 = theme.folder, BorderSizePixel = 0, ClipsDescendants = true,
							Size = UDim2.new(1, 0, 0, HEAD), ZIndex = 4})
						round(folder, 8)
						outline(folder, theme.stroke, 1, 0)

						local button = make("TextButton", {Name = "Button", AutoButtonColor = false, BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, HEAD), Text = "", ZIndex = 5}, folder)
						local stripe = make("Frame", {Name = "Stripe", AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = Color3.new(1, 1, 1),
							BorderSizePixel = 0, Position = UDim2.new(0, 8, 0.5, 0), Size = UDim2.new(0, 3, 0, 16), ZIndex = 6}, button)
						circle(stripe)
						make("TextLabel", {Name = "Title", BackgroundTransparency = 1, Position = UDim2.new(0, 22, 0, 0),
							Size = UDim2.new(1, -52, 1, 0), Font = Enum.Font.GothamBold, Text = folder_name, TextColor3 = theme.text,
							TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6}, button)
						local toggle = make("TextLabel", {Name = "Toggle", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
							Position = UDim2.new(1, -18, 0.5, 0), Size = UDim2.new(0, 16, 0, 16), Font = Enum.Font.GothamBold, Text = ">",
							TextColor3 = theme.subtext, TextSize = 14, ZIndex = 6}, button)
						local objects = make("Frame", {Name = "Objects", BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y,
							Position = UDim2.new(0, 8, 0, HEAD + 2), Size = UDim2.new(1, -16, 0, 0), ZIndex = 4}, folder)
						local layout = make("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, objects)
						folder.Parent = new_tab
						finish(folder)

						on_accent(function(c)
							stripe.BackgroundColor3 = c
						end)

						local open = false
						local function refresh()
							local h = open and (HEAD + 2 + layout.AbsoluteContentSize.Y + 10) or HEAD
							Resize(folder, {Size = UDim2.new(1, 0, 0, h)}, options.tween_time * 1.5)
						end
						layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(refresh)

						button.Activated:Connect(function()
							open = not open
							Resize(toggle, {Rotation = open and 90 or 0}, options.tween_time)
							refresh()
						end)

						for i, v in pairs(tab_data) do
							if type(i) == "string" and i:sub(1, 3) == "Add" then
								folder_data[i] = function(...)
									local data, object
									local ret = {v(...)}
									if typeof(ret[1]) == "table" then
										data = ret[1]
										object = ret[2]
										object.Parent = objects
										return data, object
									else
										object = ret[1]
										object.Parent = objects
										return object
									end
								end
							end
						end

						return folder_data, folder
					end

					function tab_data:AddColumns()
						local columns_data = {}

						local row = make("Frame", {Name = "Columns", BackgroundTransparency = 1,
							AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0), ZIndex = 4})
						make("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10),
							SortOrder = Enum.SortOrder.LayoutOrder}, row)
						row.Parent = new_tab
						finish(row)

						local function make_column()
							local col_data = {}
							local col = make("Frame", {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y,
								Size = UDim2.new(0.5, -5, 0, 0), ZIndex = 4}, row)
							make("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, col)

							for i, v in pairs(tab_data) do
								if type(i) == "string" and i:sub(1, 3) == "Add" and i ~= "AddColumns" then
									col_data[i] = function(...)
										local data, object
										local ret = {v(...)}
										if typeof(ret[1]) == "table" then
											data = ret[1]
											object = ret[2]
											object.Parent = col
											return data, object
										else
											object = ret[1]
											object.Parent = col
											return object
										end
									end
								end
							end

							return col_data
						end

						columns_data.Left = make_column()
						columns_data.Right = make_column()

						return columns_data, row
					end
				end

				return tab_data, new_tab
			end
		end
	end

	do
		for i, v in pairs(Window:GetDescendants()) do
			if hasprop(v, "ZIndex") then
				v.ZIndex = v.ZIndex + (my_index * 10)
			end
		end
	end

	function window_data:SaveConfig(config_name)
		config_name = tostring(config_name or "default")
		local ok, writefile_fn = pcall(function() return writefile end)
		if not ok or typeof(writefile_fn) ~= "function" then
			return false, "writefile is not available in this executor"
		end
		local data = {}
		for name, entry in pairs(window_data.flags) do
			local ok2, value = pcall(entry.get)
			if ok2 then
				data[name] = value
			end
		end
		local ok3, encoded = pcall(function() return HttpService:JSONEncode(data) end)
		if not ok3 then
			return false, "failed to encode config"
		end
		local ok4 = pcall(function()
			if not isfolder or not isfolder("zb7_configs") then
				if makefolder then pcall(makefolder, "zb7_configs") end
			end
			writefile("zb7_configs/" .. config_name .. ".json", encoded)
		end)
		return ok4
	end

	function window_data:LoadConfig(config_name)
		config_name = tostring(config_name or "default")
		local ok, readfile_fn = pcall(function() return readfile end)
		if not ok or typeof(readfile_fn) ~= "function" then
			return false, "readfile is not available in this executor"
		end
		local ok2, raw = pcall(readfile, "zb7_configs/" .. config_name .. ".json")
		if not ok2 then
			return false, "config file not found"
		end
		local ok3, data = pcall(function() return HttpService:JSONDecode(raw) end)
		if not ok3 or typeof(data) ~= "table" then
			return false, "failed to decode config"
		end
		for name, value in pairs(data) do
			local entry = window_data.flags[name]
			if entry then
				pcall(entry.set, value)
			end
		end
		return true
	end

	return window_data, Window
end

return library
