Include("\\script\\task\\newtask\\branch\\branch_bwsj.lua")
Include("\\script\\missions\\bw\\bwhead.lua");


szCaptainName = {};
function main()
--do Talk(1, "", "Chức năng đã đóng.") return end
	--设置返回点
	x,y,z = GetWorldPos();
	SetTask(BW_SIGNPOSWORLD, x);
	SetTask(BW_SIGNPOSX, y);
	SetTask(BW_SIGNPOSY, z);
	szCaptainName = bw_getcaptains(); --获取两队队长的名字；

	idx = SubWorldID2Idx(BW_COMPETEMAP[1]);
	if (idx == -1) then
		ErrorMsg(3) 
		return
	end;
	
	OldSubWorld = SubWorld;
	SubWorld = idx;
	local MemberCount =GetMissionV(MS_MAXMEMBERCOUNT)
	ms_state = GetMissionV(MS_STATE);
	if (ms_state == 0) then 
		Say("Đây là đấu trường thi đấu lôi đài, nơi cho các nhân sĩ trên giang hồ đơn đấu hoặc tổ chức đội thi đấu, hiện tại chưa ai báo danh thi đấu, các hạ muốn báo danh không? <color=yellow>Hiện tại lôi đài mở cửa miễn phí<color>", 3, "Được thôi!/OnRegister", "Quy tắc thi đấu ra sao?/OnHelp", "Để ta suy nghĩ lại!/OnCancel");
	elseif (ms_state == 1) then
		Say("Đây là đấu trường lôi đài, hiện tại đội <color=yellow>"..szCaptainName[1].."<color> và đội <color=yellow>"..szCaptainName[2].."<color> thi đấu <color=yellow>"..MemberCount.." vs "..MemberCount.."<color>, ngươi có yêu cầu gì không?",4,"Ta là đội trưởng, muốn biết số thứ tự vào đấu trường./OnShowKey", "Ta là tuyển thủ, muốn vào đấu trường./OnEnterMatch", "Ta muốn xem trận đấu này./OnLook", "Ta không hứng thú với trận đấu này./OnCancel")
	elseif (ms_state == 2) then 
		OnFighting();
	else
		ErrorMsg(2)
	end;
	SubWorld = OldSubWorld;
end;

function OnRegister()
	--报名
	if (GetTeamSize()  ~= 2) then
		Say("Muốn báo danh thi đấu cần phải là <color=yellow>Đội trưởng<color> của hai bên, đội ngũ của ngươi hình như không đủ <color=yellow>2<color> người.", 0);
		return
	end;

	if (IsCaptain() ~= 1) then 
		ErrorMsg(5)
		return
	end;

	Say("Các hạ muốn đấu lôi đài, số người đôi bên nhiều nhất bao nhiêu?", 9, "Thôi khỏi!/OnCancel", "1 vs 1/#SignUpFinal(1)", "2 vs 2/#SignUpFinal( 2 )", "3 vs 3/#SignUpFinal( 3 )","4 vs 4/#SignUpFinal( 4 )","5 vs 5/#SignUpFinal( 5 )","6 vs 6/#SignUpFinal( 6 )","7 vs 7/#SignUpFinal( 7 )","8 vs 8/#SignUpFinal( 8 )");
end;

