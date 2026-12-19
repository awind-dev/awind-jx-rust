IncludeLib("ITEM");
IncludeLib("FILESYS")

TB_PLATINARECOIN_INFO ={
--[白金ID] = {装备名, 补天中数量};
--[1] = {"梦龙之正黄僧帽", 2},
}
RECOIN_PLATINA_DATE_RANGE = {20070420, 20070426};

function LoadPlatinaCoinSettingTmp()
	
	local b1 = TabFile_Load("\\settings\\task\\equipex\\platina_def_tmp.txt", "PlatinaDataRecoinTmp")
	if b1~=1 then
		print("Tải tập tin thăng cấp trang bị Bạch Kim thất bại!")
		return
	end
	local nRowCount = TabFile_GetRowCount("PlatinaDataRecoinTmp", "EQUIPNAME")
	
	for y = 2, nRowCount do
		local platinaid = tonumber(TabFile_GetCell("PlatinaDataRecoinTmp", y, "PLATINAID"));
		local recoin = tonumber(TabFile_GetCell("PlatinaDataRecoinTmp", y, "RECOIN"));
		local name = TabFile_GetCell("PlatinaDataRecoinTmp", y, "EQUIPNAME");
		if (recoin ~= nil and recoin > 0) then
			TB_PLATINARECOIN_INFO[platinaid] = {name, recoin, platinaid};
		end;
	end	
end;

LoadPlatinaCoinSettingTmp()

--白金装备重铸入口
function recoin_platina_main()
	local nTodayString = tonumber(GetLocalDate("%Y%m%d"));
	local aryDescribe = {};
	reloadRecoinPlatinaDate();
	if (nTodayString < RECOIN_PLATINA_DATE_RANGE[1] or nTodayString > RECOIN_PLATINA_DATE_RANGE[2]) then
		aryDescribe = {"<dec><npc>Trùng luyện trang bị bạch kim sẽ tồn tại với thời gian, như <color=yellow>"..floor(RECOIN_PLATINA_DATE_RANGE[1]/10000).."năm"..mod(floor(RECOIN_PLATINA_DATE_RANGE[1]/100),100).."nguyệt "..mod(RECOIN_PLATINA_DATE_RANGE[1], 100).." ngày -"..floor(RECOIN_PLATINA_DATE_RANGE[2]/10000).."năm"..mod(floor(RECOIN_PLATINA_DATE_RANGE[2]/100),100).."nguyệt "..mod(RECOIN_PLATINA_DATE_RANGE[2], 100).." ngày <color> thật là đẹp. Hôm nay không tốt ngày lắm cho nên sẽ không làm được.",
			"Thật tiếc quá, đã trễ giờ rồi, lúc khác hãy quay lại./no",};
	else
		aryDescribe = {"<dec><npc>Trùng luyện trang bị bạch kim cần {1 Kim Tê}, {1 huyền tinh khoáng thạch cấp 8} và một số lượng { mảnh bổ thiên thạch (trung)}. Trùng luyện không cùng loại trang bị hoàng kim sẽ cần đá thiên thạch sẽ không giống nhau. Tranh thủ vẫn còn sớm hãy gửi cho ta làm sớm, đợi  <color=yellow>"..floor(RECOIN_PLATINA_DATE_RANGE[2]/10000).."năm"..mod(floor(RECOIN_PLATINA_DATE_RANGE[2]/100),100).."nguyệt "..mod(RECOIN_PLATINA_DATE_RANGE[2], 100).."<color> không giúp được ngươi thì đừng có trách ta.", 
		"Trùng luyện trang bị bạch kim này cần bao nhiêu mảnh Bổ Thiên Thạch (Trung)/want_recoinplatina_preview",
		"Ta đã mang đủ nguyên liệu để trùng luyện trang bị bạch kim này./want_recoinplatina",
		"Ta chỉ tiện đường ghé ngang đây/no"}
	end;
	CreateTaskSay(aryDescribe);
end;

--预览的起始
function want_recoinplatina_preview()
	GiveItemUI("Trùng luyện trang bị bạch kim", "Xin mời bỏ trang bị bạch kim cần trùng luyện vào ô bên dưới. Ta sẽ giúp ngươi xem thử cần bao nhiêu mảnh Bổ Thiên Thạch (Trung)", "do_recoinplatina_preview", "no", 1);
