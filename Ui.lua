local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

--------------------------------------------------------------------------------------------------------------------------------------------
--- Close UI
local ToggleUI = Instance.new("ScreenGui")
local ToggleButton = Instance.new("ImageButton")
local ToggleButtonHUI = Instance.new("UICorner")

ToggleUI.Name = "ToggleUI"
ToggleUI.Parent = game.CoreGui
ToggleUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = ToggleUI
ToggleButton.BackgroundColor3 = Color3.fromRGB(30, 20, 20)
ToggleButton.BackgroundTransparency = 1
ToggleButton.BorderSizePixel = 0
ToggleButton.Position = UDim2.new(0.120833337, 0, 0.0952890813, 0)
ToggleButton.Size = UDim2.new(0, 50, 0, 50)
ToggleButton.Image = "rbxassetid://95800489232564"
ToggleButton.Draggable = true

ToggleButtonHUI.CornerRadius = UDim.new(1, 0)
ToggleButtonHUI.Parent = ToggleButton

ToggleButton.MouseButton1Click:Connect(function()
    game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
    game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
end)

--------------------------------------------------------------------------------------------------------------------------------------------
-- Main Window
local Window = Fluent:CreateWindow({
	Title = "Matsune-Blox Fruit |[Free]",
	SubTitle = "by no",
	TabWidth = 160,
	Size = UDim2.fromOffset(500, 350),
	Acrylic = true,
	Theme = "Dark",
	MinimizeKey = Enum.KeyCode.LeftControl
})

--------------------------------------------------------------------------------------------------------------------------------------------
-- Thêm các Tab
local ToggleTab   = Window:AddTab({ Title = "Toggle",   Icon = "toggle-left" })
local FarmTab     = Window:AddTab({ Title = "Farm",     Icon = "leaf" })
local CombatTab   = Window:AddTab({ Title = "Combat",   Icon = "swords" })
local TeleportTab = Window:AddTab({ Title = "Teleport", Icon = "map" })
local MiscTab     = Window:AddTab({ Title = "Misc",     Icon = "settings" })
local SettingsTab = Window:AddTab({ Title = "Settings", Icon = "cog" })
