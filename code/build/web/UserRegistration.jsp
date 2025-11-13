<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Analysis of Big Data in Cloud Computing Technologies</title>
        <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
        <link href="css/styles.css" rel="stylesheet" >
        <script>
            function validateForm() {
                var x = document.forms["myForm"]["email"].value;
                var atpos = x.indexOf("@");
                var dotpos = x.lastIndexOf(".");
                if (atpos < 1 || dotpos < atpos + 2 || dotpos + 2 >= x.length) {
                    alert("Not a valid e-mail address");
                    return false;
                }
            }
        </script>
    </head>
    <body>

        <div class="container">
            <header>
                <h1>Analysis of Big Data in Cloud Computing Technologies</h1>
            </header>

            <jsp:include page="menu.jsp"></jsp:include>

                <section id="introduction">

                    <p>
                    <div class="container">
                        <center>
                            <h2><span class="icon"></span>End User Register Form</h2>
                            <form action="./UserRegisterActions" method="POST">
                                <table>
                                    <tr style="color: BLUE;"><td></td>
                                        <td>Customer Name</td>
                                        <td><input type="text" name="custname" required="" pattern="[a-zA-Z]+"></td>
                                    </tr>
                                    <tr style="color: BLUE;"><td></td>
                                        <td>Login ID</td>
                                        <td><input type="text" name="loginid" required="" pattern='[a-zA-Z]+'></td>
                                    </tr>
                                    <tr style="color: blueviolet;"><td></td>
                                        <td>Password</td>
                                        <td><input type="password" name="pswd" required="" pattern='(?=.*\d)(?=.*[a-z])(?=.*[A-Z]).{8,}' title='Must contain at least one number and one uppercase and lowercase letter, and at least 8 or more characters'></td>
                                    </tr>
                                    <tr style="color: BLUE;"><td></td>
                                        <td>Mobile</td>
                                        <td><input type="text" name="mobile" required="" pattern='[56789][0-9]{9}'></td>
                                    </tr>
                                    <tr style="color: BLUE;"><td></td>
                                        <td>Email</td>
                                        <td><input type="email" name="email" required="" pattern='[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$'></td>
                                    </tr>
                                    <tr style="color: BLUE;"><td></td>
                                        <td>Locality</td>
                                        <td><input type="text" name="locality" required="" pattern='[A-Za-z ]+' title= 'Enter Characters Only '></td>
                                    </tr>
                                    <tr style="color: BLUE;"><td></td>
                                        <td>Address</td>
                                        <td><textarea type="text" name="address" required="" rows='3' cols='20'></textarea></td>
                                    </tr>
                                    <tr style="color: #0077b5;"><td></td>
                                        <td>City</td>
                                        <td><input type="text" name="city" required="" pattern='[A-Za-z ]+' title= 'Enter Characters Only '></td>
                                    </tr>
                                    <tr style="color: BLUE;"><td></td>
                                        <td>State</td>
                                        <td><input type="text" name="state" required="" pattern='[A-Za-z ]+' title= 'Enter Characters Only '></td>
                                    </tr>
                                    <tr>
                                        <td></td><td>

                                        </td>
                                        <td>
                                            <button type="submit" class="btn btn-lg btn-primary rounded-pill bg-gradient order-0" type="submit">Register</button>
                                        </td>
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
                                            out.println("<font color='GREEN'>Registration Successfull </font>");
                                        } else if (msg != null && msg.equalsIgnoreCase("failed")) {
                                            out.println("<font color='RED'>Registration Faild Due to email already exist</font>");
                                        }

                                    %>

                                </tr>
                            </table>

                        </form>
                    </center>

                </div>
                </p>


            </section>

        </div>

    </body>
</html>
