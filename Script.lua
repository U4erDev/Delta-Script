local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local lp = Players.LocalPlayer
local cam = workspace.CurrentCamera
local U4 = {FlySpd=50,CamSpd=1,WalkSpd=28,JumpSpd=80,SavedPos=nil,GhostPart=nil,Conns={}}
local sg = Instance.new("ScreenGui", lp:WaitForChild("PlayerGui"))
sg.Name, sg.ResetOnSpawn = "U4erDevUI", false
local loadBox = Instance.new("Frame", sg)
loadBox.Size, loadBox.Position, loadBox.BackgroundColor3 = UDim2.fromOffset(320,120), UDim2.fromScale(0.5,0.5)-UDim2.fromOffset(160,60), Color3.fromRGB(15,15,20)
Instance.new("UIStroke", loadBox).Color = Color3.fromRGB(138,43,226)
local lTitle = Instance.new("TextLabel", loadBox)
lTitle.Size, lTitle.BackgroundTransparency, lTitle.Text = UDim2.new(1,0,0,50), 1, "U4erDev"
lTitle.TextColor3, lTitle.Font, lTitle.TextSize = Color3.fromRGB(168,85,247), Enum.Font.GothamBlack, 30
local barBg = Instance.new("Frame", loadBox)
barBg.Size, barBg.Position, barBg.BackgroundColor3 = UDim2.new(0.9,0,0,10), UDim2.new(0.05,0,1,-22), Color3.fromRGB(30,30,40)
local bar = Instance.new("Frame", barBg)
bar.Size, bar.BackgroundColor3 = UDim2.new(0,0,1,0), Color3.fromRGB(0,255,255)
local main = Instance.new("Frame", sg)
main.Size, main.Position, main.BackgroundColor3, main.Visible = UDim2.fromOffset(460,310), UDim2.fromScale(0.5,0.5)-UDim2.fromOffset(230,155), Color3.fromRGB(14,14,18), false
Instance.new("UIStroke", main).Color = Color3.fromRGB(147,51,234)
local greet = Instance.new("TextLabel", main)
greet.Size, greet.Position, greet.BackgroundTransparency = UDim2.new(0.8,0,0,34), UDim2.fromOffset(12,6), 1
greet.Text, greet.TextXAlignment = "Welcome back, U4erDev(Dani)", Enum.TextXAlignment.Left
greet.TextColor3, greet.Font, greet.TextSize = Color3.fromRGB(192,132,252), Enum.Font.GothamBold, 14
local xBtn = Instance.new("TextButton", main)
xBtn.Size, xBtn.Position, xBtn.Text = UDim2.fromOffset(30,30), UDim2.new(1,-36,0,8), "X"
xBtn.BackgroundColor3, xBtn.TextColor3 = Color3.fromRGB(30,20,45), Color3.fromRGB(216,180,254)
local uBtn = Instance.new("TextButton", sg)
uBtn.Size, uBtn.Position, uBtn.Text, uBtn.Visible = UDim2.fromOffset(42,42), UDim2.fromOffset(20,200), "U", false
uBtn.BackgroundColor3, uBtn.TextColor3, uBtn.Font, uBtn.TextSize = Color3.fromRGB(15,15,20), Color3.fromRGB(168,85,247), Enum.Font.GothamBlack, 20
Instance.new("UIStroke", uBtn).Color = Color3.fromRGB(138,43,226)
local scroll = Instance.new("ScrollingFrame", main)
scroll.Size, scroll.Position, scroll.BackgroundTransparency = UDim2.new(1,-24,1,-52), UDim2.fromOffset(12,44), 1
local list = Instance.new("UIListLayout", scroll); list.Padding = UDim.new(0,6)
local function addBtn(txt, cb)
	local b = Instance.new("TextButton", scroll)
	b.Size, b.BackgroundColor3, b.TextColor3, b.Font, b.TextSize = UDim2.new(1,-6,0,32), Color3.fromRGB(24,18,34), Color3.new(1,1,1), Enum.Font.GothamSemibold, 13
	b.Text = txt; Instance.new("UIStroke", b).Color = Color3.fromRGB(126,34,206)
	b.MouseButton1Click:Connect(function() cb(b) end); return b
