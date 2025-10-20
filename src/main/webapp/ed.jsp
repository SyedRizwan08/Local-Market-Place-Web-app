<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
String uname=request.getParameter("name");
String uemail=request.getParameter("email");
String udob=request.getParameter("dob");
String uaddress=request.getParameter("address");
String upassword=request.getParameter("password");
int uphone=Integer.parseInt(request.getParameter("phone"));

String qry="update user_info set name=?,phone=?,dob=?,password=?,address=? where email=?";

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/Project","root","root");
    
    PreparedStatement ps = con.prepareStatement(qry);
    ps.setString(1, uname);
    ps.setInt(2, uphone);
    ps.setString(3, udob);
    ps.setString(4, upassword);
    ps.setString(5, uaddress);
    ps.setString(6, uemail);
    ps.executeUpdate();
}catch(ClassNotFoundException | SQLException e){
		e.printStackTrace();
}
RequestDispatcher rd=request.getRequestDispatcher("index.jsp");
rd.forward(request, response);
%>
</body>
</html>