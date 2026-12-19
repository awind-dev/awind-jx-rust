Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\bonusvlmc\\func_check.lua");
Include("\\script\\bonusvlmc\\func_quest999.lua");
Include("\\script\\bonusvlmc\\vlmc_main.lua");

function VLMC_main()
	local tbOpp = {}
	local nCurrDate = tonumber(GetLocalDate("%y%m%d"))
	
	ResetTaskGiveQuest()
	
	local str1 = "<#> Một hạt cát không thể làm nên sa mạc. Tuy ta là người có võ công cái thế trong thiên hạ, nhưng để thống nhất võ lâm thì cần có sự đóng góp công sức của các anh hùng hào kiệt !";
	local str2 = "<#> Đời sống chỉ là một khoảnh khắc nhưng với khoảnh khắc ấy người ta có thể làm nên những việc vĩnh cửu !";
	
--	if (GetTask(VLMC_Task_IsQuest) == 0) then
--		tinsert(tbOpp,"Ta đến nhận nhiệm vụ [Cứu khốn phò nguy]/AcceptQuest");
--	end
--	
--	if (GetTask(VLMC_Task_IsQuest) == 1 and GetTask(VLMC_Task_IsFinishQuest) ~= 1) then
--		tinsert(tbOpp,"Ta đã hoàn thành nhiệm vụ [Cứu khốn phò nguy]/FinishQuest");
--		tinsert(tbOpp,"Xem chi tiết nhiệm vụ/ReviewQuest");
--	end
	
	if (GetGlbValue(GlbVar1)== 1 and GetTask(TSK_Get2ExpTK)~= nCurrDate ) then
		tinsert(tbOpp,"Nhận phần thưởng nhận đôi điểm kinh nghiệm chiến trường Tống Kim/Get2xExpTK");
	end	
	
	if (GetGlbValue(GlbVar2)== 1 and GetTask(TSK_GetBonusEXP)== 0 ) then
		tinsert(tbOpp,"Nhận phần thưởng nhận đôi điểm kinh nghiệm khi đánh quái/GetEXPBonus");
	end
	
	if (GetGlbValue(GlbVar1) ~= 1) then
		if (Is_VLMC() == 1 and TimeActive() == 1 and GetTask(TSK_Active_TK) == 0 ) then
			tinsert(tbOpp,"Bang phát nhân đôi điểm kinh nghiệm trong Tống Kim/AcceptEXPBonusTK");
		end
	end
	
	if (GetGlbValue(GlbVar2) ~= 1) then
		if (Is_VLMC() == 1 and TimeActive() == 1 and GetTask(TSK_Active_x2EXP) == 0 ) then
			tinsert(tbOpp,"Bang phát nhân đôi điểm kinh nghiệm đánh quái/AcceptActiveX2EXP");
		end
	end
	
	tinsert(tbOpp, "<#>Thoát/OnCancel")
	if ( Is_VLMC() == 0 ) then
		Say( str1, getn( tbOpp ), tbOpp )
		return
	end;
	Say( str2, getn( tbOpp ), tbOpp )	
end

function OnCancel()
end 

