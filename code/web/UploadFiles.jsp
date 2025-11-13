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

            <jsp:include page="cloudmenu.jsp"></jsp:include>

                <section id="introduction">
                    <center>
                        <h1 class="mb-4 display-2 fw-semi-bold lh-sm">Upload  <br class="d-block d-lg-none d-xl-block" /></h1>
                        <p class="mb-4 fs-1">
                        <form action="AdminUploadAction" method="post" enctype="multipart/form-data">
                            <div class="custom-file">
                                <label class="custom-file-label" for="customFile">File name</label>
                                <input type="text" class="custom-file-input" id="customFile" name="filename" required="">
                            </div>

                            <div class="custom-file">
                                <label class="custom-file-label" for="customFile">File Type</label>
                                <select  class="custom-file-input" id="customFile" name="filetype" required="">
                                    <option>---Select File Type---</option>
                                    <option value="Text">Text</option>
                                     <option value="csv">Csv</option>
                                     <option value="Data">Data</option>
                                </select>
                                    
                            </div>
                            <div class="custom-file">
                                <label class="custom-file-label" for="customFile">Category</label>
                                <select type="text" class="custom-file-input" id="customFile" name="category" required="">
                                    <option>---Select File Category</option>
                                    <option value="Education">Education</option>
                                    <option value="Research">Research</option>
                                </select>
                            </div>
                            <div class="custom-file">
                                <label class="custom-file-label" for="customFile" >Choose file</label>
                                <input type="file" class="custom-file-input" id="customFile" name="file">                                    
                            </div>
                            <div class="custom-file">
                                <input type="submit" class="btn btn-danger" value="Upload">
                            </div>
                        </form>

                    <%
                        String msg = request.getParameter("msg");
                        if (msg != null && msg.equalsIgnoreCase("success")) {
                            out.println("<font color='GREEN'>File Uploaded to Cloud</font>");
                        } else if (msg != null && msg.equalsIgnoreCase("failed")) {
                            out.println("<font color='RED'>Registration Faild Due to email already exist</font>");
                        }

                    %>
                </center>
                </p>

                <div class="pt-3">
                    <!-- <form>
                       <div class="input-group w-xl-75 w-xxl-50 d-flex flex-end-center"><input class="form-control rounded-pill shadow-lg border-0" type="text" placeholder="Seacrh by skill, company and job" aria-label="Username" /><img class="input-box-icon me-2" src="assets/img/illustrations/search.png" width="30" alt="" /></div>
                     </form>-->
                </div>
        </div>



    </section>

</div>

</body>
</html>
