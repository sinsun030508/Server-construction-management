<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>회원정보 삭제</h1>


<%
	String id = request.getParameter("_id");
	String name = request.getParameter("_name");
	String addr = request.getParameter("_addr");
	String rel = request.getParameter("_rel");
	String inter = request.getParameter("_inter");


%>
<form action="Member_Delete_OK.jsp" method="post">
 	id: <%= id %>
	<input type="hidden" name="_id" value=<%= id %>><br>
	성명: <%= name%><input type="hidden" name="_name" value=<%= name %>><br>
	주소: <%= addr%><input type="hidden" name="_addr" value=<%= addr %>><br>
	종교: <%= rel%><input type="hidden" name="_rel" value=<%= rel %>><br>
	관심분야: <%= inter%><input type="text" name="_inter" value=<%= inter %>><br>
	<input type="submit" value="삭제">
</form>


</body>
</html>
