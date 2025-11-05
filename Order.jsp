<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1> 상품 주문 </h1>
<%
	request.setCharacterEncoding("UTF-8");
	String name = request.getParameter("_name");
	String price = request.getParameter("_price");
	String count = request.getParameter("_count");
	String pickUp = request.getParameter("_pickUp");
	if(name == null) name = "";
	if(price == null) price = "0";
	if(count == null) count = "0";
	if(pickUp == null) pickUp = "";
%>
<form action="Order.jsp" method="post">
	상품명 : <%=name %><p>
	가격 : <%=price %><p>
	주문수량 : <input type="text" name="_count" value=<%=count %>><p>
	직접 수령 : <input type="checkbox" name="_pickUp" value="true" <%=pickUp.equals("true")?"checked":"" %>> 10% 할인<p>
	<input type="hidden" name="_name" value=<%=name %>>
	<input type="hidden" name="_price" value=<%=price %>>
	<input type="submit" value="결제">
</form>
<%
	double amount = 0;
	if(pickUp.equals("true")) {
		amount = Double.parseDouble(price) * Double.parseDouble(count) * 0.9;
	} else {
		amount = Double.parseDouble(price) * Double.parseDouble(count);
	}
	
	out.println("결제금액은 " + amount + " 원 입니다");
%>
</body>
</html>