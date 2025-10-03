<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>회원정보 상세</h1>


<%
	String id = request.getParameter("_id");
	String name = request.getParameter("_name");
	String addr = request.getParameter("_addr");
	String rel = request.getParameter("_rel");
	String inter = request.getParameter("_inter");


%>
	id : <%= id %><br>
	성명 : <%= name %><br>
	주소 : <%= addr %><br>
	종교 : <%= rel %><br>
	취미 : <%= inter %><br>

	<%
    out.println("<a href='Member_Update.jsp?_id=" + id + 
                "&_name=" + name + 
                "&_addr=" + addr + 
                "&_rel=" + rel + 
                "&_inter=" + inter + "'>수정</a>");
	%>
	
 	<a href="Member_Delete.jsp?_id=<%=id %>&_name=<%=name %>&_addr=<%=addr %>&_rel=<%=rel %>&_inter=<%=inter %>">삭제</a>
	
	
	


</body>
</html>














