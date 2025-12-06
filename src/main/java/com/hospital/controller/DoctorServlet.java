package com.hospital.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.hospital.dao.DoctorDAO;
import com.hospital.model.Doctor;

@WebServlet("/DoctorServlet")
public class DoctorServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // 1. Get data from form (doctor.jsp)
        String name = request.getParameter("name");
        String specialization = request.getParameter("specialization");
        String gender = request.getParameter("gender");
        String contact = request.getParameter("contact");

        // 2. Create Doctor object
        Doctor doctor = new Doctor();
        doctor.setName(name);
        doctor.setSpecialization(specialization);
        doctor.setGender(gender);
        doctor.setContact(contact);

        // 3. Save doctor using DAO
        DoctorDAO dao = new DoctorDAO();
        boolean success = dao.addDoctor(doctor);

        // 4. Send response back to JSP
        if (success) {
            response.getWriter().println("Doctor added successfully!");
        } else {
            response.getWriter().println("Error while adding doctor.");
        }
    }
}
