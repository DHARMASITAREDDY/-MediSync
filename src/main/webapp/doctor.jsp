<%@ page import="java.util.*, com.hospital.model.Doctor" %>
<%@ page import="com.hospital.dao.DoctorDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Doctor Management</title>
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
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #eef2f3;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 900px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            border-radius: 12px;
        }

        h2 {
            color: #34495e;
            text-align: center;
            margin-bottom: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 30px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #34495e;
            color: white;
        }

        td {
            background-color: #fdfdfd;
        }

        form {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
        }

        input {
            padding: 10px;
            width: calc(50% - 20px);
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            padding: 10px 20px;
            background: #2980b9;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 10px;
        }

        button:hover {
            background: #2471a3;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Doctor Management</h2>
	<% String message = (String) request.getAttribute("message"); %>
<% if (message != null) { %>
    <div style="color: green; font-weight: bold; margin-bottom: 15px;">
        <%= message %>
    </div>
<% } %>

        <form action="DoctorServlet" method="post">
            <input type="text" name="name" placeholder="Doctor Name" required />
            <input type="text" name="specialization" placeholder="Specialization" required />
            <input type="text" name="contact" placeholder="Contact Number" required />
            <button type="submit">Add Doctor</button>
        </form>

        <h3 style="margin-top: 40px;">Existing Doctors</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Specialization</th>
                <th>Contact</th>
            </tr>
            <%
                DoctorDAO dao = new DoctorDAO();
                List<Doctor> doctors = dao.getAllDoctors();
                for (Doctor d : doctors) {
            %>
            <tr>
                <td><%= d.getId() %></td>
                <td><%= d.getName() %></td>
                <td><%= d.getSpecialization() %></td>
                <td><%= d.getContact() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>
