<%-- 
    Document   : UserFileDownload
    Created on : 12 Apr, 2025, 1:09:38 PM
    Author     : Ramu Maloth
--%>

<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.io.OutputStream"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Blob"%>
<%@page import="com.db.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
    Blob image = null;
    Connection con = null;
    byte[] imgData = null;
    Statement stmt = null;
    ResultSet rs = null;
    PreparedStatement ps = null;
    int fileId = 1;  // ID of the file you want to retrieve
    double networkSpeedMbps = 10.0;  // Network speed in Mbps
    String formattedTime = "";
    // Variables to store file size and download time
    double fileSizeMB = 0.0;
    double downloadTimeSec = 0.0;
    int fid = Integer.parseInt(request.getParameter("id"));
    String fileName = null;
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bigdatacloud", "root", "root");
        stmt = con.createStatement();
        rs = stmt.executeQuery("select filedata,originalname from cloudfiles where id = '" + fid + "'");
        if (rs.next()) {
            image = rs.getBlob(1);
            imgData = image.getBytes(1, (int) image.length());
            long fileSizeBytes = image.length();
            fileSizeMB = fileSizeBytes / (1024.0 * 1024.0);  // Convert bytes to MB

            // Calculate download time (file size in Mbits / network speed in Mbps)
            double fileSizeMbits = fileSizeMB * 8;
            downloadTimeSec = fileSizeMbits / networkSpeedMbps;
            fileName = rs.getString("originalname");
        } else {
            out.println("Display Blob Example");
            out.println("image not found for given id>");
            return;
        }
// display the image
        //response.setContentType("image/jpg");
        response.setContentType("application/octet-stream");
        response.setHeader("Content-Disposition", "attachment;filename=" + fileName);
        OutputStream o = response.getOutputStream();
        o.write(imgData);
        o.flush();
        o.close();
        DecimalFormat df = new DecimalFormat("#.##");
        formattedTime = df.format(downloadTimeSec);
        System.out.println(fileSizeMB + ":" + networkSpeedMbps + ":" + formattedTime);
        String userName = session.getAttribute("userid").toString();
        String sqlQuery = "insert into downloads(username,filename,fileid,filesize,networkspeed,downloadtime) values(?,?,?,?,?,?)";
        ps = DBConnection.getDBConnection().prepareStatement(sqlQuery);
        ps.setString(1, userName);
        ps.setString(2, fileName);
        ps.setInt(3, fid);
        ps.setDouble(4, fileSizeMB);
        ps.setDouble(5, networkSpeedMbps);
        ps.setString(6, formattedTime);
        ps.executeUpdate();

    } catch (Exception e) {
        out.println("Unable To Display image");
        out.println("Image Display Error=" + e.getMessage());
        return;
    } finally {
        try {
            rs.close();
            stmt.close();
            con.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>
<body>
    <h2>File Download Time Calculator</h2>
    <p>File Size: <%= fileSizeMB%> MB</p>
    <p>Network Speed: <%= networkSpeedMbps%> Mbps</p>
    <p>Estimated Download Time: <%= formattedTime%> seconds</p>
</body>