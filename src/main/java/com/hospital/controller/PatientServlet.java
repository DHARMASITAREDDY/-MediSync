package com.hospital.controller;

import java.io.IOException;

import com.hospital.dao.PatientDAO;
import com.hospital.model.Patient;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;   // IMPORTANT
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/PatientServlet")                 // IMPORTANT
public class PatientServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        int age = Integer.parseInt(request.getParameter("age"));
        String gender = request.getParameter("gender");
        String contact = request.getParameter("contact");

        Patient patient = new Patient(name, age, gender, contact);
        PatientDAO dao = new PatientDAO();

        boolean success = dao.addPatient(patient);

        if (success) {
            request.setAttribute("message", "Patient added successfully.");
        } else {
            request.setAttribute("message", "Failed to add patient.");
        }

        RequestDispatcher rd = request.getRequestDispatcher("patients.jsp");
        rd.forward(request, response);
    }
}
