do return end
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\bonus_onlinetime\\head.lua")
Include("\\script\\task\\random\\task_head.lua");
Include("\\script\\baoruongthanbi\\head.lua");

--tbRandomTask =
--{
--	211,
--	212,
--	213,
--	214,
--	215,
--	216,
--	222,
--	224,
--	225,
--	226,
--	227,
--	228,
--}
--
--
--tbOnlineAwardExp =
--{
--	{szName = "Điểm kinh nghiệm", nExp_tl = 15000000},
--}
--
--tbOnlineAwardHuyenTinh =
--{
--	{szName="Huyền Tinh Khoáng Thạch ", tbProp={6,1,147,2,0,0}, nCount=10},
--	{szName="Huyền Tinh Khoáng Thạch ", tbProp={6,1,147,3,0,0}, nCount=10},
--	{szName="Huyền Tinh Khoáng Thạch ", tbProp={6,1,147,4,0,0}, nCount=10},
--}
--
--function IsActiveGetHuyenTinh()
--	local nCurDate = tonumber(GetLocalDate("%Y%m%d"))
--	if (nCurDate <= 20101110) then
--		return 1
--	else
--		return 0
--	end
--end

function OnlineAward()
	do return end
	 OnlineAward_ResetStillOnlineNewDay()
	
	local tbOpt = {};
		local szTitle = format("Đại hiệp, xin hãy chọn phần thưởng:");
		tbOpt = 
		{
			"Nhận phần thưởng thời gian Online/OnlineAward_GetBonus",
			"Kiểm tra thời gian Online/OnlineAward_ShowTimeNow",
			"Kết thúc/Cancel",
		}
	tinsert(tbOpt, 1, szTitle)
	CreateTaskSay(tbOpt);
end

function OnlineAward_GetBonus()
	do return end
--	if CheckIPBonus() == 0 then
--		Say("Hiện tại đại hiệp chưa thể nhận thưởng, hãy thử lại sau!",0)
--		return
--	end
	if OnlineAward_Check_TransferLife() ~= 1 then
		Say("Hiện tại đại hiệp chưa thể xem tin tức, hãy thử lại sau!",0)
		return		
	end

	OnlineAward_SummaryOnlineTime()
	OnlineAward_StartTime()
	
	local nHour, nMin, nSec = OnlineAward_ShowTime()
	if nHour < 1 then
		Say("Đại hiệp chưa đủ 1 giờ trên mạng!",0)
		return
	end
	
	if (PlayerFunLib:CheckTaskDaily(BNCQ_TASKID_GET_TIMES,6,"Hôm nay đại hiệp đã nhận thưởng 6 lần rồi. Ngày mai quay lại nhé!","<") ~= 1) then
			return
	end
	
	if CalcFreeItemCellCount() < 1 then
		Say("Không đủ 1 ô trống trong hành trang của đại hiệp!",0)
		return
	end
	
	local tbOpt = {};
		local szTitle = format("Đại hiệp, xin hãy chọn phần thưởng:");
		tbOpt = 
		{
			"Nhận phần thưởng Bánh chưng đặc biệt/#OnlineAward_ConfirmBonus()",
--			"Nhận phần thưởng loại 2/#OnlineAward_ConfirmBonus(2)",
			"Kết thúc/Cancel",
		}
	tinsert(tbOpt, 1, szTitle)
	CreateTaskSay(tbOpt);
	
	
--	if OnlineAward_PayTime(1*60*60) == 1 then	
--		PlayerFunLib:AddTaskDaily(BNCQ_TASKID_GET_TIMES,1)
--		for i = 1, 10 do AddLenhBaiBH() end
--		for i = 1, 10 do AddMocNhan() end
--		tbAwardTemplet:GiveAwardByList({szName = "Huyền Thiên Chùy", tbProp={6,1,2348,1,0,0}, nExpiredTime = 10080, nBindState = -2, nCount = 2}, "Online nhận thưởng");
--	end
	
end


function OnlineAward_ConfirmBonus()
	do return end
--	if (nType == 1) then
		if OnlineAward_PayTime(1*60*60) == 1 then	
			PlayerFunLib:AddTaskDaily(BNCQ_TASKID_GET_TIMES,1)
--			for i = 1, 10 do AddLenhBaiBH() end
--			for i = 1, 10 do AddMocNhan() end
--			if (IsActiveGetHuyenTinh() == 1) then
--				tbAwardTemplet:GiveAwardByList(tbOnlineAwardHuyenTinh, "Online nhận thưởng");
--			end
			local tbAward = {szName="Bánh Chưng",tbProp={6,1,30086,1,0,0},nCount=10,nExpiredTime=20110220}
			tbAwardTemplet:GiveAwardByList(tbAward, "[VNG][Lunar Year 2011][Online nhận thưởng]");
		end
--	else
--		if OnlineAward_PayTime(1*60*60) == 1 then	
--			PlayerFunLib:AddTaskDaily(BNCQ_TASKID_GET_TIMES,1)
--			tbAwardTemplet:GiveAwardByList(tbOnlineAwardExp[1], "Online nhận thưởng");
--			if (IsActiveGetHuyenTinh() == 1) then
--				tbAwardTemplet:GiveAwardByList(tbOnlineAwardHuyenTinh, "Online nhận thưởng");
--			end
--		end
--	end
end


function OnlineAward_ShowTimeNow()
	do return end
	if OnlineAward_Check_TransferLife() ~= 1 then
		Say("Hiện tại đại hiệp chưa thể xem tin tức, hãy thử lại sau!",0)
		return		
	end
	OnlineAward_SummaryOnlineTime()	
	local nHour, nMin, nSec = OnlineAward_ShowTime()
	local strMsg = format("Thời gian trên mạng của đại hiệp là:\n\t<color=yellow> %d <color> giờ <color=yellow> %d <color> phút <color=yellow> %d <color> giây.",nHour, nMin, nSec)
	OnlineAward_StartTime()
	Talk(1,"Online Nhận Thưởng",strMsg)
end

function AddLenhBaiBH()
do return end
	--local nRandomTaskID = createRandomTask();
	local nRandomIndex = random(1, getn(tbRandomTask))
	local nRandomTaskID = tbRandomTask[nRandomIndex]
	
	nRandomItemIndex = AddItem(6, 2, 1020, 0, 1, 0, 0);
	SetItemMagicLevel(nRandomItemIndex, 1, nRandomTaskID);
	nExpiredTime = BNCQ_OneDayTime
	ITEM_SetExpiredTime(nRandomItemIndex, nExpiredTime);
	SetItemBindState(nRandomItemIndex, -2);
	SyncItem(nRandomItemIndex);
	local strItem = GetItemName(nRandomItemIndex)
	Msg2Player("Bạn nhận được "..strItem)
	WriteLog(date("%Y%m%d %H%M%S").."\t".." Online nhận thưởng "..GetAccount().."\t"..GetName().."\t".." Online nhận thưởng nhận được "..strItem)
end

function AddMocNhan()
do return end
		local ndx = AddItem(6,1,1085,1,0,0)
		SetSpecItemParam(ndx, 2, 9)
		nExpiredTime = BNCQ_OneDayTime
		ITEM_SetExpiredTime(ndx, nExpiredTime);
		SetItemBindState(ndx, -2);
		SyncItem(ndx)
		local strItem = GetItemName(ndx)
		Msg2Player("Bạn nhận được "..strItem)
		WriteLog(date("%Y%m%d %H%M%S").."\t".." Online nhận thưởng "..GetAccount().."\t"..GetName().."\t".." Online nhận thưởng "..strItem)
end

function Cancel()
end
