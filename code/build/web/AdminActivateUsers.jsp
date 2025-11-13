<%-- 
    Document   : AdminActivateUsers
    Created on : Nov 2, 2024, 11:02:06 AM
    Author     : datapoint
--%>
<%@page import="com.db.DBConnection"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
            int id = Integer.parseInt(request.getParameter("id"));
            PreparedStatement ps = null;
            try (Connection con = DBConnection.getDBConnection()) {
                String sqlQuery = "update registrations set status = ? where id = ?";
                ps = con.prepareStatement(sqlQuery);
                ps.setString(1, "Activated");
                ps.setInt(2, id);
                ps.executeUpdate();
                response.sendRedirect("./AdminViewUsers.jsp?msg= Activated user id" + id);
            } catch (Exception e) {
                System.out.println("Error at " + e.getMessage());
            }

        %>
    </body>
</html>
