Include("\\script\\vng_event\\traogiai\\vlmc2011\\vlmc2011_globalvar.lua")
Include("\\script\\vng_lib\\extpoint.lua")
IncludeLib("TITLE")
Include("\\script\\lib\\log.lua")
Include("\\script\\vng_lib\\bittask_lib.lua")

function tbVLMC2011_Tittle:AddDialog(tbDialog)
	if self:IsActive() ~= 1 then
		return
	end
	tbDialog:AddOptEntry("Nhận vòng hào quang Võ Lâm Minh Chủ", tbVLMC2011_Tittle.ShowDialog, {tbVLMC2011_Tittle})
end

function tbVLMC2011_Tittle:ShowDialog()
	local strTittle = "Ta phụ trách trao thưởng vòng hào quang Võ Lâm Minh Chủ và Thập đại cao thủ, ngươi tìm ta có việc gì?"
	Describe(strTittle, 2, "Ta muốn nhận thưởng/#tbVLMC2011_Tittle:GetTittle()", "Đóng/OnCancel")
end

function tbVLMC2011_Tittle:IsActive()
	local now = tonumber(GetLocalDate("%Y%m%d"));
	if (now >= self.nEND_DATE or now < self.nSTART_DATE) then
		return 0;
	end
	local strPlayerAccount = GetAccount()
	if not self.tbAccount[strPlayerAccount] then		
		return 0;
	end
	if tbExtPointLib:GetBitValue(self.nEXTPOINT_ID, self.nEXTPOINT_BIT) == 1 and tbVNG_BitTask_Lib:getBitTask(self.tbBitTSK_Limit_Check) == 0  then
		return 0;
	end
	return 1;
end

function tbVLMC2011_Tittle:GetTittle()	
	if (tbExtPointLib:GetBitValue(self.nEXTPOINT_ID, self.nEXTPOINT_BIT) == 1) and tbVNG_BitTask_Lib:getBitTask(self.tbBitTSK_Limit_Check) == 0 then		
		return
	end
	local nTittleType = self.tbAccount[GetAccount()]
	if nTittleType ~= 1 and nTittleType ~= 2 then
		return
	end
	if tbExtPointLib:GetBitValue(self.nEXTPOINT_ID, self.nEXTPOINT_BIT) == 0 then
		if (tbExtPointLib:SetBitValue(self.nEXTPOINT_ID, self.nEXTPOINT_BIT, 1) ~= 1)then
			return
		end
		tbVNG_BitTask_Lib:setBitTask(self.tbBitTSK_Limit_Check, 1)
	end
	local tbTittleSet = self.tbTITTLE_SETS[nTittleType]	
	
	local nCurActiveTitle = Title_GetActiveTitle()
	if nCurActiveTitle == tbTittleSet.nTittleID then
		Talk(1, "", format("Các hạ đang sở hữu vòng hào quang %s rồi, không thể nhận thêm.", Title_GetTitleName(nCurActiveTitle)))
		return
	end
	
	local nTime = GetCurServerTime() + floor(self.nTITTLE_EXPIREDTIME/18)
	nTime = tonumber(FormatTime2String("%m%d%H%M", nTime))
	Title_RemoveTitle(tbTittleSet.nTittleID)
	Title_AddTitle(tbTittleSet.nTittleID,2,nTime);
	Title_ActiveTitle(tbTittleSet.nTittleID)
	SetTask(self.nTSK_ACTIVE_TITTLE, tbTittleSet.nTittleID)
	if tbTittleSet.tbExtSkill then
		local tbSkills = tbTittleSet.tbExtSkill
		for i = 1, getn(tbSkills) do	
			RemoveSkillState(tbSkills[i].nID)	
			AddSkillState(tbSkills[i].nID, tbSkills[i].nLevel, 2, nTime, 1)
		end
	end
	local nTittleName = Title_GetTitleName(tbTittleSet.nTittleID)
	Msg2Player(format("Bạn đã nhận danh hiệu <color=green>%s<color> thành công",nTittleName ))
	tbLog:PlayerActionLog("VLMC2012","NhanHaoQuang", "Tittle:  "..nTittleName)
end

function OnCancel()
end