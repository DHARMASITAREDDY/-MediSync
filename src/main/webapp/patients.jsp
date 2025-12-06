<%@ page import="java.util.*, com.hospital.model.Patient" %>
<%@ page import="com.hospital.dao.PatientDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Patient Management</title>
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
            background: #f4f6f8;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 900px;
            margin: 50px auto;
            background: white;
            padding: 30px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            border-radius: 10px;
        }

        h2 {
            color: #2c3e50;
            text-align: center;
            margin-bottom: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
        }

        th, td {
            border: 1px solid #ccc;
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #2c3e50;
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

        input, select {
            padding: 10px;
            width: calc(50% - 20px);
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            padding: 10px 20px;
            background: #27ae60;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 10px;
        }

        button:hover {
            background: #219150;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Patient Management</h2>

        <form action="PatientServlet" method="post">
            <input type="text" name="name" placeholder="Full Name" required />
            <input type="number" name="age" placeholder="Age" required />
            <select name="gender" required>
                <option value="">Select Gender</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
            </select>
            <input type="text" name="contact" placeholder="Contact Number" required />
            <button type="submit">Add Patient</button>
        </form>

        <h3 style="margin-top: 40px;">Existing Patients</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Age</th>
                <th>Gender</th>
                <th>Contact</th>
            </tr>
            <%
                PatientDAO dao = new PatientDAO();
                List<Patient> patients = dao.getAllPatients();
                for (Patient p : patients) {
            %>
            <tr>
                <td><%= p.getId() %></td>
                <td><%= p.getName() %></td>
                <td><%= p.getAge() %></td>
                <td><%= p.getGender() %></td>
                <td><%= p.getContact() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>
