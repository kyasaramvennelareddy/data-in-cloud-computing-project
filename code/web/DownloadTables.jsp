<%@page import="java.text.DecimalFormat"%>
<%@page import="com.db.DBConnection"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Analysis of Big Data in Cloud Computing Technologies</title>
        <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
        <link href="css/styles.css" rel="stylesheet" >
        <style>
            table {
                font-family: Arial, Helvetica, sans-serif;
                border-collapse: collapse;
                width: 100%;
            }

            table td, table th {
                border: 1px solid #ddd;
                padding: 8px;
            }

            table tr:nth-child(even){background-color: #f2f2f2;}

            table tr:hover {background-color: #ddd;}

            table th {
                padding-top: 12px;
                padding-bottom: 12px;
                text-align: left;
                background-color: #92A8D1;
                color: BLACK;
            }


        </style>
        <style>
            table {
                font-family: arial, sans-serif;
                border-collapse: collapse;
                width: 100%;
            }

            td, th {
                border: 1px solid #CCBB00;
                text-align: left;
                padding: 8px;
            }

            tr:nth-child(even) {
                background-color: #FFDDAA;
            }


        </style>
    </head>
    <body>

        <div class="container">
            <header>
                <h1>Analysis of Big Data in Cloud Computing Technologies</h1>
            </header>

            <jsp:include page="usermenu.jsp"></jsp:include>

                <section id="introduction">

                    <p>
                    <div class="container">
                        <center>
                            <h2><abbr>View ALl GCP Table</abbr></h2>
                            <table border="2px" class="table table-hover">
                                <thead>
                                    <tr class="table-danger">
                                        <th scope="col">S.No</th>
                                        <th scope="col">User Name</th>
                                        <th scope="col">File Name</th>
                                        <th scope="col">File Size</th>
                                        <th scope="col">File ID</th>
                                        <th scope="col">Count</th>

                                    </tr>
                                </thead>
                                <tbody>
                                <%
                                    PreparedStatement ps = null;
                                    ResultSet rs = null;
                                    String userName = session.getAttribute("userid").toString();
                                    DecimalFormat df = new DecimalFormat("#.####");
                                    int count = 0;
                                    try (Connection con = DBConnection.getDBConnection()) {
                                        String sqlQuery = "SELECT filename, username,filesize, fileid, COUNT(*) AS download_count FROM downloads where username=? GROUP BY filename, username";
                                        ps = con.prepareStatement(sqlQuery);
                                        ps.setString(1, userName);
                                        rs = ps.executeQuery();
                                        while (rs.next()) {
                                            count++;
                                            ;
                                %>
                                <tr scope="row" style="color: BLUE; background-color:#FFFCBB">
                                    <td><%=count%></td>
                                    <td><%=rs.getString("username")%></td>
                                    <td><%=rs.getString("filename")%></td>
                                    <td><%=df.format(rs.getDouble("filesize"))%>&nbsp;MB</td>
                                    <td><%=rs.getInt("fileid")%></td>
                                    <td><%=rs.getString("download_count")%></td>



                                </tr>

                                <%

                                        }

                                    } catch (Exception ex) {
                                        System.out.println("Error at Activating users " + ex.getMessage());
                                    }
                                %>




                            </tbody>
                        </table>

                    </center>

                </div>
                </p>



        </div>

    </body>
</html>
