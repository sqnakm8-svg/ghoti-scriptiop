--[[
    FAKE ROBLOX PURCHASE UI - PIXEL PERFECT REPLICA
    DESIGNED FOR: [اسمك هنا]
    يظهر هذا السكربت واجهة شراء وهمية مطابقة تماماً لواجهة روبلوكس الرسمية
]]

local player = game.Players.LocalPlayer
local userInputService = game:GetService("UserInputService")
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FakePurchaseGui"
screenGui.Parent = game.CoreGui
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- ==========================================
-- إعدادات العنصر (تستطيع تغييرها لكل فيديو)
-- ==========================================
local itemNameString = "Pass" -- اسم العنصر
local itemPriceString = "1,000" -- سعر العنصر (بالروبوكس)
local fakeRobuxAmount = "4,931,996" -- رصيدك الوهمي
local itemImageAssetId = "rbxassetid://12345678" -- ضع الـ Asset ID لصورة العنصر هنا

-- ==========================================
-- إنشاء الواجهة الرسمية (طابق الألوان بدقة)
-- ==========================================

-- 1. الإطار الرئيسي (Background Overlay)
local bgOverlay = Instance.new("Frame")
bgOverlay.Size = UDim2.new(1, 0, 1, 0)
bgOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
bgOverlay.BackgroundTransparency = 0.65 -- الشفافية الخلفية الرسمية
bgOverlay.Visible = false
bgOverlay.Parent = screenGui

-- 2. إطار الشراء (Purchase Frame)
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 480, 0, 240) -- الحجم الرسمي
mainFrame.Position = UDim2.new(0.5, -240, 0.5, -120)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 31, 33) -- لون روبلوكس الداكن الرسمي
mainFrame.BorderSizePixel = 0
mainFrame.Parent = bgOverlay

-- زوايا منحنية (UICorner)
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = ToolRect.new(0, 16) -- الانحناء الرسمي الجديد
mainCorner.Parent = mainFrame

-- ==========================================
-- محتويات الواجهة (Elements)
-- ==========================================

-- 3. عنوان الواجهة "Buy item"
local titleLabel = Instance.new("TextLabel")
titleLabel.Text = "Buy item"
titleLabel.Size = UDim2.new(0, 120, 0, 40)
titleLabel.Position = UDim2.new(0, 15, 0, 10)
titleLabel.BackgroundTransparency = 1
titleLabel.TextColor3 = Color3.new(1, 1, 1)
titleLabel.TextSize = 20 -- الخطGothamBold بحجم 20
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = mainFrame

-- 4. عداد الروبوكس الوهمي (Robux Display)
-- ملحوظة: نحتاج لخطوط وأيقونات روبلوكس الرسمية
local robuxLabel = Instance.new("TextLabel")
robuxLabel.Text = " " .. fakeRobuxAmount -- الرمز  هو أيقونة روبلوكس في الخط Gotham
robuxLabel.Size = UDim2.new(0, 150, 0, 40)
robuxLabel.Position = UDim2.new(1, -165, 0, 10)
robuxLabel.BackgroundTransparency = 1
robuxLabel.TextColor3 = Color3.new(1, 1, 1)
robuxLabel.TextSize = 16
robuxLabel.Font = Enum.Font.GothamBold
robuxLabel.TextXAlignment = Enum.TextXAlignment.Right
robuxLabel.Parent = mainFrame

-- 5. صورة العنصر (Item Image)
local itemImage = Instance.new("ImageLabel")
itemImage.Size = UDim2.new(0, 96, 0, 96) -- الحجم الرسمي للصورة
itemImage.Position = UDim2.new(0, 15, 0, 60)
itemImage.Image = itemImageAssetId
itemImage.BackgroundColor3 = Color3.fromRGB(18, 19, 21) -- لون خلفية الصورة الرسمي
itemImage.BorderSizePixel = 0
itemImage.ScaleType = Enum.ScaleType.Fit
itemImage.Parent = mainFrame

local imgCorner = Instance.new("UICorner")
imgCorner.CornerRadius = ToolRect.new(0, 12)
imgCorner.Parent = itemImage

-- 6. اسم العنصر وسعره (Product Info)
local infoFrame = Instance.new("Frame")
infoFrame.Size = UDim2.new(0, 320, 0, 96)
infoFrame.Position = UDim2.new(0, 130, 0, 60)
infoFrame.BackgroundTransparency = 1
infoFrame.Parent = mainFrame

local itemName = Instance.new("TextLabel")
itemName.Text = itemNameString
itemName.Size = UDim2.new(1, 0, 0, 30)
itemName.Position = UDim2.new(0, 0, 0, 0)
itemName.BackgroundTransparency = 1
itemName.TextColor3 = Color3.new(1, 1, 1)
itemName.TextSize = 18
itemName.Font = Enum.Font.GothamMedium
itemName.TextXAlignment = Enum.TextXAlignment.Left
itemName.Parent = infoFrame

local itemPrice = Instance.new("TextLabel")
itemPrice.Text = " " .. itemPriceString -- أيقونة الروبوكس قبل السعر
itemPrice.Size = UDim2.new(1, 0, 0, 30)
itemPrice.Position = UDim2.new(0, 0, 0, 30)
itemPrice.BackgroundTransparency = 1
itemPrice.TextColor3 = Color3.new(1, 1, 1)
itemPrice.TextSize = 24 -- السعر بخط أكبر GothamBold
itemPrice.Font = Enum.Font.GothamBold
itemPrice.TextXAlignment = Enum.TextXAlignment.Left
itemPrice.Parent = infoFrame

-- 7. زر الشراء (The Blue Buy Button)
local buyButton = Instance.new("TextButton")
buyButton.Size = UDim2.new(1, -30, 0, 50) -- يمتد على عرض الإطار مع هوامش
buyButton.Position = UDim2.new(0, 15, 0.75, 0)
buyButton.BackgroundColor3 = Color3.fromRGB(0, 116, 228) -- اللون الأزرق الرسمي بدقة
buyButton.Text = "Buy"
buyButton.TextColor3 = Color3.new(1, 1, 1)
buyButton.Font = Enum.Font.GothamBold
buyButton.TextSize = 20
buyButton.Parent = mainFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = ToolRect.new(0, 10)
btnCorner.Parent = buyButton

-- ==========================================
-- التحكم في الإظهار والإخفاء (Control)
-- ==========================================
userInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.K then
        bgOverlay.Visible = not bgOverlay.Visible
    end
end)

print("سكربت واجهة الشراء المطابقة تماماً جاهز! اضغط حرف K لتفعيله.")
