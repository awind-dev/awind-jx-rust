-- Thư Long Ngũ gửi cho Trung lập (6, 1, 133)

Include("\\script\\task\\newtask\\newtask_head.lua")

function main(sel)
	local Uworld1002 = nt_getTask(1002)
	local Uworld186 = nt_getTask(186)
	local name = GetName()
	if (Uworld186 == 20) then
		Describe("<link=image:\\spr\\item\\questkey\\taskobj090.spr>Thư Long Ngũ<link><enter>Long Ngũ: " .. name .. ", ngươi tuy mới ra giang hồ nhưng đã thể hiện bản lĩnh hơn người! Hiện giờ có một tổ chức sát thủ lớn mạnh tên là Lâm Uyên Nhai đang ảnh hưởng rất nguy hại đến Võ lâm! Ngươi mang thư này đến Biện Kinh đưa cho Phó Nam Băng, hắn sẽ tự biết sắp xếp! Long Ngũ.", 1, "Nhận hàm thư/no")
		nt_setTask(186, 30)
		if (Uworld1002 < 10) then
			nt_setTask(1002, 10) -- Trung lập chủ tuyến bắt đầu
		end
		Msg2Player("Thư Long Ngũ: Hãy đến Biện Kinh đưa thư cho Phó Nam Băng để bắt đầu nhiệm vụ Chính tuyến Trung lập.")
	end
	return 0
end

function no()
end
