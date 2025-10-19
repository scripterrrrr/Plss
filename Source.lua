local p = game.Players.LocalPlayer
local Pg = p:WaitForChild("PlayerGui")
local rs = game:GetService("RunService")
local A = "DStep"
local H = 200 
local D = false 
local h = 0 

local C = Instance.new("ScreenGui")
C.Name = "DG"
C.Parent = Pg

local T = Instance.new("TextButton")
T.Name = "ADB"
T.Size = UDim2.new(0, 150, 0, 50)
T.Position = UDim2.new(0.8, -75, 0.9, -25) 
T.TextColor3 = Color3.fromRGB(255, 255, 255)
T.Text = "DESYNC"
T.Font = Enum.Font.SourceSansBold
T.TextSize = 20
T.Parent = C

local function R(dt)
 h = h + dt * 0.1 
 if h >= 1 then
 h = 0
 end
 T.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
end

rs:BindToRenderStep("RStep", Enum.RenderPriority.Camera.Value + 1, R)

local function loop()
 if not D or not p.Character or not p.Character:FindFirstChild("HumanoidRootPart") then return end

 local HRP = p.Character.HumanoidRootPart
 if not HRP then return end

 local cp = HRP.CFrame.Position
 local sp = cp - Vector3.new(0, H, 0)

 pcall(function()
 HRP.CFrame = CFrame.new(sp)
 end)

 HRP.CFrame = CFrame.new(cp)
end

local function start(char)
 if D then return end 

 local HRP = char:WaitForChild("HumanoidRootPart", 5)
 if not HRP then return end

 D = true 

 rs:BindToRenderStep(A, Enum.RenderPriority.Heartbeat.Value, loop)
end

T.MouseButton1Click:Connect(function()
 if not D then
 start(p.Character or p.CharacterAdded:Wait())
 end
end)

p.CharacterAdded:Connect(function(char)
 if D then
 if rs:IsBound(A) then
  rs:UnbindFromRenderStep(A)
 end
 D = false

 wait(0.5) 
 start(char)
 end
end)
