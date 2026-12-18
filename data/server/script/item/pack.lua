-- Túi thư của Long Ngũ (6, 1, 131)

Include("\\script\\task\\newtask\\newtask_head.lua")

function main(sel)
	local Uworld1000 = nt_getTask(1000)
	local Uworld183 = nt_getTask(183)
	local Uworld186 = nt_getTask(186)
	local Uworld189 = nt_getTask(189)

	if (Uworld183 == 10) then
		AddItem(6, 1, 132, 1, 0, 0, 0) -- Chính phái
		AddEventItem(455)
		nt_setTask(183, 20)
		Msg2Player("Bạn mở túi thư của Long Ngũ, nhận được Thư Long Ngũ gửi cho Chánh phái.")
	elseif (Uworld186 == 10) then
		AddItem(6, 1, 133, 1, 0, 0, 0) -- Trung lập
		AddEventItem(456)
		nt_setTask(186, 20)
		Msg2Player("Bạn mở túi thư của Long Ngũ, nhận được Thư Long Ngũ gửi cho Trung lập.")
	elseif (Uworld189 == 10) then
		AddItem(6, 1, 134, 1, 0, 0, 0) -- Tà phái
		AddEventItem(506)
		nt_setTask(189, 20)
		Msg2Player("Bạn mở túi thư của Long Ngũ, nhận được Thư Long Ngũ gửi cho Tà phái.")
	else
		return 1
	end
	if (Uworld1000 == 440) then
		nt_setTask(1000, 1000)
	end
	return 0
end
