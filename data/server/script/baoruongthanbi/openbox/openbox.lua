Include("\\script\\baoruongthanbi\\head.lua");
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
tbAWard=
{
	[1]=
	{
		{szName = "Điểm kinh nghiệm", nExp_tl=1000000000},
	},
	[2]=
	{
		{szName = "Điểm kinh nghiệm", nExp_tl=100000000},
	},
	[3]=
	{
		{szName = "Điểm kinh nghiệm", nExp_tl=20000000},
	},
	[4]=
	{
		{szName = "Điểm kinh nghiệm", nExp_tl=6000000},
	},
	
}
tbAwardItem = 
{
	{szName = "Huyền Viên Trí Tuệ Châu Liệm", tbProp = {0, 1595}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Trí Tuệ Tăng Mão", tbProp = {0, 1596}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Trí Tuệ Thượng Giới", tbProp = {0, 1597}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Trí Tuệ Hộ Uyển", tbProp = {0, 1598}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Trí Tuệ Yêu Đái", tbProp = {0, 1599}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Trí Tuệ Cà Sa", tbProp = {0, 1600}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Trí Tuệ Triền Thủ", tbProp = {0, 1601}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Trí Tuệ Tăng Hài", tbProp = {0, 1602}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Trí Tuệ Yêu Trụy", tbProp = {0, 1603}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Trí Tuệ Hạ Giới", tbProp = {0, 1604}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Viên Mãn Phật Châu", tbProp = {0, 1605}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Viên Mãn Tăng Mão", tbProp = {0, 1606}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Viên Mãn Thượng Giới", tbProp = {0, 1607}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Viên Mãn Hộ Uyển", tbProp = {0, 1608}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Viên Mãn Yêu Đái", tbProp = {0, 1609}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Viên Mãn Cà Sa", tbProp = {0, 1610}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Viên Mãn Tăng Côn", tbProp = {0, 1611}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Viên Mãn Tăng Hài", tbProp = {0, 1612}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Viên Mãn Yêu Trụy", tbProp = {0, 1613}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Viên Mãn Hạ Giới", tbProp = {0, 1614}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phật Tâm Hạng Liệm", tbProp = {0, 1615}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phật Tâm Tăng Mão", tbProp = {0, 1616}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phật Tâm Thượng Giới", tbProp = {0, 1617}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phật Tâm Hộ Uyển", tbProp = {0, 1618}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Phật Tâm Yêu Đái", tbProp = {0, 1619}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phật Tâm Cà Sa", tbProp = {0, 1620}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phật Tâm Giới Đao", tbProp = {0, 1621}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Phật Tâm Tăng Hài", tbProp = {0, 1622}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phật Tâm Yêu Trụy", tbProp = {0, 1623}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phật Tâm Hạ Giới", tbProp = {0, 1624}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xung Thiên Hạng Liệm", tbProp = {0, 1625}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xung Thiên Khôi", tbProp = {0, 1626}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xung Thiên Thượng Giới", tbProp = {0, 1627}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xung Thiên Thúc Uyển", tbProp = {0, 1628}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Xung Thiên Yêu Đái", tbProp = {0, 1629}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xung Thiên Khải", tbProp = {0, 1630}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Xung Thiên Chùy", tbProp = {0, 1631}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xung Thiên Ngoa", tbProp = {0, 1632}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xung Thiên Bội", tbProp = {0, 1633}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xung Thiên Hạ Giới", tbProp = {0, 1634}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phi Vân Hạng Liệm", tbProp = {0, 1635}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phi Vân Khôi", tbProp = {0, 1636}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phi Vân Thượng Giới", tbProp = {0, 1637}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phi Vân Thúc Uyển", tbProp = {0, 1638}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phi Vân Yêu Đái", tbProp = {0, 1639}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Phi Vân Khải", tbProp = {0, 1640}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phi Vân Thương", tbProp = {0, 1641}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phi Vân Ngoa", tbProp = {0, 1642}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phi Vân Yêu Trụy", tbProp = {0, 1643}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Anh Dũng Hạ Giới", tbProp = {0, 1644}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Anh Dũng Hạng Liệm", tbProp = {0, 1645}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Anh Dũng Khôi", tbProp = {0, 1646}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Anh Dũng Thượng Giới", tbProp = {0, 1647}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Anh Dũng Thúc Uyển", tbProp = {0, 1648}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Anh Dũng Yêu Đái", tbProp = {0, 1649}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Anh Dũng Khải", tbProp = {0, 1650}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Anh Dũng Bảo Đao", tbProp = {0, 1651}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Anh Dũng Ngoa", tbProp = {0, 1652}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Anh Dũng Yêu Trụy", tbProp = {0, 1653}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Anh Dũng Hạ Giới", tbProp = {0, 1654}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tịnh Âm Châu Liệm", tbProp = {0, 1655}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tịnh Âm Phát Đái", tbProp = {0, 1656}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Tịnh Âm Thượng Giới", tbProp = {0, 1657}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tịnh Âm Hộ Uyển", tbProp = {0, 1658}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tịnh Âm Thúc Yêu", tbProp = {0, 1659}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tịnh Âm Sa Y", tbProp = {0, 1660}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tịnh Âm Kiếm", tbProp = {0, 1661}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tịnh Âm Hài", tbProp = {0, 1662}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tịnh Âm Hương Nang", tbProp = {0, 1663}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tịnh Âm Hạ Giới", tbProp = {0, 1664}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Hàn Băng Châu Liệm", tbProp = {0, 1665}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Băng Phát Đái", tbProp = {0, 1666}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Hàn Băng Thượng Giới", tbProp = {0, 1667}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Băng Hộ Uyển", tbProp = {0, 1668}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Băng Thúc Yêu", tbProp = {0, 1669}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Băng Sam", tbProp = {0, 1670}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Băng Triền Thủ", tbProp = {0, 1671}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Băng Hài", tbProp = {0, 1672}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Hàn Băng Hương Nang", tbProp = {0, 1673}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Băng Hạ Giới", tbProp = {0, 1674}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Nguyệt Hoa Châu Liệm", tbProp = {0, 1675}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Nguyệt Hoa Trâm", tbProp = {0, 1676}, nQuality = 1, nRate = 1.8},
{szName = "Huyền Viên Nguyệt Hoa Thượng Giới", tbProp = {0, 1677}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Nguyệt Hoa Tụ", tbProp = {0, 1678}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Nguyệt Hoa Thúc Yêu", tbProp = {0, 1679}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Nguyệt Hoa Sam", tbProp = {0, 1680}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Nguyệt Hoa Đao", tbProp = {0, 1681}, nQuality = 1, nRate = 1.9},
{szName = "Huyền Viên Nguyệt Hoa Ngoa", tbProp = {0, 1682}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Nguyệt Hoa Hương Nang", tbProp = {0, 1683}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Nguyệt Hoa Hạ Giới", tbProp = {0, 1684}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phồn Hoa Châu Liệm", tbProp = {0, 1685}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phồn Hoa Trâm", tbProp = {0, 1686}, nQuality = 1, nRate = 1.8},
{szName = "Huyền Viên Phồn Hoa Thượng Giới", tbProp = {0, 1687}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phồn Hoa Tụ", tbProp = {0, 1688}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phồn Hoa Yêu Đái", tbProp = {0, 1689}, nQuality = 1, nRate = 1.8},
{szName = "Huyền Viên Phồn Hoa Sam", tbProp = {0, 1690}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phồn Hoa Uyên Ương Đao", tbProp = {0, 1691}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phồn Hoa Ngoa", tbProp = {0, 1692}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phồn Hoa Hương Nang", tbProp = {0, 1693}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phồn Hoa Hạ Giới", tbProp = {0, 1694}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Đoạn Trường Hạng Liệm", tbProp = {0, 1695}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Đoạn Trường Phát Đái", tbProp = {0, 1696}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Đoạn Trường Thượng Giới", tbProp = {0, 1697}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Đoạn Trường Hộ Uyển", tbProp = {0, 1698}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Đoạn Trường Yêu Đái", tbProp = {0, 1699}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Đoạn Trường Bí Trang", tbProp = {0, 1700}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Đoạn Trường Triền Thủ", tbProp = {0, 1701}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Đoạn Trường Ngoa", tbProp = {0, 1702}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Đoạn Trường Yêu Trụy", tbProp = {0, 1703}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Đoạn Trường Hạ Giới", tbProp = {0, 1704}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Huyết Sát Hạng Liệm", tbProp = {0, 1705}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Huyết Sát Phát Đái", tbProp = {0, 1706}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Huyết Sát Thượng Giới", tbProp = {0, 1707}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Huyết Sát Hộ Uyển", tbProp = {0, 1708}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Huyết Sát Yêu Đái", tbProp = {0, 1709}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Huyết Sát Bí Trang", tbProp = {0, 1710}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Huyết Sát Đao", tbProp = {0, 1711}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Huyết Sát Ngoa", tbProp = {0, 1712}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Huyết Sát Yêu Trụy", tbProp = {0, 1713}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Huyết Sát Hạ Giới", tbProp = {0, 1714}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lãnh Tâm Hạng Liệm", tbProp = {0, 1715}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Lãnh Tâm Quán", tbProp = {0, 1716}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lãnh Tâm Thượng Giới", tbProp = {0, 1717}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lãnh Tâm Hộ Uyển", tbProp = {0, 1718}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lãnh Tâm Triền Yêu", tbProp = {0, 1719}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lãnh Tâm Giáp Y", tbProp = {0, 1720}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Lãnh Tâm Phi Đao", tbProp = {0, 1721}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lãnh Tâm Lý", tbProp = {0, 1722}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lãnh Tâm Trụy", tbProp = {0, 1723}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lãnh Tâm Hạ Giới", tbProp = {0, 1724}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Vô Tình Hạng Liệm", tbProp = {0, 1725}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Vô Tình Quán", tbProp = {0, 1726}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Vô Tình Thượng Giới", tbProp = {0, 1727}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Vô Tình Hộ Uyển", tbProp = {0, 1728}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Vô Tình Thúc Yêu", tbProp = {0, 1729}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Vô Tình Giáp", tbProp = {0, 1730}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Vô Tình TụTiễn", tbProp = {0, 1731}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Vô Tình Lý", tbProp = {0, 1732}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Vô Tình Yêu Trụy", tbProp = {0, 1733}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Vô Tình Hạ Giới", tbProp = {0, 1734}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Quang Liệm", tbProp = {0, 1735}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Quang Phát Quán", tbProp = {0, 1736}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Quang Thượng Giới", tbProp = {0, 1737}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Hàn Quang Hộ Uyển", tbProp = {0, 1738}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Quang Thúc Yêu", tbProp = {0, 1739}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Quang Giáp Y", tbProp = {0, 1740}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Hàn Quang Tiêu", tbProp = {0, 1741}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Quang Lý", tbProp = {0, 1742}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Quang Trụy", tbProp = {0, 1743}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Hàn Quang Hạ Giới", tbProp = {0, 1744}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Dương Cương Hạng Liệm", tbProp = {0, 1745}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Dương Cương Đầu Hoàn", tbProp = {0, 1746}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Dương Cương Thượng Giới", tbProp = {0, 1747}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Dương Cương Hộ Uyển", tbProp = {0, 1748}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Dương Cương Thúc Yêu", tbProp = {0, 1749}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Dương Cương Cái Y", tbProp = {0, 1750}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Dương Cương Triền Thủ", tbProp = {0, 1751}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Dương Cương Ngoa", tbProp = {0, 1752}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Dương Cương Yêu Trụy", tbProp = {0, 1753}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Dương Cương Hạ Giới", tbProp = {0, 1754}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chiến Long Hạng Liệm", tbProp = {0, 1755}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chiến Long Đầu Hoàn", tbProp = {0, 1756}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chiến Long Thượng Giới", tbProp = {0, 1757}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chiến Long Hộ Uyển", tbProp = {0, 1758}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chiến Long Thúc Yêu", tbProp = {0, 1759}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Chiến Long Cái Y", tbProp = {0, 1760}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chiến Long Trượng", tbProp = {0, 1761}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chiến Long Ngoa", tbProp = {0, 1762}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chiến Long Yêu Trụy", tbProp = {0, 1763}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chiến Long Hạ Giới", tbProp = {0, 1764}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Lạc Hồn Hạng Khuyên", tbProp = {0, 1765}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lạc Hồn Khôi", tbProp = {0, 1766}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lạc Hồn Thượng Giới", tbProp = {0, 1767}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lạc Hồn Hộ Uyển", tbProp = {0, 1768}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lạc Hồn Yêu Đái", tbProp = {0, 1769}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Lạc Hồn Giáp Y", tbProp = {0, 1770}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lạc Hồn Thương", tbProp = {0, 1771}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lạc Hồn Ngoa", tbProp = {0, 1772}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Lạc Hồn Bội", tbProp = {0, 1773}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Lạc Hồn Hạ Giới", tbProp = {0, 1774}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chước Tình Hạng Liệm", tbProp = {0, 1775}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chước Tình Quán Miện", tbProp = {0, 1776}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chước Tình Thượng Giới", tbProp = {0, 1777}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chước Tình Hộ Uyển", tbProp = {0, 1778}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Chước Tình Yêu Đái", tbProp = {0, 1779}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chước Tình Giáp Y", tbProp = {0, 1780}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chước Tình Đao", tbProp = {0, 1781}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Chước Tình Ngoa", tbProp = {0, 1782}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chước Tình Bội", tbProp = {0, 1783}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Chước Tình Hạ Giới", tbProp = {0, 1784}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tam Phong Phù", tbProp = {0, 1785}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Tam Phong Quán", tbProp = {0, 1786}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tam Phong Thượng Giới", tbProp = {0, 1787}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tam Phong Tụ", tbProp = {0, 1788}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tam Phong Pháp Đái", tbProp = {0, 1789}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tam Phong Đạo Bào", tbProp = {0, 1790}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Tam Phong Kiếm", tbProp = {0, 1791}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tam Phong Lý", tbProp = {0, 1792}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tam Phong Ngọc Bội", tbProp = {0, 1793}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tam Phong Hạ Giới", tbProp = {0, 1794}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tu Tâm Phù", tbProp = {0, 1795}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tu Tâm Quán", tbProp = {0, 1796}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tu Tâm Thượng Giới", tbProp = {0, 1797}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Tu Tâm Tụ", tbProp = {0, 1798}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tu Tâm Pháp Đái", tbProp = {0, 1799}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tu Tâm Đạo Bào", tbProp = {0, 1800}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tu Tâm Kiếm", tbProp = {0, 1801}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Tu Tâm Lý", tbProp = {0, 1802}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tu Tâm Ngọc Bội", tbProp = {0, 1803}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Tu Tâm Hạ Giới", tbProp = {0, 1804}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xuyên Vân Hạng Liệm", tbProp = {0, 1805}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xuyên Vân Đạo Quán", tbProp = {0, 1806}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xuyên Vân Thượng Giới", tbProp = {0, 1807}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xuyên Vân Hộ Uyển", tbProp = {0, 1808}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xuyên Vân Yêu Đái", tbProp = {0, 1809}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Xuyên Vân Đạo Bào", tbProp = {0, 1810}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xuyên Vân Nhẫn", tbProp = {0, 1811}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xuyên Vân Ngoa", tbProp = {0, 1812}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Xuyên Vân Bội", tbProp = {0, 1813}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Xuyên Vân Hạ Giới", tbProp = {0, 1814}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phá Băng Phù", tbProp = {0, 1815}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phá Băng Đạo Quán", tbProp = {0, 1816}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phá Băng Thượng Giới", tbProp = {0, 1817}, nQuality = 1, nRate = 1.5},
{szName = "Huyền Viên Phá Băng Thủ", tbProp = {0, 1818}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phá Băng Yêu Đái", tbProp = {0, 1819}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phá Băng Đạo Bào", tbProp = {0, 1820}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phá Băng Trường Kiếm", tbProp = {0, 1821}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phá Băng Ngoa", tbProp = {0, 1822}, nQuality = 1, nRate = 1.6},
{szName = "Huyền Viên Phá Băng Bội", tbProp = {0, 1823}, nQuality = 1, nRate = 0.15},
{szName = "Huyền Viên Phá Băng Hạ Giới", tbProp = {0, 1824}, nQuality = 1, nRate = 0.15},

}
function OpenBox_main()
	GiveItemUI("Mở Bảo Rương", "Mở bảo rương cần 1 bảo rương và 1 chìa khóa vạn năng", "ConfirmOpenBox", "OnCancel");
end

function ConfirmOpenBox(nCount)
	local nBoxValue, nKeyValue = 0
	if (nCount ~= 2) then 
		Talk(1, "", "Mở bảo rương chỉ cần 1 Bảo rương thần bí và 1 Chìa khóa vạn năng có cùng mã số !");
		return
	end
	local lag1, lag2, nBoxIndex,nKeyIndex = 0
	
	for i=1, nCount do
		local nItemIndex = GetGiveItemUnit(i)	
		local itemgenre, detailtype, parttype = GetItemProp(nItemIndex)
		if (parttype == 30036) then--box
			lag1 = 1
			nBoxIndex = nItemIndex
		end
		if (parttype == 30037) then--key
			lag2 = 1
			nKeyIndex = nItemIndex
		end
	end--for
	if (lag1 == 1 and lag2 ==1) then
		nBoxValue = GetBoxValue(nBoxIndex)
		nKeyValue = GetKeyValue(nKeyIndex)
		if (nKeyValue >= 10000) then--if user in put key 5 so thi bat buoc phai trung giai nhat
			if ( ConpareValue(nBoxValue, nKeyValue, nKeyIndex) ~= 1) then
				Talk(1, "", "Đại hiệp xin hãy kiểm tra lại mã số trên Rương và Chìa Khóa !");
				return
			end
		end
	else
		Talk(1, "", "Đại hiệp xin hãy bỏ vào đúng vật phẩm !");
		return
	end
	local result = ConpareValue(nBoxValue, nKeyValue, nKeyIndex)
	if (result==0) then
		Talk(1, "", "Bảo rương thần bí này muốn mở ra phải tìm 1 Chìa khóa vạn năng ít nhất có 2 mã số đầu trùng nhau !");
		return 0
	end
	 if (result == 1) then
	--giai nhat
		--Say("<#> Đại hiệp đã tìm ra mã số mở tất cả các ngăn trong Bảo rương, đại hiệp muốn nhận vật phẩm trong rương chứ ?", 2,
				--"Ta muốn nhận/# GetBonusOpenBox(1,"..nBoxIndex..", "..nKeyIndex..")",
				--"Hủy bỏ /OnCancel")
				GetBonusOpenBox(1,nBoxIndex, nKeyIndex)
	end
	if (result == 2) then
	--giai nhi
--		Say("<#> Đại hiệp đã tìm ra mã số mở ngăn thứ ba trong Bảo rương, đại hiệp muốn nhận vật phẩm trong rương chứ ?", 2,
--				"Ta muốn nhận/# GetBonusOpenBox(2,"..nBoxIndex..", "..nKeyIndex..")",
--				"Hủy bỏ /OnCancel")
				GetBonusOpenBox(2,nBoxIndex, nKeyIndex)
	end
	if (result == 3) then
	--giai 3
--		Say("<#> Đại hiệp đã tìm ra mã số mở ngăn thứ nhì trong Bảo rương, đại hiệp muốn nhận vật phẩm trong rương chứ ?", 2,
--				"Ta muốn nhận/# GetBonusOpenBox(3,"..nBoxIndex..", "..nKeyIndex..")",
--				"Hủy bỏ /OnCancel")
				GetBonusOpenBox(3,nBoxIndex, nKeyIndex)
	end
	if (result == 4) then
--		Say("<#> Đại hiệp đã tìm ra mã số mở ngăn thứ nhất trong Bảo rương, đại hiệp muốn nhận vật phẩm trong rương chứ ?", 2,
--				"Ta muốn nhận/# GetBonusOpenBox(4,"..nBoxIndex..", "..nKeyIndex..")",
--				"Hủy bỏ /OnCancel")
				GetBonusOpenBox(4,nBoxIndex, nKeyIndex)
	end
	
	
	
end

function GetBonusOpenBox(nValue, nBoxIndex, nKeyIndex)
	if (nValue==1) then
		if (PlayerFunLib:CheckTaskDaily(Task_Daily_OpenBox1,1,"Mỗi ngày chỉ có thể mở 1 Bảo Rương Thần Bí loại 5 số","<") ~= 1) then
			return
		end
		if (CalcFreeItemCellCount() <10) then
			Talk(1,"","Hành trang không đủ 10 ô trống !")
			return
		end
		PlayerFunLib:AddTaskDaily(Task_Daily_OpenBox1,1)
		RemoveItemByIndex(nBoxIndex)
		RemoveItemByIndex(nKeyIndex)
		
		tbAwardTemplet:GiveAwardByList(tbAWard[nValue], "Nhận thưởng Bảo Rương Thần Bí hạng 1");
		tbAwardTemplet:GiveAwardByList(tbAwardItem, "Nhận thưởng Item Bảo Rương Thần Bí hạng 1");
		AddEnergy(1000)
		Msg2Player("Chúc mừng đại hiệp vừa nhận được vật phẩm mở bảo rương")
	end
	if (nValue==2) then
		if (PlayerFunLib:CheckTaskDaily(Task_Daily_OpenBox2,2,"Mỗi ngày chỉ có thể mở 2 Bảo Rương Thần Bí loại 4 số","<") ~= 1) then
			return
		end
		if (CalcFreeItemCellCount() <10) then
			Talk(1,"","Hành trang không đủ 10 ô trống !")
			return
		end
		PlayerFunLib:AddTaskDaily(Task_Daily_OpenBox2,1)
		RemoveItemByIndex(nBoxIndex)
		RemoveItemByIndex(nKeyIndex)
		tbAwardTemplet:GiveAwardByList(tbAWard[nValue], "Nhận thưởng Bảo Rương Thần Bí hạng 2");
		AddEnergy(500)
		Msg2Player("Chúc mừng đại hiệp vừa nhận được vật phẩm mở bảo rương")
	end
	if (nValue==3) then
		if (PlayerFunLib:CheckTaskDaily(Task_Daily_OpenBox3,5,"Mỗi ngày chỉ có thể mở 5 Bảo Rương Thần Bí loại 3 số","<") ~= 1) then
			return
		end
		if (CalcFreeItemCellCount() <10) then
			Talk(1,"","Hành trang không đủ 10 ô trống !")
			return
		end
		PlayerFunLib:AddTaskDaily(Task_Daily_OpenBox3,1)
		RemoveItemByIndex(nBoxIndex)
		RemoveItemByIndex(nKeyIndex)
		tbAwardTemplet:GiveAwardByList(tbAWard[nValue], "Nhận thưởng Bảo Rương Thần Bí hạng 3");
		AddEnergy(100)
		Msg2Player("Chúc mừng đại hiệp vừa nhận được vật phẩm mở bảo rương")
	end
	if (nValue==4) then
		if (PlayerFunLib:CheckTaskDaily(Task_Daily_OpenBox4,20,"Mỗi ngày chỉ có thể mở 20 Bảo Rương Thần Bí loại 2 số","<") ~= 1) then
			return
		end
		if (CalcFreeItemCellCount() <10) then
			Talk(1,"","Hành trang không đủ 10 ô trống !")
			return
		end
		PlayerFunLib:AddTaskDaily(Task_Daily_OpenBox4,1)
		RemoveItemByIndex(nBoxIndex)
		RemoveItemByIndex(nKeyIndex)
		tbAwardTemplet:GiveAwardByList(tbAWard[nValue], "Nhận thưởng Bảo Rương Thần Bí hạng 4");
		AddEnergy(20)
		Msg2Player("Chúc mừng đại hiệp vừa nhận được vật phẩm mở bảo rương")
	end
end

function OnCancel()
end