end
xBtn.MouseButton1Click:Connect(function() main.Visible, uBtn.Visible = false, true end)
uBtn.MouseButton1Click:Connect(function() main.Visible, uBtn.Visible = true, false end)
task.spawn(function()
	for i = 1, 100 do
		bar.Size = UDim2.new(i/100, 0, 1, 0)
		task.wait(0.015)
	end
	loadBox:Destroy(); main.Visible = true
end)
local function makeESP(model, col)
	if model and not model:FindFirstChild("U4ESP") then
		local h = Instance.new("Highlight", model); h.Name, h.FillColor, h.OutlineColor = "U4ESP", col, Color3.new(1,1,1)
	end
end
addBtn("Advanced ESP (All Players)", function()
	for _, p in ipairs(Players:GetPlayers()) do if p ~= lp and p.Character then makeESP(p.Character, Color3.fromRGB(168,85,247)) end end
end)
addBtn("NPC ESP (All NPC)", function()
	for _, m in ipairs(workspace:GetDescendants()) do if m:IsA("Model") and m:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(m) then makeESP(m, Color3.fromRGB(0,255,255)) end end
end)
local function makeESP(model, col)
	if model and not model:FindFirstChild("U4ESP") then
		local h = Instance.new("Highlight", model); h.Name, h.FillColor, h.OutlineColor = "U4ESP", col, Color3.new(1,1,1)
	end
end
addBtn("Advanced ESP (All Players)", function()
	for _, p in ipairs(Players:GetPlayers()) do if p ~= lp and p.Character then makeESP(p.Character, Color3.fromRGB(168,85,247)) end end
end)
addBtn("NPC ESP (All NPC)", function()
	for _, m in ipairs(workspace:GetDescendants()) do if m:IsA("Model") and m:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(m) then makeESP(m, Color3.fromRGB(0,255,255)) end end
end)
local flyBox = Instance.new("Frame", sg)
flyBox.Size, flyBox.Position, flyBox.BackgroundColor3, flyBox.Visible = UDim2.fromOffset(150,40), UDim2.fromOffset(20,260), Color3.fromRGB(10,10,12), false
local spdLbl = Instance.new("TextLabel", flyBox); spdLbl.Size, spdLbl.BackgroundTransparency, spdLbl.TextColor3 = UDim2.fromOffset(70,40), 1, Color3.new(1,1,1)
local plus = Instance.new("TextButton", flyBox); plus.Size, plus.Position, plus.Text = UDim2.fromOffset(35,30), UDim2.fromOffset(72,5), "+"
local minus = Instance.new("TextButton", flyBox); minus.Size, minus.Position, minus.Text = UDim2.fromOffset(35,30), UDim2.fromOffset(110,5), "-"
local flying, bv, bg = false
local function syncFly() spdLbl.Text = tostring(U4.FlySpd) end; syncFly()
plus.MouseButton1Click:Connect(function() U4.FlySpd += 10; syncFly() end)
minus.MouseButton1Click:Connect(function() U4.FlySpd = math.max(10, U4.FlySpd - 10); syncFly() end)
addBtn("Toggle Fly", function(b)
	flying = not flying; flyBox.Visible = flying; local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
	if flying and hrp then
		bv = Instance.new("BodyVelocity", hrp); bv.MaxForce = Vector3.one * 1e6
		U4.Conns.Fly = RunService.RenderStepped:Connect(function()
			local d = Vector3.zero
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then d += cam.CFrame.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then d -= cam.CFrame.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then d -= cam.CFrame.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then d += cam.CFrame.RightVector end
			bv.Velocity = d * U4.FlySpd
		end)
		b.Text = "Toggle Fly: ON"
	else if U4.Conns.Fly then U4.Conns.Fly:Disconnect() end; if bv then bv:Destroy() end; b.Text = "Toggle Fly" end
end)
addBtn("Toggle Noclip", function(b)
	if U4.Conns.Noclip then U4.Conns.Noclip:Disconnect(); U4.Conns.Noclip = nil; b.Text = "Toggle Noclip" else
		U4.Conns.Noclip = RunService.Stepped:Connect(function()
			if lp.Character then for _, v in ipairs(lp.Character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide = false end end end
		end); b.Text = "Toggle Noclip: ON"
	end
end)
addBtn("Wall TP", function()
	local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
	if hrp then hrp.CFrame = hrp.CFrame + hrp.CFrame.LookVector * 12 end
end)
addBtn("Save Spawn Point", function(b)
	local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
	if hrp then U4.SavedPos = hrp.CFrame; b.Text = "Saved Spawn Point!" end
end)
addBtn("TP to Saved Point", function()
	local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
	if hrp and U4.SavedPos then hrp.CFrame = U4.SavedPos end
end)
addBtn("TP to Nearest Player", function()
	local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
	for _, p in ipairs(Players:GetPlayers()) do if p ~= lp and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and hrp then hrp.CFrame = p.Character.HumanoidRootPart.CFrame * CFrame.new(0,0,-4); break end end
end)
addBtn("Rejoin", function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, lp) end)
local function hop(fullMode)
	local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100"):format(game.PlaceId)
	local ok, res = pcall(function() return HttpService:JSONDecode(game:HttpGet(url)) end)
	if ok and res and res.data then
		for _, s in ipairs(res.data) do
			local cond = fullMode and (s.playing >= s.maxPlayers - 1) or (s.playing < s.maxPlayers)
			if s.id ~= game.JobId and cond then TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, lp); break end
		end
	end
