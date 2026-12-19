
ResetBox = {}

ResetBox.TSK_TIME_ASSIGN = 2752

ResetBox.WAIT_DATE = 7

ResetBox.TBMONTH =  {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31}

function ResetBox:ShowDialog()
	local tbOpt = {}
	local nCurDate = tonumber(GetLocalDate("%Y%m%d"))
	self:CheckExpiredDate()
	
	if (GetTask(self.TSK_TIME_ASSIGN) <= 0) then
		tinsert(tbOpt ,"Đăng ký xóa pass rương/#ResetBox:AssignResetBox()")
	end
	if (GetTask(self.TSK_TIME_ASSIGN) > 0) then
		if (self:GetNextDate(GetTask(self.TSK_TIME_ASSIGN), 7) == nCurDate) then
			tinsert(tbOpt ,"Xác nhận xóa pass rương/#ResetBox:ConfirmResetBox()")
		end	
		tinsert(tbOpt ,"Xem thời gian hoàn thành xóa pass rương/#ResetBox:ShowTimeResetBox()")
		tinsert(tbOpt, "Hủy xóa pass rương/#ResetBox:CancelResetBox()")
	end
	tinsert(tbOpt, "Thoát/nothing")
	Say("Đại hiệp tìm ta có việc gì?", getn(tbOpt), tbOpt)	
end

function ResetBox:AssignResetBox()
	local nCurDate = tonumber(GetLocalDate("%Y%m%d"))
	SetTask(self.TSK_TIME_ASSIGN, nCurDate)
	local nDate =  self:GetNextDate(GetTask(self.TSK_TIME_ASSIGN), 7)
	local szDate = mod(nDate, 100) .. "-" .. mod(floor(nDate/100), 100) .. "-" .. floor(nDate/10000)
	Talk(1, "", "Pass rương sẽ được xóa vào ngày <color=yellow>" .. szDate  .. "<color>\nNếu sau 24h ngày <color=yellow>" .. szDate .. " <color>đại hiệp không xác nhận thì đăng ký xoá pass rương sẽ bị hủy bỏ!")
	self:WriteLogResetBox("Reset Pass Rương - Đăng Ký")
end

function ResetBox:CancelResetBox()
	SetTask(self.TSK_TIME_ASSIGN, 0)
	Msg2Player("Hủy bỏ xóa pass rương thành công!")
	self:WriteLogResetBox("Reset Pass Rương - Hủy Đăng Ký")
end

function ResetBox:ShowTimeResetBox()
	local nDate =  self:GetNextDate(GetTask(self.TSK_TIME_ASSIGN), 7)
	local szDate = mod(nDate, 100) .. "-" .. mod(floor(nDate/100), 100) .. "-" .. floor(nDate/10000)
	Talk(1, "", "Pass rương sẽ được xóa vào ngày <color=yellow>" .. szDate  .. "<color>\nNếu sau 24h ngày <color=yellow>" .. szDate .. " <color>đại hiệp không xác nhận thì đăng ký xoá pass rương sẽ bị hủy bỏ!")
end

function ResetBox:ConfirmResetBox()
	GMCancleBoxPassword()
	Msg2Player("Đã mở pass rương thành công!")
	SetTask(self.TSK_TIME_ASSIGN, 0)
	self:WriteLogResetBox("Reset Pass Rương - Thành Công Xóa Pass Rương")
end

function ResetBox:CheckExpiredDate()
	if (GetTask(self.TSK_TIME_ASSIGN) <= 0) then
		return
	end
	local nCurDate = tonumber(GetLocalDate("%Y%m%d"))
	if (nCurDate == self:GetNextDate(GetTask(self.TSK_TIME_ASSIGN), 8)) then
		SetTask(self.TSK_TIME_ASSIGN, 0)
		Msg2Player("Ngày xác nhận xoá pass rương đã quá hạn, xin hãy đăng ký lại!")
	end
end

function ResetBox:AnnounceResetBoxDate()
	self:CheckExpiredDate()
	if (GetTask(self.TSK_TIME_ASSIGN) > 0) then
		local nDate =  self:GetNextDate(GetTask(self.TSK_TIME_ASSIGN), 7)
		local szDate = mod(nDate, 100) .. "-" .. mod(floor(nDate/100), 100) .. "-" .. floor(nDate/10000)
		Talk(1, "", "Pass rương sẽ được xóa vào ngày <color=yellow>" .. szDate  .. "<color>\nNếu sau 24h ngày <color=yellow>" .. szDate .. " <color>đại hiệp không xác nhận thì đăng ký xoá pass rương sẽ bị hủy bỏ!")
	end
end

function ResetBox:GetNextDate(oldday, num)
	local nDay = tonumber(oldday)
	local nYear = floor(nDay / 10000)
	local nMonth = floor((nDay - nYear * 10000) / 100)
	nDay = nDay - nYear * 10000 - nMonth * 100 
	nDay = nDay + num
	while (nDay > self.TBMONTH[nMonth]) do
		nDay = nDay - self.TBMONTH[nMonth]
		if (nMonth == 12) then
			nMonth = 1
			nYear = nYear + 1
		else
			nMonth = nMonth + 1
		end
	end
	return (nYear * 10000 + nMonth * 100 + nDay)
end

function nothing()

end

function ResetBox:WriteLogResetBox(szLogTitle)
	WriteLog(date("%Y%m%d %H%M%S").."\t".. GetAccount().."\t"..GetName().."\t".. szLogTitle)
end