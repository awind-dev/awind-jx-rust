Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\vng_event\\traogiai\\pah_12_2010\\pah_award.lua")
Include("\\script\\vng_lib\\extpoint.lua")
Include("\\script\\lib\\awardtemplet.lua")

tbPAH122010_Head = {}
tbPAH122010_Head.nExtPointID = 3
tbPAH122010_Head.nBitPos = 9

function tbPAH122010_Head:isActive()
	if(tbList[GetAccount()] ~= nil and  tbExtPointLib:GetBitValue(self.nExtPointID, self.nBitPos) == 0) then
		return 1
	end
	return 0
end

function tbPAH122010_Head:addDialog(tbDialog)
	if self:isActive() ~= 1 then
		return
	end
	tbDialog:AddOptEntry("Nhận phần thưởng Phương Anh Hào tháng 12",tbPAH122010_Head.main,{tbPAH122010_Head})
end

function tbPAH122010_Head:main()	
	if(tbPAH122010_Head:isActive() ~= 1) then 
		return
	end
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbMainDialog = DailogClass:new(szNpcName)
	tbMainDialog.szTitleMsg = format("Giải đấu lần này nhận được phần thưởng là <color=red>%d<color> [Hồng Bao Câu Lạc Bộ]. Đại hiệp có muốn nhận ngay không?", tbList[GetAccount()])
	tbMainDialog:AddOptEntry("Nhận", tbPAH122010_Head.getAward, {tbPAH122010_Head})
	tbMainDialog:Show()
end

function tbPAH122010_Head:getAward()
	if (tbExtPointLib:GetBitValue(self.nExtPointID, self.nBitPos) == 1) then
		Talk(1, "", "Chẳng phải đại hiệp đã  nhận thưởng rồi sao? Đừng tham lam quá.")
		return
	end
	local strAccount = GetAccount()
	local nAwardCount = tbList[strAccount]
	if (CalcFreeItemCellCount() < nAwardCount) then
		Talk(1, "", format("Để bảo vệ tài sản vui lòng chừa ít nhất <color=red>%d<color> ô trống trong hành trang.", nAwardCount))
		return
	end
	if (tbExtPointLib:SetBitValue(self.nExtPointID, self.nBitPos, 1) == 1)then
		local tbAward = {szName="Hồng Bao Câu Lạc Bộ",tbProp={6,1,30032,1,0,0},nCount=nAwardCount,nExpiredTime = 43200}
		tbAwardTemplet:GiveAwardByList(tbAward, "Nhận thưởng Phương Anh Hào tháng 12")
	end
end