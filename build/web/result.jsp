<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Your Profile</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="result-container">
    <h2>Your Submitted Profile</h2>

    <div class="result-card">
        <p><strong>Name:</strong> ${name}</p>
        <p><strong>Student ID:</strong> ${studentID}</p>
        <p><strong>Program:</strong> ${program}</p>
        <p><strong>Email:</strong> ${email}</p>
        <p><strong>Hobbies:</strong> ${hobbies}</p>

        <h3>Self Introduction</h3>
        <p class="intro-box">${intro}</p>
    </div>

    <a href="index.html">
        <button class="back-btn">Back</button>
    </a>
</div>

</body>
</html>