end;

function do_recoinplatina_preview(nCount)
	if (nCount <= 0) then	--没有给出东西，不做对话直接返回
		return 0;
	end;
	
	if (nCount > 1) then	--一次一件，给于提示
		CreateTaskSay({"<dec><npc>Một lần chỉ đưa ta 1 vật phẩm thì ta mới có thể giúp ngươi xem được.",
			"Thành thật xin lỗi, ta sẽ sắp xếp lại/want_recoinplatina_preview",
			"Đợi 1 lát nữa quay lại nhé/no"});
		return 0;
	end;
	
	local nItemIdx = GetGiveItemUnit(nCount);
	local nCurItemName = GetItemName(nItemIdx);
	local nCurItemQuality = GetItemQuality(nItemIdx);
	local tbCurItemProp = pack(GetItemProp(nItemIdx));
	if (nCurItemQuality == 4) then		--给于的是白金装备
		if (tbCurItemProp[1] == 0) then		--不是破损的装备
			local nCurPlatinaEqID = GetPlatinaEquipIndex(nItemIdx);
			if (TB_PLATINARECOIN_INFO[nCurPlatinaEqID]) then
				CreateTaskSay({format("<dec><npc>Trang bị bạch kim %s  cần {%d mảnh} bổ thiên thạch (trung) và 1 Kim Tê với 1 huyền tinh cấp 8.",TB_PLATINARECOIN_INFO[nCurPlatinaEqID][1],TB_PLATINARECOIN_INFO[nCurPlatinaEqID][2]),
					"Xin hãy giúp ta trùng luyện trang bị bạch kim này/want_recoinplatina",
					"Đợi ta chuẩn bị xong sẽ quay lại tìm ngươi/no"});
			else
				CreateTaskSay({format("<dec><npc>Với năng lực hiện tại của ta không thể giúp ngươi trùng luyện {%s} được.",nCurItemName),
				"Thế thì ta sẽ đổi/want_recoinplatina_preview",
				"Đợi 1 lát nữa quay lại nhé/no"});
			end;
			return 0;
		end;
	end;
	CreateTaskSay({"<dec><npc>Không phải ngươi muốn biết trùng luyện bạch kim cần bao nhiêu mảnh bổ thiên thạch, ngươi không đưa cho ta trang bị bạch kim thì làm sao xem nào?",
		"Thành thật xin lỗi, ta sẽ sắp xếp lại/want_recoinplatina_preview",
		"Đợi 1 lát nữa quay lại nhé/no"});
end;

--重铸的起始
function want_recoinplatina()
	GiveItemUI("Trùng luyện trang bị bạch kim", "Xin mời bỏ những nguyên liệu cần thiết để trùng luyện trang bị bạch kim vào ô bên dưới (1 Kim Tê, 1 huyền tinh cấp 8, và một số lượng Bổ Thiên Thạch (Trung))", "do_recoinplatina", "no", 1);
end;

