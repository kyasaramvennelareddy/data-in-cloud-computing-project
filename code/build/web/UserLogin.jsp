<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Analysis of Big Data in Cloud Computing Technologies</title>
        <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
        <link href="css/styles.css" rel="stylesheet" >
    </head>
    <body>

        <div class="container">
            <header>
                <h1>Analysis of Big Data in Cloud Computing Technologies</h1>
            </header>

            <jsp:include page="menu.jsp"></jsp:include>

                <section id="introduction">


                    <center>
                        <span class="row flex-center">User Login Form</span>
                        <p>
                        <form action="./UserLoginCheck" method="POST" class="table-responsive" style="width:100%">
                            <table>

                                <tr style="color: white;"><td></td>
                                    <td>Login ID</td>
                                    <td><input type="text" name="loginid" required="" pattern='[a-zA-Z]+'></td>
                                </tr>
                                <tr style="color: white;"><td></td>
                                    <td>Password</td>
                                    <td><input type="password" name="pswd" required="" ></td>
                                </tr>
                                <tr>
                                    <td></td><td></td>
                                    <td><button type="submit" value="Register" class="btn btn-secondary px-4 py-3">Login</button></td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="form-group mt-3">
                                            <span  >&nbsp;</span>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                <%
                                    String msg = request.getParameter("msg");
                                    if (msg != null && msg.equalsIgnoreCase("success")) {
                                        out.println("<font color='WHITE'>Login Success </font>");
                                    } else if (msg != null && msg.equalsIgnoreCase("notactivated")) {
                                        out.println("<font color='PINK'>Your account not activated</font>");
                                    } else if (msg != null && msg.equalsIgnoreCase("failed")) {
                                        out.println("<font color='PINK'>Account Doesnot Exist</font>");
                                    }

                                %>

                            </tr>
                        </table>

                    </form
                    </p>
                </center>
                </p>


            </section>

        </div>

    </body>
</html>
