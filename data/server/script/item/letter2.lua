-- Thư Long Ngũ gửi cho Tà phái (6, 1, 134)

Include("\\script\\task\\newtask\\newtask_head.lua")

function main(sel)
	local Uworld1003 = nt_getTask(1003)
	local Uworld189 = nt_getTask(189)
	local name = GetName()
	if (Uworld189 == 20) then
		Describe("<link=image:\\spr\\item\\questkey\\taskobj091.spr>Thư của Long Ngũ<link><enter>" .. name .. ", hãy đến Chu Tiên Trấn tìm Vân Nhi! Sẽ có nhiệm vụ cho ngươi! Hành sự nên thận trọng! Long Ngũ!", 1, "Nhận hàm thư/no")
		nt_setTask(189, 30)
		if (Uworld1003 < 10) then
			nt_setTask(1003, 10) -- Tà phái chủ tuyến bắt đầu
		end
		Msg2Player("Thư Long Ngũ: Hãy đến Chu Tiên Trấn (215, 198) tìm Vân Nhi để bắt đầu nhiệm vụ Chính tuyến Tà phái.")
	end
	return 0
end

function no()
end
