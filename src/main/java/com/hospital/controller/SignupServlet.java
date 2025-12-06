package com.hospital.controller;

import java.io.IOException;

import com.hospital.dao.PatientDAO;
import com.hospital.model.Patient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;   // IMPORTANT
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SignupServlet")                 // IMPORTANT
public class SignupServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String ageStr = request.getParameter("age");
        String gender = request.getParameter("gender");
        String contact = request.getParameter("contact");

        if (username == null || password == null || ageStr == null || gender == null || contact == null) {
            response.sendRedirect("signup.jsp?error=1");
            return;
        }

        int age = Integer.parseInt(ageStr);

        // Create patient object (password is contact for now)
        Patient patient = new Patient(0, username, age, gender, contact);

        PatientDAO patientDAO = new PatientDAO();
        boolean isAdded = patientDAO.addPatient(patient);

        if (isAdded) {
            response.sendRedirect("login.jsp");
        } else {
            response.sendRedirect("signup.jsp?error=1");
        }
    }
}
