-- Dã Tẩu (Nhiệm vụ hàng ngày & phần thưởng)

function main(sel)
    local lv = GetLevel()
    local done = GetTask(901)
    Say("Dã Tẩu: Lão phu đi khắp giang hồ thu thập tin tức, thiếu hiệp (cấp " .. tostring(lv) .. ") đã hoàn thành " .. tostring(done) .. " lượt thử thách. Có muốn nhận thử thách rèn luyện không?",
        3,
        "Nhận thưởng rèn luyện (+5.000 EXP & 2.000 lượng)/dt_reward",
        "Xem thông tin nhân vật/dt_info",
        "Hẹn gặp lại/OnCancel"
    )
end

function dt_reward()
    local done = GetTask(901) + 1
    SetTask(901, done)
    AddOwnExp(5000)
    Earn(2000)
    Msg2Player("Hoàn thành thử thách Dã Tẩu lần " .. tostring(done) .. "! Nhận 5.000 kinh nghiệm và 2.000 lượng bạc.")
end

function dt_info()
    Say("Dã Tẩu: Hiện tại bạn đang ở cấp " .. tostring(GetLevel()) .. ", ngân lượng mang theo: " .. tostring(GetCash()) .. " lượng. Hãy ra ngoài thành đánh quái hoặc tới Xa Phu để chu du khắp giang hồ!", 0)
end

function OnCancel()
end
