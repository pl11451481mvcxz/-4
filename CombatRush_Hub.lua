-- 加载 WindUI 库（带错误处理）
local WindUI
local success, err = pcall(function()
    WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
end)

if not success or not WindUI then
    warn("WindUI加载失败: " .. tostring(err))
    warn("尝试使用备用加载方式...")
    
    -- 备用方案：直接从原始代码加载
    success, err = pcall(function()
        WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/main.lua"))()
    end)
end

-- 如果还是加载失败，显示错误提示
if not WindUI then
    local player = game.Players.LocalPlayer
    local gui = Instance.new("ScreenGui")
    gui.Parent = player:WaitForChild("PlayerGui")
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 300, 0, 100)
    frame.Position = UDim2.new(0.5, -150, 0.5, -50)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    frame.Parent = gui
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.Text = "窗脚本加载失败\n请检查网络连接或稍后再试"
    label.TextSize = 16
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.BackgroundTransparency = 1
    label.Parent = frame
    
    return
end

-- 测试区域（暂无内容）

-- 渐变文字函数
function gradient(text, startColor, endColor)
    local result = ""
    local length = #text

    for i = 1, length do
        local t = (i - 1) / math.max(length - 1, 1)
        local r = math.floor((startColor.R + (endColor.R - startColor.R) * t) * 255)
        local g = math.floor((startColor.G + (endColor.G - startColor.G) * t) * 255)
        local b = math.floor((startColor.B + (endColor.B - startColor.B) * t) * 255)

        local char = text:sub(i, i)
        result = result .. "<font color=\"rgb(" .. r ..", " .. g .. ", " .. b .. ")\">" .. char .. "</font>"
    end

    return result
end

-- 用于记录用户是否点击了"继续"按钮
local Confirmed = false

-- 创建欢迎弹窗
WindUI:Popup({
    Title = "欢迎使用新版窗脚本",
    Icon = "info",
    Content = "窗脚本第二个版本",
    Buttons = {
        {
            Title = "取消",
            Callback = function() end,
            Variant = "Secondary",
        },
        {
            Title = "使用旧版窗脚本",
            Icon = "arrow-left",
            Callback = function() 
                -- 执行旧版窗脚本代码
                local oldSuccess, oldErr = pcall(function()
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/-3-/refs/heads/main/%E7%AA%97%E8%84%9A%E6%9C%AC%E5%8A%A0%E8%BD%BD%E5%99%A8"))()
                end)
                if not oldSuccess then
                    warn("旧版脚本加载失败: " .. tostring(oldErr))
                end
                Confirmed = true
            end,
            Variant = "Primary",
        },
        {
            Title = "继续",
            Icon = "arrow-right",
            Callback = function() Confirmed = true end,
            Variant = "Primary",
        }
    }
})

-- 等待用户点击"继续"后再继续执行
repeat task.wait() until Confirmed

-- 创建主窗口（使用您提供的背景图片ID：8732036547）
local Window = WindUI:CreateWindow({
    Title = "窗脚本.2",
    Icon = "door-open",
    Author = "AI",
    Folder = "CloudHub",
    Size = UDim2.fromOffset(580, 460),
    Transparent = true,                        -- 必须为true才能显示背景
    Theme = "Dark",
    User = {
        Enabled = true,
        Callback = function() print("点击了用户按钮") end,
        Anonymous = false                      -- 显示真实用户名
    },
    SideBarWidth = 200,
    Background = "rbxassetid://8732036547",    -- 使用您提供的背景图片ID
    HasOutline = true,
    KeySystem = {
        Key = { "1234", "5678" },
        Note = "示例密钥系统。\n\n密钥为 '1234' 或 '5678'",
        URL = "https://github.com/Footagesus/WindUI",
        SaveKey = true,
    },
})

-- 设置背景图片（双重保险）
Window:SetBackgroundImage("rbxassetid://8732036547")

-- 自定义"打开界面"按钮的样式
Window:EditOpenButton({
    Title = "打开窗脚本.2",
    Icon = "monitor",
    CornerRadius = UDim.new(0, 16),
    StrokeThickness = 2,
    Color = ColorSequence.new(
        Color3.fromHex("FF0F7B"),
        Color3.fromHex("F89B29")
    ),
    Draggable = true,
})

-- 所有标签页已删除，保留纯净的窗口界面

-- 打印启动完成信息
print("窗脚本.2 加载成功！")
print("作者: AI")
print("显示用户: " .. game.Players.LocalPlayer.Name)
print("背景图片ID: 8732036547")
print("弹窗包含'使用旧版窗脚本'按钮，点击可加载旧版本")
