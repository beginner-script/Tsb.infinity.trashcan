local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local TweenService = game:GetService("TweenService")
local uis = game:GetService("UserInputService")
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

-- ================= 인트로 =================
local introGui = Instance.new("ScreenGui")
introGui.Name = "IntroGui"
introGui.ResetOnSpawn = false
introGui.Parent = playerGui

-- 배경
local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.new(0, 0, 0)
bg.BorderSizePixel = 0
bg.Parent = introGui

-- 텍스트 생성
local function createText(text, size)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.new(1, 1, 1)
    label.Font = Enum.Font.SourceSansBold
    label.TextScaled = true
    label.TextSize = size
    label.Parent = bg
    return label
end

-- 첫 텍스트
local text1 = createText("Made by lolbacondev_1", 80)
text1.TextTransparency = 1
TweenService:Create(text1, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
task.wait(1.5)
TweenService:Create(text1, TweenInfo.new(1), {TextTransparency = 1}):Play()
task.wait(1)

-- 두번째 텍스트
local text2 = createText("모바일 버전 출시 예정", 70)
text2.TextTransparency = 1
TweenService:Create(text2, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
task.wait(1)
TweenService:Create(text2, TweenInfo.new(1), {TextTransparency = 1}):Play()
task.wait(1)

-- 세번째 텍스트
local text3 = createText("E 키를 눌러 작동", 70)
text3.TextTransparency = 1
TweenService:Create(text3, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
task.wait(1)
TweenService:Create(bg, TweenInfo.new(1), {BackgroundTransparency = 1}):Play()
TweenService:Create(text3, TweenInfo.new(1), {TextTransparency = 1}):Play()
task.wait(1)

-- 인트로 GUI 제거
introGui:Destroy()

-- 인트로 끝 

-- 모든 쓰레기통 위치
local trashPositions = {
    CFrame.new(121.953453, 439.527344, 407.232025, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(72.2151031, 439.488281, -81.3822479, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(508.766602, 439.464844, -19.1403656, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(58.4590607, 439.449219, -275.26059, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(411.070374, 439.445312, 271.739319, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(-110.537064, 439.523438, 286.194611, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(447.087219, 439.464844, 228.916199, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(299.886475, 439.480469, 321.855194, 0.923881173, -0.000526666758, 0.382679135, 0.00116660062, 0.999998271, -0.00144020026, -0.382677704, 0.00177700771, 0.923880219),
    CFrame.new(126.398453, 439.4375, 182.860962, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(43.2541809, 439.632812, 166.788376, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(507.741455, 439.488281, 171.604034, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(-214.415909, 439.46875, 131.032166, 0.923881531, 3.36807352e-05, 0.382678568, 3.36807352e-05, 1, -0.000169326799, -0.382678568, 0.000169326799, 0.923881531),
    CFrame.new(173.699249, 439.4375, 158.917801, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(458.145599, 439.457031, 104.157127, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(-215.374466, 439.484375, -70.0110245, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(-8.20291138, 439.453125, 387.563904, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(458.619629, 439.441406, -5.89402151, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(320.668732, 439.492188, 53.4356194, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(2.36297607, 439.542969, 55.0222664, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(127.467255, 439.195312, -103.563225, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(437.67923, 439.453125, -192.728149, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(242.914001, 439.503906, -311.29776, 0.707134247, 0, 0.707079291, 0, 1, 0, -0.707079291, 0, 0.707134247),
    CFrame.new(-207.826553, 439.480469, -225.92157, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(436.410461, 439.492188, -104.724602, 0.923881531, 1.54557347e-05, 0.382678658, 0.000523436, 0.999998987, -0.00130409305, -0.3826783, 0.00140513526, 0.923880577),
    CFrame.new(138.616394, 439.488281, -315.248596, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(8.06893921, 439.449219, -261.340546, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531),
    CFrame.new(-63.5329437, 439.195312, -228.971527, 0.923881531, 0, 0.382678568, 0, 1, 0, -0.382678568, 0, 0.923881531)
}

local savedPos = nil

-- 랜덤 스레기통 
local function getRandomTrash()
    if #trashPositions == 0 then
        return nil
    end
    local index = math.random(1, #trashPositions)
    return trashPositions[index]
end

uis.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.E then
        savedPos = hrp.CFrame

        -- 좌클릭
        local VIM = game:GetService("VirtualInputManager")
        VIM:SendMouseButtonEvent(0, 0, 0, true, game, 0)
        task.wait()
        VIM:SendMouseButtonEvent(0, 0, 0, false, game, 0)

        -- 이동
        local target = getRandomTrash()
        if target then
            hrp.CFrame = target + Vector3.new(0, 3, 0)
        else
            warn("Trash list is empty!")
        end


        task.delay(1, function()
            if savedPos then
                hrp.CFrame = savedPos
                savedPos = nil
            end
        end)
    end
end)
