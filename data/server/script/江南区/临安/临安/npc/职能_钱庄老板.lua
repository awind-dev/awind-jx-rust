-- Lâm An: Chủ Tiền Trang (hỗ trợ nhiệm vụ Sơ nhập Long Ngũ Uworld1000 = 360/370)

Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")

function main()
	local Uworld1000 = nt_getTask(1000)
	if (Uworld1000 == 360) or (Uworld1000 == 370) then
		education_qianzhuanglaoban()
	else
		Talk(1, "", "Việc làm ăn của bổn tiệm ngày càng phát đạt, ta dự định sang năm mở thêm vài chi nhánh. Nhưng việc này còn phải thương lượng lại với Hộ bộ Vương đại nhân, không có sự bảo hộ của ông ta, cửa tiệm cho vay của ta sẽ chẳng làm gì được.")
	end
end
