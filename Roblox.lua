-- trans.late GUI & Translator
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "trans.late"
gui.ResetOnSpawn = false

-- FRAME
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 350, 0, 260)
frame.Position = UDim2.new(0.35,0,0.28,0)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Active = true
frame.Draggable = true
frame.ClipsDescendants = true
local uicorner = Instance.new("UICorner", frame)
uicorner.CornerRadius = UDim.new(0,25)

-- MINIMIZE BUTTON
local minimize = Instance.new("TextButton", frame)
minimize.Size = UDim2.new(0,30,0,30)
minimize.Position = UDim2.new(1,-35,0,5)
minimize.Text = "-"
minimize.TextScaled = true
minimize.BackgroundColor3 = Color3.fromRGB(60,60,60)
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0,12)

-- RESTORE BUTTON
local restore = Instance.new("TextButton", gui)
restore.Size = UDim2.new(0,40,0,40)
restore.Position = UDim2.new(1,-50,0.45,0)
restore.Text = "+"
restore.TextScaled = true
restore.Visible = false
restore.BackgroundColor3 = Color3.fromRGB(70,120,255)
Instance.new("UICorner", restore).CornerRadius = UDim.new(0,15)

-- LANGUAGE DROPDOWN
local langDrop = Instance.new("TextButton", frame)
langDrop.Size = UDim2.new(0.7,0,0,35)
langDrop.Position = UDim2.new(0.15,0,0.05,0)
langDrop.Text = "Select Language"
langDrop.TextScaled = true
langDrop.BackgroundColor3 = Color3.fromRGB(45,45,45)
Instance.new("UICorner", langDrop).CornerRadius = UDim.new(0,15)

local dropFrame = Instance.new("Frame", frame)
dropFrame.Size = UDim2.new(0.7,0,0,0)
dropFrame.Position = UDim2.new(0.15,0,0.18,0)
dropFrame.BackgroundTransparency = 1
dropFrame.Visible = false

local langList = {
    "English","Filipino","Japanese","Korean","Chinese","Spanish","Dutch",
    "Russian","Ukraine","Malaysian","Indonesia","Vietnamese","Egyptian","Morse code"
}

for _, lang in ipairs(langList) do
    local b = Instance.new("TextButton", dropFrame)
    b.Size = UDim2.new(1,0,0,25)
    b.Text = lang
    b.BackgroundColor3 = Color3.fromRGB(50,50,50)
    b.TextScaled = true
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,12)
    b.MouseButton1Click:Connect(function()
        langDrop.Text = lang
        dropFrame.Visible = false
    end)
end

-- TEXTBOX
local input = Instance.new("TextBox", frame)
input.Size = UDim2.new(0.8,0,0,40)
input.Position = UDim2.new(0.1,0,0.42,0)
input.PlaceholderText = "Enter text..."
input.TextScaled = true
input.BackgroundColor3 = Color3.fromRGB(45,45,45)
Instance.new("UICorner", input).CornerRadius = UDim.new(0,15)

-- CONVERT BUTTON
local convertBtn = Instance.new("TextButton", frame)
convertBtn.Size = UDim2.new(0.6,0,0,40)
convertBtn.Position = UDim2.new(0.2,0,0.65,0)
convertBtn.Text = "Convert"
convertBtn.TextScaled = true
convertBtn.BackgroundColor3 = Color3.fromRGB(0,120,255)
Instance.new("UICorner", convertBtn).CornerRadius = UDim.new(0,18)

-- OUTPUT LABEL
local output = Instance.new("TextLabel", frame)
output.Size = UDim2.new(0.8,0,0,40)
output.Position = UDim2.new(0.1,0,0.82,0)
output.BackgroundColor3 = Color3.fromRGB(35,35,35)
output.TextScaled = true
output.Text = ""
Instance.new("UICorner", output).CornerRadius = UDim.new(0,12)

-- COPY BUTTON
local copyBtn = Instance.new("TextButton", frame)
copyBtn.Size = UDim2.new(0.3,0,0,30)
copyBtn.Position = UDim2.new(0.35,0,0.92,0)
copyBtn.Text = "Copy"
copyBtn.TextScaled = true
copyBtn.BackgroundColor3 = Color3.fromRGB(80,80,80)
Instance.new("UICorner", copyBtn).CornerRadius = UDim.new(0,12)

-- OFFLINE TRANSLATION TABLE
local translations = {
    English = function(text) return text end,
    Filipino = function(text) return "[FIL] "..text end,
    Japanese = function(text) return "[JP] "..text end,
    Korean = function(text) return "[KR] "..text end,
    Chinese = function(text) return "[CN] "..text end,
    Spanish = function(text) return "[ES] "..text end,
    Dutch = function(text) return "[NL] "..text end,
    Russian = function(text) return "[RU] "..text end,
    Ukraine = function(text) return "[UA] "..text end,
    Malaysian = function(text) return "[MY] "..text end,
    Indonesia = function(text) return "[ID] "..text end,
    Vietnamese = function(text) return "[VN] "..text end,
    Egyptian = function(text) return "[EG] "..text end,
    ["Morse code"] = function(text)
        local morse = {A=".−",B="−...",C="−.-.",D="−..",E=".",F="..−.",G="−−.",H="....",I="..",J=".−−−",
        K="−.-",L=".-..",M="−−",N="−.",O="−−−",P=".−−.",Q="−−.-",R=".-.",S="...",T="−",U="..−",V="...−",
        W=".−−",X="−..−",Y="-.--",Z="--..",[" "]=" "}
        local t=""
        for c in text:upper():gmatch(".") do
            t=t..(morse[c] or c).." "
        end
        return t
    end
}

-- CONVERT FUNCTION
convertBtn.MouseButton1Click:Connect(function()
    local lang = langDrop.Text
    if lang=="Select Language" then
        output.Text="Select language first!"
        return
    end
    local func = translations[lang]
    if func then
        output.Text = func(input.Text)
    else
        output.Text = "[?] "..input.Text
    end
end)

-- COPY FUNCTION
copyBtn.MouseButton1Click:Connect(function()
    setclipboard(output.Text)
    copyBtn.Text="Copied!"
    task.wait(1)
    copyBtn.Text="Copy"
end)

-- DROPDOWN TOGGLE
langDrop.MouseButton1Click:Connect(function()
    dropFrame.Visible = not dropFrame.Visible
end)

-- MINIMIZE / RESTORE
minimize.MouseButton1Click:Connect(function()
    frame:TweenSize(UDim2.new(0,0,0,0),"Out","Quad",0.3,true)
    task.wait(0.3)
    frame.Visible=false
    restore.Visible=true
end)
restore.MouseButton1Click:Connect(function()
    restore.Visible=false
    frame.Visible=true
    frame:TweenSize(UDim2.new(0,350,0,260),"Out","Quad",0.3,true)
end)
