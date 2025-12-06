<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hospital Management System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f8ff;
            margin: 0;
            padding: 0;
        }
        header {
            background-color: #0077b6;
            color: white;
            padding: 20px;
            text-align: center;
        }
        .menu {
            margin: 50px;
            text-align: center;
        }
        .menu a {
            display: inline-block;
            margin: 20px;
            padding: 15px 25px;
            text-decoration: none;
            color: white;
            background-color: #0096c7;
            border-radius: 5px;
            font-weight: bold;
        }
        .menu a:hover {
            background-color: #00b4d8;
        }
    </style>
</head>
<body>
    <header>
        <h1>Welcome to Hospital Management System</h1>
    </header>
    
    <div class="menu">
        <a href="patients">Manage Patients</a>
        <a href="doctors">Manage Doctors</a>
        <a href="appointments">Manage Appointments</a>
    </div>
</body>
</html>
