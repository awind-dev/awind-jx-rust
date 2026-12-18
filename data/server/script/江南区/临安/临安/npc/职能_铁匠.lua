-- Lâm An: Thợ Rèn thành thị (hỗ trợ nhiệm vụ Sơ nhập Long Ngũ Uworld1000 = 380..410)

Include("\\script\\global\\global_tiejiang.lua")

TIEJIANG_DIALOG = "<dec><npc>Gian hàng thợ rèn này là do ông tổ ta truyền lại, tại Lâm An này không người nào không biết, xin hỏi đại hiệp muốn mua món đồ nào?"

function main()
	tiejiang_city(TIEJIANG_DIALOG)
end

function yes()
	Sale(1)
end
