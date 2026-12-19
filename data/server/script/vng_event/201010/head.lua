Include("\\script\\lib\\composeex.lua")
Include("\\script\\global\\itemset.lua")
Include("\\script\\item\\class\\virtualitem.lua")
Include("\\script\\lib\\awardtemplet.lua")

Event201010 = {}

Event201010.END_DATE = 20101111

Event201010.tbBuyItem =
{
	["Lam Băng Tinh"] =  
		{
			tbFormula = 
			{
				szComposeTitle = format("Hoạt động tháng 10 \tĐổi %s", "Lam Băng Tinh"),
				nWidth = 1,
				nHeight = 1,
				nFreeItemCellLimit = 1,
				tbMaterial = 
				{
					{szName = "Huyền Tinh Khoáng Thạch", tbProp = {6,1,147,4,0,0}, nCount = 1},
					{szName = "Lam Thạch", tbProp = {6,1,30056,1,0,0}, nCount = 1},
				},
				tbProduct = {szName = "Lam Băng Tinh", tbProp = {6,1,30059,1,0,0}, nExpiredTime = 20101118},
			},
			pCompos = nil;
		},
	
	["Hoàng Băng Tinh"] =  
		{
			tbFormula = 
			{
				szComposeTitle = format("Hoạt động tháng 10 \tĐổi %s", "Hoàng Băng Tinh"),
				nWidth = 1,
				nHeight = 1,
				nFreeItemCellLimit = 1,
				tbMaterial = 
				{
					{szName = "Huyền Tinh Khoáng Thạch", tbProp = {6,1,147,3,0,0}, nCount = 1},
					{szName = "Lam Thạch", tbProp = {6,1,30057,1,0,0}, nCount = 1},
				},
				tbProduct = {szName = "Hoàng Băng Tinh", tbProp = {6,1,30060,1,0,0}, nExpiredTime = 20101118},
			},
			pCompos = nil;
		},	
		
	["Tử Băng Tinh"] =  
		{
			tbFormula = 
			{
				szComposeTitle = format("Hoạt động tháng 10 \tĐổi %s", "Tử Băng Tinh"),
				nWidth = 1,
				nHeight = 1,
				nFreeItemCellLimit = 1,
				tbMaterial = 
				{
					{szName = "Huyền Tinh Khoáng Thạch", tbProp = {6,1,147,2,0,0}, nCount = 1},
					{szName = "Tử Thạch", tbProp = {6,1,30058,1,0,0}, nCount = 1},
				},
				tbProduct = {szName = "Tử Băng Tinh", tbProp = {6,1,30061,1,0,0}, nExpiredTime = 20101118},
			},
			pCompos = nil;
		},		
		
	["Hoàng Thạch"] =  
		{
			tbFormula = 
			{
				szComposeTitle = format("Hoạt động tháng 10 \tMua %s", "Hoàng Thạch"),
				nWidth = 1,
				nHeight = 1,
				nFreeItemCellLimit = 1,
				tbMaterial = {{nJxb = 5e4, nCount=1}},
				tbProduct = {szName = "Hoàng Thạch", tbProp = {6,1,30057,1,0,0}, nExpiredTime = 20101111},
			},
			pCompos = nil;
		},
}

function Event201010:IsActive()
	local now = tonumber(GetLocalDate("%Y%m%d"));
	if (now >= self.END_DATE) then
		return 0;
	end
	return 1;
end

function Event201010:ShowDialog()
	local now = tonumber(GetLocalDate("%Y%m%d"));
	local tbSay = {};
	tbSay[1] = "Đại hiệp mua gì?";
	if (now < self.END_DATE) then
		tinsert(tbSay, format("Đổi [%s]/#Event201010:BuyItem('%s')","Lam Băng Tinh","Lam Băng Tinh"));
		tinsert(tbSay, format("Đổi [%s]/#Event201010:BuyItem('%s')","Hoàng Băng Tinh","Hoàng Băng Tinh"));
		tinsert(tbSay, format("Đổi [%s]/#Event201010:BuyItem('%s')","Tử Băng Tinh","Tử Băng Tinh"));
	end
	
	tinsert(tbSay, "Rời khỏi/OnExit");
	CreateTaskSay(tbSay);
end

function Event201010:BuyHoangThach()
	local now = tonumber(GetLocalDate("%Y%m%d"));
	local tbSay = {};
	tbSay[1] = "Đại hiệp cần đổi gì?!";
	if (now < self.END_DATE) then
		tinsert(tbSay, format("Mua [%s]/#Event201010:BuyItem('%s')","Hoàng Thạch","Hoàng Thạch"));
	end
	
	tinsert(tbSay, "Rời khỏi/OnExit");
	CreateTaskSay(tbSay);
end

function Event201010:BuyItem(szItem)
	local tbItem = self.tbBuyItem[szItem];
	if (tbItem) then
		if (tbItem.pCompos == nil) then
			tbItem.pCompos = tbActivityCompose:new(tbItem.tbFormula, format("Mua [%s]", szItem));
		end
			tbItem.pCompos:ComposeDailog(1);
	end
end

 function Event201010:BuyLamThach()
 	if (Event201010:IsActive() ~= 1) then
 		Talk(1,"", "Hoạt động tháng 10 đã kết thúc!")
 		return
 	end
 	AskClientForNumber("GetLamThach",1,50,"<#>Nhập số lượng cần mua")
 end
 
 function GetLamThach(nCount)
 	if CalcFreeItemCellCount() < 1 then
		Say("Không đủ 1 ô trống trong hành trang của đại hiệp!",0)
		return
	end
	
 	local nSum = nCount * 50
 	if (GetEnergy() < nSum) then
 		Talk(1,"", "Đại hiệp không đủ tinh lực, xin kiểm tra lại")
 		return
 	end 
 	
 	ReduceEnergy(nSum)
	tbAwardTemplet:GiveAwardByList({tbProp={6,1,30056,1,0,0}, nExpiredTime=20101111, nCount = nCount} , "Event tháng 10 - Mua Lam Thạch");
 end