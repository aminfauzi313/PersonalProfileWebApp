<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Your Profile</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container">
    <h2>Your Submitted Profile</h2>

    <p><strong>Name:</strong> ${name}</p>
    <p><strong>Student ID:</strong> ${studentID}</p>
    <p><strong>Program:</strong> ${program}</p>
    <p><strong>Email:</strong> ${email}</p>
    <p><strong>Hobbies:</strong> ${hobbies}</p>

    <h3>Self Introduction</h3>
    <p>${intro}</p>

    <br>
    <a href="index.html"><button>Back</button></a>
</div>

</body>
</html>
