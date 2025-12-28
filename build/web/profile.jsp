<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Processing...</title>
    <link rel="stylesheet" href="css/style.css">
    <script type="text/javascript">
        // This function runs as soon as the page loads
        function showPopup() {
            alert("Profile Submitted Successfully!");
            // Redirect to the table view immediately after clicking 'OK'
            window.location.href = "viewProfiles.jsp";
        }
    </script>
</head>
<body onload="showPopup()" style="background-color: #0d1117;">
    <div class="form-container" style="text-align: center; margin-top: 100px;">
        <h2 style="color: #58a6ff;">Saving Profile...</h2>
        <p>Please wait while we update the database.</p>
    </div>
</body>
</html>