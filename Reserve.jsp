<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1> 메뉴 주문 </h1>
<%
	String fname = request.getParameter("_fname");
	String price = request.getParameter("_price");
	String user = request.getParameter("_user");
	Calendar c = Calendar.getInstance();
	String orderDate = c.get(Calendar.YEAR)+"년 "+c.get(Calendar.MONTH)+"월 "+c.get(Calendar.DATE)+"일";
%>
<form action="ReserveOK.jsp" method="post">
	메뉴 : <%=fname %><p>
	가격 : <%=price %><p>
	주문자 : <%=user %><p>
	주문 수량 : <input type="text" name="_count"><p>
	주문 일자 : <%=orderDate %><p>
	<input type="hidden" name="_fname" value=<%=fname %>>
	<input type="hidden" name="_price" value=<%=price %>>
	<input type="hidden" name="_user" value=<%=user %>>
	<input type="hidden" name="_orderDate" value=<%=orderDate %>>
	<input type="submit" value="주문">
</form>
</body>
</html>