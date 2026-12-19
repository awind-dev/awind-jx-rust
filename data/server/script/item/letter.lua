-- Thư Long Ngũ gửi cho Chánh phái (6, 1, 132)

Include("\\script\\task\\newtask\\newtask_head.lua")

function main(sel)
	local Uworld1001 = nt_getTask(1001)
	local Uworld183 = nt_getTask(183)
	local name = GetName()
	if (Uworld183 == 20) then
		Describe("<link=image:\\spr\\item\\questkey\\taskobj075.spr>Thư Long Ngũ<link><enter>Long Ngũ: " .. name .. ", hiện có một tổ chức tên là Tầm Long hội thế lực to lớn đang tụ họp trong các thành thị. Ngươi hãy tìm cách gia nhập tổ chức này, rất tốt cho tương lai của ngươi! Hãy đi Đại Lý tìm Mạc Sầu, cô ta sẽ giao cụ thể cho ngươi. Nhưng không được nhắc tới ta! Nguyên nhân sau này ngươi sẽ biết! Long Ngũ.", 1, "Nhận hàm thư/no")
		nt_setTask(183, 30)
		if (Uworld1001 < 10) then
			nt_setTask(1001, 10) -- Chính phái chủ tuyến bắt đầu
		end
		Msg2Player("Thư Long Ngũ: Hãy đến Đại Lý tìm Mạc Sầu để bắt đầu nhiệm vụ Chính tuyến Chính phái.")
	end
	return 0
end

function no()
end
