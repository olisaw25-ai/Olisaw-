
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "AimMenu"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local open = Instance.new("TextButton")
open.Parent = gui
open.Size = UDim2.fromOffset(45, 35)
open.Position = UDim2.fromOffset(20, 200)
open.Text = "AIM"
open.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
open.TextColor3 = Color3.new(1,1,1)

local toggle = Instance.new("TextButton")
toggle.Parent = gui
toggle.Size = UDim2.fromOffset(140, 40)
toggle.Position = UDim2.fromOffset(20, 240)
toggle.Text = "AIMBOT: OFF"
toggle.Visible = false
toggle.BackgroundColor3 = Color3.fromRGB(50,50,50)
toggle.TextColor3 = Color3.new(1,1,1)

local enabled = false

open.MouseButton1Click:Connect(function()
    toggle.Visible = not toggle.Visible
end)

toggle.MouseButton1Click:Connect(function()
    enabled = not enabled
    toggle.Text = enabled and "AIMBOT: ON" or "AIMBOT: OFF"
    toggle.BackgroundColor3 = enabled
        and Color3.fromRGB(0,150,0)
        or Color3.fromRGB(50,50,50)
end)