end
addBtn("Server Hop", function() hop(false) end); addBtn("Full Server Hop", function() hop(true) end)
addBtn("Toggle Ghost", function(b)
	local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
	if not U4.GhostPart and hrp then
		local anchorPos = hrp.CFrame; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = anchorPos * CFrame.new(0,8,12)
		hrp.CFrame = CFrame.new(0, -120, 0); U4.GhostPart = anchorPos; b.Text = "Toggle Ghost: ON"
	elseif U4.GhostPart and hrp then
		hrp.CFrame = U4.GhostPart; cam.CameraType = Enum.CameraType.Custom; U4.GhostPart = nil; b.Text = "Toggle Ghost"
	end
end)
addBtn("Inf Speed", function() local h = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid"); if h then h.WalkSpeed = U4.WalkSpd end end)
addBtn("Inf Jump", function()
	if not U4.Conns.Jump then U4.Conns.Jump = UserInputService.JumpRequest:Connect(function()
		local h = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid"); if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
	end) end
end)
addBtn("TPWalk", function()
	if not U4.Conns.TPW then U4.Conns.TPW = RunService.Heartbeat:Connect(function(dt)
		local h = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid"); local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
		if h and hrp and h.MoveDirection.Magnitude > 0 then hrp.CFrame += h.MoveDirection * (U4.WalkSpd * dt) end
	end) end
end)
addBtn("Shiftlock", function() local h = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid"); if h then h.CameraOffset = h.CameraOffset.X == 0 and Vector3.new(2,0,0) or Vector3.zero end end)
addBtn("Toggle Freecam", function(b)
	if not U4.Conns.FC then
		cam.CameraType = Enum.CameraType.Scriptable; local cf = cam.CFrame
		U4.Conns.FC = RunService.RenderStepped:Connect(function()
			local mv = Vector3.zero
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then mv += cf.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then mv -= cf.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then mv -= cf.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then mv += cf.RightVector end
			cf += mv * U4.CamSpd; cam.CFrame = cf
		end); b.Text = "Toggle Freecam: ON"
	else U4.Conns.FC:Disconnect(); U4.Conns.FC = nil; cam.CameraType = Enum.CameraType.Custom; b.Text = "Toggle Freecam" end
end)
addBtn("Freecam Speed +", function(b) U4.CamSpd = (U4.CamSpd % 5) + 0.5; b.Text = "Freecam Speed: "..U4.CamSpd end)
addBtn("Reduce Lag", function()
	settings().Rendering.QualityLevel = Enum.QualityLevel.Level01; Lighting.GlobalShadows = false
	for _, v in ipairs(workspace:GetDescendants()) do if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = false end end
end)
U4.HitboxSize = 10
U4.HitboxOn = false
local function applyHitbox(model, active)
	local hrp = model and model:FindFirstChild("HumanoidRootPart")
	if hrp and hrp:IsA("BasePart") then
		hrp.Size = active and Vector3.one * U4.HitboxSize or Vector3.new(2, 2, 1)
		hrp.Transparency = active and 0.65 or 1
		hrp.CanCollide = false
	end
end
addBtn("Hitbox All Player", function(b)
	U4.HitboxOn = not U4.HitboxOn
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= lp and p.Character then applyHitbox(p.Character, U4.HitboxOn) end
	end
	b.Text = U4.HitboxOn and "Hitbox All Player: ON" or "Hitbox All Player"
end)
addBtn("Hitbox All NPC", function(b)
	U4.HitboxOn = not U4.HitboxOn
	for _, m in ipairs(workspace:GetDescendants()) do
		if m:IsA("Model") and m:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(m) then
			applyHitbox(m, U4.HitboxOn)
		end
	end
	b.Text = U4.HitboxOn and "Hitbox All NPC: ON" or "Hitbox All NPC"
end)
