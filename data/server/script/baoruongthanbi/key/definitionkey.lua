Include("\\script\\baoruongthanbi\\head.lua");
function DefinitionKey_main()
	GiveItemUI("Giám định lại Chìa Khóa Vạn Năng", "Giám định lại Chìa Khóa Vạn Năng", "ConfirmDefinitionKey", "OnCancel");
end

function ConfirmDefinitionKey(nCount)
		if (nCount < 1) then
			return
		end
		if (nCount > 6) then -- cho phep bo bao duy nhat 3 vat pham
			Talk(1, "", "Đại hiệp bỏ nhiều thứ quá, ta hoa cả mắt !");
			return
		end
		local lag1, lag2, lag3, lag4 = 0, 0, 0, 0 
		local nCountBox, nCountKey, nCountNHB, nCountTHB = 0, 0, 0, 0
		local  nIndexBox, nIndexKey =0, 0
		for i=1, nCount do
			local nItemIndex = GetGiveItemUnit(i)	--lay ve Item Index cac vat pham
			local itemgenre, detailtype, parttype = GetItemProp(nItemIndex)
			if (parttype ~= 30036 and parttype ~= 30037 and parttype ~= 30038 and parttype ~= 30039) then
				Talk(1, "", "Đại hiệp xin hãy bỏ vào đúng vật phẩm !");
				return
			end
				if (parttype == 30036) then--ruong
					lag1 = 1
					nIndexBox = nItemIndex
					nCountBox = nCountBox +1
				end
				if (parttype == 30037) then--key
					lag2 = 1
					nIndexKey = nItemIndex
					nCountKey = nCountKey +1
				end
				if (parttype == 30038) then--nhi ho bua
					lag3 = 1
					nCountNHB = nCountNHB + 1
					--nIndexHB = nItemIndex
				end
				if (parttype == 30039) then--tam ho bua
					lag4 = 1
					--nIndexHB = nItemIndex
					nCountTHB = nCountTHB + 1
				end
		end--for
		if (nCountBox > 1 or nCountKey > 1 or nCountNHB > 4 or nCountTHB > 4) then
				Talk(1, "", "Đại hiệp xin hãy bỏ vào đúng vật phẩm !");
				return
		end
		if (lag3 ==1 and lag4 ==1) then
			Talk(1,"","Đại hiệp chỉ nên sử dụng 1 loại bùa mà thôi !")
			return
		end
		if (lag1==1 and lag2 == 1 and (lag3 ==1 or lag4 ==1)) then
				--nGblBoxValue = GetBoxValue(nIndexBox)--lay ve gia tri cua ruong
				if (lag3 == 1) then--user su dung nhi ho bua
					RemoveAllItem(nCount, nIndexBox)
					AddNewKeyValue(nCountNHB, nIndexBox,nIndexKey, 2)
					
				end
				if (lag4 ==1) then--user su dung tam ho bua
					RemoveAllItem(nCount, nIndexBox)
					AddNewKeyValue(nCountTHB, nIndexBox, nIndexKey, 3)
					
				end
		else
			Talk(1, "", "Đại hiệp xin hãy bỏ vào đúng vật phẩm !");
			return
		end
end


