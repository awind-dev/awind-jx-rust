Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\baoruongthanbi\\openbox\\openbox.lua")
Include("\\script\\baoruongthanbi\\key\\definitionkey.lua")
Include("\\script\\baoruongthanbi\\key\\keyupgrade.lua")


function BRTB_Dialog_main()
	
	local tbOpp = {}
	--local nDay = tonumber(GetLocalDate("%Y%m%d"))
	local str = "<#> Không biết ta có thể giúp gì cho đại hiệp ?";
	
	tinsert(tbOpp,"Ta đến nhờ mở Rương Thần Bí/OpenBox_main");
	tinsert(tbOpp,"Ta đến nhờ giám định lại Chìa Khóa Vạn Năng/DefinitionKey_main");
	tinsert(tbOpp,"Ta đến nhờ nâng cấp Chìa Khóa Vạn Năng/KeyUpgrade_main");
	tinsert(tbOpp, "<#>Thoát/OnCancel")
	if ( getn( tbOpp ) == 0 ) then
		Say(str, 0);
		return
	end;
	Say( str, getn( tbOpp ), tbOpp )
end
function OnCancel()
end 

