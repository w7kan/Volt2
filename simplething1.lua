-- = условие =
if условие then
    -- код, если проходит по условию
end

-- = функция =
local function MyFunction()
    -- код функции
end
MyFunction() -- вызов

-- = цикл =
while условие do
    -- код цикла
    task.wait() -- обязательная пауза (любая)
end

-- = цикл перебора всех объектов в папке =
local items = workspace.itemsFolder:GetChildren() -- получает список всего, что внутри папки itemsFolder
for i, v in pairs(items) do
    -- 'i' - это индекс обьекта (если нам не важен индекс, по классике ставим _ )
    -- 'v' - это текущий объект, который цикл перебирает прямо сейчас
    -- Пример: v.Transparency = 1 (изменит свойство у ВСЕХ объектов в списке)
    -- можно добавить if v.Name == "name" then - код сработает только для предметов с нужным именем
end

-- = правильный цикл в отдельном потоке =
local function loop()
    while true do
        task.wait(1)
    end
end
task.spawn(loop) -- запустили в отдельном потоке

-- = самый быстрый цикл =
local connection = nil
local function startEveryFrame()
    connection = runService.RenderStepped:Connect(function()
        -- Этот код выполняется со скоростью FPS
        -- Внутри ОБЯЗАТЕЛЬНО использовать FindFirstChild, а не WaitForChild
    end)
end

-- = действия =
Instance.new("ТипОбъекта") -- создать любой объект
item.Parent = folder_path -- положить объект item в какую нибудь папку
object.Property = value -- изменить переменную внутри обьекта

-- == важное == --
object.WaitForChild("object_name") -- надежный способ получить предмет внутри
folder:GetDescendants() -- получает список ВСЕГО что внутри папки и папок внутри нее
folder:GetChildren() -- получает список всего, что внутри папки
object:Method() -- вызвать встроенную команду обьекта. основная - object:Destroy()

-- = разделить текст в таблицу =
local splitText = string.split(currentText, "/") -- знак / это разделение
-- если текст был 1/2 то таблица будет {1, 2}
text = tostring(value) -- преобразовать переменную в текст
value = tonumber(text) -- преобразовать текст в числовую переменную

-- = правильное получение сервисов =
local coreGui = game:GetService("CoreGui") -- скрытая папка для чит-меню
local runService = game:GetService("RunService") -- работа с кадрами
local uis = game:GetService("UserInputService") -- клавиатура и мышь
local players = game:GetService("Players") -- список игроков
local tweenService = game:GetService("TweenService") -- tween service
local vu = game:GetService("VirtualUser") -- virtualuser