function SignUpFinal(MemberCount)
	if (GetTeamSize()  ~= 2) then
		Say("Muốn báo danh thi đấu cần phải là <color=yellow>Đội trưởng<color> của hai bên, đội ngũ của ngươi hình như không đủ <color=yellow>2<color> người.", 0);
		return
	end;
	
	if (MemberCount <= 0 or MemberCount > 8) then
		return
	end
	
	local OldSubWorld = SubWorld;
	SubWorld = SubWorldID2Idx(BW_COMPETEMAP[1]);
	ms_state = GetMissionV(MS_STATE);

	if (ms_state ~= 0) then 
		ErrorMsg(8)
		return
	end
	OpenMission(BW_MISSIONID);
	local x = GetTask(BW_SIGNPOSWORLD);
	if x == 80 then
		SetMissionS(CITYID,"Dương Châu")
	elseif x == 78 then
		SetMissionS(CITYID,"Tương Dương")
	else
		SetMissionS(CITYID,"Thành Đô")
	end;
	
	local key = {};
	key = bw_getkey();
	SetMissionV(MS_TEAMKEY[1], key[1]);
	SetMissionV(MS_TEAMKEY[2], key[2]);
	
	OldPlayerIndex = PlayerIndex;
	for i = 1, 2 do 
		PlayerIndex = GetTeamMember(i);
		SetMissionS(i, GetName());
		szCaptainName = bw_getcaptains(); --获取两队队长的名字；
		if (MemberCount > 1) then
			Msg2Player("Đội hình của các hạ số thứ tự vào đấu trường là: <color=yellow> ["..key[i].."]<color>, xin thông báo cho thành viên đội số thứ tự này. Thành viên gặp Công Bình Tử nhập số này vào là có thể vào thi đấu.");			
			local szMsg = format("Công Bình Tử: Ngươi đã đăng ký thi đấu giữa %s và %s, hãy mau chóng vào đấu trường,  trận đấu sẽ chính thức bắt đầu sau %d phút. Số hiệu đấu trường là:<color=yellow>[%d]<color=>, hãy thông báo số này cho các đồng đội, họ sẽ phải dùng con số này để vào đấu trường.",MemberCount, MemberCount, floor(GO_TIME/3),key[i])
			Say(szMsg,0)
			
		end
		branchTask_BW1()	--和任务相关，参加了比赛进行计数
	end;
	
	PlayerIndex = OldPlayerIndex;
	SetMissionV(MS_MAXMEMBERCOUNT, MemberCount)
	SubWorld = OldSubWorld;
	str = "<#> Hiện tại"..GetMissionS(CITYID)..szCaptainName[1].."đội <#> đấu với "..szCaptainName[2].."đội <#>, lôi đài thi đấu chuẩn bị vào đấu trường, đội trưởng đôi bên là "..szCaptainName[1].."<#> và "..szCaptainName[2].."<#>. Lôi đài mở cửa miễn phí, hoan nghênh mọi người đến xem thi đấu.";
	--AddGlobalNews(str);
	local szMsg = format("Ngươi đã đăng ký thi đấu giữa %s và %s, hãy mau chóng vào đấu trường,  trận đấu sẽ chính thức bắt đầu sau %d phút.",MemberCount, MemberCount, floor(GO_TIME/3))
	Msg2Team(szMsg);
end;

function bw_getkey()
	local key = {};
	key[1] = random(1, 9999)
	key[2] = random(1, 9999)
	
	--保证key1 key2>0, key1 ~= key2
	if (key[2] == key[1]) then
		if (key[1] < 9996) then
			key[2] = key[1] + 3
		else
			key[2] = key[1] - 3;
		end
	end
	return key;
end;



function OnHelp()
	Talk(5, "",	"Lôi đài thi đấu là nơi để các cao thủ thi thố tài nghệ với nhau cũng là nơi thi đấu công bằng nhất cho đôi bên.",	"Muốn tham gia lôi đài thi đấu, trước tiên phải đến chỗ ta xin báo danh.",	"Sau khi đặt cược xong, báo danh tham gia lôi đài sẽ hoàn tất. Lý do đấu trường có giới hạn nên trong lúc người khác đang thi đấu, người khác không thể báo danh!",	format("Công Bình Tử: Sau khi đăng ký thành công, hai bên có thể vào khu vực chuẩn bị, thời gian chuẩn bị là <color=yellow>%d<color> phút, sau khi thời gian chuẩn bị kết thúc, trận đấu sẽ chính thức bắt đầu!", floor(GO_TIME/3)) , 	format("Công Bình Tử: Thời gian thi đấu là <color=yellow>%d<color> phút, nếu trong %d phút không xác định được đội thắng, trận đấu sẽ được xử hòa.", floor(TIMER_2/(60*FRAME2TIME))-floor(GO_TIME/3), floor(TIMER_2/(60*FRAME2TIME))-floor(GO_TIME/3) ));
end;

function OnEnterMatch()
	local OldSubWorld = SubWorld;
	SubWorld = SubWorldID2Idx(BW_COMPETEMAP[1]);
	if (SubWorld < 0) then
		return
	end;
	
	if ((GetName() == szCaptainName[1]) or (GetName() == szCaptainName[2])) then 
		OnJoin(0)	--这里号码什么都可以 the only param stand for the group ID;
	else
		Say("Xin nhập số thứ tự tham gia thi đấu lôi đài lần này để vào đấu trường.",2, "Được thôi! Để ta nhập vào/OnEnterKey", "Quên số thứ tự rồi, để hỏi lại đội trưởng/OnCancel")
	end;
	SubWorld = OldSubWorld;
end

function OnEnterKey()
	AskClientForNumber("OnEnterKey1", 0, 10000, "Xin nhập số thứ tự vào đấu trường:");
end

