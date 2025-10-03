<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"  import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>


</head>
<body>
<h1>출석부</h1>
<%
request.setCharacterEncoding("UTF-8");
String[] absent = request.getParameterValues("_check");
if(absent == null){
	absent = new String[1];
	absent[0] = "";
}

/* List absentList;
if(absent != null){
	absentList = Arrays.asList(absent);
} else{
	absentList = new ArrayList(); // 주소와 데이터를 구분할때 	Attend.jsp ? data& data1& data(변순 = 값)
} */

List absentList = (absent != null) ? Arrays.asList(absent) : new ArrayList();


%>
<form action="Attend2.jsp"method="post">
	
	<% 
		for(int i = 1; i<=10; i++){
			String student = "학생" + i;
			
			/* String strChecked;
			if(absentList.contains(student)){
				strChecked = "checked";
			}else{
				strChecked = "";
			} */
			
			String strChecked= (absentList.contains(student)) ? "checked" : "";
			out.println(student+"<input type='checkbox'name='_check'value='"+student+"' "+strChecked+"><br>");
		}
	%>
	
	<input type="submit" value="결석체크">
	</form>

<% 
	
	for(int i =0; i<absent.length; i++){
		if(absent[i] != null || !absent[i].equals("")){
			out.println(absent[i] + " ");
		}
	}


%>

</body>
</html>