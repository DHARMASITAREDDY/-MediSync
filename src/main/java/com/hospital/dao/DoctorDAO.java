package com.hospital.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.hospital.model.Doctor;

import util.DBUtil;

public class DoctorDAO {

	

	    // Insert a new doctor
	    public boolean addDoctor(Doctor doctor) {
	        String sql = "INSERT INTO doctors (name, specialization, contact) VALUES (?, ?, ?)";

	        try (Connection conn = DBUtil.getConnection();
	             PreparedStatement ps = conn.prepareStatement(sql)) {

	            ps.setString(1, doctor.getName());
	            ps.setString(2, doctor.getSpecialization());
	            ps.setString(3, doctor.getContact());

	            return ps.executeUpdate() > 0;
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return false;
	    }

	    // Fetch all doctors
	    public List<Doctor> getAllDoctors() {
	        List<Doctor> list = new ArrayList<>();
	        String sql = "SELECT * FROM doctors";

	        try (Connection conn = DBUtil.getConnection();
	             Statement stmt = conn.createStatement();
	             ResultSet rs = stmt.executeQuery(sql)) {

	            while (rs.next()) {
	                Doctor d = new Doctor(
	                        rs.getInt("id"),
	                        rs.getString("name"),
	                        rs.getString("specialization"),
	                        rs.getString("contact")
	                );
	                list.add(d);
	            }

	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return list;
	    }
	public Doctor getDoctorById(int id) {
	    Doctor doctor = null;
	    try (Connection conn = DBUtil.getConnection();
	         PreparedStatement stmt = conn.prepareStatement("SELECT * FROM doctors WHERE id = ?")) {
	        stmt.setInt(1, id);
	        ResultSet rs = stmt.executeQuery();
	        if (rs.next()) {
	            doctor = new Doctor();
	            doctor.setId(rs.getInt("id"));
	            doctor.setName(rs.getString("name"));
	            doctor.setSpecialization(rs.getString("specialization"));
	            doctor.setContact(rs.getString("contact"));
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return doctor;
	}


	    // Delete doctor by ID
	    public boolean deleteDoctor(int id) {
	        String sql = "DELETE FROM doctors WHERE id = ?";

	        try (Connection conn = DBUtil.getConnection();
	             PreparedStatement ps = conn.prepareStatement(sql)) {

	            ps.setInt(1, id);
	            return ps.executeUpdate() > 0;

	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return false;
	    }
	}


