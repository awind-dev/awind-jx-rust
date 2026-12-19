IncludeLib("ITEM");
IncludeLib("FILESYS")
Include("\\script\\lib\\log.lua")

TB_PLATINAEQ_GOLDEQ ={
--[白金ID] = {黄金ID,装备升级价值量系数,装备名, 是否需要混沌鼎};
--[1] = {1, 1, 4, "梦龙之正黄僧帽",bhunduding},
}

function LoadPlatinaEquipSettingTmp()
	
	local b1 = TabFile_Load("\\settings\\task\\equipex\\platina_def_tmp.txt", "PlatinaDataTmp")
	if b1~=1 then
		print("Tải tập tin thăng cấp trang bị Bạch Kim thất bại!")
		return
	end
	local nRowCount = TabFile_GetRowCount("PlatinaDataTmp", "EQUIPNAME")
	
	for y = 2, nRowCount do
		local platinaid = tonumber(TabFile_GetCell("PlatinaDataTmp", y, "PLATINAID"));
		
		local goldid = tonumber(TabFile_GetCell("PlatinaDataTmp", y, "GOLDID"));
		local taskrate = tonumber(TabFile_GetCell("PlatinaDataTmp", y, "TASKRATE"));
		local name = TabFile_GetCell("PlatinaDataTmp", y, "EQUIPNAME");
		local bhundunding = tonumber(TabFile_GetCell("PlatinaDataTmp", y, "HUNDUNDING"));
		
		if (bhundunding ~= nil and bhundunding == 1) then
			TB_PLATINAEQ_GOLDEQ[platinaid] = {platinaid, goldid, taskrate, name, bhundunding};
		else
			TB_PLATINAEQ_GOLDEQ[platinaid] = {platinaid, goldid, taskrate, name};
		end
	end	
end;

LoadPlatinaEquipSettingTmp()

--白金装备各等级升级的价值量
PLATINAEQ_UPGRADERATE_BASIC = 10000;
TB_PLATINAEQ_UPGRADERATE = {
	[0] = 2000*PLATINAEQ_UPGRADERATE_BASIC,
	[1] = 4000*PLATINAEQ_UPGRADERATE_BASIC,
	[2] = 6000*PLATINAEQ_UPGRADERATE_BASIC,
	[3] = 8000*PLATINAEQ_UPGRADERATE_BASIC,
	[4] = 10000*PLATINAEQ_UPGRADERATE_BASIC,
	[5] = 15000*PLATINAEQ_UPGRADERATE_BASIC,
	[6] = 30000*PLATINAEQ_UPGRADERATE_BASIC,
	[7] = 50000*PLATINAEQ_UPGRADERATE_BASIC,
	[8] = 80000*PLATINAEQ_UPGRADERATE_BASIC,
	[9] = 120000*PLATINAEQ_UPGRADERATE_BASIC,
};

--补天石碎片的价值量
TB_UPGRADEITEM_VALUE ={
	["6,1,1308"] = {20000000, "Bổ Thiên Thạch (tiểu)", -1},
	["6,1,1309"] = {100000000, "Bổ Thiên Thạch (trung)", -1},
	["6,1,1310"] = {1000000000, "Bổ Thiên Thạch (đại)", -1},
	["6,1,1380"] = {3333333333, "Bổ Thiên Thạch (đại)", -1},
	["6,1,2127"] = {1, "Bắc đẩu luyện kim thuật (Quyển 1)", -1, 6},
	["6,1,2160"] = {1, "Bắc đẩu luyện kim thuật (Quyển 2)", -1, 7},
	["6,1,2161"] = {1, "Bắc đẩu luyện kim thuật (Quyển 3)", -1, 8},
	["6,1,2162"] = {1, "Bắc đẩu luyện kim thuật (Quyển 4)", -1, 9},
}

TB_GOLD2PLANITA_ITEM = {
	["6,1,1473"] = {1, "Lôi Trạch Chùy", -1},
}
TB_GOLD2PLANITA_ITEM_SP1	= {
	["6,1,1473"] = {1, "Lôi Trạch Chùy", -1},
	["6,1,1740"] = {1, "Hỗn độn đĩnh", -1},
}

tbUpGradeProcess = {
[1] = {
				tbUpItemList = TB_GOLD2PLANITA_ITEM,
				szErrorMsg = "<dec><npc>Ngoại trừ <color=yellow>trang bị hoàng kim<color>, chỉ có <color=yellow>Lôi Trạch Chùy<color> là thứ nguyên liệu ta cần, xin mời hãy lấy những thứ nguyên liệu khác ra!",
				nItemQuality = 1,
				szGetEquipIDFunc = "GetGlodEqIndex",
				szContinueFunc = "want_upgoldeq",
				szDoProcessFunc = "UpgradePlatinaFromGoldItem"},
[3] = {
				tbUpItemList = TB_UPGRADEITEM_VALUE,
				szErrorMsg = "<dec><npc>Ngoài <color=yellow>trang bị Bạch Kim<color>, ta còn cần  <color=yellow>mảnh Bổ Thiên Thạch<color> nữa, xin hãy giữ lại những thứ khác.",
				nItemQuality = 4,
				szGetEquipIDFunc = "GetPlatinaEquipIndex",
				szContinueFunc = "want_upplatinaeq",
				szDoProcessFunc = "UpgradePlatinaItem"},
[4] = {
				tbUpItemList = TB_GOLD2PLANITA_ITEM_SP1,
				szErrorMsg = "<dec><npc>Ngoại trừ <color=yellow>trang bị hoàng kim<color>, chỉ có <color=yellow>Lôi Trạch Chùy và Hỗn Độn Đỉnh<color> là những nguyên liệu ta cần, xin mời hãy bỏ những nguyên liệu khác ra.",
				nItemQuality = 1,
				szGetEquipIDFunc = "GetGlodEqIndex",
				szContinueFunc = "want_upgoldeq",
				szDoProcessFunc = "UpgradePlatinaFromGoldItem"},
}

function writeRecoinLog(szTitle, szLog)
	WriteLog(format("  %s\t%s\tNAME:%s\tACCOUNT:%s",GetLocalDate("%Y-%m-%d %H:%M:%S"), szTitle,GetName(),GetAccount()));
	WriteLog(format("  %s\t%s", GetLocalDate("%Y-%m-%d %H:%M:%S"), szLog));
end;
