package com.hospital.controller;

import java.io.IOException;

import com.hospital.dao.PatientDAO;
import com.hospital.model.Patient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");  
        String password = request.getParameter("password");

        PatientDAO patientDAO = new PatientDAO();
        Patient patient = patientDAO.getPatientByName(username);

        if (patient != null && patient.getContact().equals(password)) {

            // -------------------------
            //  STORE USER IN SESSION
            // -------------------------
            HttpSession session = request.getSession();
            session.setAttribute("username", username);

            // Redirect to dashboard
            response.sendRedirect("dashboard.jsp");

        } else {
            // Login failed
            response.sendRedirect("login.jsp?error=1");
        }
    }
}