function OnEnterKey1(Key)
	local OldSubWorld = SubWorld;
	SubWorld = SubWorldID2Idx(BW_COMPETEMAP[1]);
	if (SubWorld < 0) then
		SubWorld = OldSubWorld;
		return
	end;
	if (Key == GetMissionV(MS_TEAMKEY[1])) then
		OnJoin(1)
	elseif (Key == GetMissionV(MS_TEAMKEY[2])) then
		OnJoin(2)
	else
		Say("Xin lỗi! Nhập số thứ tự không đúng, hãy xác nhận lại số thứ tự hoặc đến hỏi lại đội trưởng. Cảm ơn!",0)
	end
	SubWorld = OldSubWorld;
end

function OnLook()
	idx = SubWorldID2Idx(BW_COMPETEMAP[1]);
	OldSubWorld = SubWorld;
	SubWorld = idx;
	local str = szCaptainName[1].."Đội <#> và "..szCaptainName[2].."đội <#> sắp bắt đầu thi đấu lôi đài, theo các hạ ai sẽ dành thắng lợi chung cuộc?";
	local str1 = "Ta muốn vào đấu trường <#> xem/onwatch";
	Say(str, 2, str1, "Ta đoán không chính xác, không vào đâu/OnCancel");
	SubWorld = OldSubWorld;
end;

function onwatch()
	OldSubWorld = SubWorld;
	local idx = SubWorldID2Idx(BW_COMPETEMAP[1]);
	if (idx == -1) then
		return
	end;
	SubWorld = idx;
	if (GetName() == szCaptainName[1]) or (GetName() == szCaptainName[2]) then 
		SubWorld = OldSubWorld
		OnJoin(0)	--队长不能进行观战
	else
		OnJoin(3);	--加入到观众的
	end;
end

--to join in a fight group	group --组
function OnJoin(group)
	idx = SubWorldID2Idx(BW_COMPETEMAP[1]);
	if (idx < 0) then
		return
	end;
	OldSubWorld = SubWorld;
	SubWorld = idx;
	if (GetName() == szCaptainName[1]) then 
		JoinCamp(1)
	elseif (GetName() == szCaptainName[2]) then 
		JoinCamp(2)
	elseif (group == 1 or group == 2) then
		local masteridx = SearchPlayer(GetMissionS(group))
		local masternum = 0
		if (masteridx > 0) then
			if (PIdx2MSDIdx(BW_MISSIONID, masteridx) > 0) then
				masternum = 1
			end
		end
		if (GetMSPlayerCount(BW_MISSIONID, group) - masternum < GetMissionV(MS_MAXMEMBERCOUNT) - 1) then
			JoinCamp(group)
		else
			ErrorMsg(10)
		end;
	elseif (group == 3) then
		JoinCamp(3);
	else
		ErrorMsg(4)
	end;
	SubWorld=OldSubWorld;
end;

function OnFighting()
	str = "<#> Hiện tại"..szCaptainName[1].."Đội <#> và "..szCaptainName[2].."đội <#> đang trong thi đấu lôi đài, ngươi hãy đợi trận sau. ";
	Say(str, 1, "Ta đã biết rồi. /OnCancel");
end;

function OnCancel()
end;

function ErrorMsg(ErrorId)
	if (ErrorId == 1) then 
		Say("Báo danh tham gia thi đấu phải hai người tổ chức đội sau đó mới báo danh được!",0)
	elseif (ErrorId == 2) then 
		Say("Song phương tham gia thi đấu không đem đủ ngân lượng.",0)
	elseif (ErrorId == 3) then 
		Say("Báo danh tham gia bị lỗi, xin liên hệ GM!",0);
	elseif (ErrorId == 4) then 
		Say("Bạn không phải là người báo danh thi đấu nên không thể vào đấu trường chỉ có thể xem đấu thôi!", 0);
	elseif (ErrorId == 5) then 
		Say("Người báo danh phải là đội trưởng",0);
	elseif (ErrorId == 6) then 
		Say("Bạn mang không đủ ngân lượng trên người!",0);
	elseif (ErrorId == 7) then 
		Say("Xin lỗi! Bạn chưa báo danh xem đấu!",0);
	elseif (ErrorId == 8) then
		Say("Xin lỗi! Đấu trường thi đấu đã có người đăng ký trước rồi!",0);
	elseif (ErrorId == 9) then 
		Say("Xin lỗi! Thi đấu đã bắt đầu, bạn không thể đặt cược nữa!",0);
	elseif (ErrorId == 10) then 
		Say("Số người tham gia thi đấu đã đủ!",0);
	else
		
	end;
	return
end;