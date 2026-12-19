Include("\\script\\vng_event\\vip_account_2011\\npc\\head.lua")
Include("\\script\\vng_lib\\bittask_lib.lua")
if not tbVNG_VipAcc2011_VLTN then
	tbVNG_VipAcc2011_VLTN = {}
end

tbVNG_VipAcc2011_VLTN.nStartDay = 20120801
tbVNG_VipAcc2011_VLTN.nEndDay = 20121231
tbVNG_VipAcc2011_VLTN.nExtPointID = 4
--cac bit đánh dấu gamer có trong danh sách nhận như ý lễ bao
--tbVNG_VipAcc2011_VLTN.nBit_NYLB_Tieu = 2
--tbVNG_VipAcc2011_VLTN.nBit_NYLB_Trung = 3
tbVNG_VipAcc2011_VLTN.nBit_NYLB_Dai = 10
--cac bit đánh dấu gamer đã  nhận như ý lễ bao
--tbVNG_VipAcc2011_VLTN.nBit_NYLB_Tieu2 = 6
--tbVNG_VipAcc2011_VLTN.nBit_NYLB_Trung2 = 7
tbVNG_VipAcc2011_VLTN.nBit_NYLB_Dai2 = 11
--bit đánh dấu mỗi tuần 1 nhân vật chỉ được sử dụng 1 loại như ý lễ bao
tbVNG_VipAcc2011_VLTN.tbTaskInfo =
	{
		nTaskID = 2754,
		nStartBit = 12,
		nBitCount = 1,
		nMaxValue = 1
	}

function tbVNG_VipAcc2011_VLTN:isActive()
	local now = tonumber(GetLocalDate("%Y%m%d"));
	if (now > self.nEndDay or now < self.nStartDay) then
		return 0;
	end
	return 1;
end

function tbVNG_VipAcc2011_VLTN:addDialog(tbDialog)
	if (self:isActive() ~= 1) then 
		return
	end
	--if (tbExtPointLib:GetBitValue(self.nExtPointID, self.nBit_NYLB_Tieu) == 1 or tbExtPointLib:GetBitValue(self.nExtPointID, self.nBit_NYLB_Trung) == 1 or tbExtPointLib:GetBitValue(self.nExtPointID, self.nBit_NYLB_Dai) == 1) then
	if (tbExtPointLib:GetBitValue(self.nExtPointID, self.nBit_NYLB_Dai) == 1) then
		tinsert(tbDialog, "Nhận như ý lễ bao/#tbVNG_VipAcc2011_VLTN:main()");
		--tbDialog:AddOptEntry("Nhận như ý lễ bao", tbVNG_VipAcc2011_VLTN.main, {tbVNG_VipAcc2011_VLTN})
	end
end

function tbVNG_VipAcc2011_VLTN:main()
	local tbMainDialog = tbVNG_Vip_NpcHead:CreateDialog()
	tbMainDialog.szTitleMsg = "Xin hãy chọn phần thưởng:"
--	if (tbExtPointLib:GetBitValue(self.nExtPointID, self.nBit_NYLB_Tieu) == 1 and tbExtPointLib:GetBitValue(self.nExtPointID, self.nBit_NYLB_Tieu2) == 0) then
--	--	tbMainDialog:AddOptEntry("Nhận như ý lễ bao tiểu", tbVNG_VipAcc2011_VLTN.GetAward, {tbVNG_VipAcc2011_VLTN, "tieu"})
--	end
--	if (tbExtPointLib:GetBitValue(self.nExtPointID, self.nBit_NYLB_Trung) == 1 and tbExtPointLib:GetBitValue(self.nExtPointID, self.nBit_NYLB_Trung2) == 0) then
--	--	tbMainDialog:AddOptEntry("Nhận như ý lễ bao trung", tbVNG_VipAcc2011_VLTN.GetAward, {tbVNG_VipAcc2011_VLTN, "trung"})
--	end
	if (tbExtPointLib:GetBitValue(self.nExtPointID, self.nBit_NYLB_Dai) == 1 and tbExtPointLib:GetBitValue(self.nExtPointID, self.nBit_NYLB_Dai2) == 0) then
		tbMainDialog:AddOptEntry("Nhận như ý lễ bao đại", tbVNG_VipAcc2011_VLTN.GetAward, {tbVNG_VipAcc2011_VLTN, "dai"})
	end
	tbMainDialog:Show()
end

function tbVNG_VipAcc2011_VLTN:GetAward(strItemType)
	if (CalcFreeItemCellCount() < 10) then
		Talk(1, "", "Để bảo vệ tài sản, xin vui lòng chừa 10 ô trống trong hành trang rồi mới sử dụng vật phẩm này!")
		return
	end
	local tbAward = {}
	tbVNG_BitTask_Lib:setBitTask(self.tbTaskInfo, 0)
--	if strItemType == "tieu" then
--		if (tbExtPointLib:GetBitValue(self.nExtPointID, self.nBit_NYLB_Tieu2) == 0 and tbExtPointLib:SetBitValue(self.nExtPointID, self.nBit_NYLB_Tieu2, 1) == 1) then
--			tbAward = {szName="Như ý Lễ Bao(Tiểu)",tbProp={6,1,30092,1,0,0},nCount=1,nExpiredTime=10080,nBindState = -2}			
--			tbVNG_Vip_NpcHead:GiveAward(tbAward, "[VNG][VIPAcc2011][Nhận như ý lễ bao tại NPC Võ Lâm Truyền Nhân]")
--			return
--		end
--	end
--	if strItemType == "trung" then
--		if (tbExtPointLib:GetBitValue(self.nExtPointID, self.nBit_NYLB_Trung2) == 0 and tbExtPointLib:SetBitValue(self.nExtPointID, self.nBit_NYLB_Trung2, 1) == 1) then
--			tbAward = {szName="Như ý Lễ Bao(Trung)",tbProp={6,1,30093,1,0,0},nCount=1,nExpiredTime=10080,nBindState = -2}
--			tbVNG_Vip_NpcHead:GiveAward(tbAward, "[VNG][VIPAcc2011][Nhận như ý lễ bao tại NPC Võ Lâm Truyền Nhân]")
--			return
--		end
--	end
	if strItemType == "dai" then
		if (tbExtPointLib:GetBitValue(self.nExtPointID, self.nBit_NYLB_Dai2) == 0 and tbExtPointLib:SetBitValue(self.nExtPointID, self.nBit_NYLB_Dai2, 1) == 1) then
			tbAward = {szName="Như ý Lễ Bao(Đại)",tbProp={6,1,30094,1,0,0},nCount=1,nExpiredTime=10080,nBindState = -2}
			tbVNG_Vip_NpcHead:GiveAward(tbAward, "[VNG][VIPAcc2011][Nhận như ý lễ bao tại NPC Võ Lâm Truyền Nhân]")
			return
		end
	end	
end