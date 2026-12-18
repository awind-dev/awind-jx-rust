--两湖区 巴陵县 长江码头船夫对话
--suyu
--200306015
-- Update: Dan_Deng(2003-08-21) 降低出村等级要求为5级

CurWharf = 5;
Include("\\script\\global\\station.lua")

function main(sel)
	--if (GetLevel() >= 5) then		--等级达到五级
	--	Say("Ta có bí kíp là 'Lăng Ba Vi Bộ', ba ngày là sống được trên sông nước! Khắp Ba Lăng huyện này không có ai là đối thủ! Khách quan muốn đi đâu nào!", 2, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel")
	--else		
	--	Talk(1,"","Bần đạo lo lắng lắm, xem sắc mặt ngươi không ổn! Ra ngoài thì ta e không giữ được mạng đâu!")
	--end
end;

function  OnCancel()
   Talk(1,"","Không tiền không thể ngồi thuyền! ")
end;
