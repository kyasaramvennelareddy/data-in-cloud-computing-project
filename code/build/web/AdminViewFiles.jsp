<!DOCTYPE html>
<html lang="en">
    <%@page import="com.db.DBConnection"%>
    <%@page import="java.sql.Connection"%>
    <%@page import="java.sql.ResultSet"%>
    <%@page import="java.sql.PreparedStatement"%>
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

            <jsp:include page="cloudmenu.jsp"></jsp:include>

                <section id="introduction">

                    <center>
                        <div class="container">
                            <h2><abbr>View ALl Files</abbr></h2>
                            <table border="2px" class="table table-hover">
                                <thead>
                                    <tr class="table-danger">
                                        <th scope="col">S.No</th>
                                        <th scope="col">File Name</th>
                                        <th scope="col">File Type</th>
                                        <th scope="col">Category</th>
                                        <th scope="col">Size</th>
                                        <th scope="col">Date</th>
                                        <th scope="col">Delete</th>
                                        <th scope="col">Download</th>
                                    </tr>
                                </thead>
                                <tbody>
                                <%
                                    PreparedStatement ps = null;
                                    ResultSet rs = null;
                                    int count = 0;
                                    try (Connection con = DBConnection.getDBConnection()) {
                                        String sqlQuery = "select *from cloudfiles";
                                        ps = con.prepareStatement(sqlQuery);
                                        rs = ps.executeQuery();
                                        while (rs.next()) {
                                            count++;
                                            int id = rs.getInt("id");

                                %>
                                <tr scope="row" style="color: BLUE; background-color:#FFFCBB">
                                    <td><%=count%></td>
                                    <td><%=rs.getString("filename")%></td>
                                    <td><%=rs.getString("filetype")%></td>
                                    <td><%=rs.getString("category")%></td>
                                    <td><%=rs.getLong("filezie")%> Bytes</td>
                                    <td><%=rs.getDate("cdate")%></td>
                                    <td><a class="btn-link" href="./AdminDeleteFile.jsp?id=<%=id%>" style="color:DARKBLUE">Delete</a></td>
                                    <!--<td><a class="btn-link" href="./AdminDownloadCode?id=<%=id%>" style="color:DARKBLUE">Download</a></td>-->
                                    <td><a class="btn-link" href="./FileDownload.jsp?id=<%=id%>" target="_blank" style="color:DARKBLUE">Download</a></td>

                                </tr>

                                <%

                                        }

                                    } catch (Exception ex) {
                                        System.out.println("Error at Activating users " + ex.getMessage());
                                    }
                                %>




                            </tbody>
                        </table>



                    </div><!-- end of .container-->            
                </center>


            </section>

        </div>

    </body>
</html>
