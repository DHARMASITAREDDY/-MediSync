<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Hospital Dashboard</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f2f6f9;
        }
        .card {
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
            transition: transform .3s ease;
        }
        .card:hover {
            transform: translateY(-5px);
        }
    </style>
</head>
<body>
    

    <div class="container mt-5">
        <h2 class="mb-4 text-center">Dashboard</h2>
        <div class="row">
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <h4>Manage Patients</h4>
                    <p>Register, view, and manage patient records.</p>
                    <a href="patients.jsp" class="btn btn-outline-primary">Go</a>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <h4>Manage Doctors</h4>
                    <p>View and assign doctors to appointments.</p>
                    <a href="doctor.jsp" class="btn btn-outline-success">Go</a>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <h4>Appointments</h4>
                    <p>Book and view appointments.</p>
                    <a href="appointment.jsp" class="btn btn-outline-danger">Go</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
