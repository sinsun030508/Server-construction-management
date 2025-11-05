<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1> 계산기 </h1>
<%
	String d1 = request.getParameter("_d1");
	String cal = request.getParameter("_cal");
	String d2 = request.getParameter("_d2");
	if(d1 == null) d1 = "0";
	if(cal == null) cal = "";
	if(d2 == null) d2 = "0";
%>

<form action="Calculator.jsp" method="post">
	<input type="text" name="_d1" value=<%=d1 %>>
	<input type="text" name="_cal" value=<%=cal %>>
	<input type="text" name="_d2" value=<%=d2 %>><p>
	<input type="submit" value="계산">
</form>
<%
	double sum = 0;
	if(cal.equals("+")) {
		sum = Double.parseDouble(d1) + Double.parseDouble(d2);
	} else if(cal.equals("-")) {
		sum = Double.parseDouble(d1) - Double.parseDouble(d2);
	} else if(cal.equals("*")) {
		sum = Double.parseDouble(d1) * Double.parseDouble(d2);
	} else if(cal.equals("/")) {
		sum = Double.parseDouble(d1) / Double.parseDouble(d2);
	}
	out.println(d1 + cal + d2 + "=" + sum);	
%>
</body>
</html>