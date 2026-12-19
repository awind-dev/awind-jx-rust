Include("\\script\\task\\system\\task_string.lua");

tbFormulaList = 
{
	[1] =
	{
		tbMaterial = 
		{
			{szName="Hoa Cúc Vàng", tbProp={6, 1, 1064, 1}, nCount = 1},
			{szName="Hoa Cúc Trắng", tbProp={6, 1, 1065, 1}, nCount = 1},
			{szName="Hoa Cúc Tím", tbProp={6, 1, 1066, 1}, nCount = 1},
			
		},
		tbProduct =
		{
			{szName="Vòng Hoa Quốc Khánh",  tbProp={6, 1, 30033, 1, 0, 0}, nExpiredTime = 20100920},
		},	
	},
	[2] =
	{
		tbMaterial = 
		{
			{szName="Hoa Cúc Vàng", tbProp={6, 1, 1064, 1}, nCount = 1},
			{szName="Hoa Cúc Trắng", tbProp={6, 1, 1065, 1}, nCount = 1},
			{szName="Hoa Cúc Tím", tbProp={6, 1, 1066, 1}, nCount = 1},
			{szName="Hoa Hồng", tbProp={6, 1, 1438, 1}, nCount = 1},
		},
		tbProduct =
		{
			{szName="Vòng Hoa Độc Lập",  tbProp={6, 1, 30034, 1, 0, 0}, nExpiredTime = 20100920},
		},	
	},
	[3] =
	{
		tbMaterial = 
		{
			{szName="Hoa Cúc Vàng", tbProp={6, 1, 1064, 1}, nCount = 1},
			{szName="Hoa Cúc Trắng", tbProp={6, 1, 1065, 1}, nCount = 1},
			{szName="Hoa Cúc Tím", tbProp={6, 1, 1066, 1}, nCount = 1},
			{szName="Hoa Hồng", tbProp={6, 1, 1438, 1}, nCount = 1},
		},
		tbProduct =
		{
			{szName="Vòng Hoa Tự Do",  tbProp={6, 1, 30035, 1, 0, 0}, nExpiredTime = 20100920},
		},	
	},
}


function ExChangeItem_main()
	
	local tbOpp = {}
	local str = "<#> Đại hiệp muốn đổi phần thưởng nào ?";
	tinsert(tbOpp,"Ta muốn đổi Vòng Hoa Quốc Khánh(1 Hoa Cúc Vàng + 1 Hoa Cúc Trắng + 1 Hoa Cúc Tím + 2 Vạn)/#DoExChangeItem(1)");
	tinsert(tbOpp,"Ta muốn đổi Vòng Hoa Độc Lập(1 Hoa Cúc Vàng + 1 Hoa Cúc Trắng + 1 Hoa Cúc Tím + 1 Hoa Hồng Đỏ)/#DoExChangeItem(2)");
	tinsert(tbOpp,"Ta muốn đổi Vòng Hoa Tự Do((1 Hoa Cúc Vàng + 1 Hoa Cúc Trắng + 1 Hoa Cúc Tím + 1 Hoa Hồng Đỏ)/#DoExChangeItem(3)");
	tinsert(tbOpp, "<#>Thoát/OnCancel")
	if ( getn( tbOpp ) == 0 ) then
		Say(str, 0);
		return
	end;
	Say( str, getn( tbOpp ), tbOpp )
end



function DoExChangeItem(numIndexExchange)
	if (CheckMaterial(numIndexExchange)~=1) then
		Talk(1, "", "Không đủ nguyên liệu đổi vật phẩm, xin đại hiệp kiểm tra lại");
		return
	end
	if CalcFreeItemCellCount() < 5 then
		Talk(1, "", "Hành trang không đủ 5 ô trống.");
		return
	end
	if (numIndexExchange == 1) then
		if (GetCash() < 20000 ) then
			Talk(1, "", "Đổi Vòng Hoa Quốc Khánh cần 2 vạn lượng !");
			return
		end
		if Pay(20000) ~= 1 then
			Msg2Player("Trừ ngân lượng thất bại !")
			return
		end
	end
	
	
	ConsumeMaterial(numIndexExchange)--trừ nguyên liệu trong hành trang người chơi
	AddItemExchange(numIndexExchange)
end

function ConsumeMaterial(numtbMaterial)
	local tbMaterial = tbFormulaList[numtbMaterial].tbMaterial
	for i=1,getn(tbMaterial) do
		local tbItem = tbMaterial[i]
		local tbProp = tbItem.tbProp
		local numItem = tbItem.nCount
		if ConsumeEquiproomItem(numItem, tbProp[1], tbProp[2], tbProp[3], tbProp[4]) ~= 1 then
			WriteLog(date("%Y%m%d %H%M%S").."\t".."Đổi Vòng Hoa"..GetAccount().."\t"..GetName().."\t".."Đổi vật phẩm thất bại !")	
			return
		end
	end
end


function CheckMaterial(numtbMaterial)
	local tbMaterial = tbFormulaList[numtbMaterial].tbMaterial
	for i=1,getn(tbMaterial) do
		local tbItem = tbMaterial[i]
		local tbProp = tbItem.tbProp
		local numItem = tbItem.nCount
		local nCurCount = CalcEquiproomItemCount(tbProp[1], tbProp[2], tbProp[3], tbProp[4])
		if (nCurCount < numItem) then
			return 0
		end
	end
	return 1
end

function AddItemExchange(numtbMaterial)
	local tbProduct = tbFormulaList[numtbMaterial].tbProduct
	for i=1,getn(tbProduct) do
		local tbItem = tbProduct[i]
		local tbProp = tbItem.tbProp
		local nExpiredTime = tbItem.nExpiredTime
		local nIndex = AddItem(tbProp[1], tbProp[2], tbProp[3], tbProp[4],tbProp[5],tbProp[6])
		ITEM_SetExpiredTime(nIndex, 20100919);
		SyncItem(nIndex)
		local strItem = GetItemName(nIndex)
		Msg2Player("Bạn nhận được "..strItem)
		WriteLog(date("%Y%m%d %H%M%S").."\t".."Đổi Vòng Hoa"..GetAccount().."\t"..GetName().."\t".."Đổi vật phẩm  "..strItem)
	end
end


function OnCancel()
end 