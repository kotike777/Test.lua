local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Настройки
local INCREASE_AMOUNT = 5 -- На сколько увеличивать скорость
local MAX_SPEED = 100     -- Предел скорости
local TARGET_COLOR = Color3.fromRGB(170, 0, 255) -- Цвет ваших копий (RGB)

-- Функция обработки касания
local function checkPart(part)
    if part:IsA("BasePart") and part.Color == TARGET_COLOR then
        part.Touched:Connect(function(hit)
            if hit.Parent == character then
                if humanoid.WalkSpeed < MAX_SPEED then
                    humanoid.WalkSpeed = humanoid.WalkSpeed + INCREASE_AMOUNT
                    -- Добавим эффект для понимания, что ускорение сработало
                    print("Скорость увеличена до: " .. humanoid.WalkSpeed)
                end
            end
        end)
    end
end

-- Сканируем Workspace на наличие объектов нужного цвета
for _, obj in pairs(workspace:GetDescendants()) do
    checkPart(obj)
end

-- Если объекты появляются динамически (добавляются в игру позже)
workspace.DescendantAdded:Connect(checkPart)

