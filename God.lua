local TARGET_RECEIVER = "Asd123456cxza" 

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GiftEvent = ReplicatedStorage:FindFirstChild("SendGiftEvent") 

if GiftEvent and GiftEvent:IsA("RemoteEvent") then
    print("[⚙️ Testing] เริ่มต้นการทดสอบส่งพารามิเตอร์เครือข่าย...")
    print("🎯 บัญชีผู้รับเป้าหมาย: " .. TARGET_RECEIVER)
    print("📦 ข้อมูลสิ่งของทดสอบ: All_Pets_Data")
    
    -- ส่งข้อมูลพารามิเตอร์ไปยังระบบเซิร์ฟเวอร์จำลอง
    GiftEvent:FireServer(TARGET_RECEIVER, "All_Pets_Data", 1)
    
    print("[✅ Testing] ยิงสัญญาณข้อมูลคำสั่งส่งของขวัญเรียบร้อยแล้ว")
else
    warn("[❌ System Error] ไม่พบโครงสร้าง RemoteEvent ในเซิร์ฟเวอร์นี้")
end
