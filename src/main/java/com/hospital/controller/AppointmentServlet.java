package com.hospital.controller;

import java.io.IOException;
import java.sql.Date;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.ZoneId;

import com.hospital.dao.AppointmentDAO;
import com.hospital.model.Appointment;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;  // IMPORTANT
import jakarta.servlet.http.HttpServlet;      // IMPORTANT
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AppointmentServlet")            // IMPORTANT
public class AppointmentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int patientId = Integer.parseInt(request.getParameter("patientId"));
        int doctorId = Integer.parseInt(request.getParameter("doctorId"));
        String appointmentDateStr = request.getParameter("appointmentDate");
        String reason = request.getParameter("reason");

        Date appointmentDate = null;
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            appointmentDate = new Date(sdf.parse(appointmentDateStr).getTime());
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Convert java.sql.Date to LocalDate
        LocalDate appointmentLocalDate = appointmentDate.toLocalDate();

        Appointment appointment = new Appointment(0, patientId, doctorId, appointmentLocalDate, reason);

        AppointmentDAO dao = new AppointmentDAO();
        boolean success = dao.bookAppointment(appointment);

        if (success) {
            request.setAttribute("message", "Appointment booked successfully.");
        } else {
            request.setAttribute("message", "Failed to book appointment.");
        }

        RequestDispatcher rd = request.getRequestDispatcher("appointment.jsp");
        rd.forward(request, response);
    }
}