function do_recoinplatina(nCount)
	if (nCount <= 0) then	--没有给出东西，不做对话直接返回
		return 0;
	end;
	local nComposeEntryIdx = 0;
	local nComposeEntryLvl = 0;
	local szBeforeItemInfo = "";
	local szBehindItemInfo = ""
	local nMarkCount = 0;
	local nItemBindState = 0;	--原料黄金的绑定状态
	local nItemLockState = 0;
	local bHaveLockItem  = 0;	
	local szMARKITEM_KEY = "6,1,1309";
	local tb_material = {
		--key = {数量，名称，等级} 
		["4,979,1"] = {1, "Kim Tê", -1},
		["6,1,147"] = {1, "Huyền Tinh Khoáng Thạch cấp 8", 8},
		};
	local tb_curmaterial = {};
	for key, tb in tb_material do
		tb_curmaterial[key] = {};
		tb_curmaterial[key][1] = 0;
	end;
	
	for i = 1, nCount do
		local nCurItemIdx = GetGiveItemUnit(i);
		local nCurItemName = GetItemName(nCurItemIdx);
		local nCurItemQuality = GetItemQuality(nCurItemIdx);
		local tbCurItemProp = pack(GetItemProp(nCurItemIdx));
		local nExpiredTime = ITEM_GetExpiredTime(nCurItemIdx);
		if (nCurItemQuality == 4) then		--给于的是白金装备
			if (nExpiredTime > 0) then -- 有保质期的装备，不能拆！
				CreateTaskSay(	{	"<dec><npc>Trang bị có <color=fire>thời hạn sử dụng<color>, không thể trùng luyện được.",
									"Thật là thứ lỗi, ta lại bỏ nhầm nữa rồi. Một lúc sau quay lại nhé/no"	}	);
				return
			end
			if (tbCurItemProp[1] == 0) then		--不是破损的装备
				local nCurPlatinaEqID = GetPlatinaEquipIndex(nCurItemIdx);
				if (TB_PLATINARECOIN_INFO[nCurPlatinaEqID]) then
					if (nComposeEntryIdx ~= 0) then
						CreateTaskSay({"<dec><npc>Ngươi rốt cuộc muốn trùng luyện trang bị bạch kim nào đây?",
							"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./want_recoinplatina",
							"Thật ngại quá, ta sẽ quay lại sau./no"	});
									return 0;
					else
						nComposeEntryIdx = nCurPlatinaEqID;
						nComposeEntryLvl = GetPlatinaLevel(nCurItemIdx);
						szBeforeItemInfo = getItemInfo(nCurItemIdx);	--获得重铸前的详细信息
						nItemBindState = GetItemBindState(nCurItemIdx)	--获取绑定状态
					end;
				else
					CreateTaskSay({format("<dec><npc>Với năng lực hiện tại của ta không thể giúp ngươi trùng luyện {%s} được.",nCurItemName),
						"Thế thì ta sẽ đổi/want_recoinplatina_preview",
						"Đợi 1 lát nữa quay lại nhé/no"});
					return 0;
				end;
			end;
		else		--如果不是白金装备，就判断是不是所需材料
			local szItemKey = tbCurItemProp[1]..","..tbCurItemProp[2]..","..tbCurItemProp[3];
			if (szItemKey == szMARKITEM_KEY) then	--补天石碎片
				nMarkCount = nMarkCount + 1;
			else
				if (tb_material[szItemKey] == nil) then	--不是八玄 and 不是金犀
					CreateTaskSay({	"<dec><npc>Ngoài {trang bị bạch kim} và {kim tê}, { huyền tinh cấp 8}, { mảnh bổ thiên thạch (trung)} là những nguyên liệu ta cần. Những thứ khác xin hãy thu lại.",
						"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./want_recoinplatina",
						"Thật ngại quá, ta sẽ quay lại sau./no"	});
					return 0;
				else
					if (tb_material[szItemKey][3] ~= -1) then
						if (tb_material[szItemKey][3] ~= tbCurItemProp[4]) then
							CreateTaskSay({"<dec><npc>Đẳng cấp của trang bị"..nCurItemName.." này dường như không đúng.",
								"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./want_recoinplatina",
								"Thật ngại quá, ta sẽ quay lại sau./no"	}	);
							return 0;
						end;
					end;
					tb_curmaterial[szItemKey][1] = tb_curmaterial[szItemKey][1] + 1;
					tb_curmaterial[szItemKey][2] = nCurItemName;
				end;
			end;
		end;
	end;	--end for nCout
	
	local szlog = ""
	if (nComposeEntryIdx == 0) then		--竟然不给白金装备
		CreateTaskSay({"<dec><npc>Không phải ngươi muốn trùng luyện trang bị bạch kim sao, ngươi không giao cho ta trang bị làm sao ta làm được.",
			"Thành thật xin lỗi, ta sẽ sắp xếp lại/want_recoinplatina",
			"Đợi 1 lát nữa quay lại nhé/no"});
		return 0;
	end;
	if (nMarkCount ~= TB_PLATINARECOIN_INFO[nComposeEntryIdx][2]) then
		CreateTaskSay({format("<dec><npc>Trang bị bạch kim {%s} cần (%d) mảnh bổ thiên thạch (trung).",TB_PLATINARECOIN_INFO[nComposeEntryIdx][1],TB_PLATINARECOIN_INFO[nComposeEntryIdx][2]),
					"Thành thật xin lỗi, ta sẽ sắp xếp lại/want_recoinplatina",
					"Đợi ta chuẩn bị xong sẽ quay lại tìm ngươi/no"});
		return 0;
	end;
	for key, tb in tb_material do
		if (tb[1] ~= tb_curmaterial[key][1]) then
			CreateTaskSay({format("<dec><npc>Trùng luyện trang bị bạch kim ta cần {%d} %s.", tb[1],tb[2]),
					"Thành thật xin lỗi, ta sẽ sắp xếp lại/want_recoinplatina",
					"Đợi ta chuẩn bị xong sẽ quay lại tìm ngươi/no"});
			return 0;
		end;
	end;

