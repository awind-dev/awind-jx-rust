Include("\\script\\bonusvlmc\\func_check.lua");

function AcceptEXPBonusTK()
	SetGlbValue(GlbVar1, 1)
	SetTask(TSK_Active_TK, 1)
	AddGlobalNews("Võ Lâm Minh Chủ <color=yellow> "..VLMC_Name.." <color> kêu gọi các anh hùng hào kiệt trong thiên hạ hãy đứng lên hợp sức chống giặc ngoại bang. Những ai có tinh thần yêu nước hãy nhanh chống đến tượng đài báo danh để được nhận phần thưởng nhân đôi điểm kinh nghiệm khi  tham gia chiến trường !")
	Msg2Player("Võ Lâm Minh Chủ <color=yellow> "..VLMC_Name.." <color> bang thưởng nhân đôi điểm kinh nghiệm khi tham gia chiến trường !")
	WriteLog(date("%Y%m%d %H%M%S").."\t".."VLMC"..GetAccount().."\t"..GetName().."\t".."VLMC kích hoạt nhân đôi EXP Tống Kim")
end

function AcceptActiveX2EXP()
	SetGlbValue(GlbVar2, 1)
	SetTask(TSK_Active_x2EXP, 1)
	AddGlobalNews("Võ Lâm Minh Chủ <color=yellow> "..VLMC_Name.." <color> bang thưởng nhân đôi điểm kinh nghiệm khi đánh quái, Mời tất cả các anh hùng hào kiệt hãy mau nhanh chống đến tượng đài báo danh nhận thưởng")
	Msg2Player("Võ Lâm Minh Chủ <color=yellow> "..VLMC_Name.." <color> bang thưởng nhân đôi điểm kinh nghiệm khi đánh quái")
	WriteLog(date("%Y%m%d %H%M%S").."\t".."VLMC"..GetAccount().."\t"..GetName().."\t".."VLMC kích hoạt đánh quái nhận nhân đôi điểm kinh nghiệm")
end

function GetEXPBonus()
	SetTask(TSK_GetBonusEXP, 1)
	AddSkillState(451, 20, 1, 18*60*180);
	Say("Chúc mừng đại hiệp nhận được hiệu quả Nhân đôi kinh nghiệm!");
	Msg2Player("Bạn nhận được hiệu quả nhân đôi kinh nghiệm trong vòng 60 phút.");
	WriteLog(date("%Y%m%d %H%M%S").."\t".."VLMC"..GetAccount().."\t"..GetName().."\t".."nhận nhân đôi điểm kinh nghiệm")
end

function Get2xExpTK()
	local nDate = tonumber(GetLocalDate("%y%m%d"))
	SetTask(TSK_Get2ExpTK, nDate)
	Say("Chúc mừng đại hiệp nhận được nhân đôi kinh nghiệm trong chiến trường Tống Kim!");
	Msg2Player("Bạn nhận được hiệu quả nhân đôi kinh nghiệm trong chiến trường Tống Kim trận 21h00");
	WriteLog(date("%Y%m%d %H%M%S").."\t".."VLMC"..GetAccount().."\t"..GetName().."\t".."nhận nhân đôi điểm kinh nghiệm Tống Kim 21h00")
end

function ResetGlbValue()
	SetGlbValue(1252,0)
	SetGlbValue(1253,0)
end