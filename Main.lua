-- 🌟 DEKU HUB – FULL GUI SYSTEM (HỢP PHÁP – STUDIO VERSION)
-- Loading + Fade + Menu + Toggle Button (Hutao Hub style)

local gui = script.Parent

local loadingFrame = gui:WaitForChild("LoadingFrame")
local mainFrame = gui:WaitForChild("MainFrame")
local toggleButton = gui:WaitForChild("ToggleButton")

local percentText = loadingFrame:WaitForChild("Percent")
local loadbar = loadingFrame.LoadBar.Bar

-- Ẩn menu khi khởi động
mainFrame.Visible = false

-----------------------------------
-- 🔥 1. LOADING 0 → 100%
-----------------------------------
for i = 1, 100 do
    percentText.Text = i .. "%"
    loadbar.Size = UDim2.new(i/100, 0, 1, 0)
    task.wait(0.02)
end

-----------------------------------
-- 🔥 2. FADING (hiệu ứng mượt)
-----------------------------------
for i = 1, 25 do
    local t = i / 25
    
    loadingFrame.BackgroundTransparency = t
    percentText.TextTransparency = t
    loadingFrame.Title.TextTransparency = t
    loadingFrame.SubTitle.TextTransparency = t
    loadingFrame.LoadBar.BackgroundTransparency = t
    loadbar.BackgroundTransparency = t
    
    task.wait(0.02)
end

loadingFrame.Visible = false
mainFrame.Visible = true

-----------------------------------
-- 🔥 3. MENU TOGGLE (≡ cho mobile)
-----------------------------------
local opened = true

toggleButton.MouseButton1Click:Connect(function()
    opened = not opened
    
    if opened then
        mainFrame:TweenPosition(UDim2.new(0.28, 0, 0.2, 0), "Out", "Quad", 0.3, true)
    else
        mainFrame:TweenPosition(UDim2.new(-1, 0, 0.2, 0), "Out", "Quad", 0.3, true)
    end
end)