--	for i = 1, nCount do
--		local nCurItemIdx = GetGiveItemUnit(i)
--		nItemLockState = GetLockItemState(nCurItemIdx)
--		if (nItemLockState == 1) then
--			local bOwner = IsLockItemOwner(nCurItemIdx)
--			if (bOwner == 0)   then
--				CreateTaskSay({"<dec><npc>重铸的白金装备是锁魂物品，锁魂物品处于锁魂状态，只允许物品归属人重铸。","知道了/cancel"});
--				return
--			else
--				bHaveLockItem =	1;
--			end							
--		elseif (nItemLockState == 2) then
--			CreateTaskSay({"<dec><npc>重铸的白金装备是锁魂物品，锁魂物品处于解魂状态，禁止重铸。","知道了/cancel"});
--			return
--		end
--	end;	
	
	-- 删原料
	for i = 1, nCount do
		if (RemoveItemByIndex(GetGiveItemUnit(i)) ~= 1) then
			WriteLog("[Trùng luyện trang bị bạch kim]"..GetLocalDate("%Y-%m-%d %H:%M:%S").."\t"..GetAccount().."\t"..GetName().."\t Xóa vật phẩm thất bại\t"..GetItemName(GetGiveItemUnit(i)));
			return 0;
		end
	end
	
	--新给个白金装备
	local nNewItemIdx = AddPlatinaItem(0, nComposeEntryIdx);	--此时 是0级白金
	if (nNewItemIdx <= 0) then
		WriteLog("[Trùng luyện trang bị bạch kim]"..GetLocalDate("%Y-%m-%d %H:%M:%S").."\t"..GetAccount().."\t"..GetName().."\tThêm trang bị bạch kim hoàng kim thất bại\t"..GetItemName(GetGiveItemUnit(i)));
		return 0;
	end;

	if nItemBindState ~= 0 then 
		--把碎片设置为源黄金装备的绑定状态值
		SetItemBindState(nNewItemIdx, nItemBindState)
	end

	for i = 1, nComposeEntryLvl do								--升级之原装备等级
		UpgradePlatinaItem(nNewItemIdx);
	end;
	
--	if (bHaveLockItem == 1) then
--		LockItem(nNewItemIdx);
--	end
		
	szlog = format("[Trùng luyện trang bị bạch kim]\t%s\tAccount:%s\tName:%s\tTrùng luyện %s xóa nguyên liệu: 1 Kim Tê, 1 huyền tinh cấp 8, %d mảnh bổ thiên thạch", 
				GetLocalDate("%Y-%m-%d %X"), GetAccount(), GetName(),
				TB_PLATINARECOIN_INFO[nComposeEntryIdx][1], nMarkCount);
	szBehindItemInfo = getItemInfo(nNewItemIdx);	--重铸后的信息
	WriteLog(szlog);
	writeRecoinLog("[Thuộc tính trước khi trùng luyện trang bị bạch kim]", szBeforeItemInfo);
	writeRecoinLog("[Thuộc tinh sau khi trùng luyện trang bị bạch kim]", szBehindItemInfo);
	Msg2Player("Trùng luyện thành công<color=green>"..TB_PLATINARECOIN_INFO[nComposeEntryIdx][1]);
end;

function reloadRecoinPlatinaDate()
	local tb_NewAvailableDate = {gb_GetTask("RECOIN_PLATINAEQUIP",1), gb_GetTask("RECOIN_PLATINAEQUIP",2)};
	if (tb_NewAvailableDate[1] ~= 0 and tb_NewAvailableDate[2] ~= 0 and tb_NewAvailableDate[2] ~= RECOIN_PLATINA_DATE_RANGE[2]) then
		RECOIN_PLATINA_DATE_RANGE[1] = tb_NewAvailableDate[1];
		RECOIN_PLATINA_DATE_RANGE[2] = tb_NewAvailableDate[2];
	end;
end;