<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Hospital Management - Signup</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-image: url("images/hospital-bg.jpg");
            background-size: cover;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .signup-box {
            background: rgba(255, 255, 255, 0.9);
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 8px 16px rgba(0,0,0,0.3);
        }
    </style>
</head>
<body>
    <div class="signup-box">
        <h2 class="text-center mb-4">Hospital Signup</h2>
        <form action="SignupServlet" method="post">
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" required class="form-control">
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" required class="form-control">
            </div>
            <div class="form-group">
                <label>Age</label>
                <input type="number" name="age" required class="form-control">
            </div>
            <div class="form-group">
                <label>Gender</label>
                <input type="text" name="gender" required class="form-control">
            </div>
            <div class="form-group">
                <label>Contact</label>
                <input type="text" name="contact" required class="form-control">
            </div>
            <button type="submit" class="btn btn-primary btn-block">Signup</button>
        </form>
    </div>
</body>
</html>
