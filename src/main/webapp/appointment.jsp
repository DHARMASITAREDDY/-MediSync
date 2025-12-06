<%@ page import="java.util.*, com.hospital.model.Appointment, com.hospital.model.Patient, com.hospital.model.Doctor" %>
<%@ page import="com.hospital.dao.AppointmentDAO, com.hospital.dao.PatientDAO, com.hospital.dao.DoctorDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Appointment Booking</title>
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
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f5f7fa;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 950px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            border-radius: 12px;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
        }

        form {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 30px;
        }

        select, input, textarea {
            padding: 10px;
            width: calc(50% - 20px);
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            padding: 10px 20px;
            background-color: #27ae60;
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 10px;
        }

        button:hover {
            background-color: #219150;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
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
            background-color: #fefefe;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Book Appointment</h2>
        <form action="AppointmentServlet" method="post">
            <select name="patientId" required>
                <option value="">-- Select Patient --</option>
                <%
                    PatientDAO patientDAO = new PatientDAO();
                    List<Patient> patients = patientDAO.getAllPatients();
                    for (Patient p : patients) {
                %>
                    <option value="<%= p.getId() %>"><%= p.getName() %></option>
                <% } %>
            </select>

            <select name="doctorId" required>
                <option value="">-- Select Doctor --</option>
                <%
                    DoctorDAO doctorDAO = new DoctorDAO();
                    List<Doctor> doctors = doctorDAO.getAllDoctors();
                    for (Doctor d : doctors) {
                %>
                    <option value="<%= d.getId() %>"><%= d.getName() %> - <%= d.getSpecialization() %></option>
                <% } %>
            </select>

            <input type="date" name="appointmentDate" required />
            <textarea name="reason" placeholder="Reason for Appointment" rows="4" style="width:100%;" required></textarea>

            <button type="submit">Book Appointment</button>
        </form>

        <h3>Scheduled Appointments</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>Patient</th>
                <th>Doctor</th>
                <th>Date</th>
                <th>Reason</th>
            </tr>
            <%
                AppointmentDAO appointmentDAO = new AppointmentDAO();
                List<Appointment> appointments = appointmentDAO.getAllAppointments();

                for (Appointment a : appointments) {
                    Patient p = patientDAO.getPatientById(a.getPatientId());
                    Doctor d = doctorDAO.getDoctorById(a.getDoctorId());
            %>
            <tr>
                <td><%= a.getId() %></td>
                <td><%= p != null ? p.getName() : "N/A" %></td>
                <td><%= d != null ? d.getName() : "N/A" %></td>
                <td><%= a.getAppointmentDate() %></td>
                <td><%= a.getReason() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>
