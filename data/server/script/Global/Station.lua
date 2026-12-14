-- Hệ thống Xa Phu & Thuyền Phu chuẩn Võ Lâm Truyền Kỳ 1 (Tiếng Việt)
-- Tọa độ đã kiểm chứng walkable từ RevivePos.ini & Station.txt / Wharf.txt.

JX_TOWNS = {
    { id = 10, name = "Ba Lăng Huyện",  w = 53,  x = 1626, y = 3178, fee = 200 },
    { id = 8,  name = "Giang Tân Thôn", w = 20,  x = 3546, y = 6226, fee = 200 },
    { id = 14, name = "Vĩnh Lạc Trấn",  w = 99,  x = 1630, y = 3199, fee = 200 },
    { id = 15, name = "Chu Tiên Trấn",  w = 100, x = 1613, y = 3185, fee = 200 },
    { id = 13, name = "Đạo Hương Thôn", w = 101, x = 1689, y = 3153, fee = 200 },
    { id = 12, name = "Long Tuyền Thôn",w = 174, x = 1655, y = 3296, fee = 200 },
    { id = 11, name = "Nam Nhạc Trấn",  w = 54,  x = 1665, y = 3151, fee = 300 },
}

JX_CITIES = {
    { id = 5, name = "Tương Dương Phủ", w = 78,  x = 1577, y = 3238, fee = 500 },
    { id = 6, name = "Dương Châu Phủ",  w = 80,  x = 1758, y = 3030, fee = 500 },
    { id = 4, name = "Biện Kinh Phủ",   w = 37,  x = 1726, y = 3100, fee = 500 },
    { id = 2, name = "Thành Đô Phủ",    w = 11,  x = 3144, y = 5073, fee = 500 },
    { id = 1, name = "Phượng Tường Phủ",w = 1,   x = 1597, y = 3206, fee = 500 },
    { id = 3, name = "Đại Lý Phủ",      w = 162, x = 1579, y = 3135, fee = 500 },
    { id = 7, name = "Lâm An Phủ",      w = 176, x = 1395, y = 3318, fee = 500 },
}

JX_SECTS = {
    { name = "Thiếu Lâm Tự",    w = 103, x = 1845, y = 2983, fee = 300 },
    { name = "Thiên Vương Đảo", w = 59,  x = 1567, y = 3226, fee = 300 },
    { name = "Đường Môn",       w = 25,  x = 4028, y = 5183, fee = 300 },
    { name = "Ngũ Độc Giáo",    w = 183, x = 1746, y = 2673, fee = 300 },
    { name = "Nga Mi Phái",     w = 13,  x = 1948, y = 4924, fee = 300 },
    { name = "Thúy Yên Môn",    w = 154, x = 403,  y = 1361, fee = 300 },
    { name = "Cái Bang",        w = 115, x = 1501, y = 3672, fee = 300 },
    { name = "Thiên Nhẫn Giáo", w = 49,  x = 1688, y = 3168, fee = 300 },
    { name = "Võ Đang Phái",    w = 81,  x = 1668, y = 3128, fee = 300 },
    { name = "Côn Lôn Phái",    w = 131, x = 1582, y = 3175, fee = 300 },
}

JX_WHARFS = {
    { id = 5, name = "Bến Ba Lăng Huyện", w = 53, x = 1626, y = 3178, fee = 200 },
    { id = 7, name = "Thiên Vương Đảo",   w = 59, x = 1567, y = 3226, fee = 300 },
    { id = 2, name = "Bến Giang Tân Thôn",w = 20, x = 3546, y = 6226, fee = 300 },
    { id = 4, name = "Bến Tương Dương",   w = 78, x = 1577, y = 3238, fee = 400 },
    { id = 6, name = "Bến Dương Châu",    w = 80, x = 1758, y = 3030, fee = 400 },
}

function OnCancel()
end

function NewcomerStationCommon(msg)
    local title = msg
    if not title or title == "" then
        title = "Xa Phu: Đường xa vạn dặm, thiếu hiệp muốn đi đâu?"
    end
    Say(title, 4,
        "Đi Thôn trấn (Ba Lăng, Giang Tân, Long Tuyền...)/StationTownsFun",
        "Đi Thất Đại Thành Thị (Tương Dương, Biện Kinh...)/StationCitiesFun",
        "Đi Thập Đại Môn Phái/StationSectsFun",
        "Không cần/OnCancel"
    )
end

function StationCommon(msg)
    NewcomerStationCommon(msg)
end

function StationFun()
    StationCitiesFun()
end

function StationTownsFun()
    local curW = GetWorldPos()
    local opts = {}
    for i = 1, #JX_TOWNS do
        local t = JX_TOWNS[i]
        if t.w ~= curW then
            opts[#opts + 1] = t.name .. " (" .. t.fee .. " lượng)/#JX_Travel(" .. t.w .. "," .. t.x .. "," .. t.y .. "," .. t.fee .. ",'" .. t.name .. "')"
        end
    end
    opts[#opts + 1] = "Quay lại/NewcomerStationCommon"
    opts[#opts + 1] = "Không đi nữa/OnCancel"
    Say("Xa Phu: Chọn thôn trấn muốn đến:", #opts, opts)
end

function StationCitiesFun()
    local curW = GetWorldPos()
    local opts = {}
    for i = 1, #JX_CITIES do
        local c = JX_CITIES[i]
        if c.w ~= curW then
            opts[#opts + 1] = c.name .. " (" .. c.fee .. " lượng)/#JX_Travel(" .. c.w .. "," .. c.x .. "," .. c.y .. "," .. c.fee .. ",'" .. c.name .. "')"
        end
    end
    opts[#opts + 1] = "Quay lại/NewcomerStationCommon"
    opts[#opts + 1] = "Không đi nữa/OnCancel"
    Say("Xa Phu: Chọn thành thị muốn đến:", #opts, opts)
end

function StationSectsFun()
    local opts = {}
    for i = 1, #JX_SECTS do
        local s = JX_SECTS[i]
        opts[#opts + 1] = s.name .. " (" .. s.fee .. " lượng)/#JX_Travel(" .. s.w .. "," .. s.x .. "," .. s.y .. "," .. s.fee .. ",'" .. s.name .. "')"
    end
    opts[#opts + 1] = "Không đi nữa/OnCancel"
    Say("Xa Phu: Chọn môn phái muốn đến:", #opts, opts)
end

function WayPointFun()
    StationTownsFun()
end

function WharfFun()
    local curW = GetWorldPos()
    local opts = {}
    for i = 1, #JX_WHARFS do
        local wh = JX_WHARFS[i]
        if wh.w ~= curW then
            opts[#opts + 1] = wh.name .. " (" .. wh.fee .. " lượng)/#JX_Travel(" .. wh.w .. "," .. wh.x .. "," .. wh.y .. "," .. wh.fee .. ",'" .. wh.name .. "')"
        end
    end
    opts[#opts + 1] = "Không ngồi nữa/OnCancel"
    Say("Thuyền Phu: Thuyền đã sẵn sàng nhổ neo, khách quan muốn đi bến nào?", #opts, opts)
end

function JX_Travel(w, x, y, fee, destName)
    if PrePay(fee) == 1 then
        local ok = NewWorld(w, x, y)
        if ok == 1 then
            SetFightState(0)
            Msg2Player("Ngồi vững nhé! Đã đến " .. tostring(destName) .. "!")
        else
            Earn(fee)
        end
    else
        Say("Không đủ " .. tostring(fee) .. " lượng bạc để đi đường!", 0)
    end
end
