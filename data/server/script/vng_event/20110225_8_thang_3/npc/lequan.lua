Include("\\script\\vng_event\\20110225_8_thang_3\\head.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\dailogsys\\g_dialog.lua")

tbVNGWD2011_LeQuan ={}
tbVNGWD2011_LeQuan.TSK_DAY_LIMIT = 2751

function tbVNGWD2011_LeQuan:AddDialog(tbDialog)
	if tbVNG_WomenDay2011:IsActive() ~= 1 or tbVNG_WomenDay2011:CheckCondition() ~= 1 then
		return 
	end
	
	tbDialog:AddOptEntry("Quà tặng mừng ngày Quốc Tế Phụ Nữ",tbVNGWD2011_LeQuan.main,{tbVNGWD2011_LeQuan})
end

function tbVNGWD2011_LeQuan:main()
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbMainDialog = DailogClass:new(szNpcName)
	local nCurDay = tonumber(GetLocalDate("%Y%m%d"))
	if GetTask(self.TSK_DAY_LIMIT) >= nCurDay then
		tbMainDialog.szTitleMsg = "Hôm nay các hạ đã nhận quà rồi. Mai hãy đến vậy."
	else
		tbMainDialog.szTitleMsg = "Để chúc mừng ngày Quốc Tế Phụ Nữ, ta có chút quà tặng cho Võ Lâm Đồng Đạo, mỗi ngày hãy đến gặp ta để nhận nhé!"
		tbMainDialog:AddOptEntry("Nhận", tbVNGWD2011_LeQuan.GetAward, {tbVNGWD2011_LeQuan})
	end		
	tbMainDialog:Show()
end

function tbVNGWD2011_LeQuan:GetAward()
	if (CalcFreeItemCellCount() < 10) then
		Talk(1, "", format("Để bảo vệ tài sản, xin vui lòng chừa <color=red>%d<color> ô trống trong hành trang rồi mới nhận thưởng!", 10))
		return
	end
	local nCurDay = tonumber(GetLocalDate("%Y%m%d"))
	SetTask(self.TSK_DAY_LIMIT, nCurDay)
Msg2Player(GetTask(self.TSK_DAY_LIMIT))
	local tbAward = {szName="Bánh Mì",tbProp={6,1,30096,1,0,0},nCount=10,nExpiredTime=20110314}
	tbAwardTemplet:GiveAwardByList(tbAward, "[VNG][8thang3][Nhận bánh mì tại NPC Lễ Quan]")
end