function AddNewKeyValue(nCountHB, nIndexBox, nIndexKey, nType)
		local nBoxValue = GetBoxValue(nIndexBox)--lay ve gia tri cua ruong
		local num2 = floor(nBoxValue/ 1000)--lay 2 gia tri dau cua ruong
		local num3 = floor(nBoxValue/ 100)--lay 3 gia tri dau cua ruong
		local num4 = floor(nBoxValue/ 10)--lay 4 gia tri dau cua ruong
		--local num5 = floor(nBoxValue/ 1)--lay 5 gia tri dau cua ruong
		local nValue = 0
		local nRandomKeyValue = random(1, 100)
		if (nCountHB==4) then
			nValue = 100
		elseif (nCountHB==3) then
			nValue = 75
		elseif (nCountHB==2) then
			nValue = 50
		else
			nValue = 25
		end
		if (nValue == 100) then--so luong bua bo vao la 4
			if (nRandomKeyValue <= 10) then--check ty le random <= 10 do....
				if (nType==2) then--neu user su dung nhi ho bua thi add key dung voi 3 so cua box
					local nItemIndex = AddItem(6,1,30037,1,0,0)
					SetSpecItemParam(nItemIndex, 1, num3)
					SyncItem(nItemIndex)
					Msg2Player("Chúc mừng đại hiệp nhận được chìa khóa có chứa 3 mã số")
					WriteLog(date("%Y%m%d %H%M%S").."\t".."Bảo Rương Thần Bí"..GetAccount().."\t"..GetName().."\t".."Giám định Key nhận được Key 3 số type 1")
				else--nguoc lai neu su dung tam ho bua thi add key dung voi 4 so cua box
					local nItemIndex = AddItem(6,1,30037,1,0,0)
					SetSpecItemParam(nItemIndex, 1, num4)
					SyncItem(nItemIndex)
					Msg2Player("Chúc mừng đại hiệp nhận được chìa khóa có chứa 4 mã số")
					WriteLog(date("%Y%m%d %H%M%S").."\t".."Bảo Rương Thần Bí"..GetAccount().."\t"..GetName().."\t".."Giám định Key nhận được Key 4 số type 1")
				end--check user su dung loai ho bua
			else--ty le random lon hon 10
				if (nType==2) then--neu user su dung nhi ho bua thi add key dung voi 2 so cua box
					local nItemIndex = AddItem(6,1,30037,1,0,0)
					SetSpecItemParam(nItemIndex, 1, num2)
					SyncItem(nItemIndex)
					Msg2Player("Chúc mừng đại hiệp nhận được chìa khóa có chứa 2 mã số")
					WriteLog(date("%Y%m%d %H%M%S").."\t".."Bảo Rương Thần Bí"..GetAccount().."\t"..GetName().."\t".."Giám định Key nhận được Key 2 số type 1")
				else--nguoc lai neu su dung tam ho bua thi add key dung voi 3 so cua box
					local nItemIndex = AddItem(6,1,30037,1,0,0)
					SetSpecItemParam(nItemIndex, 1, num3)
					SyncItem(nItemIndex)
					Msg2Player("Chúc mừng đại hiệp nhận được chìa khóa có chứa 3 mã số")
					WriteLog(date("%Y%m%d %H%M%S").."\t".."Bảo Rương Thần Bí"..GetAccount().."\t"..GetName().."\t".."Giám định Key nhận được Key 3 số type 1")
				end--check user su dung loai ho bua
			end--check ran dom max key value
		elseif (nRandomKeyValue <= nValue ) then--neu gia tri random <= nValue% thi...
			if (nType==2) then--neu user su dung nhi ho bua thi add key dung voi 2 so cua box
				local nItemIndex = AddItem(6,1,30037,1,0,0)
				SetSpecItemParam(nItemIndex, 1, num2)
				SyncItem(nItemIndex)
				Msg2Player("Chúc mừng đại hiệp nhận được chìa khóa có chứa 2 mã số")
				WriteLog(date("%Y%m%d %H%M%S").."\t".."Bảo Rương Thần Bí"..GetAccount().."\t"..GetName().."\t".."Giám định Key nhận được Key 2 số type 1")
			else--nguoc lai neu su dung tam ho bua thi add key dung voi 3 so cua box
				local nItemIndex = AddItem(6,1,30037,1,0,0)
				SetSpecItemParam(nItemIndex, 1, num3)
				SyncItem(nItemIndex)
				Msg2Player("Chúc mừng đại hiệp nhận được chìa khóa có chứa 3 mã số")
				WriteLog(date("%Y%m%d %H%M%S").."\t".."Bảo Rương Thần Bí"..GetAccount().."\t"..GetName().."\t".."Giám định Key nhận được Key 3 số type 1")
			end--check user su dung loai ho bua
		elseif (nRandomKeyValue > nValue and nValue >= 75) then--neu user bo vao 3 ho bua và gia tri random lon hon cho phep
			if (nType==2) then--neu user su dung nhi ho bua thi add key random 2 so
				local nVarRandom = random(10,99)
				if (nVarRandom == num2) then
					nVarRandom = nVarRandom + 1
				end
				local nItemIndex = AddItem(6,1,30037,1,0,0)
				SetSpecItemParam(nItemIndex, 1, nVarRandom)
				SyncItem(nItemIndex)
				Msg2Player("Chúc mừng đại hiệp nhận được chìa khóa có chứa 2 mã số")
				WriteLog(date("%Y%m%d %H%M%S").."\t".."Bảo Rương Thần Bí"..GetAccount().."\t"..GetName().."\t".."Giám định Key nhận được Key 2 số type 2")
			else--nguoc lai neu su dung tam ho bua thi add key random3 so 
				local nVarRandom = random(100,999)
				if (nVarRandom == num2) then
					nVarRandom = nVarRandom + 1
				end
				local nItemIndex = AddItem(6,1,30037,1,0,0)
				SetSpecItemParam(nItemIndex, 1, nVarRandom)
				SyncItem(nItemIndex)
				Msg2Player("Chúc mừng đại hiệp nhận được chìa khóa có chứa 3 mã số")
				WriteLog(date("%Y%m%d %H%M%S").."\t".."Bảo Rương Thần Bí"..GetAccount().."\t"..GetName().."\t".."Giám định Key nhận được Key 3 số type 2")
			end--check user su dung loai ho bua
		else--ko phu hop gia tri random, bo vao it hon 3 la bua
			RemoveItemByIndex(nIndexBox)
			RemoveItemByIndex(nIndexKey)
			Talk(1,"","Giám định thất bại, tổn thất hết nguyên liệu !")
			Msg2Player("Giám định thất bại !")
			WriteLog(date("%Y%m%d %H%M%S").."\t".."Bảo Rương Thần Bí"..GetAccount().."\t"..GetName().."\t".."Giám định Key thất bại, trừ hết nguyên liệu")
		end--check value
end

function OnCancel()
end
